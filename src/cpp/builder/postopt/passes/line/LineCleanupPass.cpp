//
// Created by Codex on 2026/5/1.
//

#include "LineCleanupPass.h"
#include "utils/string/StringUtils.h"

namespace postopt {

std::string cleanupFunctionText(std::string_view code) {
    if (code.empty()) {
        return {};
    }

    const auto lines = string::split(code, '\n');
    auto builder = StringBuilder();
    bool first = true;
    const auto trim = [](std::string_view line) {
        constexpr auto whitespace = " \t\r\f\v";
        const auto start = line.find_first_not_of(whitespace);
        if (start == std::string_view::npos) return std::string_view{};
        return line.substr(start, line.find_last_not_of(whitespace) - start + 1);
    };
    std::string joined;
    for (size_t i = 0; i < lines.size(); ++i) {
        auto fixedLine = trim(lines[i]);
        // The game joins trimmed physical lines before recognizing comments
        // or macros. A continuation can split even a command or resource ID.
        if (fixedLine.ends_with('\\')) {
            joined.assign(fixedLine);
            while (joined.ends_with('\\') && i + 1 < lines.size()) {
                joined.pop_back();
                joined.append(trim(lines[++i]));
            }
            fixedLine = joined;
        }
        if (fixedLine.empty() || fixedLine.front() == '#') {
            continue;
        }
        if (fixedLine.front() == '$' && !string::contains(fixedLine, "$(")) {
            fixedLine.remove_prefix(1);
        }

        if (!first) {
            builder.append('\n');
        }
        builder.append(fixedLine);
        first = false;
    }
    return builder.toString();
}

}  // namespace postopt
