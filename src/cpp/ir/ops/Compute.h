#ifndef CLANG_MC_OPS_COMPUTE_H
#define CLANG_MC_OPS_COMPUTE_H

#include "ir/OpCommon.h"
#include <variant>

// A single register definition. Local IDs refer to prior nodes in this
// instruction only; no control flow, memory or hidden temporary registers.
class Compute final : public Op {
    struct Ref { size_t index; };
    using Input = std::variant<Ref, const Register *, i32, float>;
    struct Node {
        u32 id;
        std::string op;
        std::vector<Input> inputs;
        bool floating;
        size_t depth;
        size_t expanded;
    };
    const Register *dest;
    std::vector<Node> nodes;
    size_t root = 0;
    std::vector<const Register *> reads;

    [[nodiscard]] Json provider(const Input &input) const;
public:
    explicit Compute(const Register *output) : Op("compute", INT_MIN), dest(output) {}
    static OpPtr parse(std::span<const std::string_view> lines, size_t &index, LineState &line);
    [[nodiscard]] const Register *getDest() const { return dest; }
    [[nodiscard]] const auto &getReads() const { return reads; }
    [[nodiscard]] std::string toString() const override;
    [[nodiscard]] std::string compile() const override;
};

#endif
