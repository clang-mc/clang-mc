#include "Compute.h"

#include "ir/opt/analysis/OpEffects.h"

namespace opt {
namespace {

// Scoreboard arithmetic wraps. Context providers reject overflow instead,
// so every intermediate (not just the final result) must fit a signed score.
struct Range {
    i64 lo = INT32_MIN;
    i64 hi = INT32_MAX;

    bool fits() const { return lo >= INT32_MIN && hi <= INT32_MAX; }
};

bool extend(const Op *op, i32 rhs, Range &range, Json &expr) {
    if (rhs > 0 && (dynamic_cast<const Div *>(op) || dynamic_cast<const Rem *>(op))) {
        const bool div = dynamic_cast<const Div *>(op) != nullptr;
        if (div) {
            // Int implements floor division, including negative dividends.
            range = {static_cast<i32>(Int(static_cast<i32>(range.lo)) / rhs),
                     static_cast<i32>(Int(static_cast<i32>(range.hi)) / rhs)};
        } else {
            range = {0, rhs - 1};
        }
        expr = {{"type", div ? "minecraft:floor_div" : "minecraft:floor_mod"},
                {"left", std::move(expr)}, {"right", rhs}};
        return true;
    }

    if (dynamic_cast<const Mul *>(op)) {
        const i64 a = range.lo * rhs;
        const i64 b = range.hi * rhs;
        range = {std::min(a, b), std::max(a, b)};
        if (!range.fits()) return false;
        expr = {{"type", "minecraft:mul"}, {"inputs", Json::array({std::move(expr), rhs})}};
        return true;
    }

    const bool sub = dynamic_cast<const Sub *>(op) != nullptr;
    if (!sub && !dynamic_cast<const Add *>(op)) return false;
    const i64 delta = sub ? -static_cast<i64>(rhs) : rhs;
    range = {range.lo + delta, range.hi + delta};
    if (!range.fits()) return false;
    if (sub) {
        expr = {{"type", "minecraft:sub"}, {"left", std::move(expr)}, {"right", rhs}};
    } else {
        expr = {{"type", "minecraft:add"}, {"inputs", Json::array({std::move(expr), rhs})}};
    }
    return true;
}

}  // namespace

size_t emitCompute(std::span<const OpPtr> ops, StringBuilder &output) {
    const auto *first = INSTANCEOF(ops.front(), CmpLike);
    if (!first) return 0;
    const auto *dest = INSTANCEOF(first->getLeft(), Register);
    if (!isTrackable(dest)) return 0;
    const Register *source = dest;
    size_t index = 0;
    if (INSTANCEOF(ops.front(), Mov)) {
        source = INSTANCEOF(first->getRight(), Register);
        if (!source) return 0;
        ++index;
    }

    // LLVM lowers byte addresses and the factors of variable shifts to
    // chains such as mov d,s; div d,4; rem d,2; mul d,15; add d,1.
    // Consume only adjacent updates to the same destination. This keeps
    // reads before the write even when source and destination alias.
    const bool copy = index != 0;
    Range range;
    Json expr;
    size_t consumed = 0;
    unsigned depth = 0;
    for (; index < ops.size() && depth < 8; ++index) {
        if (INSTANCEOF(ops[index], Nop)) continue;
        const auto *op = INSTANCEOF(ops[index], CmpLike);
        if (!op || op->getLeft().get() != dest) break;
        const auto *imm = INSTANCEOF(op->getRight(), Immediate);
        if (!imm) break;
        if (!depth) {
            // Only a division or remainder can narrow an arbitrary input.
            if (!INSTANCEOF(ops[index], Div) && !INSTANCEOF(ops[index], Rem)) break;
            expr = {{"type", "minecraft:score"}, {"score", "vm_regs"}, {"fallback", 0},
                    {"target", {{"type", "minecraft:fixed"}, {"name", source->getName()}}}};
        }
        if (!extend(op, static_cast<i32>(imm->getValue()), range, expr)) break;
        ++depth;
        consumed = index + 1;
    }
    // Creating a loot context for a single divide costs more server time
    // than scoreboard arithmetic. Count real updates, not intervening Nops.
    if (depth + static_cast<unsigned>(copy) < 5) return 0;
    output.appendLine(fmt::format("execute store result score {} vm_regs run compute default integer {}",
                                  dest->getName(), expr.dump()));
    return consumed;
}

}  // namespace opt
