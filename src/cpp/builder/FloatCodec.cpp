#include "FloatCodec.h"

#include <bit>
#include <cmath>
#include <limits>

#include "BuildContext.h"
#include "builder/postopt/passes/generated/DeadFunctionEliminationPass.h"

namespace FloatCodec {
namespace {
constexpr i32 Mantissa = 1 << 23;
constexpr std::string_view Decode = "std:fp/dec/";
constexpr std::string_view Encode = "std:fp/enc/";

Json reference(std::string_view prefix, std::string_view reg, const Json &source, BuildContext &context) {
    if (!string::isValidMCNamespaceName(reg))
        throw ParseException(i18nFormat("ir.value.register.unknown_register", reg));
    auto id = fmt::format("{}{}", prefix, reg);
    context.getFloatCodecSources().try_emplace(id, source);
    return id;
}

void put(runtimepack::Files &files, bool floating, const std::string &id, const Json &provider) {
    const auto registry = floating ? "context_float_provider" : "context_int_provider";
    const auto name = id.substr(id.find(':') + 1);
    files.emplace(Path("data/std") / registry / (name + ".json"), provider.dump());
}

Json binary(const char *type, const Json &left, const Json &right) {
    return {{"type", type}, {"left", left}, {"right", right}};
}

Json choose(const Json &value, const Json &lowerBound, Json yes, Json no) {
    // The predicate's input type is independent of the conditional's result.
    const auto type = lowerBound.is_number_float() ? "minecraft:float_value_check" : "minecraft:int_value_check";
    Json result = {{"type", "minecraft:conditional"},
                   {"condition", {{"type", type}, {"value", value}, {"test", {{"min", lowerBound}}}}}};
    result["on_true"] = std::move(yes);
    result["on_false"] = std::move(no);
    return result;
}

void decoder(runtimepack::Files &files, const std::string &id, const Json &bits) {
    const auto reg = id.substr(Decode.size());
    const auto exponent = "std:fp/exp/" + reg;
    const auto bin = "std:fp/bin/" + reg;
    put(files, false, exponent, binary("minecraft:floor_mod", binary("minecraft:floor_div", bits, Mantissa), 256));
    put(files, false, bin, {{"type", "minecraft:max"}, {"inputs", {0, binary("minecraft:sub", exponent, 1)}}});

    // e = max(E - 1, 0). The scale is 2^(e - 149), including subnormals.
    // Fold the high bit into the initial factor so 2^128 is never materialized.
    // Every partial product is an exactly representable power of two.
    auto factors = Json::array({choose(bin, 128, std::ldexp(1.0, -21), std::ldexp(1.0, -149))});
    for (int bit = 64; bit > 0; bit >>= 1) {
        factors.push_back(choose(binary("minecraft:floor_mod", bin, bit * 2), bit, std::ldexp(1.0, bit), 1.0));
    }
    const Json scale = {{"type", "minecraft:mul"}, {"inputs", std::move(factors)}};
    const Json normal = {{"type", "minecraft:min"}, {"inputs", {1, exponent}}};
    const Json hidden = {{"type", "minecraft:mul"}, {"inputs", {normal, Mantissa}}};
    const Json significand = {{"type", "minecraft:add"},
                              {"inputs", {binary("minecraft:floor_mod", bits, Mantissa), hidden}}};
    const Json magnitude = {{"type", "minecraft:from_int"}, {"input", significand}};
    put(files, true, id, {{"type", "minecraft:mul"}, {"inputs", {choose(bits, 0, 1.0, -1.0), magnitude, scale}}});
}

// Partition [lo, hi) by the same e as the decoder. Bin 0 contains zero,
// subnormals, and the first normal exponent. Each selected quotient is a
// nonnegative integer below 2^24, so converting it to a score loses no bits.
Json encodeMagnitude(const Json &magnitude, int lo, int hi) {
    if (lo + 1 == hi) {
        const Json significand = {{"type", "minecraft:from_float"},
                                  {"input", binary("minecraft:div", magnitude, std::ldexp(1.0, lo - 149))}};
        if (!lo) return significand;
        return {{"type", "minecraft:add"}, {"inputs", {lo * Mantissa, significand}}};
    }
    const int mid = (lo + hi) / 2;
    return choose(magnitude, std::ldexp(1.0, mid - 126),
                  encodeMagnitude(magnitude, mid, hi), encodeMagnitude(magnitude, lo, mid));
}

void encoder(runtimepack::Files &files, const std::string &id, const Json &value) {
    const auto magnitude = "std:fp/abs/" + id.substr(Encode.size());
    put(files, true, magnitude, {{"type", "minecraft:abs"}, {"input", value}});
    const auto sign = choose(value, 0.0, 0, std::numeric_limits<i32>::min());
    put(files, false, id, {{"type", "minecraft:add"}, {"inputs", {sign, encodeMagnitude(magnitude, 0, 254)}}});
}
} // namespace

Json decode(const Json &bits, BuildContext &context) {
    if (bits.is_number_integer()) return std::bit_cast<float>(bits.get<i32>());
    return reference(Decode, bits.at("target").at("name").get_ref<const std::string &>(), bits, context);
}

Json encode(const Json &value, BuildContext &context) {
    constexpr std::string_view prefix = "regs.";
    const std::string_view path = value.at("path").get_ref<const std::string &>();
    return reference(Encode, path.substr(prefix.size()), value, context);
}

Resources resources(const BuildContext &context, const std::vector<McFunctions> &functions) {
    const auto &sources = context.getFloatCodecSources();
    if (sources.empty() && !context.getUsesFloatRegisters()) return {};
    Resources result;
    HashSet<std::string> names, live;
    for (const auto &entry : sources) names.emplace(entry.first);
    for (const auto &unit : functions) {
        for (const auto &[path, body] : unit) {
            if (body.find("std:fp") == std::string::npos) continue;
            // An fdec folded into an integer result does not touch the bank.
            // Direct reads use a JSON storage provider, writes a data command.
            if (!result.usesRegisters && context.getUsesFloatRegisters())
                result.usesRegisters = body.find(R"("storage":"std:fp")") != std::string::npos
                    || body.find("storage std:fp regs.") != std::string::npos;
            if (!names.empty())
                postopt::collectFunctionMentions(body, names, live);
        }
    }
    for (const auto &id : live) {
        if (id.starts_with(Decode)) {
            decoder(result.providers, id, sources.at(id));
        } else {
            result.usesRegisters = true;
            encoder(result.providers, id, sources.at(id));
        }
    }
    return result;
}
} // namespace FloatCodec
