//
// Created by Claude on 2026/7/5.
//

#include "DevirtualizePass.h"

#include "ir/IR.h"
#include "ir/opt/analysis/RegisterFacts.h"

namespace opt {

bool devirtualizeCalls(IR &ir) {
    bool changed = false;
    auto &values = ir.getValues();
    RegisterFacts facts;

    for (size_t index = 0; index < values.size(); ++index) {
        Op *op = values[index].get();
        if (const auto *calld = dynamic_cast<const Calld *>(op)) {
            if (const auto target = facts.directCallTargetOf(calld->getId())) {
                values[index] = std::make_unique<Call>(INT_MIN, std::string(*target));
                changed = true;
            }
            facts.record(values[index].get());
            continue;
        }
        facts.record(op);
    }
    return changed;
}

}  // namespace opt
