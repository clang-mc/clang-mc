#include "RuntimePack.h"
#include "utils/FileUtils.h"

#include <limits>
#include <set>

namespace runtimepack {

static const Release &releaseFor(McVersion version) {
    auto *match = &RELEASES.front();
    for (const auto &release : RELEASES) {
        if (version < release.version) break;
        match = &release;
    }
    return *match;
}

int formatFor(McVersion version) {
    return releaseFor(version).format;
}

using Format = std::pair<int, int>;

// Integer bounds (and one-element arrays) include the entire major version.
// A two-component bound restricts a custom overlay to specific minor versions.
static Format formatBound(const Json &value, int defaultMinor) {
    if (value.is_number_integer()) return {value.get<int>(), defaultMinor};
    if (value.is_array() && !value.empty() && value.front().is_number_integer()) {
        if (value.size() == 1) return {value.front().get<int>(), defaultMinor};
        if (value.size() == 2 && value.back().is_number_integer()) {
            return {value.front().get<int>(), value.back().get<int>()};
        }
    }
    return {-1, -1};
}

static bool includesFormat(const Json &entry, const Release &release) {
    const Format format{release.format, release.minor};
    const auto contains = [&](const Json &lo, const Json &hi) {
        const auto first = formatBound(lo, 0);
        const auto last = formatBound(hi, std::numeric_limits<int>::max());
        return first.first >= 0 && first <= format && format <= last;
    };
    if (release.format >= 82 && entry.contains("min_format") && entry.contains("max_format")) {
        return contains(entry.at("min_format"), entry.at("max_format"));
    }
    if (!entry.contains("formats")) return false;
    const auto &range = entry.at("formats");
    if (range.is_array() && range.size() == 2) return contains(range.front(), range.back());
    if (range.contains("min_inclusive") && range.contains("max_inclusive")) {
        return contains(range.at("min_inclusive"), range.at("max_inclusive"));
    }
    return contains(range, range);
}

std::map<Path, Path> activeResources(const Files &extra, std::optional<McVersion> target) {
    std::map<Path, Path> active;
    const auto select = [&](const Path &dir) {
        const auto data = dir / "data";
        for (auto it = extra.lower_bound(data); it != extra.end(); ++it) {
            const auto &path = it->first;
            const auto rel = path.lexically_relative(dir);
            if (rel.empty() || *rel.begin() != "data") break;
            active.insert_or_assign(rel, path);
        }
    };
    select({});
    const auto meta = extra.find("pack.mcmeta");
    if (!target || meta == extra.end()) return active;
    const auto json = Json::parse(meta->second, nullptr, false);
    if (!json.contains("overlays") || !json.at("overlays").contains("entries")) return active;
    const auto &entries = json.at("overlays").at("entries");
    if (!entries.is_array()) return active;
    for (const auto &entry : entries) {
        if (!entry.contains("directory") || !entry.at("directory").is_string()
            || !includesFormat(entry, releaseFor(*target))) continue;
        const auto &dir = entry.at("directory").get_ref<const std::string &>();
        if (!dir.empty() && dir != "." && dir != ".." && dir.find_first_of("/\\:") == std::string::npos) {
            select(dir);
        }
    }
    return active;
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
            ranges.emplace(lo, hi);
            put(build / dir / path, content);
        }
    }

    auto entries = Json::array();
    // Since 1.21.9, formats is required on ALL entries if any range
    // includes an old data pack format, and forbidden otherwise.
    const int first = profiles.front().firstFormat;
    const bool legacy = first < 82;
    if (legacy && !ranges.empty() && ranges.begin()->first >= 82) {
        // Legacy readers parse every entry and reject a missing formats field.
        // Declare the empty legacy layer explicitly so modern readers also
        // permit formats when all actual replacements target newer versions.
        ranges.emplace(first, 81);
    }
    for (const auto &[lo, hi] : ranges) {
        const auto dir = fmt::format("clang_mc_{}_{}", lo, hi);
        if (!config.getDataDir().empty() && exists(config.getDataDir() / dir)) {
            throw ParseException(fmt::format("reserved runtime overlay directory: {}", dir));
        }
        Json entry = {{"directory", dir},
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
