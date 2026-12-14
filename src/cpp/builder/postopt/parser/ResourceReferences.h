#pragma once

#include "utils/Common.h"
#include "builder/postopt/passes/line/LineCleanupPass.h"

namespace postopt {

// Scan the decoded spelling of JSON resource IDs (e.g. "ns:path\/name" or "\u003a").
// Keep the original bytes for packaging and let the resource loader diagnose invalid JSON.
inline std::string resourceReferenceText(const Path &path, std::string text) {
    if (path.extension() == ".mcfunction" && text.find('\\') != std::string::npos) {
        return cleanupFunctionText(text);
    }
    if (path.extension() == ".json" && text.find('\\') != std::string::npos) {
        const auto json = Json::parse(text, nullptr, false);
        if (!json.is_discarded()) {
            return json.dump();
        }
    }
    return text;
}

}  // namespace postopt
