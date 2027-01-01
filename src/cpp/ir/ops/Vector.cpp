#include "Vector.h"
#include "ir/IR.h"

OpPtr VectorOp::parse(bool dot, std::string_view args) {
    constexpr i32 slots = 256;
    auto fields = string::split(args, ',', 5);
    for (auto &field : fields) field = string::trim(field);
    if (fields.size() != (dot ? 5u : 2u) || args.ends_with(','))
        throw ParseException(i18n("ir.compute.vector"));
    auto base = static_cast<i32>(parseToNumber(fields[dot ? 2 : 0]));
    if (base < 0 || base >= slots) throw ParseException(i18n("ir.compute.vector"));
    auto src = Registers::fromName(fields[1]).get();
    if (!dot) return std::make_unique<VectorOp>(nullptr, src, base, 0, std::vector<i32>{});

    auto dst = Registers::fromName(fields[0]).get();
    auto n = static_cast<i32>(parseToNumber(fields[3]));
    const auto coeffs = fields[4];
    if (n <= 0 || n > slots - base || !coeffs.starts_with('[') || !coeffs.ends_with(']'))
        throw ParseException(i18n("ir.compute.vector"));
    auto list = string::trim(coeffs.substr(1, coeffs.size() - 2));
    std::vector<i32> weights;
    for (auto field : string::split(list, ',')) weights.push_back(parseToNumber(field));
    if (list.ends_with(',') || weights.empty() || weights.size() % n || weights.size() / n > 4096)
        throw ParseException(i18n("ir.compute.vector"));
    return std::make_unique<VectorOp>(dst, src, base, n, std::move(weights));
}

std::string VectorOp::toString() const {
    if (!dest) return fmt::format("vset {}, {}", first, source->getName());
    std::string text = fmt::format("vdot {}, {}, {}, {}, [", dest->getName(), source->getName(), first, width);
    for (auto value : weights) {
        if (text.back() != '[') text += ',';
        text += std::to_string(value);
    }
    return text + "]";
}

std::string VectorOp::compile() const {
    if (!dest)
        return fmt::format("scoreboard players operation #vd{} vm_regs = {} vm_regs", first, source->getName());
    auto &tables = ir->getContext().getDotTables();
    auto id = tables.size();
    tables.push_back({dest->getName(), first, width, weights});
    const auto &table = tables.back();
    if (table.singleRow())
        return fmt::format("execute store success score #vdok vm_regs store result score {} vm_regs "
                           "run compute default integer {}\n"
                           "execute unless score #vdok vm_regs matches 1 run function std:vdot/wrap/{}/0",
                           table.dest, table.reference(id), id);
    // Keep the index separate from VM argument storage. Read it before writing
    // the destination, including when LLVM assigned both to the same register.
    return fmt::format("execute store result storage std:vdot row int 1 run scoreboard players get {} vm_regs\n"
                       "function {} with storage std:vdot", source->getName(), table.reference(id));
}
