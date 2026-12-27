#ifndef CLANG_MC_OPS_COMPUTE_H
#define CLANG_MC_OPS_COMPUTE_H

#include "ir/OpCommon.h"
#include <variant>

// A single register definition. Local IDs refer to prior nodes in this
// instruction only; no control flow, memory or hidden temporary registers.
class Compute final : public Op {
    struct Operation;
    struct Ref { size_t index; };
    using Input = std::variant<Ref, const Register *, i32, float>;
    using Locals = HashMap<u32, size_t>;
    struct Node {
        u32 id;
        const Operation *op;
        std::vector<Input> inputs;
        size_t depth = 1;
        size_t expanded = 1;
    };
    const Register *dest;
    std::vector<Node> nodes;
    size_t root = 0;
    bool standalone = false;
    std::vector<const Register *> reads;

    static const Operation *lookup(std::string_view name);
    void addNode(u32 id, const Operation &op, std::span<const std::string_view> args, const Locals &locals);
    void setRoot(size_t index);
    [[nodiscard]] Json provider(const Input &input) const;
public:
    explicit Compute(const Register *output) : Op("compute", INT_MIN), dest(output) {}
    static OpPtr parse(std::span<const std::string_view> lines, size_t &index, LineState &line);
    static OpPtr parseInstruction(std::string_view name, std::string_view args);
    [[nodiscard]] const Register *getDest() const { return dest; }
    [[nodiscard]] const auto &getReads() const { return reads; }
    [[nodiscard]] std::string toString() const override;
    [[nodiscard]] std::string compile() const override;
};

#endif
