#include "Compute.h"
#include "builder/FloatCodec.h"
#include "ir/IR.h"

#include <charconv>
#include <cmath>
#include <locale>
#include <sstream>

namespace {
u32 localId(std::string_view name) {
    u32 id{};
    if (name.starts_with('%')) {
        const auto *end = name.data() + name.size();
        const auto result = std::from_chars(name.data() + 1, end, id);
        if (result.ec == std::errc() && result.ptr == end) return id;
    }
    throw ParseException(i18nFormat("ir.compute.local", name));
}

float floatLiteral(std::string_view text) {
    text.remove_suffix(1);
    // Some libc++ targets only implement integer from_chars. Mcasm uses a
    // decimal point regardless of the locale selected for diagnostics.
    std::istringstream input{std::string(text)};
    input.imbue(std::locale::classic());
    float value{};
    if (input >> std::noskipws >> value && input.eof() && std::isfinite(value)) return value;
    throw ParseException(i18n("ir.op.invalid_number_format"));
}

size_t lookupLocal(const HashMap<u32, size_t> &locals, std::string_view name) {
    const auto it = locals.find(localId(name));
    if (it == locals.end()) throw ParseException(i18nFormat("ir.compute.undefined", name));
    return it->second;
}

std::vector<std::string_view> operands(std::string_view op, std::string_view args, size_t arity) {
    auto fields = string::split(args, ',');
    if (fields.size() != arity + 1 || args.ends_with(','))
        throw ParseException(i18nFormat("ir.invalid_op", fmt::format("{} {}", op, args)));
    for (auto &field : fields) {
        field = string::trim(field);
        if (field.empty()) throw ParseException(i18nFormat("ir.invalid_op", fmt::format("{} {}", op, args)));
    }
    return fields;
}

enum class Domain { Integer, Float, ToFloat, ToInteger };
} // namespace

struct Compute::Operation {
    std::string_view name;
    std::string_view provider;
    Domain domain;
    size_t arity;

    bool floatInputs() const { return domain == Domain::Float || domain == Domain::ToInteger; }
    bool floatResult() const { return domain == Domain::Float || domain == Domain::ToFloat; }
};

const Compute::Operation *Compute::lookup(std::string_view name) {
    // The mnemonic determines the types. The game reuses the same provider
    // names for both domains, but mcasm never infers an opcode from a literal.
    static constexpr Operation operations[] = {
        {"add", "add", Domain::Integer, 2}, {"sub", "sub", Domain::Integer, 2},
        {"mul", "mul", Domain::Integer, 2}, {"min", "min", Domain::Integer, 2},
        {"max", "max", Domain::Integer, 2}, {"pow", "pow", Domain::Integer, 2},
        {"sdiv", "div", Domain::Integer, 2}, {"srem", "mod", Domain::Integer, 2},
        {"floor_div", "floor_div", Domain::Integer, 2}, {"floor_mod", "floor_mod", Domain::Integer, 2},
        {"abs", "abs", Domain::Integer, 1},
        {"itof", "from_int", Domain::ToFloat, 1}, {"ftoi", "from_float", Domain::ToInteger, 1},
        {"fdec", "", Domain::ToFloat, 1}, {"fenc", "", Domain::ToInteger, 1},
        {"fmov", "", Domain::Float, 1},
        {"fadd", "add", Domain::Float, 2}, {"fsub", "sub", Domain::Float, 2},
        {"fmul", "mul", Domain::Float, 2}, {"fmin", "min", Domain::Float, 2},
        {"fmax", "max", Domain::Float, 2}, {"fpow", "pow", Domain::Float, 2},
        {"fdiv", "div", Domain::Float, 2}, {"frem", "mod", Domain::Float, 2},
        {"fabs", "abs", Domain::Float, 1}, {"fneg", "negate", Domain::Float, 1},
        {"fsqrt", "sqrt", Domain::Float, 1}, {"fceil", "ceil", Domain::Float, 1},
        {"ffloor", "floor", Domain::Float, 1}, {"fround", "round", Domain::Float, 1},
        {"ftrunc", "truncate", Domain::Float, 1},
        {"fsin", "sin", Domain::Float, 1}, {"fcos", "cos", Domain::Float, 1},
    };
    for (const auto &op : operations)
        if (op.name == name) return &op;
    return nullptr;
}

