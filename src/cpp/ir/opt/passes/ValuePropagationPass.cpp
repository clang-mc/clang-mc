#include "ValuePropagationPass.h"

#include "ir/IR.h"
#include "ir/opt/analysis/RegisterFacts.h"

namespace opt {

namespace {

bool isArithmetic(const Op *op) {
    return dynamic_cast<const Add *>(op) != nullptr || dynamic_cast<const Sub *>(op) != nullptr
        || dynamic_cast<const Mul *>(op) != nullptr || dynamic_cast<const Div *>(op) != nullptr
        || dynamic_cast<const Rem *>(op) != nullptr;
}

std::optional<Int> foldedValue(const Op *op, Int left, Int right) {
    if (dynamic_cast<const Add *>(op) != nullptr) return left + right;
    if (dynamic_cast<const Sub *>(op) != nullptr) return left - right;
    if (dynamic_cast<const Mul *>(op) != nullptr) return left * right;
    if (dynamic_cast<const Div *>(op) != nullptr) {
        if (!left.checkDiv(right)) return std::nullopt;
        return left / right;
    }
    if (dynamic_cast<const Rem *>(op) != nullptr) {
        if (!left.checkRem(right)) return std::nullopt;
        return left % right;
    }
    return std::nullopt;
}

}  // namespace

bool propagateValues(IR &ir) {
    bool changed = false;
    auto &values = ir.getValues();
    RegisterFacts facts;

    for (size_t index = 0; index < values.size(); ++index) {
        Op *op = values[index].get();

        if (auto *jmp = dynamic_cast<JmpLike *>(op)) {
            if (auto *cmp = dynamic_cast<CmpLike *>(op)) {
                changed |= facts.propagate(cmp->getLeft());
                changed |= facts.propagate(cmp->getRight());
            }
            facts.record(op);
            (void) jmp;
            continue;
        }

        if (auto *cmp = dynamic_cast<CmpLike *>(op)) {
            changed |= facts.propagate(cmp->getRight());
        }

        if (auto *mov = dynamic_cast<Mov *>(op)) {
            const auto &left = INSTANCEOF_SHARED(mov->getLeft(), Register);
            const auto &right = INSTANCEOF_SHARED(mov->getRight(), Register);
            if (left && right && left.get() == right.get()) {
                values[index] = std::make_unique<Nop>(INT_MIN);
                facts.record(values[index].get());
                changed = true;
                continue;
            }
            facts.record(op);
            continue;
        }

        if (isArithmetic(op)) {
            auto *cmp = dynamic_cast<CmpLike *>(op);
            const auto &leftReg = INSTANCEOF_SHARED(cmp->getLeft(), Register);
            const auto right = facts.constantOf(cmp->getRight());
            if (leftReg && isTrackable(leftReg.get()) && right) {
                const auto left = facts.constantOf(cmp->getLeft());
                const bool addZero = dynamic_cast<Add *>(op) != nullptr && *right == 0;
                const bool subZero = dynamic_cast<Sub *>(op) != nullptr && *right == 0;
                const bool mulOne = dynamic_cast<Mul *>(op) != nullptr && *right == 1;
                if (addZero || subZero || mulOne) {
                    values[index] = std::make_unique<Nop>(INT_MIN);
                    facts.record(values[index].get());
                    changed = true;
                    continue;
                }

                const bool mulZero = dynamic_cast<Mul *>(op) != nullptr && *right == 0;
                if (mulZero) {
                    ValuePtr target = cmp->getLeft();
                    values[index] = std::make_unique<Mov>(INT_MIN, std::move(target), std::make_shared<Immediate>(0));
                    facts.record(values[index].get());
                    changed = true;
                    continue;
                }

                if (left) {
                    if (const auto result = foldedValue(op, *left, *right)) {
                        ValuePtr target = cmp->getLeft();
                        values[index] = std::make_unique<Mov>(INT_MIN, std::move(target),
                                                              std::make_shared<Immediate>(static_cast<i32>(*result)));
                        facts.record(values[index].get());
                        changed = true;
                        continue;
                    }
                }
            }
        }

        facts.record(op);
    }
    return changed;
}

}  // namespace opt
