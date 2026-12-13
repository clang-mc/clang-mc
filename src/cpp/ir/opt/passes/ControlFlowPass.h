#ifndef CLANG_MC_OPT_CONTROLFLOWPASS_H
#define CLANG_MC_OPT_CONTROLFLOWPASS_H

class IR;

namespace opt {

// Folds branches proved by RegisterFacts and removes unreachable IR blocks.
bool simplifyControlFlow(IR &ir);

}  // namespace opt

#endif //CLANG_MC_OPT_CONTROLFLOWPASS_H
