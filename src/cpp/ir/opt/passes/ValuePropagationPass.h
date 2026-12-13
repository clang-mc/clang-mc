#ifndef CLANG_MC_OPT_VALUEPROPAGATIONPASS_H
#define CLANG_MC_OPT_VALUEPROPAGATIONPASS_H

class IR;

namespace opt {

// A single forward pass combines constant propagation/folding, copy propagation,
// and local algebraic simplification using the shared RegisterFacts analysis.
bool propagateValues(IR &ir);

}  // namespace opt

#endif //CLANG_MC_OPT_VALUEPROPAGATIONPASS_H
