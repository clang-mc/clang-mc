#include "builder/postopt/parser/CommandTokenizer.h"
#include "builder/postopt/parser/ExecuteParser.h"
#include "builder/postopt/passes/generated/InlineFunctionsPass.h"
#include "config/ArgParser.h"
#include "ir/OpCommon.h"
#include "objects/Int.h"
#include "objects/NameGenerator.h"
#include "parse/PreProcessor.h"
#include "utils/string/StringUtils.h"

// The production headers intentionally define WARN(condition, message), while
// Catch2 uses WARN(message).  Tests do not need the production macro after the
// headers have been parsed, so let Catch2 own the public test assertion name.
#ifdef WARN
#undef WARN
#endif

#define CATCH_CONFIG_MAIN
#include <catch2/catch_all.hpp>

TEST_CASE("NameGenerator skips Windows device names without losing other short names") {
    NameGenerator generator;
    // All one- to three-letter names except aux, con, nul and prn.
    constexpr size_t count = 26 + 26 * 26 + 26 * 26 * 26 - 4;
    HashSet<std::string> seen;
    for (size_t i = 0; i < count; ++i) {
        const auto name = generator.generate();
        REQUIRE(string::isValidMCFunctionPath(name));
        REQUIRE(seen.emplace(name).second);
    }
    CHECK(generator.generate() == "aaaa");
}

TEST_CASE("removeComment keeps comment markers inside quoted literals") {
    CHECK(string::removeComment("inline tellraw @a {\"text\":\"; //\"}")
          == "inline tellraw @a {\"text\":\"; //\"}");
    CHECK(string::removeComment("inline tellraw @a {\"text\":\"\\\";\\\"\"} // trailing")
          == "inline tellraw @a {\"text\":\"\\\";\\\"\"} ");
    CHECK(string::removeComment("mov rax, ';' ; trailing") == "mov rax, ';' ");
    CHECK(string::removeComment("mov rax, 1 // trailing") == "mov rax, 1 ");
    CHECK(string::removeComment("inline tellraw @a \"unterminated ; //")
          == "inline tellraw @a \"unterminated ; //");
}

TEST_CASE("PreProcessor expands object macros across CRLF input") {
    PreProcessor processor;
    processor.addTargetString("#define VALUE 42\r\n"
                              "inline tellraw @a {\"text\":\"quoted, //\"}\r\n"
                              "mov rax, VALUE\r\n");
    processor.process();

    const auto &targets = processor.getTargets();
    REQUIRE(targets.size() == 1);
    CHECK(targets.front().code.find("{\"text\":\"quoted, //\"}") != std::string::npos);
    CHECK(targets.front().code.find("mov rax, 42") != std::string::npos);
}

TEST_CASE("postopt tokenizer preserves nested JSON and token spans") {
    const auto tokens = postopt::tokenizeCommand(
            "tellraw @a {\"text\":\"hello world\",\"extra\":[{\"text\":\"!\"}]}");
    REQUIRE(tokens.size() == 3);
    CHECK(tokens[0].text == "tellraw");
    CHECK(tokens[1].text == "@a");
    CHECK(tokens[2].text == "{\"text\":\"hello world\",\"extra\":[{\"text\":\"!\"}]}");
    CHECK(tokens[2].start == 11);
}

TEST_CASE("execute parser identifies selector chains before run") {
    const auto tokens = postopt::parseExecuteTokens(
            "execute as @e[type=minecraft:pig] at @s run say hello");
    REQUIRE(tokens.size() == 2);
    CHECK(tokens[0].subcommand == "as");
    CHECK(tokens[0].args == "@e[type=minecraft:pig]");
    CHECK(tokens[1].subcommand == "at");
    CHECK(tokens[1].args == "@s");
}

TEST_CASE("a shared loop latch can avoid a tail dispatch on the ordinary edge") {
    const Path header = "data/t/function/head.mcfunction";
    const Path latch = "data/t/function/latch.mcfunction";
    const Path guard = "data/t/function/guard.mcfunction";
    const std::string tail = "return run function t:latch\n";
    const std::string back = "execute if score n vm_regs matches 1.. run return run function t:head\n";
    std::vector<McFunctions> units(2);
    auto &head = units[0][header];
    auto &body = units[1][latch];
    head = "execute if score x vm_regs matches 9 run return run function t:guard\n" + tail;
    body = "scoreboard players remove n vm_regs 1\n" + back + "return 1\n";
    units[0][guard] = "execute if score y vm_regs matches 0 run return run function t:latch\nreturn 0\n";
    units[0]["data/t/function/entry.mcfunction"] = "return run function t:head\n";
    BuildContext context;
    context.getInternalFunctions().emplace("t:head");
    context.getInternalFunctions().emplace("t:latch");
    bool duplicate = false;
    SECTION("preserve the original target of the conditional edge") { duplicate = true; }
    SECTION("the caller must not inherit fallthrough") { body = back; }
    SECTION("do not change macro evaluation") { body = "$say $(x)\n" + body; }
    SECTION("limit growth") { body = "say a\nsay b\n" + body; }
    SECTION("two unconditional edges have no unique choice") { units[0][guard] = tail; }
    const auto originalHead = units[0].at(header);
    const auto originalBody = units[1].at(latch);
    const auto originalGuard = units[0].at(guard);
    postopt::inlineFunctions(units, context);
    CHECK(units[0].at(guard) == originalGuard);
    CHECK(units[1].at(latch) == originalBody);
    CHECK(units[0].at(header) == (duplicate
        ? originalHead.substr(0, originalHead.size() - tail.size()) + originalBody
        : originalHead));
}

