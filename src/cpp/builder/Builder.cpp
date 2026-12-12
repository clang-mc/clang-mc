//
// Created by xia__mc on 2025/3/12.
//

#include "Builder.h"
#include "extern/ResourceManager.h"
#include "PostOptimizer.h"
#include "builder/postopt/parser/ResourceReferences.h"
#include "builder/postopt/passes/generated/DeadFunctionEliminationPass.h"
#include "ir/IR.h"
#include "i18n/I18n.h"
#include "builder/postopt/parser/ExecuteParser.h"

#include <map>
#include <stdexcept>
#include <string_view>

static inline constexpr auto PACK_MCMETA = \
"{\n"
"    \"pack\": {\n"
"        \"description\": \"\",\n"
"        \"pack_format\": 61\n"
"    }\n"
"}";

static inline constexpr auto LOAD_JSON = \
"{\n"
"    \"values\": [\n"
"        \"%FUNCTION_ON_LOAD%\"\n"
"    ]\n"
"}";

static inline constexpr const char *SCHED_TICK_FUNCTIONS[] = {
    "std:sched/tick_begin",
    "std:sched/slot_0",
    "std:sched/slot_1",
    "std:sched/slot_2",
    "std:sched/slot_3",
    "std:sched/slot_4",
    "std:sched/slot_5",
    "std:sched/slot_6",
    "std:sched/slot_7",
};

// A conservative reference scan is fine for reachability, but only actual calls
// should install tick handlers or cause a target-version diagnostic.
struct StopwatchUsage {
    bool scheduler = false;
    bool tick = false;
    bool clock = false;
};

static StopwatchUsage scanStopwatchUsage(const Config &config,
                                         const std::vector<std::pair<Path, std::string>> &dataDirFiles) {
    const bool supported = config.getMcVersion() >= McVersion{1, 21, 11};
    const auto overlay = ASSETS_PATH / "stdlib_overlays" / "mc_1_21_11";
    const auto &build = config.getBuildDir();
    const auto &extra = config.getDataDir();
    const auto overridden = [&](const Path &rel) {
        return !extra.empty() && is_regular_file(extra / rel);
    };
    StopwatchUsage usage;
    const auto scan = [&](const Path &path, const std::string &body) {
        const auto requireVersion = [&](std::string_view what) {
            throw ParseException(fmt::format("{}: {} requires --mc-version 1.21.11 or newer",
                                             path.generic_string(), what));
        };
        const auto call = [&](std::string_view id, bool required = true) {
            if (!id.starts_with("std:time/") && !id.starts_with("std:sched/")) {
                return;
            }
            const auto rel = Path("data/std/function") / (std::string(id.substr(4)) + ".mcfunction");
            if (id.find("..") != std::string_view::npos || !is_regular_file(overlay / rel)) {
                return;
            }
            if (!supported) {
                if (required && !overridden(rel) && !is_regular_file(build / rel)) {
                    requireVersion(id);
                }
                return;
            }
            usage.scheduler |= id.starts_with("std:sched/");
            usage.tick |= id == "std:sched/start" || id == "std:sched/init";
            usage.clock |= id == "std:time/init";
        };
        if (path.extension() == ".json") {
            const auto rel = path.lexically_relative(build).generic_string();
            const bool isTag = rel.find("/tags/function/") != std::string::npos;
            const bool isAdvancement = rel.find("/advancement/") != std::string::npos;
            if (!isTag && !isAdvancement) {
                return;
            }
            const auto tag = Json::parse(body, nullptr, false);
            if (isAdvancement && tag.contains("rewards")) {
                const auto &rewards = tag.at("rewards");
                if (rewards.contains("function") && rewards.at("function").is_string()) {
                    call(rewards.at("function").get_ref<const std::string &>());
                }
            }
            if (isTag && tag.contains("values") && tag.at("values").is_array()) {
                for (const auto &value : tag.at("values")) {
                    if (value.is_string()) {
                        call(value.get_ref<const std::string &>());
                    } else if (value.contains("id") && value.at("id").is_string()) {
                        call(value.at("id").get_ref<const std::string &>(), !value.contains("required") || value.at("required") != false);
                    }
                }
            }
            return;
        }
        if (path.extension() != ".mcfunction") {
            return;
        }
        for (auto line : string::split(body, '\n')) {
            if (line.find("stopwatch") == std::string_view::npos && line.find("std:time/") == std::string_view::npos
                && line.find("std:sched/") == std::string_view::npos) {
                continue;
            }
            if (line.ends_with('\r')) {
                line.remove_suffix(1);
            }
            const auto words = postopt::tokenizeCommand(line);
            size_t i = 0;
            while (i < words.size()) {
                std::string_view cmd = words[i].text;
                if (i == 0 && cmd.starts_with('$')) {
                    cmd.remove_prefix(1);
                }
                if (cmd == "execute") {
                    ++i;
                    while (i < words.size() && words[i].text != "run") {
                        if ((words[i].text == "if" || words[i].text == "unless") && i + 2 < words.size()
                            && words[i + 1].text == "function") {
                            call(words[i + 2].text);
                        }
                        i = postopt::nextExecuteClause(words, i);
                    }
                    ++i;
                } else if (cmd == "return" && i + 1 < words.size() && words[i + 1].text == "run") {
                    i += 2;
                } else {
                    if (cmd == "schedule" && i + 2 < words.size() && words[i + 1].text == "function") {
                        call(words[i + 2].text);
                    } else if (cmd == "function" && i + 1 < words.size()) {
                        call(words[i + 1].text);
                    } else if (cmd == "stopwatch") {
                        if (!supported) {
                            requireVersion(line);
                        }
                        usage.clock |= i + 2 < words.size() && words[i + 2].text == "std:mono";
                    }
                    break;
                }
            }
        }
    };
    for (const auto &entry : std::filesystem::recursive_directory_iterator(build)) {
        const auto &path = entry.path();
        if (entry.is_regular_file() && path.extension() == ".mcfunction" && !overridden(path.lexically_relative(build))) {
            scan(path, readFile(path));
        }
    }
    for (const auto &[path, body] : dataDirFiles) {
        scan(path, body);
    }
    return usage;
}

