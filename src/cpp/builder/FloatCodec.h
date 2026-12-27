#pragma once

#include "RuntimePack.h"
#include "ir/IRCommon.h"

class BuildContext;

namespace FloatCodec {

// Only direct register leaves may be re-evaluated by named providers.
// Immediate binary32 words can be decoded once by the assembler.
[[nodiscard]] Json decode(const Json &bits, BuildContext &context);
[[nodiscard]] Json encode(const Json &value, BuildContext &context);

// Discover both the provider resources and the register reset after DCE.
struct Resources {
    runtimepack::Files providers;
    bool usesRegisters = false;
};
[[nodiscard]] Resources resources(const BuildContext &context, const std::vector<McFunctions> &functions);

} // namespace FloatCodec