void Compute::addNode(u32 id, const Operation &op, std::span<const std::string_view> args, const Locals &locals) {
    Node node{id, &op, {}};
    for (const auto arg : args) {
        bool floating = false;
        if (arg.front() == '%') {
            const auto ref = lookupLocal(locals, arg);
            const auto &source = nodes[ref];
            node.inputs.emplace_back(Ref{ref});
            floating = source.op->floatResult();
            node.depth = std::max(node.depth, source.depth + 1);
            node.expanded += source.expanded;
        } else if (arg.front() == '-' || arg.front() == '+' || arg.front() == '.' ||
                   (arg.front() >= '0' && arg.front() <= '9') || arg.front() == '\'') {
            if ((arg.ends_with('f') || arg.ends_with('F')) && arg.find_first_of("xX") == arg.npos) {
                node.inputs.emplace_back(floatLiteral(arg));
                floating = true;
            } else {
                node.inputs.emplace_back(parseToNumber(arg));
            }
        } else {
            const auto *reg = Registers::fromComputeName(arg);
            node.inputs.emplace_back(reg);
            floating = reg->getFloating();
        }
        if (floating != op.floatInputs()) throw ParseException(i18nFormat("ir.compute.type", op.name, arg));
    }

    // Named codecs read one fixed leaf. Expanding an arbitrary expression at
    // every occurrence would duplicate evaluation and break the size budget.
    if (op.name == "fenc" && !std::holds_alternative<const Register *>(node.inputs.front()))
        throw ParseException(i18n("ir.compute.fenc_source"));
    if (op.name == "fdec") {
        if (std::holds_alternative<Ref>(node.inputs.front())) throw ParseException(i18n("ir.compute.fdec_source"));
        if (const auto bits = std::get_if<i32>(&node.inputs.front()); bits && (*bits & 0x7f800000) == 0x7f800000)
            throw ParseException(i18n("ir.compute.finite"));
    }
    // Bound both recursion and exponential fan-out before copying any JSON.
    if (node.depth > 64 || node.expanded > 4096)
        throw ParseException(i18n("ir.compute.size"));
    nodes.push_back(std::move(node));
}

void Compute::setRoot(size_t index) {
    if (nodes[index].op->floatResult() != dest->getFloating())
        throw ParseException(i18nFormat("ir.compute.result", nodes[index].op->name, dest->getName()));
    root = index;
    // Only live leaves are read. Walk backwards once even for shared
    // subexpressions; expand into a tree only during final emission.
    std::vector<bool> live(nodes.size());
    live[root] = true;
    for (size_t i = root + 1; i-- > 0;) {
        if (!live[i]) continue;
        for (const auto &arg : nodes[i].inputs) {
            if (auto ref = std::get_if<Ref>(&arg)) live[ref->index] = true;
            if (auto reg = std::get_if<const Register *>(&arg)) reads.push_back(*reg);
        }
    }
}

OpPtr Compute::parseInstruction(std::string_view name, std::string_view args) {
    const auto *op = lookup(name);
    if (!op || op->domain == Domain::Integer) return nullptr;
    const auto fields = operands(name, args, op->arity);
    auto result = std::make_unique<Compute>(Registers::fromComputeName(fields.front()));
    result->standalone = true;
    result->addNode(0, *op, std::span(fields).subspan(1), {});
    result->setRoot(0);
    return result;
}