static std::string mergeTickJsonWithSched(const std::string &existing) {
    try {
        auto tick = Json::parse(existing);
        auto &values = tick.at("values");
        if (!values.is_array()) {
            throw IOException("data/minecraft/tags/function/tick.json: values must be an array");
        }

        auto merged = Json::array();
        auto scheduled = std::map<std::string, Json>();
        for (const auto &entry : values) {
            std::string id;
            if (entry.is_string()) {
                id = entry.get<std::string>();
            } else if (entry.is_object() && entry.contains("id") && entry.at("id").is_string()) {
                id = entry.at("id").get<std::string>();
            }
            bool isSchedulerEntry = false;
            for (const char *fn : SCHED_TICK_FUNCTIONS) {
                if (id == fn) {
                    scheduled.try_emplace(id, entry);
                    isSchedulerEntry = true;
                    break;
                }
            }
            if (!isSchedulerEntry) {
                merged.push_back(entry);
            }
        }
        for (const char *fn : SCHED_TICK_FUNCTIONS) {
            const auto it = scheduled.find(fn);
            merged.push_back(it == scheduled.end() ? Json(fn) : it->second);
        }
        values = std::move(merged);
        return tick.dump(4);
    } catch (const Json::exception &e) {
        throw IOException(fmt::format("data/minecraft/tags/function/tick.json: {}", e.what()));
    }
}

struct FuncName {
    const std::string nsWithSep;  // namespace with trailing separator (e.g. "test:" or "std:_internal/")
    const std::string name;

    explicit FuncName(std::string fullNs, std::string n)
        : nsWithSep(std::move(fullNs)), name(std::move(n)) {}

    [[nodiscard]] std::string toString() const {
        return nsWithSep + name;  // e.g. "test:a" or "std:_internal/a"
    }

