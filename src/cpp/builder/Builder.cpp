//
// Created by xia__mc on 2025/3/12.
//

#include "Builder.h"
#include "FloatCodec.h"
#include "RuntimePack.h"
#include "extern/ResourceManager.h"
#include "PostOptimizer.h"
#include "builder/postopt/parser/ResourceReferences.h"
#include "builder/postopt/passes/generated/DeadFunctionEliminationPass.h"
#include "ir/IR.h"
#include "i18n/I18n.h"
#include "builder/postopt/parser/ExecuteParser.h"

#include <algorithm>
#include <map>
#include <stdexcept>
#include <string_view>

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
struct RuntimeUsage {
    McVersion minimum = runtimepack::RELEASES.front().version;
    bool scheduler = false;
    bool tick = false;
    bool clock = false;
    bool compute = false;
};

static bool isComputeRuntimeAsset(const Path &path, std::string_view id) {
    if (id.starts_with("std:fpu_fn/")) return true;
    const auto generic = path.generic_string();
    return generic.starts_with("data/std/context_float_provider/")
        || generic.starts_with("data/std/context_int_provider/");
}

static RuntimeUsage scanRuntimeUsage(const Config &config, const runtimepack::Files &roots) {
    RuntimeUsage usage;
    const auto scan = [&](const Path &path, const std::string &body) {
        const auto requireVersion = [&](McVersion version, std::string_view what) {
            if (config.getMcVersion() && *config.getMcVersion() < version) {
                throw ParseException(fmt::format("{}: {} requires --mc-version {}.{}.{} or newer",
                                                 path.generic_string(), what, version.major, version.minor, version.patch));
            }
            usage.minimum = std::max(usage.minimum, version);
        };
        const auto call = [&](std::string_view id, bool required = true) {
            const bool dialog = id.starts_with("std:input/dialog_") || id == "std:_internal/input_dialog_commit";
            const bool fpu = id.starts_with("std:fpu_fn/");
            if (!dialog && !fpu && !id.starts_with("std:time/") && !id.starts_with("std:sched/")) return;
            if (id.find("..") != std::string_view::npos) return;
            const auto rel = Path("data/std/function") / (std::string(id.substr(4)) + ".mcfunction");
            const auto layer = dialog ? "mc_1_21_6" : (fpu ? "mc_26_3" : "mc_1_21_11");
            if (roots.contains(rel) || !is_regular_file(ASSETS_PATH / "stdlib_overlays" / layer / rel)) return;
            // Optional tag entries do not constrain the pack's minimum, but
            // still need the function and its hooks on supported releases.
            if (required) {
                const McVersion minVer = dialog ? McVersion{1, 21, 6}
                                                : (fpu ? McVersion{26, 3, 0} : McVersion{1, 21, 11});
                requireVersion(minVer, id);
            }
            if (dialog) return;
            if (fpu) {
                usage.compute = true;
                return;
            }
            usage.scheduler |= id.starts_with("std:sched/");
            usage.tick |= id == "std:sched/start" || id == "std:sched/init";
            usage.clock |= id == "std:time/init";
        };
        if (path.extension() == ".json") {
            const auto rel = path.generic_string();
            if (rel.find("/context_float_provider/") != std::string::npos
                || rel.find("/context_int_provider/") != std::string::npos) {
                requireVersion({26, 3, 0}, rel);
                usage.compute = true;
                return;
            }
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
                && line.find("std:sched/") == std::string_view::npos && line.find("dialog") == std::string_view::npos
                && line.find("compute") == std::string_view::npos && line.find("std:fpu_fn/") == std::string_view::npos) {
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
                    } else if (cmd == "compute") {
                        requireVersion({26, 3, 0}, line);
                        usage.compute = true;
                    } else if (cmd == "data" && i + 6 < words.size() && words[i + 1].text == "modify") {
                        // The target takes one token for storage/entity and three for a block.
                        const auto op = i + (words[i + 2].text == "block" ? 7 : 5);
                        if (op < words.size()) {
                            const auto source = op + (words[op].text == "insert" ? 2 : 1);
                            if (source < words.size() && words[source].text == "compute") {
                                requireVersion({26, 3, 0}, line);
                                usage.compute = true;
                            }
                        }
                    } else if (cmd == "dialog") {
                        requireVersion({1, 21, 6}, line);
                    } else if (cmd == "stopwatch") {
                        requireVersion({1, 21, 11}, line);
                        usage.clock |= i + 2 < words.size() && words[i + 2].text == "std:mono";
                    }
                    break;
                }
            }
        }
    };
    for (const auto &[path, body] : roots) scan(path, body);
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

