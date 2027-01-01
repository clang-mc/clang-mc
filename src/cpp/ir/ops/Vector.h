#pragma once

#include "ir/OpCommon.h"

// vset slot, src
// vdot dst, row, first, width, [row-major signed i32 coefficients]
// The bank is caller-clobbered. Slots are initialized by vset before use.
class VectorOp final : public Op {
    const Register *dest;
    const Register *source;
    i32 first;
    i32 width;
    std::vector<i32> weights;

public:
    VectorOp(const Register *dest, const Register *source, i32 first, i32 width,
             std::vector<i32> weights) :
        Op(dest ? "vdot" : "vset", INT_MIN), dest(dest), source(source),
        first(first), width(width), weights(std::move(weights)) {}

    static OpPtr parse(bool dot, std::string_view args);
    [[nodiscard]] const Register *getDest() const { return dest; }
    [[nodiscard]] const Register *getSource() const { return source; }
    [[nodiscard]] std::string toString() const override;
    [[nodiscard]] std::string compile() const override;
};
