//
// Created by xia__mc on 2025/2/13.
//

#ifndef CLANG_MC_CONFIG_H
#define CLANG_MC_CONFIG_H

#include <compare>
#include <optional>
#include <string>
#include <string_view>
#include <vector>
#include <utils/Common.h>

struct McVersion {
    int major = 1;
    int minor = 21;
    int patch = 4;

    constexpr bool operator==(const McVersion &) const = default;
    constexpr auto operator<=>(const McVersion &) const = default;
};

inline std::optional<McVersion> parseMcVersion(std::string_view text) {
    if (text.empty()) {
        return std::nullopt;
    }
    int parts[3] = {0, 0, 0};
    size_t partIdx = 0;
    size_t pos = 0;
    while (pos < text.size()) {
        if (partIdx >= 3) {
            return std::nullopt;
        }
        const size_t dot = text.find('.', pos);
        const std::string_view seg = dot == std::string_view::npos
                                         ? text.substr(pos)
                                         : text.substr(pos, dot - pos);
        if (seg.empty() || seg.size() > 6) {
            return std::nullopt;
        }
        int val = 0;
        for (char ch : seg) {
            if (ch < '0' || ch > '9') {
                return std::nullopt;
            }
            val = val * 10 + (ch - '0');
        }
        parts[partIdx++] = val;
        if (dot == std::string_view::npos) {
            break;
        }
        pos = dot + 1;
        if (pos == text.size()) {
            return std::nullopt;
        }
    }
    if (partIdx < 2) {
        return std::nullopt;
    }
    const McVersion ver{parts[0], parts[1], parts[2]};
    if (ver < McVersion{1, 21, 0}) {
        return std::nullopt;
    }
    return ver;
}

class Config {
private:
    std::vector<Path> input = std::vector<Path>();
    std::vector<Path> includes = std::vector<Path>();
    Path output = Path("a");
    Path buildDir = Path("build");
    Path dataDir = Path("");
    std::string nameSpace;
    bool compileOnly = false;
    bool preprocessOnly = false;
    bool logFile = false;
    bool debugInfo = false;
    bool werror = false;
    bool noWarn = false;
    bool enableObf = false;
    bool enableFastSf = false;
    u8 optLevel = 0;
    std::optional<McVersion> mcVersion;  // No explicit target: link a compatible pack.
public:
    explicit Config() = default;

    DATA(Input, input);

    DATA(Includes, includes);

    DATA(Output, output);

    DATA(BuildDir, buildDir);

    DATA(DataDir, dataDir);

    DATA(NameSpace, nameSpace);

    DATA_POD(CompileOnly, compileOnly);

    DATA_POD(PreprocessOnly, preprocessOnly);

    DATA_POD(LogFile, logFile);

    DATA_POD(DebugInfo, debugInfo);

    DATA_POD(Werror, werror);

    DATA_POD(NoWarn, noWarn);

    DATA_POD(EnableObf, enableObf);

    DATA_POD(EnableFastSf, enableFastSf);

    DATA_POD(OptLevel, optLevel);

    DATA(McVersion, mcVersion);
};


#endif //CLANG_MC_CONFIG_H