OpPtr Compute::parse(std::span<const std::string_view> lines, size_t &index, LineState &line) {
    const auto header = string::trim(string::removeComment(lines[index]));
    if (!header.ends_with('{')) throw ParseException(i18n("ir.compute.header"));
    const auto target = string::trim(header.substr(7, header.size() - 8));
    if (target.empty()) throw ParseException(i18n("ir.compute.header"));
    auto result = std::make_unique<Compute>(Registers::fromComputeName(target));
    Locals locals;
    bool yielded = false;
    while (index + 1 < lines.size()) {
        ++index;
        ++line.lineNumber;
        const auto body = string::trim(string::removeComment(lines[index]));
        if (body.empty()) continue;
        if (body == "}") {
            if (!yielded) throw ParseException(i18n("ir.compute.yield"));
            return result;
        }
        if (yielded) throw ParseException(i18n("ir.compute.yield"));
        const auto parts = string::split(body, ' ', 2);
        const auto op = string::toLowerCase(parts[0]);
        const auto args = parts.size() == 2 ? string::trim(parts[1]) : std::string_view{};
        if (op == "yield") {
            result->setRoot(lookupLocal(locals, args));
            yielded = true;
            continue;
        }
        const auto *spec = lookup(op);
        if (!spec) throw ParseException(i18nFormat("ir.compute.op", op));
        const auto fields = operands(op, args, spec->arity);
        const auto name = fields.front();
        const auto id = localId(name);
        if (locals.contains(id)) throw ParseException(i18nFormat("ir.compute.duplicate", name));
        result->addNode(id, *spec, std::span(fields).subspan(1), locals);
        locals.emplace(id, result->nodes.size() - 1);
    }
    throw ParseException(i18n("ir.compute.unclosed"));
}

std::string Compute::toString() const {
    auto text = standalone ? std::string{} : fmt::format("compute {} {{", dest->getName());
    for (const auto &node : nodes) {
        if (standalone) text += fmt::format("{} {}", node.op->name, dest->getName());
        else text += fmt::format("\n    {} %{}", node.op->name, node.id);
        for (const auto &arg : node.inputs) {
            text += ", ";
            if (const auto ref = std::get_if<Ref>(&arg)) text += fmt::format("%{}", nodes[ref->index].id);
            else if (const auto reg = std::get_if<const Register *>(&arg)) text += (*reg)->getName();
            else if (const auto val = std::get_if<i32>(&arg)) text += std::to_string(*val);
            else text += fmt::format("{}f", std::get<float>(arg));
        }
    }
    if (!standalone) text += fmt::format("\n    yield %{}\n}}", nodes[root].id);
    return text;
}

Json Compute::provider(const Input &input) const {
    if (const auto value = std::get_if<i32>(&input)) return *value;
    if (const auto value = std::get_if<float>(&input)) return *value;
    if (const auto reg = std::get_if<const Register *>(&input)) {
        if ((*reg)->getFloating()) {
            ir->getContext().setUsesFloatRegisters(true);
            return {{"type", "minecraft:storage"}, {"storage", "std:fp"}, {"fallback", 0.0},
                    {"path", "regs." + (*reg)->getName()}};
        }
        return {{"type", "minecraft:score"}, {"score", "vm_regs"}, {"fallback", 0},
                {"target", {{"type", "minecraft:fixed"}, {"name", (*reg)->getName()}}}};
    }
    const auto &node = nodes[std::get<Ref>(input).index];
    if (node.op->name == "fmov") return provider(node.inputs[0]);
    if (node.op->name == "fdec") return FloatCodec::decode(provider(node.inputs[0]), ir->getContext());
    if (node.op->name == "fenc") return FloatCodec::encode(provider(node.inputs[0]), ir->getContext());

    const auto op = node.op->provider;
    Json spec = {{"type", fmt::format("minecraft:{}", op)}};
    if (node.inputs.size() == 1) {
        spec["input"] = provider(node.inputs[0]);
    } else if (op == "add" || op == "mul" || op == "min" || op == "max") {
        auto &inputs = spec["inputs"];
        for (const auto &arg : node.inputs) inputs.push_back(provider(arg));
    } else {
        spec[op == "pow" ? "base" : "left"] = provider(node.inputs[0]);
        spec[op == "pow" ? "exponent" : "right"] = provider(node.inputs[1]);
    }
    return spec;
}

std::string Compute::compile() const {
    auto value = provider(Ref{root});
    // At command level a bare token is a resource ID. Nested references are
    // ordinary JSON strings and numeric constants can remain compact.
    if (value.is_number()) value = Json{{"type", "minecraft:constant"}, {"value", value}};
    const auto expression = value.is_string() ? value.get<std::string>() : value.dump();
    if (dest->getFloating()) {
        ir->getContext().setUsesFloatRegisters(true);
        return fmt::format("data modify storage std:fp regs.{} set compute default float {}",
                           dest->getName(), expression);
    }
    return fmt::format("execute store result score {} vm_regs run compute default integer {}",
                       dest->getName(), expression);
}