    // Build the filesystem path for this function, mirroring the toPath() logic in IR.cpp.
    // Handles both "test:a" and "std:_internal/a" correctly on Windows (no colon in dir components).
    [[nodiscard]] Path buildPath(const Path &buildDir) const {
        const auto ref = toString();
        const auto relative = string::buildPathFromMCFunctionResourceLocation(ref);
        if (!relative) {
            throw ParseException(i18nFormat("ir.invalid_function_location", ref));
        }
        return buildDir / *relative;
    }
};  // 也许我应该用这种方式重写McFunctions对象，splits不优雅

// McFunctions normally receives paths produced by IR::toPath().  Keep a
// write-side validation boundary as well so a future caller cannot turn a
// malformed relative Path into a write outside the build directory.
static bool isSafeGeneratedFunctionPath(const Path &path) {
    const auto generic = path.generic_string();
    constexpr std::string_view prefix = "data/";
    constexpr std::string_view functionMarker = "/function/";
    constexpr std::string_view suffix = ".mcfunction";
    const auto genericView = std::string_view(generic);
    if (!genericView.starts_with(prefix) || !genericView.ends_with(suffix)) {
        return false;
    }

    const auto marker = generic.find(functionMarker, prefix.size());
    if (marker == std::string::npos) {
        return false;
    }
    const auto namespaceName = genericView.substr(prefix.size(), marker - prefix.size());
    const auto functionStart = marker + functionMarker.size();
    const auto functionPath = genericView.substr(functionStart, generic.size() - functionStart - suffix.size());
    return string::parseMCFunctionResourceLocation(
            fmt::format("{}:{}", namespaceName, functionPath)).has_value();
}

void buildStaticData(StringBuilder &builder, const std::vector<i32> &data, size_t base) {
    for (size_t i = 0; i < data.size(); ++i) {
        builder.appendLine(fmt::format("data modify storage std:vm heap[{}] set value {}", base + i, data[i]));
    }
    if (!data.empty()) {
        builder.appendLine(fmt::format("scoreboard players add shp vm_regs {}", data.size()));
    }
}

void Builder::build() {
    for (const auto &mcFunction: mcFunctions) {
        for (const auto &entry: mcFunction) {
            if (!isSafeGeneratedFunctionPath(entry.first)) {
                throw ParseException(i18nFormat("ir.invalid_function_location", entry.first.generic_string()));
            }
        }
    }

    for (auto &mcFunction: mcFunctions) {
        for (const auto &entry: mcFunction) {
            const auto &path = config.getBuildDir() / entry.first;
            const auto &data = entry.second;

            ensureParentDir(path);
            writeFile(path, data);
        }
        McFunctions().swap(mcFunction);
    }

    // make load.json
    const auto &data = context.getStaticData();
    const auto &dataDir = config.getDataDir();
    const bool hasDataDir = !dataDir.empty() && std::filesystem::is_directory(dataDir);
    const auto allocateGeneratedFunc = [&](const std::string &reserved = {}) -> FuncName {
        while (true) {
            FuncName candidate = FuncName(config.getNameSpace(), IR::generateName());
            if (!reserved.empty() && candidate.toString() == reserved) {
                continue;
            }
            if (exists(candidate.buildPath(config.getBuildDir()))) {
                continue;
            }
            if (hasDataDir && exists(candidate.buildPath(dataDir))) {
                continue;
            }
            return candidate;
        }
    };

    std::string dataFuncName;
    if (!data.empty() || context.getCAbi()) {
        assert(context.getStaticBaseReg() != nullptr);
        FuncName dataFunc = allocateGeneratedFunc();
        dataFuncName = dataFunc.toString();
        auto path = dataFunc.buildPath(config.getBuildDir());
        ensureParentDir(path);
        StringBuilder dataBuilder = StringBuilder();
        if (context.getCAbi()) {
            dataBuilder.appendLine(fmt::format("scoreboard players set shp vm_regs {}", context.staticBase()));
            // movd assigns the previous length as ID. Keep null out of circulation.
            dataBuilder.appendLine("data modify storage std:vm int2str_pool set value [\"\"]");
        }
        dataBuilder.appendLine(fmt::format("scoreboard players operation {} vm_regs = shp vm_regs",
                                           context.getStaticBaseReg()->getName()));
        buildStaticData(dataBuilder, data, context.staticBase());
        for (const auto &initializer : context.getCInitializers()) {
            dataBuilder.appendLine(fmt::format("function {}", initializer));
        }
        writeFile(path, dataBuilder.toString());
    }

    FuncName onLoadFunc = allocateGeneratedFunc(dataFuncName);
    StringBuilder onLoadFuncContent = StringBuilder("schedule function std:init_vm 1t");
    if (!dataFuncName.empty()) {
        onLoadFuncContent.append(fmt::format("\nschedule function {} 1t", dataFuncName));
    }
    if (!context.getStartFunc().empty()) {
        onLoadFuncContent.append(fmt::format("\nschedule function {} 2t", context.getStartFunc()));
    }

    auto onLoadPath = onLoadFunc.buildPath(config.getBuildDir());
    ensureParentDir(onLoadPath);
    writeFile(onLoadPath, onLoadFuncContent.toString());
    onLoadFuncPath = onLoadPath;

    auto loadJsonPath = config.getBuildDir() / "data" / "minecraft" / "tags" / "function" / "load.json";
    ensureParentDir(loadJsonPath);
    writeFile(loadJsonPath, string::replace(LOAD_JSON, "%FUNCTION_ON_LOAD%", onLoadFunc.toString()));
}

