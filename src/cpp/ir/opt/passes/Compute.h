#ifndef CLANG_MC_COMPUTE_H
#define CLANG_MC_COMPUTE_H

#include "ir/OpCommon.h"

namespace opt {

// Return the number of consumed IR instructions, or zero for normal lowering.
size_t emitCompute(std::span<const OpPtr> ops, StringBuilder &output);

}  // namespace opt
#endif
