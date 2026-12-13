//
// Created by Claude on 2026/7/5.
//

#include "Pipeline.h"
#include "ir/IR.h"
#include "ir/opt/passes/ValuePropagationPass.h"
#include "ir/opt/passes/ControlFlowPass.h"
#include "ir/opt/passes/DevirtualizePass.h"
#include "ir/opt/passes/InlinePass.h"
#include "ir/opt/passes/DeadCodePass.h"

namespace opt {

void runOptimization(IR &ir) {
    // Every pass is a monotonic simplification, so iterate to the actual fixed
    // point rather than relying on an arbitrary pass-count limit.
    while (true) {
        bool changed = false;
        changed |= propagateValues(ir);
        changed |= simplifyControlFlow(ir);
        changed |= devirtualizeCalls(ir);
        changed |= inlineCalls(ir);
        changed |= eliminateDeadCode(ir);
        if (!changed) break;
    }
}

}  // namespace opt