static std::string buildPackMcmeta(const McVersion &ver) {
    if (ver <= McVersion{1, 21, 4}) {
        return PACK_MCMETA;
    }
    int packFormat = 61;
    if (ver == McVersion{1, 21, 5}) {
        packFormat = 71;
    } else if (ver == McVersion{1, 21, 6}) {
        packFormat = 80;
    } else if (ver <= McVersion{1, 21, 8}) {
        packFormat = 81;
    } else if (ver <= McVersion{1, 21, 10}) {
        packFormat = 88;
    } else if (ver < McVersion{26, 1, 0}) {
        packFormat = 94;
    } else if (ver < McVersion{26, 2, 0}) {
        packFormat = 101;
    } else if (ver < McVersion{26, 3, 0}) {
        packFormat = 107;
    } else {
        packFormat = 121;
    }
    if (ver >= McVersion{1, 21, 9}) {
        return fmt::format(
            "{{\n"
            "    \"pack\": {{\n"
            "        \"description\": \"\",\n"
            "        \"pack_format\": {},\n"
            "        \"min_format\": {},\n"
            "        \"max_format\": {}\n"
            "    }}\n"
            "}}",
            packFormat, packFormat, packFormat);
    }
    return fmt::format(
        "{{\n"
        "    \"pack\": {{\n"
        "        \"description\": \"\",\n"
        "        \"pack_format\": {}\n"
        "    }}\n"
        "}}",
        packFormat);
}

// 链接期读入的单个 stdlib 函数（已做行级优化，尚未写盘）。
struct StdlibFn {
    Path target;          // 目标写盘路径（config.getBuildDir() / 相对路径）
    std::string mcName;   // mc 名（ns:path），用于整程序可达性
    std::string content;  // 行级优化后的函数体
};

// data/<ns>/<registry>/<path>.json -> "<ns>:<path>" (skip tags/ and non-json).
static std::string resourceIdFromRawPath(const Path &rel) {
    const auto generic = rel.generic_string();
    constexpr std::string_view prefix = "data/";
    constexpr std::string_view suffix = ".json";
    const std::string_view view(generic);
    if (!view.starts_with(prefix) || !view.ends_with(suffix)) {
        return {};
    }
    const auto nsStart = prefix.size();
    const auto nsEnd = view.find('/', nsStart);
    if (nsEnd == std::string_view::npos || nsEnd == nsStart) {
        return {};
    }
    const auto regStart = nsEnd + 1;
    const auto regEnd = view.find('/', regStart);
    if (regEnd == std::string_view::npos || regEnd == regStart) {
        return {};
    }
    const auto registry = view.substr(regStart, regEnd - regStart);
    if (registry == "tags") {
        return {};
    }
    const auto pathStart = regEnd + 1;
    const auto pathLen = view.size() - pathStart - suffix.size();
    if (pathLen == 0) {
        return {};
    }
    return std::string(view.substr(nsStart, nsEnd - nsStart)) + ":" + std::string(view.substr(pathStart, pathLen));
}

