#pragma once

#include "config/Config.h"
#include <array>
#include <map>

namespace runtimepack {

// Keep format boundaries and the first release of each resource layer together.
struct Release {
    McVersion version;
    int format;
    const char *layer;
    int minor = 0;
};

inline constexpr auto RELEASES = std::to_array<Release>({
    {{1, 21, 4}, 61, nullptr},
    {{1, 21, 5}, 71, "mc_1_21_5"},
    {{1, 21, 6}, 80, "mc_1_21_6"},
    {{1, 21, 7}, 81, nullptr},
    {{1, 21, 9}, 88, nullptr},
    {{1, 21, 11}, 94, "mc_1_21_11", 1},
    {{26, 1, 0}, 101, nullptr, 1},
    {{26, 2, 0}, 107, "mc_26_2", 1},
    {{26, 3, 0}, 121, "mc_26_3"},
});

using Files = std::map<Path, std::string>;

struct Profile {
    int firstFormat;
    Files files;
};

int formatFor(McVersion version);

// Map each active data/ resource to its source path in the user's pack.
// Inactive custom overlays are packaged but must not affect dependency analysis.
std::map<Path, Path> activeResources(const Files &extra, std::optional<McVersion> target);

// Each profile contains the complete reachable runtime from firstFormat
// through the format preceding the next profile. Paths are pack-relative.
void write(const Config &config, const std::vector<Profile> &profiles, Files &extra);

}  // namespace runtimepack
