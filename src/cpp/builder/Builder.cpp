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

void buildStaticData(StringBuilder &builder, const std::vector<i32> &data) {
    for (size_t i = 0; i < data.size(); ++i) {
        builder.appendLine(fmt::format("data modify storage std:vm heap[{}] set value {}", i, data[i]));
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
    if (!data.empty()) {
        assert(context.getStaticBaseReg() != nullptr);
        FuncName dataFunc = allocateGeneratedFunc();
        dataFuncName = dataFunc.toString();
        auto path = dataFunc.buildPath(config.getBuildDir());
        ensureParentDir(path);
        StringBuilder dataBuilder = StringBuilder();
        dataBuilder.appendLine(fmt::format("scoreboard players operation {} vm_regs = shp vm_regs",
                                           context.getStaticBaseReg()->getName()));
        buildStaticData(dataBuilder, data);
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

    // 整程序死函数消除（stdlib 剪枝）：仅 optLevel>=1 启用；-O0 保持全量链接（历史行为）。
    // 该 pass 运行在“链接期、全部函数已汇集”的位置：Builder::build() 已把用户产物、
    // 生成的 onLoad/dataFunc 及 load.json 写盘，此处即将并入全部 stdlib，故这里能看到
    // 全程序视图，DCE 得以真正剪掉某具体程序用不到的手写库函数。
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
        while (!worklist.empty()) {
            const auto current = worklist.back();
            worklist.pop_back();
            const auto it = nameToIdx.find(current);
            if (it == nameToIdx.end()) {
                continue;
            }
            seed(stdlibFns[it->second].content);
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
            if (!reachable.contains(fn.mcName)) {
                continue;  // 剪掉本程序用不到的手写库函数
            }
            ensureParentDir(fn.target);
            writeFileIfNotExist(fn.target, fn.content);
        }
    } else {
        // -O0（或无候选）：全量链接 stdlib。
        for (const auto &fn : stdlibFns) {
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

    auto output = config.getOutput();
    output += ".zip";
    compressFolder(config.getBuildDir(), output);
}
