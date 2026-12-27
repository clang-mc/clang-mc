//
// Created by xia__mc on 2025/2/22.
//

#ifndef CLANG_MC_JMPLIKE_H
#define CLANG_MC_JMPLIKE_H

#include <utility>

#include "Op.h"
#include "utils/string/StringUtils.h"
#include "ir/OpCommon.h"
#include "CallLike.h"
#include "ir/ops/Label.h"

class JmpLike : public virtual CallLike {
public:
    explicit JmpLike() noexcept = default;

    [[nodiscard]] std::string compile() const override {
        throw UnsupportedOperationException("Op can't be compile normally.");
    }

    // Each target owns its own fallthrough. Transferring control must never
    // re-test the predicate or run a second successor in the caller.
    [[nodiscard]] static std::string targetCommand(const LabelMap &labels, Hash target) {
        if (target == hash(LABEL_RET)) return "return 1";
        return fmt::format("return run function {}", labels.at(target));
    }

    [[nodiscard]] virtual std::string compile(const LabelMap &labels) const = 0;
};

#endif //CLANG_MC_JMPLIKE_H