void Builder::buildDotTables() {
    const auto &tables = context.getDotTables();
    if (tables.empty()) return;
    HashSet<std::string> names, live;
    for (size_t i = 0; i < tables.size(); ++i) names.emplace(tables[i].reference(i));
    for (const auto &unit : mcFunctions) {
        for (const auto &[path, body] : unit) {
            if (body.find("std:vdot/") != std::string::npos)
                postopt::collectFunctionMentions(body, names, live);
        }
    }
    auto put = [&](const Path &path, const std::string &body) {
        if (path.extension() == ".mcfunction") {
            for (const auto &unit : mcFunctions)
                if (unit.contains(path.generic_string()))
                    throw ParseException("reserved dot function: " + path.generic_string());
        }
        const auto full = config.getBuildDir() / path;
        ensureParentDir(full);
        writeFile(full, body);
        computePaths.insert(path);
    };
    const Path dir("data/std/context_int_provider/vdot");
    std::set<size_t> slots;
    for (size_t i = 0; i < tables.size(); ++i) {
        const auto &table = tables[i];
        if (!live.contains(table.reference(i))) continue;
        const size_t width = table.width;
        if (!table.singleRow()) {
            const auto helper = fmt::format("data/std/function/vdot/{}.mcfunction", i);
            put(helper, fmt::format("$execute store success score #vdok vm_regs store result score {} vm_regs "
                                    "run compute default integer std:vdot/{}/$(row)\n"
                                    "$execute unless score #vdok vm_regs matches 1 run function std:vdot/wrap/{}/$(row)\n",
                                    table.dest, i, i));
        }
        // Providers reject overflowing products and sums. A vector reduction
        // in LLVM wraps modulo 2^32, even for partial sums of a signed dot.
        // Share one cold macro per table. Its row arguments are constants,
        // so neither a failed compute nor dst == row can lose the inputs.
        std::string wrap = fmt::format("scoreboard players set {} vm_regs 0\n", table.dest);
        for (size_t j = 0; j < width; ++j) {
            wrap += fmt::format("$scoreboard players set #vdtmp vm_regs $(w{})\n"
                                "scoreboard players operation #vdtmp vm_regs *= #vd{} vm_regs\n"
                                "scoreboard players operation {} vm_regs += #vdtmp vm_regs\n",
                                j, table.first + j, table.dest);
        }
        put(fmt::format("data/std/function/vdot/wrap/{}.mcfunction", i), wrap);
        for (size_t row = 0; row < table.weights.size() / width; ++row) {
            auto terms = Json::array();
            std::string args = fmt::format("function std:vdot/wrap/{} {{", i);
            for (size_t j = 0; j < width; ++j) {
                const i32 w = table.weights[row * width + j];
                args += fmt::format("{}w{}:{}", j ? "," : "", j, w);
                if (!w) continue;
                const size_t slot = table.first + j;
                slots.emplace(slot);
                const auto x = fmt::format("std:vdot/x/{}", slot);
                if (w == 1) terms.push_back(x);
                else terms.push_back(Json{{"type", "minecraft:mul"}, {"inputs", {w, x}}});
            }
            put(fmt::format("data/std/function/vdot/wrap/{}/{}.mcfunction", i, row), args + "}\n");
            // Even a sparse or all-zero row must define the result.
            if (terms.empty()) terms.push_back(0);
            if (terms.size() == 1) terms.push_back(0);
            const Json sum = {{"type", "minecraft:add"}, {"inputs", std::move(terms)}};
            put(dir / fmt::format("{}/{}.json", i, row), sum.dump());
        }
    }
    for (const size_t slot : slots) {
        const Json score = {{"type", "minecraft:score"}, {"score", "vm_regs"}, {"fallback", 0},
                            {"target", {{"type", "minecraft:fixed"}, {"name", fmt::format("#vd{}", slot)}}}};
        put(dir / fmt::format("x/{}.json", slot), score.dump());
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

    buildDotTables();
    const auto floats = FloatCodec::resources(context, mcFunctions);
    for (const auto &[relative, body] : floats.providers) {
        const auto path = config.getBuildDir() / relative;
        ensureParentDir(path);
        writeFile(path, body);
        computePaths.insert(relative);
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
            for (const auto value : context.getScoreConstants()) {
                dataBuilder.appendLine(fmt::format("scoreboard players set #mc_i{} vm_regs {}", value, value));
            }
            for (const auto &reg : context.getHeapRegisters()) {
                dataBuilder.appendLine(fmt::format(
                        "data modify storage std:vm mc_mem_{0} set value {{ptr:0,result:\"{0}\",value:\"{0}\"}}", reg));
            }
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
    // Storage survives reloads. Only programs using native float registers
    // need to discard stale values. The first write creates the path lazily.
    if (floats.usesRegisters) {
        onLoadFuncContent.append("\ndata remove storage std:fp regs");
    }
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

// Read the program once. Runtime dependencies are evaluated separately
// for each layer because a replacement can both add and remove references.
static runtimepack::Files readPackFiles(const Path &root, bool generated,
                                        std::vector<Path> *verbatim = nullptr) {
    runtimepack::Files files;
    if (root.empty()) return files;
    for (const auto &entry : std::filesystem::recursive_directory_iterator(root)) {
        if (!entry.is_regular_file()) continue;
        const auto &path = entry.path();
        if (generated && path.extension() != ".mcfunction") continue;
        auto rel = path.lexically_relative(root);
        if (!rel.has_parent_path() && string::equalsIgnoreCase(rel.string(), "pack.mcmeta")) {
            // A differently cased alias would overwrite the generated metadata on Windows.
            rel = "pack.mcmeta";
            if (files.contains(rel)) throw ParseException("duplicate pack.mcmeta");
        }
        if (verbatim && rel != "pack.mcmeta" && rel.extension() != ".mcfunction" && rel.extension() != ".json") {
            // Do not pass pack.png or compressed structures through text streams.
            verbatim->push_back(std::move(rel));
            continue;
        }
        auto content = readFile(path);
        if (!generated && path.extension() == ".mcfunction") PostOptimizer::doSingleOptimize(content);
        files.emplace(std::move(rel), std::move(content));
    }
    return files;
}

static void applyLayer(runtimepack::Files &runtime, const runtimepack::Files &roots, const Path &dir) {
    for (auto &[path, body] : readPackFiles(dir, false)) {
        if (path.extension() == ".mcmeta" || roots.contains(path)) continue;
        runtime.insert_or_assign(path, std::move(body));
    }
}

static std::string runtimeId(const Path &path) {
    return path.extension() == ".mcfunction" ? postopt::refFromMcPath(path) : resourceIdFromRawPath(path);
}

static runtimepack::Files linkRuntime(const runtimepack::Files &runtime, const RuntimeUsage &usage,
                                      const HashSet<std::string> &rootRefs, bool prune) {
    auto reachable = rootRefs;
    if (prune) {
        auto names = HashSet<std::string>();
        auto functions = HashMap<std::string, const std::string *>();
        for (const auto &[path, body] : runtime) {
            const auto id = runtimeId(path);
            if (id.empty()) continue;
            names.emplace(id);
            if (path.extension() == ".mcfunction") functions.emplace(id, &body);
        }
        if (usage.clock) reachable.emplace("std:time/init");
        if (usage.tick) {
            for (const char *fn : SCHED_TICK_FUNCTIONS) reachable.emplace(fn);
        }
        std::vector<std::string> worklist(reachable.begin(), reachable.end());
        while (!worklist.empty()) {
            const auto it = functions.find(worklist.back());
            worklist.pop_back();
            if (it == functions.end()) continue;
            auto refs = HashSet<std::string>();
            postopt::collectFunctionMentions(*it->second, names, refs);
            for (const auto &id : refs) {
                if (reachable.emplace(id).second) worklist.push_back(id);
            }
        }
    }

    runtimepack::Files linked;
    for (const auto &[path, body] : runtime) {
        const auto id = runtimeId(path);
        if (!usage.scheduler && id.starts_with("std:sched/")) continue;
        if (!usage.clock && id.starts_with("std:time/")) continue;
        if (!usage.compute && isComputeRuntimeAsset(path, id)) continue;
        if (prune && !id.empty() && !reachable.contains(id)) continue;
        linked.emplace(path, body);
    }
    return linked;
}

void Builder::link() const {
    std::vector<Path> verbatim;
    auto extra = readPackFiles(config.getDataDir(), false, &verbatim);
    auto roots = readPackFiles(config.getBuildDir(), true);
    const auto active = runtimepack::activeResources(extra, config.getMcVersion());
    for (const auto &[path, source] : active) {
        if (computePaths.contains(path))
            throw ParseException(fmt::format("reserved compute resource: {}", path.generic_string()));
        roots.insert_or_assign(path, extra.at(source));
    }
    const auto usage = scanRuntimeUsage(config, roots);
    const auto &target = config.getMcVersion();
    const auto first = target.value_or(usage.minimum);
    const auto prune = config.getOptLevel() >= 1;

    // A single compilation feeds all profiles. Read and optimize each input
    // resource once and collect program references against the union of IDs.
    runtimepack::Files runtime;
    applyLayer(runtime, roots, STDLIB_PATH);
    std::vector<runtimepack::Profile> layers;
    for (const auto &release : runtimepack::RELEASES) {
        if (!release.layer || (target && release.version > *target)) continue;
        const auto dir = ASSETS_PATH / "stdlib_overlays" / release.layer;
        if (release.version <= first) {
            applyLayer(runtime, roots, dir);
        } else {
            layers.push_back({release.format, {}});
            applyLayer(layers.back().files, roots, dir);
        }
    }
    auto rootRefs = HashSet<std::string>();
    if (prune) {
        auto names = HashSet<std::string>();
        const auto addNames = [&](const runtimepack::Files &files) {
            for (const auto &entry : files) {
                auto id = runtimeId(entry.first);
                if (!id.empty()) names.emplace(std::move(id));
            }
        };
        addNames(runtime);
        for (const auto &layer : layers) addNames(layer.files);
        for (const auto &[path, body] : roots) {
            if (path.extension() == ".mcfunction") {
                postopt::collectFunctionMentions(body, names, rootRefs);
            } else if (path.extension() == ".json") {
                postopt::collectFunctionMentions(postopt::resourceReferenceText(path, body), names, rootRefs);
            }
        }
    }

    std::vector<runtimepack::Profile> profiles;
    profiles.push_back({runtimepack::formatFor(first), linkRuntime(runtime, usage, rootRefs, prune)});
    for (auto &layer : layers) {
        for (auto &[path, body] : layer.files) runtime.insert_or_assign(path, std::move(body));
        profiles.push_back({layer.firstFormat, linkRuntime(runtime, usage, rootRefs, prune)});
    }
    // Only profiles that can run the stopwatch commands may register their
    // hooks. With an optional tag the original load/tick stays valid below 94.
    const int stopwatchFormat = runtimepack::formatFor({1, 21, 11});
    const auto registerHook = [&](const Path &path, const std::string &body) {
        if (profiles.front().firstFormat >= stopwatchFormat) {
            const auto it = active.find(path);
            extra.insert_or_assign(it == active.end() ? path : it->second, body);
        } else {
            for (auto &profile : profiles) {
                if (profile.firstFormat >= stopwatchFormat) profile.files.insert_or_assign(path, body);
            }
        }
    };
    if (profiles.back().firstFormat >= stopwatchFormat) {
        if (usage.clock && !onLoadFuncPath.empty()) {
            const auto path = onLoadFuncPath.lexically_relative(config.getBuildDir());
            auto body = roots.at(path);
            constexpr std::string_view anchor = "schedule function std:init_vm 1t";
            if (body.starts_with(anchor)) {
                body.insert(anchor.size(), "\nschedule function std:time/init 1t");
                registerHook(path, body);
            }
        }
        if (usage.tick) {
            const Path tick = "data/minecraft/tags/function/tick.json";
            const auto it = roots.find(tick);
            registerHook(tick, mergeTickJsonWithSched(it == roots.end() ? R"({"values":[]})" : it->second));
        }
    }

    runtimepack::write(config, profiles, extra);
    for (const auto &[path, content] : extra) {
        const auto targetPath = config.getBuildDir() / path;
        ensureParentDir(targetPath);
        writeFile(targetPath, content);
    }

    for (const auto &path : verbatim) {
        const auto targetPath = config.getBuildDir() / path;
        ensureParentDir(targetPath);
        std::filesystem::copy_file(config.getDataDir() / path, targetPath, std::filesystem::copy_options::overwrite_existing);
    }

    auto output = config.getOutput();
    output += ".zip";
    compressFolder(config.getBuildDir(), output);
}
