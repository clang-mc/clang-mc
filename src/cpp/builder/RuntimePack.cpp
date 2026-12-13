#include "RuntimePack.h"
#include "utils/FileUtils.h"

#include <set>

namespace runtimepack {

int formatFor(McVersion version) {
    int format = RELEASES.front().format;
    for (const auto &release : RELEASES) {
        if (version < release.version) break;
        format = release.format;
    }
    return format;
}

static void put(const Path &path, const std::string &content) {
    ensureParentDir(path);
    writeFileIfNotExist(path, content);
}

// Overlay files replace a root file but cannot delete one. A helper pruned
// from any profile (e.g. legacy sign JSON decoding) must therefore be limited
// to the ranges that use it. Coalesce contiguous identical copies per path.
static Json writeLayers(const Config &config, const std::vector<Profile> &profiles, int last) {
    const auto &build = config.getBuildDir();
    std::set<std::pair<int, int>> ranges;
    for (size_t i = 0; i < profiles.size(); ++i) {
        for (const auto &[path, content] : profiles[i].files) {
            const auto same = [&](size_t index) {
                const auto &files = profiles[index].files;
                const auto it = files.find(path);
                return it != files.end() && it->second == content;
            };
            if (i > 0 && same(i - 1)) continue;
            size_t end = i + 1;
            while (end < profiles.size() && same(end)) ++end;
            if (i == 0 && end == profiles.size()) {
                put(build / path, content);
                continue;
            }
            const int lo = profiles[i].firstFormat;
            const int hi = end == profiles.size() ? last : profiles[end].firstFormat - 1;
            const auto dir = fmt::format("clang_mc_{}_{}", lo, hi);
            if (ranges.emplace(lo, hi).second && !config.getDataDir().empty()
                && exists(config.getDataDir() / dir)) {
                throw ParseException(fmt::format("reserved runtime overlay directory: {}", dir));
            }
            put(build / dir / path, content);
        }
    }

    auto entries = Json::array();
    // Since 1.21.9, formats is required on ALL entries if any range
    // includes an old data pack format, and forbidden otherwise.
    const bool legacy = !ranges.empty() && ranges.begin()->first < 82;
    for (const auto &[lo, hi] : ranges) {
        Json entry = {{"directory", fmt::format("clang_mc_{}_{}", lo, hi)},
                      {"min_format", lo}, {"max_format", hi}};
        if (legacy) entry["formats"] = {lo, hi};
        entries.push_back(std::move(entry));
    }
    return entries;
}

void write(const Config &config, const std::vector<Profile> &profiles, Files &extra) {
    const bool exact = config.getMcVersion().has_value();
    const int first = profiles.front().firstFormat;
    const int last = exact ? first : RELEASES.back().format;
    const auto metadata = extra.find("pack.mcmeta");
    Json json = {{"pack", {{"description", ""}}}};
    if (!exact && metadata != extra.end()) {
        // Preserve descriptions and unrelated sections. User overlay ranges
        // have their own version rules, so never silently replace them.
        json = Json::parse(metadata->second, nullptr, false);
        if (!json.is_object() || !json.contains("pack") || !json["pack"].is_object()
            || json.contains("overlays")) {
            throw ParseException("custom pack.mcmeta requires a pack object without overlays "
                                 "or an explicit --mc-version");
        }
        extra.erase(metadata);
    }
    auto &pack = json["pack"];
    if (!pack.contains("description")) pack["description"] = "";
    pack["pack_format"] = first;
    pack.erase("supported_formats");
    if (!exact || first >= 82) {
        pack["min_format"] = first;
        pack["max_format"] = last;
    }
    if (!exact && first < 82) pack["supported_formats"] = {first, last};

    auto entries = writeLayers(config, profiles, last);
    if (!entries.empty()) json["overlays"]["entries"] = std::move(entries);
    put(config.getBuildDir() / "pack.mcmeta", json.dump(4));
}

}  // namespace runtimepack
