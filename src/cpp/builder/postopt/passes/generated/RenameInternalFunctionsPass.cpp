//
// Created by Claude on 2026/7/5.
// 原 builder/obfuscate/passes/RenameInternalFunctionsPass.cpp，随混淆流水线并入后优化流水线迁移至此。
//

#include "RenameInternalFunctionsPass.h"
#include "DeadFunctionEliminationPass.h"
#include "objects/NameGenerator.h"
#include "utils/string/StringUtils.h"
#include "i18n/I18n.h"

namespace postopt {

// 复刻 IR.cpp 的 toPath：ns:path -> data/ns/function/path.mcfunction
static Path toPath(const std::string &mcName) {
    const auto result = string::buildPathFromMCFunctionResourceLocation(mcName);
    if (!result) {
        throw ParseException(i18nFormat("ir.invalid_function_location", mcName));
    }
    return *result;
}

// 在 text 中单遍把完整 token oldName 替换为 newName（前后须为非名字字符或文本边界）。
// 同时覆盖 function <name>（Call/JmpTable）与 Movd 写入 NBT 的 "<name>"（间接调用 calld
// 依赖该字符串反查函数路径，必须与函数文件路径一并改名），并避免多轮替换的级联误伤。
static void rewriteTokens(std::string &text, const HashMap<std::string, std::string> &renameMap) {
    std::string out;
    const size_t n = text.size();
    size_t lastCopy = 0;
    size_t i = 0;
    while (i < n) {
        if (!isMcFunctionNameChar(text[i])) {
            ++i;
            continue;
        }
        size_t j = i;
        bool hasColon = false;
        while (j < n && isMcFunctionNameChar(text[j])) {
            if (text[j] == ':') {
                hasColon = true;
            }
            ++j;
        }
        if (hasColon) {
            const auto token = text.substr(i, j - i);
            const auto it = renameMap.find(token);
            if (it != renameMap.end()) {
                if (out.empty()) {
                    out.reserve(n);
                }
                out.append(text, lastCopy, i - lastCopy);
                out.append(it->second);
                lastCopy = j;
            }
        }
        i = j;
    }
    if (lastCopy != 0) {
        out.append(text, lastCopy, n - lastCopy);
        text = std::move(out);
    }
}

void renameInternalFunctions(std::vector<McFunctions> &mcFunctions, BuildContext &buildContext, const Config &config) {
    const auto &internal = buildContext.getInternalFunctions();
    if (internal.empty()) {
        return;
    }

    // 收集所有“已占用”的函数路径，用于避免生成的不透明名与现有（导出等）函数冲突。
    // 内部函数当前占用的 key 会被本 pass 释放，故先从占用集中排除。
    auto occupied = HashSet<Path>();
    for (const auto &map: mcFunctions) {
        for (const auto &entry: map) {
            occupied.emplace(entry.first);
        }
    }
    for (const auto &name: internal) {
        occupied.erase(toPath(name));
    }
    const auto &dataDir = config.getDataDir();
    if (!dataDir.empty() && std::filesystem::is_directory(dataDir)) {
        for (const auto &entry: std::filesystem::recursive_directory_iterator(dataDir)) {
            if (!std::filesystem::is_regular_file(entry.path())) {
                continue;
            }
            const auto mcName = refFromMcPath(std::filesystem::relative(entry.path(), dataDir));
            if (!mcName.empty()) {
                occupied.emplace(toPath(mcName));
            }
        }
    }

    // 为每个内部名生成不冲突的不透明短名，构建全局 old -> new 映射。
    // 必须复用全局单例 NameGenerator：编译期、PostOptimizer 的 _postopt 辅助函数、
    // 以及 Builder 的 onLoad/data 函数都从这一个单例取名。若此处另起炉灶从 'a' 计数，
    // 会与 Builder 随后生成的 a:a/a:b 撞名并在写盘时互相覆盖，导致内部函数静默丢失、
    // 引用指向错误目标。
    auto renameMap = HashMap<std::string, std::string>();
    renameMap.reserve(internal.size());
    for (const auto &oldName: internal) {
        std::string newName;
        Path newPath;
        do {
            newName = config.getNameSpace() + NameGenerator::getInstance().generate();
            newPath = toPath(newName);
        } while (occupied.contains(newPath));
        occupied.emplace(newPath);
        renameMap.emplace(oldName, newName);
    }

    // 跨全部编译单元重写函数体引用并迁移 key：跨文件内联可能将 B 单元内部函数调用
    // 搬入 A 单元，故所有 map 都需参与单遍 token 重写。
    for (auto &map: mcFunctions) {
        // 1) 重写本 map 所有函数体中的引用
        for (auto &entry: map) {
            rewriteTokens(entry.second, renameMap);
        }

        // 2) 迁移 key：把内部函数条目移动到新路径
        auto moves = std::vector<std::pair<Path, Path>>();
        for (const auto &entry: map) {
            const auto oldName = refFromMcPath(entry.first);
            if (oldName.empty()) {
                continue;
            }
            const auto it = renameMap.find(oldName);
            if (it != renameMap.end()) {
                moves.emplace_back(entry.first, toPath(it->second));
            }
        }
        // 先整体取出并从 map 删除所有旧键，再统一插入新键，避免 newPath 恰好等于
        // 另一个尚未迁走函数的 oldPath 时发生插入碰撞丢失。
        auto staged = std::vector<std::pair<Path, std::string>>();
        staged.reserve(moves.size());
        for (const auto &[oldPath, newPath]: moves) {
            const auto found = map.find(oldPath);
            if (found == map.end()) {
                continue;
            }
            staged.emplace_back(newPath, std::move(found->second));
            map.erase(found);
        }
        for (auto &[newPath, code]: staged) {
            map.emplace(std::move(newPath), std::move(code));
        }
    }

    // 修补 _start：Builder 用 startFunc 接线 load/tick 标签
    const auto it = renameMap.find(buildContext.getStartFunc());
    if (it != renameMap.end()) {
        buildContext.setStartFunc(it->second);
    }
}

}  // namespace postopt
