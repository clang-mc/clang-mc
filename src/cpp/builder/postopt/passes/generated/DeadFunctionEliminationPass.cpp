//
// Created by Claude on 2026/7/5.
//

#include "DeadFunctionEliminationPass.h"
#include "utils/FileUtils.h"
#include "builder/postopt/parser/ResourceReferences.h"

namespace postopt {

// data/<ns>/function/<path>.mcfunction -> "<ns>:<path>"；非函数路径返回空串。
std::string refFromMcPath(const Path &path) {
    auto rel = path.generic_string();
    static const std::string prefix = "data/";
    static const std::string mid = "/function/";
    static const std::string suffix = ".mcfunction";
    if (!rel.starts_with(prefix) || !rel.ends_with(suffix)) {
        return {};
    }
    const auto midPos = rel.find(mid);
    if (midPos == std::string::npos) {
        return {};
    }
    auto ns = rel.substr(prefix.size(), midPos - prefix.size());
    auto tail = rel.substr(midPos + mid.size(), rel.size() - (midPos + mid.size()) - suffix.size());
    if (ns.empty() || tail.empty() || ns.find('/') != std::string::npos) {
        return {};
    }
    return ns + ":" + tail;
}

static bool hasDefaultNamespaceCandidate(const HashSet<std::string> &names) {
    for (const auto &name : names) {
        if (name.starts_with("minecraft:")) {
            return true;
        }
    }
    return false;
}

template <typename Callback>
static void scanFunctionMentions(const std::string &body, const HashSet<std::string> &names, Callback &&onMatch) {
    const bool checkDefaultNs = hasDefaultNamespaceCandidate(names);
    const size_t n = body.size();
    size_t i = 0;
    while (i < n) {
        if (!isMcFunctionNameChar(body[i])) {
            ++i;
            continue;
        }
        size_t j = i;
        bool hasColon = false;
        while (j < n && isMcFunctionNameChar(body[j])) {
            if (body[j] == ':') {
                hasColon = true;
            }
            ++j;
        }
        if (hasColon && body[i] != ':') {
            auto token = body.substr(i, j - i);
            if (names.contains(token)) {
                onMatch(std::move(token));
            }
        } else if (checkDefaultNs) {
            std::string qualified = "minecraft:";
            const auto pathStart = i + (body[i] == ':' ? 1 : 0);
            qualified.append(body, pathStart, j - pathStart);
            if (names.contains(qualified)) {
                onMatch(std::move(qualified));
            }
        }
        i = j;
    }
}

// 把 body 中出现的、且属于 names 的函数名 token 收集到 out（去重；含省略默认 minecraft: 命名空间）。
void collectFunctionMentions(const std::string &body, const HashSet<std::string> &names, HashSet<std::string> &out) {
    scanFunctionMentions(body, names, [&](std::string &&matched) {
        out.emplace(std::move(matched));
    });
}

// 统计 body 中出现的、且属于 names 的函数名 token 次数（含省略默认 minecraft: 命名空间）。
void countFunctionMentions(const std::string &body, const HashSet<std::string> &names,
                           HashMap<std::string, int> &counts) {
    scanFunctionMentions(body, names, [&](std::string &&matched) {
        ++counts[std::move(matched)];
    });
}

void eliminateDeadFunctions(std::vector<McFunctions> &mcFunctions, BuildContext &buildContext,
                            const Path &dataDir) {
    auto &internal = buildContext.getInternalFunctions();
    auto &exported = buildContext.getExportedFunctions();
    // 可裁剪函数 = 内部函数 ∪ export 函数（export 保留原名但按内部函数处理，允许被裁剪）。
    const auto prunable = [&](const std::string &name) {
        return internal.contains(name) || exported.contains(name);
    };
    if (internal.empty() && exported.empty()) {
        return;  // 没有可删除的函数
    }
    const auto &startFunc = buildContext.getStartFunc();

    struct FuncLoc {
        size_t mapIdx;
        Path path;
    };

    // 跨全部编译单元构建全局索引（export 函数可跨文件调用，不能按单个 map 孤立裁剪）。
    auto names = HashSet<std::string>();
    auto nameToLocs = HashMap<std::string, std::vector<FuncLoc>>();
    for (size_t mapIdx = 0; mapIdx < mcFunctions.size(); ++mapIdx) {
        for (const auto &entry : mcFunctions[mapIdx]) {
            auto name = refFromMcPath(entry.first);
            if (name.empty()) {
                continue;
            }
            names.emplace(name);
            nameToLocs[std::move(name)].push_back(FuncLoc{mapIdx, entry.first});
        }
    }
    if (names.empty()) {
        return;
    }

    // 根集合：startFunc + 所有不可裁剪函数（api/extern：非内部且非 export）+ dataDir 外部引用。
    auto reachable = HashSet<std::string>();
    auto worklist = std::vector<std::string>();
    const auto addRoot = [&](const std::string &name) {
        if (names.contains(name) && reachable.emplace(name).second) {
            worklist.push_back(name);
        }
    };
    if (!startFunc.empty()) {
        addRoot(startFunc);
    }
    for (const auto &name : names) {
        if (!prunable(name)) {
            addRoot(name);
        }
    }
    if (!dataDir.empty() && std::filesystem::exists(dataDir)) {
        for (const auto &entry : std::filesystem::recursive_directory_iterator(dataDir)) {
            const Path &path = entry.path();
            if (!std::filesystem::is_regular_file(path)) {
                continue;
            }
            const auto ext = path.extension();
            if (ext != ".mcfunction" && ext != ".json") {
                continue;
            }
            auto mentions = HashSet<std::string>();
            collectFunctionMentions(postopt::resourceReferenceText(path, readFile(path)), names, mentions);
            for (const auto &m : mentions) {
                addRoot(m);
            }
        }
    }

    // 可达性传播：沿函数体中提及的已存在函数名跨文件扩散。
    while (!worklist.empty()) {
        const auto current = worklist.back();
        worklist.pop_back();
        const auto locIt = nameToLocs.find(current);
        if (locIt == nameToLocs.end()) {
            continue;
        }
        for (const auto &loc : locIt->second) {
            const auto found = mcFunctions[loc.mapIdx].find(loc.path);
            if (found == mcFunctions[loc.mapIdx].end()) {
                continue;
            }
            auto mentions = HashSet<std::string>();
            collectFunctionMentions(found->second, names, mentions);
            for (const auto &m : mentions) {
                if (reachable.emplace(m).second) {
                    worklist.push_back(m);
                }
            }
        }
    }

    // 删除不可达的可裁剪函数（内部 / export）。
    for (const auto &name : names) {
        if (reachable.contains(name) || !prunable(name)) {
            continue;
        }
        const auto locIt = nameToLocs.find(name);
        if (locIt != nameToLocs.end()) {
            for (const auto &loc : locIt->second) {
                mcFunctions[loc.mapIdx].erase(loc.path);
            }
        }
        // 同步集合，避免后续 rename 为已删函数空耗名字槽（erase 对不存在的键为空操作）。
        internal.erase(name);
        exported.erase(name);
    }
}

}  // namespace postopt
