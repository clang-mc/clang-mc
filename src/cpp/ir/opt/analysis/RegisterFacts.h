// Shared, conservative register-value analysis for IR optimization passes.
#ifndef CLANG_MC_OPT_REGISTERFACTS_H
#define CLANG_MC_OPT_REGISTERFACTS_H

#include <optional>
#include <string>

#include "ir/opt/analysis/OpEffects.h"

namespace opt {

enum class RegisterFactKind { Constant, Copy, DirectCallTarget };

struct RegisterFact {
    RegisterFactKind kind;
    std::optional<Int> constant;
    std::shared_ptr<Register> copy;
    std::string label;

    static RegisterFact constantValue(Int value) {
        return {RegisterFactKind::Constant, value, nullptr, {}};
    }

    static RegisterFact copyOf(std::shared_ptr<Register> value) {
        return {RegisterFactKind::Copy, std::nullopt, std::move(value), {}};
    }

    static RegisterFact directCallTarget(std::string value) {
        return {RegisterFactKind::DirectCallTarget, std::nullopt, nullptr, std::move(value)};
    }
};

class RegisterFacts {
private:
    HashMap<const Register *, RegisterFact> facts;

    [[nodiscard]] static bool same(const RegisterFact &left, const RegisterFact &right) {
        if (left.kind != right.kind) return false;
        switch (left.kind) {
            case RegisterFactKind::Constant:
                return left.constant == right.constant;
            case RegisterFactKind::Copy:
                return left.copy.get() == right.copy.get();
            case RegisterFactKind::DirectCallTarget:
                return left.label == right.label;
        }
        return false;
    }

    void set(const Register *reg, RegisterFact fact) {
        if (reg != nullptr && isTrackable(reg)) facts.insert_or_assign(reg, std::move(fact));
    }

public:
    void clear() { facts.clear(); }

    [[nodiscard]] const RegisterFact *get(const Register *reg) const {
        const auto it = facts.find(reg);
        return it == facts.end() ? nullptr : &it->second;
    }

    [[nodiscard]] std::optional<Int> constantOf(const ValuePtr &value) const {
        if (const auto &immediate = INSTANCEOF_SHARED(value, Immediate)) return immediate->getValue();
        const auto &reg = INSTANCEOF_SHARED(value, Register);
        if (!reg) return std::nullopt;
        const auto *fact = get(reg.get());
        if (fact != nullptr && fact->kind == RegisterFactKind::Constant) return fact->constant;
        return std::nullopt;
    }

    [[nodiscard]] std::optional<std::string_view> directCallTargetOf(const ValuePtr &value) const {
        const auto &reg = INSTANCEOF_SHARED(value, Register);
        if (!reg) return std::nullopt;
        const auto *fact = get(reg.get());
        if (fact != nullptr && fact->kind == RegisterFactKind::DirectCallTarget) return fact->label;
        return std::nullopt;
    }

    bool propagate(ValuePtr &value) const {
        const auto &reg = INSTANCEOF_SHARED(value, Register);
        if (!reg) return false;
        const auto *fact = get(reg.get());
        if (fact == nullptr) return false;
        if (fact->kind == RegisterFactKind::Constant) {
            value = std::make_shared<Immediate>(*fact->constant);
            return true;
        }
        if (fact->kind == RegisterFactKind::Copy && fact->copy != nullptr && fact->copy.get() != reg.get()) {
            value = fact->copy;
            return true;
        }
        return false;
    }

    void invalidate(const Register *reg) {
        facts.erase(reg);
        for (auto it = facts.begin(); it != facts.end();) {
            if (it->second.kind == RegisterFactKind::Copy && it->second.copy.get() == reg) {
                it = facts.erase(it);
            } else {
                ++it;
            }
        }
    }

    void assignMov(const Mov &mov) {
        const auto &left = INSTANCEOF_SHARED(mov.getLeft(), Register);
        if (!left || !isTrackable(left.get())) return;
        const Register *dest = left.get();
        invalidate(dest);

        if (const auto &immediate = INSTANCEOF_SHARED(mov.getRight(), Immediate)) {
            set(dest, RegisterFact::constantValue(immediate->getValue()));
            return;
        }
        const auto &source = INSTANCEOF_SHARED(mov.getRight(), Register);
        if (!source || !isTrackable(source.get()) || source.get() == dest) return;
        const auto *sourceFact = get(source.get());
        if (sourceFact == nullptr) {
            set(dest, RegisterFact::copyOf(source));
        } else {
            set(dest, *sourceFact);
        }
    }

    void assignMovd(const Movd &movd) {
        const auto &target = INSTANCEOF_SHARED(movd.getTarget(), Register);
        if (!target || !isTrackable(target.get())) return;
        invalidate(target.get());
        set(target.get(), RegisterFact::directCallTarget(movd.getLabel()));
    }

    void record(const Op *op) {
        const Effects effects = analyze(op);
        if (effects.boundary || effects.barrier) {
            clear();
            return;
        }
        if (effects.clobbersScratch) invalidate(Registers::RAX.get());
        if (const auto *mov = dynamic_cast<const Mov *>(op)) {
            assignMov(*mov);
            return;
        }
        if (const auto *movd = dynamic_cast<const Movd *>(op)) {
            assignMovd(*movd);
            return;
        }
        if (effects.def != nullptr) invalidate(effects.def);
    }

    // CFG joins retain only facts that every predecessor proves identically.
    bool intersectWith(const RegisterFacts &other) {
        bool changed = false;
        for (auto it = facts.begin(); it != facts.end();) {
            const auto otherIt = other.facts.find(it->first);
            if (otherIt == other.facts.end() || !same(it->second, otherIt->second)) {
                it = facts.erase(it);
                changed = true;
            } else {
                ++it;
            }
        }
        return changed;
    }
};

}  // namespace opt

#endif //CLANG_MC_OPT_REGISTERFACTS_H