void Builder::link() const {
    const auto &mcVersion = config.getMcVersion();
    writeFileIfNotExist(config.getBuildDir() / "pack.mcmeta", buildPackMcmeta(mcVersion));

    // 整程序死函数消除（stdlib 剪枝）：仅 optLevel>=1 启用；-O0 保持全量链接（历史行为），
    // 但依赖 `/stopwatch` 的计时与调度函数仅在目标版本 >= 1.21.11 且程序实际使用时打包。
    const bool wholeProgramDce = config.getOptLevel() >= 1;

    // ---- 1) 按目标 Minecraft 版本合并基础 stdlib 与版本覆盖层 ----
    struct OverlaySpec {
        McVersion minVersion;
        const char *dirName;
    };
    static constexpr OverlaySpec STDLIB_OVERLAYS[] = {
        {{1, 21, 5}, "mc_1_21_5"},
        {{1, 21, 6}, "mc_1_21_6"},
        {{1, 21, 11}, "mc_1_21_11"},
        {{26, 2, 0}, "mc_26_2"},
        {{26, 3, 0}, "mc_26_3"},
    };

    std::vector<Path> stdlibRoots = {STDLIB_PATH};
    const Path overlaysRoot = ASSETS_PATH / "stdlib_overlays";
    for (const auto &spec : STDLIB_OVERLAYS) {
        if (mcVersion >= spec.minVersion) {
            const Path overlayDir = overlaysRoot / spec.dirName;
            if (exists(overlayDir) && is_directory(overlayDir)) {
                stdlibRoots.push_back(overlayDir);
            }
        }
    }

    std::map<std::string, std::pair<Path, std::string>> mergedStdlib;
    for (const auto &root : stdlibRoots) {
        for (const auto &entry : std::filesystem::recursive_directory_iterator(root)) {
            const Path &path = entry.path();
            if (!is_regular_file(path) || path.extension() == ".mcmeta") {
                continue;
            }
            const auto rel = relative(path, root);
            mergedStdlib[rel.generic_string()] = {rel, readFile(path)};
        }
    }

    auto stdlibFns = std::vector<StdlibFn>();
    auto stdlibRaw = std::vector<std::pair<Path, std::string>>();
    for (auto &[key, entry] : mergedStdlib) {
        const auto &rel = entry.first;
        auto target = config.getBuildDir() / rel;
        auto &content = entry.second;

        if (target.extension() == ".mcfunction") {
            PostOptimizer::doSingleOptimize(content);
            // 用户在同路径下自建了同名函数（build() 已写盘）时视为其覆盖，不纳入剪枝候选、
            // 不覆盖（保持 writeFileIfNotExist 语义）；它已作为根被下面的 build 目录扫描覆盖。
            if (exists(target)) {
                continue;
            }
            stdlibFns.push_back({std::move(target), postopt::refFromMcPath(rel), std::move(content)});
        } else {
            stdlibRaw.emplace_back(rel, std::move(content));
        }
    }

    auto rawReachable = HashSet<std::string>();

    // ---- 2) 读取 dataDir（用户附加数据包），缓存函数体作为根；稍后统一写盘 ----
    auto dataDirFiles = std::vector<std::pair<Path, std::string>>();  // (target, content)
    if (!config.getDataDir().empty()) {
        for (const auto &entry : std::filesystem::recursive_directory_iterator(config.getDataDir())) {
            const Path &path = entry.path();
            if (!is_regular_file(path)) {
                continue;
            }
            auto target = config.getBuildDir() / relative(path, config.getDataDir());
            auto content = readFile(path);
            if (target.extension() == ".mcfunction") {
                PostOptimizer::doSingleOptimize(content);
            }
            dataDirFiles.emplace_back(std::move(target), std::move(content));
        }
    }

    const auto usage = scanStopwatchUsage(config, dataDirFiles);
    if (wholeProgramDce && !stdlibFns.empty()) {
        // stdlib 名字集合与索引。
        auto stdlibNames = HashSet<std::string>();
        auto nameToIdx = HashMap<std::string, size_t>();
        stdlibNames.reserve(stdlibFns.size());
        for (size_t i = 0; i < stdlibFns.size(); ++i) {
            stdlibNames.emplace(stdlibFns[i].mcName);
            nameToIdx.emplace(stdlibFns[i].mcName, i);
        }

        auto reachable = HashSet<std::string>();
        auto worklist = std::vector<std::string>();
        const auto seed = [&](const std::string &body) {
            auto mentions = HashSet<std::string>();
            postopt::collectFunctionMentions(body, stdlibNames, mentions);
            for (auto &m : mentions) {
                if (reachable.emplace(m).second) {
                    worklist.push_back(m);
                }
            }
        };

        // 根集合 = 全部非 stdlib 程序函数。它们均已由 build() 写入 build 目录
        // （用户产物 + onLoad + dataFunc；load.json 以函数名锚定 onLoad，onLoad 内含
        //  字面 `schedule function std:init_vm 1t` 及 dataFunc/startFunc 的 schedule），
        // 加上尚未写盘的 dataDir 函数。扫描其文本即得对 stdlib 的全部一手引用。
        for (const auto &entry : std::filesystem::recursive_directory_iterator(config.getBuildDir())) {
            const Path &path = entry.path();
            if (is_regular_file(path) && path.extension() == ".mcfunction") {
                seed(readFile(path));
            }
        }
        for (const auto &file : dataDirFiles) {
            if (file.first.extension() == ".mcfunction" || file.first.extension() == ".json") {
                seed(postopt::resourceReferenceText(file.first, file.second));
            }
        }

        // 可达性传播：沿已可达 stdlib 函数体中提及的其它 stdlib 名扩散。
        const auto drainWorklist = [&]() {
            while (!worklist.empty()) {
                const auto current = worklist.back();
                worklist.pop_back();
                const auto it = nameToIdx.find(current);
                if (it == nameToIdx.end()) {
                    continue;
                }
                seed(stdlibFns[it->second].content);
            }
        };
        drainWorklist();

        // 若目标版本支持 `/stopwatch`（>= 1.21.11）且程序使用了 <time.h>（std:time/init 或 std:mono），
        // 保留 std:time/init 并在 on_load 中排程初始化。
        if (usage.clock) {
            if (stdlibNames.contains("std:time/init") && reachable.emplace("std:time/init").second) {
                worklist.emplace_back("std:time/init");
                drainWorklist();
            }
        }

        // 若目标版本支持 `/stopwatch`（>= 1.21.11）且程序使用了 <mcsched.h>（可达 std:sched/start 或 std:sched/init），
        // 自动保留多槽 #minecraft:tick 入口并沿其函数体继续传播可达性（如 _adapt / calld）。
        if (usage.tick) {
            for (const char *fn : SCHED_TICK_FUNCTIONS) {
                std::string s(fn);
                if (stdlibNames.contains(s) && reachable.emplace(s).second) {
                    worklist.push_back(std::move(s));
                }
            }
            drainWorklist();
        }

        // 收集被保留函数对非 .mcfunction 资源（predicate/dialog 等）的引用。
        auto rawNames = HashSet<std::string>();
        for (const auto &raw : stdlibRaw) {
            auto id = resourceIdFromRawPath(raw.first);
            if (!id.empty()) {
                rawNames.emplace(std::move(id));
            }
        }
        if (!rawNames.empty()) {
            for (const auto &entry : std::filesystem::recursive_directory_iterator(config.getBuildDir())) {
                const Path &path = entry.path();
                if (is_regular_file(path) && path.extension() == ".mcfunction") {
                    postopt::collectFunctionMentions(readFile(path), rawNames, rawReachable);
                }
            }
            for (const auto &file : dataDirFiles) {
                if (file.first.extension() == ".mcfunction" || file.first.extension() == ".json") {
                    postopt::collectFunctionMentions(postopt::resourceReferenceText(file.first, file.second),
                                                      rawNames, rawReachable);
                }
            }
            for (const auto &fn : stdlibFns) {
                if (reachable.contains(fn.mcName)) {
                    postopt::collectFunctionMentions(fn.content, rawNames, rawReachable);
                }
            }
        }

        // 写盘：仅保留可达 stdlib；不可达者被剪枝。
        for (const auto &fn : stdlibFns) {
            if ((!usage.scheduler && fn.mcName.starts_with("std:sched/"))
                || (!usage.clock && fn.mcName.starts_with("std:time/")) || !reachable.contains(fn.mcName)) {
                continue;  // 剪掉本程序用不到的手写库函数
            }
            ensureParentDir(fn.target);
            writeFileIfNotExist(fn.target, fn.content);
        }
    } else {
        // -O0（或无候选）：全量链接基础 stdlib；依赖 `/stopwatch` 的 std:sched/* 与 std:time/*
        // 仅在目标版本 >= 1.21.11 且用户代码实际引用时打包与挂载。
        for (const auto &fn : stdlibFns) {
            if (!usage.scheduler && fn.mcName.starts_with("std:sched/")) {
                continue;
            }
            if (!usage.clock && fn.mcName.starts_with("std:time/")) {
                continue;
            }
            ensureParentDir(fn.target);
            writeFileIfNotExist(fn.target, fn.content);
        }
    }

    for (const auto &[rel, content] : stdlibRaw) {
        if (wholeProgramDce && !stdlibFns.empty()) {
            const auto id = resourceIdFromRawPath(rel);
            if (!id.empty() && !rawReachable.contains(id)) {
                continue;
            }
        }
        const auto target = config.getBuildDir() / rel;
        ensureParentDir(target);
        writeFileIfNotExist(target, content);
    }

    // 写入 dataDir 文件（根，恒保留）。
    for (const auto &file : dataDirFiles) {
        ensureParentDir(file.first);
        writeFile(file.first, file.second);
    }

    // 仅当目标版本支持 `/stopwatch` 且程序使用了 <time.h> 时，在 onLoad 中排程 std:time/init。
    if (usage.clock && !onLoadFuncPath.empty() && exists(onLoadFuncPath)) {
        auto onLoadBody = readFile(onLoadFuncPath);
        if (onLoadBody.find("std:time/init") == std::string::npos) {
            const std::string anchor = "schedule function std:init_vm 1t";
            const auto pos = onLoadBody.find(anchor);
            if (pos != std::string::npos) {
                onLoadBody.insert(pos + anchor.size(), "\nschedule function std:time/init 1t");
            } else {
                if (!onLoadBody.empty() && onLoadBody.back() != '\n') {
                    onLoadBody.push_back('\n');
                }
                onLoadBody += "schedule function std:time/init 1t";
            }
            writeFile(onLoadFuncPath, onLoadBody);
        }
    }

    // 仅当目标版本支持 `/stopwatch` 且程序引用了 std:sched/* 时自动写入/合并 #minecraft:tick 多槽标签。
    if (usage.tick) {
        auto tickJsonPath = config.getBuildDir() / "data" / "minecraft" / "tags" / "function" / "tick.json";
        ensureParentDir(tickJsonPath);
        const auto existing = exists(tickJsonPath) ? readFile(tickJsonPath) : R"({"values":[]})";
        writeFile(tickJsonPath, mergeTickJsonWithSched(existing));
    }

    auto output = config.getOutput();
    output += ".zip";
    compressFolder(config.getBuildDir(), output);
}