TEST_CASE("IR number parser accepts supported radix forms") {
    CHECK(parseToNumber("2147483647") == 2147483647);
    CHECK(parseToNumber("-2147483648") == (-2147483647 - 1));
    CHECK(parseToNumber("0x0b") == 11);
    CHECK(parseToNumber("1011b") == 11);
    CHECK(parseToNumber("17o") == 15);
}

TEST_CASE("PreProcessor addPredefine activates ifdef branches") {
    PreProcessor processor;
    processor.addPredefine("__CLANG_MC_FAST_SF", "1");
    processor.addTargetString("#ifdef __CLANG_MC_FAST_SF\n"
                              "mov rax, 1\n"
                              "#endif\n"
                              "#ifndef __CLANG_MC_FAST_SF\n"
                              "mov rax, 2\n"
                              "#endif\n");
    processor.process();

    const auto &targets = processor.getTargets();
    REQUIRE(targets.size() == 1);
    CHECK(targets.front().code.find("mov rax, 1") != std::string::npos);
    CHECK(targets.front().code.find("mov rax, 2") == std::string::npos);
}

TEST_CASE("parseMcVersion and ArgParser --mc-version validate target versions") {
    REQUIRE(parseMcVersion("1.21.4").has_value());
    CHECK(*parseMcVersion("1.21.4") == McVersion{1, 21, 4});
    REQUIRE(parseMcVersion("1.21.11").has_value());
    CHECK(*parseMcVersion("1.21.11") == McVersion{1, 21, 11});
    REQUIRE(parseMcVersion("26.3").has_value());
    CHECK(*parseMcVersion("26.3") == McVersion{26, 3, 0});
    CHECK(*parseMcVersion("1.21.4") < *parseMcVersion("1.21.5"));
    CHECK(*parseMcVersion("1.21.6") < *parseMcVersion("1.21.11"));
    CHECK(*parseMcVersion("1.21.11") < *parseMcVersion("26.2"));
    CHECK(*parseMcVersion("26.2") < *parseMcVersion("26.3"));
    CHECK_FALSE(parseMcVersion("").has_value());
    CHECK_FALSE(parseMcVersion("1.20.6").has_value());
    CHECK_FALSE(parseMcVersion("1.21.").has_value());
    CHECK_FALSE(parseMcVersion("abc").has_value());

    Config cfg;
    CHECK_FALSE(cfg.getMcVersion().has_value());
    ArgParser parser(cfg);
    parser.next("--mc-version");
    parser.next("26.3");
    parser.next("demo.mcasm");
    parser.end();
    CHECK(cfg.getMcVersion() == McVersion{26, 3, 0});
}

TEST_CASE("Int models Minecraft scoreboard floor division and remainder") {
    CHECK(static_cast<i32>(Int(-7) / Int(3)) == -3);
    CHECK(static_cast<i32>(Int(-7) % Int(3)) == 2);
    CHECK(static_cast<i32>(Int(7) / Int(-3)) == -3);
    CHECK(static_cast<i32>(Int(7) % Int(-3)) == -2);
    CHECK(static_cast<i32>(Int(-7) / Int(-3)) == 2);
    CHECK(static_cast<i32>(Int(-7) % Int(-3)) == -1);
    CHECK(static_cast<i32>(Int(INT32_MIN) / Int(-1)) == INT32_MIN);
    CHECK(static_cast<i32>(Int(INT32_MIN) % Int(-1)) == 0);
    CHECK(static_cast<i32>(Int(INT32_MAX) + Int(1)) == INT32_MIN);
    CHECK(static_cast<i32>(Int(INT32_MIN) * Int(-1)) == INT32_MIN);
    CHECK_FALSE(Int(1).checkDiv(Int(0)));
    CHECK_FALSE(Int(1).checkRem(Int(0)));
}
