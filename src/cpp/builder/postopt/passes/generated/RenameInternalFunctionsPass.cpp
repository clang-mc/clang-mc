//
// Created by Claude on 2026/7/5.
// 原 builder/obfuscate/passes/RenameInternalFunctionsPass.cpp，随混淆流水线并入后优化流水线迁移至此。
//

#include "RenameInternalFunctionsPass.h"
#include "DeadFunctionEliminationPass.h"
#include "builder/postopt/parser/CommandTokenizer.h"
#include "objects/NameGenerator.h"
#include "utils/FileUtils.h"
#include "utils/string/StringUtils.h"
#include "i18n/I18n.h"

#include <algorithm>

namespace postopt {

// 复刻 IR.cpp 的 toPath：ns:path -> data/ns/function/path.mcfunction
static Path toPath(const std::string &mcName) {
    const auto result = string::buildPathFromMCFunctionResourceLocation(mcName);
    if (!result) {
        throw ParseException(i18nFormat("ir.invalid_function_location", mcName));
    }
    return *result;
}

static std::string normalizedPathKey(const Path &path) {
    return path.lexically_normal().generic_string();
}

namespace {
struct SpanEdit {
    size_t start;
    size_t end;
    std::string replacement;
};
}  // namespace

static void maybeAddDirectRefEdit(const TokenInfo &tok, const HashMap<std::string, std::string> &renameMap,
                                  std::vector<SpanEdit> &edits) {
    const auto it = renameMap.find(tok.text);
    if (it != renameMap.end()) {
        edits.push_back(SpanEdit{tok.start, tok.end, it->second});
    }
}

static void maybeAddQuotedPoolKeyEdit(const TokenInfo &tok, std::string_view prefix,
                                      const HashMap<std::string, std::string> &renameMap,
                                      std::vector<SpanEdit> &edits) {
    const std::string_view view(tok.text);
    if (!view.starts_with(prefix) || view.size() < prefix.size() + 2) {
        return;
    }
    if (view[prefix.size()] != '"' || view.back() != '"') {
        return;
    }
    const auto inner = std::string(view.substr(prefix.size() + 1, view.size() - prefix.size() - 2));
    const auto it = renameMap.find(inner);
    if (it != renameMap.end()) {
        edits.push_back(SpanEdit{tok.start + prefix.size() + 1, tok.end - 1, it->second});
    }
}

static void maybeAddQuotedStringEdit(const TokenInfo &tok, const HashMap<std::string, std::string> &renameMap,
                                     std::vector<SpanEdit> &edits) {
    const std::string_view view(tok.text);
    if (view.size() < 2 || view.front() != '"' || view.back() != '"') {
        return;
    }
    const auto inner = std::string(view.substr(1, view.size() - 2));
    const auto it = renameMap.find(inner);
    if (it != renameMap.end()) {
        edits.push_back(SpanEdit{tok.start + 1, tok.end - 1, it->second});
    }
}

// 仅在实际的函数引用位置重写函数名，保留 tellraw / say 等普通文本内容：
//   - function <name>（含 execute ... run / return run / execute if|unless function <name>）
//   - schedule function <name> ... / schedule clear <name>
//   - Movd 间接调用池（std:vm str2int_pool."<name>" 与 int2str_pool ... value "<name>"）
static std::string rewriteFunctionRefsInLine(std::string_view line,
                                             const HashMap<std::string, std::string> &renameMap) {
    const auto tokens = tokenizeCommand(line);
    if (tokens.empty()) {
        return std::string(line);
    }
    if (!tokens[0].text.empty() && tokens[0].text[0] == '#') {
        return std::string(line);
    }

    auto edits = std::vector<SpanEdit>();
    size_t head = 0;
    while (head < tokens.size()) {
        std::string_view cmd = tokens[head].text;
        if (head == 0 && !cmd.empty() && cmd.front() == '$') {
            cmd.remove_prefix(1);
        }

        if (cmd == "execute") {
            size_t k = head + 1;
            bool foundRun = false;
            while (k < tokens.size()) {
                const std::string_view t = tokens[k].text;
                if ((t == "if" || t == "unless") && k + 5 < tokens.size()
                    && tokens[k + 1].text == "score") {
                    k += tokens[k + 4].text == "matches" ? 6 : 7;
                    continue;
                }
                if (t == "store" && k + 4 < tokens.size() && tokens[k + 2].text == "score") {
                    k += 5;
                    continue;
                }
                if (t == "run") {
                    head = k + 1;
                    foundRun = true;
                    break;
                }
                if ((t == "if" || t == "unless") && k + 2 < tokens.size() && tokens[k + 1].text == "function") {
                    maybeAddDirectRefEdit(tokens[k + 2], renameMap, edits);
                    k += 3;
                    continue;
                }
                if ((t == "if" || t == "unless") && k + 4 < tokens.size()
                    && tokens[k + 1].text == "data" && tokens[k + 2].text == "storage"
                    && tokens[k + 3].text == "std:vm") {
                    maybeAddQuotedPoolKeyEdit(tokens[k + 4], "str2int_pool.", renameMap, edits);
                    k += 5;
                    continue;
                }
                if (t == "store" && k + 5 < tokens.size()
                    && (tokens[k + 1].text == "result" || tokens[k + 1].text == "success")
                    && tokens[k + 2].text == "storage" && tokens[k + 3].text == "std:vm") {
                    maybeAddQuotedPoolKeyEdit(tokens[k + 4], "str2int_pool.", renameMap, edits);
                    k += 5;
                    continue;
                }
                ++k;
            }
            if (!foundRun) {
                break;
            }
            continue;
        }

        if (cmd == "return" && head + 1 < tokens.size() && tokens[head + 1].text == "run") {
            head += 2;
            continue;
        }

        if (cmd == "function" && head + 1 < tokens.size()) {
            maybeAddDirectRefEdit(tokens[head + 1], renameMap, edits);
        } else if (cmd == "schedule" && head + 2 < tokens.size()
                   && (tokens[head + 1].text == "function" || tokens[head + 1].text == "clear")) {
            maybeAddDirectRefEdit(tokens[head + 2], renameMap, edits);
        } else if (cmd == "data" && head + 4 < tokens.size()
                   && tokens[head + 2].text == "storage" && tokens[head + 3].text == "std:vm") {
            maybeAddQuotedPoolKeyEdit(tokens[head + 4], "str2int_pool.", renameMap, edits);
            if (tokens[head + 1].text == "modify" && tokens[head + 4].text == "int2str_pool") {
                for (size_t k = head + 5; k + 1 < tokens.size(); ++k) {
                    if (tokens[k].text == "value") {
                        maybeAddQuotedStringEdit(tokens[k + 1], renameMap, edits);
                        break;
                    }
                }
            }
        }
        break;
    }

    if (edits.empty()) {
        return std::string(line);
    }
    std::sort(edits.begin(), edits.end(), [](const SpanEdit &a, const SpanEdit &b) {
        return a.start < b.start;
    });
    std::string out;
    out.reserve(line.size());
    size_t lastCopy = 0;
    for (const auto &edit : edits) {
        if (edit.start < lastCopy || edit.end > line.size()) {
            continue;
        }
        out.append(line.data() + lastCopy, edit.start - lastCopy);
        out.append(edit.replacement);
        lastCopy = edit.end;
    }
    out.append(line.data() + lastCopy, line.size() - lastCopy);
    return out;
}

static void rewriteFunctionRefs(std::string &text, const HashMap<std::string, std::string> &renameMap) {
    std::string out;
    bool changed = false;
    const size_t n = text.size();
    size_t pos = 0;
    while (pos < n) {
        const size_t nl = text.find('\n', pos);
        const size_t lineEnd = (nl == std::string::npos) ? n : nl;
        const auto line = std::string_view(text).substr(pos, lineEnd - pos);
        auto rewritten = rewriteFunctionRefsInLine(line, renameMap);
        if (rewritten != line) {
            if (!changed) {
                changed = true;
                out.reserve(n);
                out.append(text, 0, pos);
            }
            out.append(rewritten);
        } else if (changed) {
            out.append(line);
        }
        if (nl != std::string::npos) {
            if (changed) {
                out.push_back('\n');
            }
            pos = nl + 1;
        } else {
            break;
        }
    }
    if (changed) {
        text = std::move(out);
    }
}

void renameInternalFunctions(std::vector<McFunctions> &mcFunctions, BuildContext &buildContext, const Config &config) {
    const auto &internal = buildContext.getInternalFunctions();
    if (internal.empty()) {
        return;
    }

    // 扫描 -D 覆盖层：
    // 1) 直接以相对路径收集占用（避免把 extra:foo. 这类覆盖文件经由 toPath 触发生成路径校验）。
    // 2) 收集被 -D 引用的内部函数名，保留其原名以免破坏覆盖层中的调用。
    auto dataDirOccupied = HashSet<std::string>();
    auto externallyReferenced = HashSet<std::string>();
    const auto &dataDir = config.getDataDir();
    if (!dataDir.empty() && std::filesystem::is_directory(dataDir)) {
        for (const auto &entry : std::filesystem::recursive_directory_iterator(dataDir)) {
            const Path &path = entry.path();
            if (!std::filesystem::is_regular_file(path)) {
                continue;
            }
            const auto rel = std::filesystem::relative(path, dataDir);
            const auto ext = rel.extension();
            if (ext == ".mcfunction") {
                dataDirOccupied.emplace(normalizedPathKey(rel));
                const auto name = refFromMcPath(rel);
                if (internal.contains(name)) {
                    externallyReferenced.emplace(name);
                }
            }
            if (ext == ".mcfunction" || ext == ".json") {
                collectFunctionMentions(readFile(path), internal, externallyReferenced);
            }
        }
    }

    // 收集所有“已占用”的函数路径，用于避免生成的不透明名与现有（导出等）函数冲突。
    // 将要被改名的内部函数当前占用的 key 会被本 pass 释放，故先从占用集中排除；
    // 被 -D 引用或存在于 -D 覆盖层的路径保持占用。
    auto occupied = HashSet<std::string>();
    for (const auto &map : mcFunctions) {
        for (const auto &entry : map) {
            occupied.emplace(normalizedPathKey(entry.first));
        }
    }
    for (const auto &name : internal) {
        if (!externallyReferenced.contains(name)) {
            occupied.erase(normalizedPathKey(toPath(name)));
        }
    }
    for (const auto &relKey : dataDirOccupied) {
        occupied.emplace(relKey);
    }

    // 为每个可改名的内部函数生成不冲突的不透明短名，构建全局 old -> new 映射。
    // 必须复用全局单例 NameGenerator：编译期、PostOptimizer 的 _postopt 辅助函数、
    // 以及 Builder 的 onLoad/data 函数都从这一个单例取名。若此处另起炉灶从 'a' 计数，
    // 会与 Builder 随后生成的 a:a/a:b 撞名并在写盘时互相覆盖，导致内部函数静默丢失、
    // 引用指向错误目标。
    auto renameMap = HashMap<std::string, std::string>();
    renameMap.reserve(internal.size());
    for (const auto &oldName : internal) {
        if (externallyReferenced.contains(oldName)) {
            continue;
        }
        std::string newName;
        std::string newKey;
        do {
            newName = config.getNameSpace() + NameGenerator::getInstance().generate();
            newKey = normalizedPathKey(toPath(newName));
        } while (occupied.contains(newKey));
        occupied.emplace(std::move(newKey));
        renameMap.emplace(oldName, newName);
    }
    if (renameMap.empty()) {
        return;
    }

    // 跨全部编译单元重写函数体中的实际函数引用并迁移 key：跨文件内联可能将 B 单元内部函数调用
    // 搬入 A 单元，故所有 map 都需参与单遍引用重写。
    for (auto &map : mcFunctions) {
        // 1) 仅重写本 map 函数体中的实际函数引用位置
        for (auto &entry : map) {
            rewriteFunctionRefs(entry.second, renameMap);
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
