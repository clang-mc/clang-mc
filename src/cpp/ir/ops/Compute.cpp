#include "Compute.h"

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

enum class Domain { Both, Integer, Float, ToFloat, ToInteger };
struct Operation {
    std::string_view name;
    Domain domain;
    size_t arity;
};
constexpr Operation operations[] = {
    {"add", Domain::Both, 2}, {"sub", Domain::Both, 2}, {"mul", Domain::Both, 2},
    {"min", Domain::Both, 2}, {"max", Domain::Both, 2}, {"pow", Domain::Both, 2},
    {"sdiv", Domain::Integer, 2}, {"srem", Domain::Integer, 2},
    {"floor_div", Domain::Integer, 2}, {"floor_mod", Domain::Integer, 2},
    {"from_int", Domain::ToFloat, 1}, {"from_float", Domain::ToInteger, 1},
    {"fdiv", Domain::Float, 2}, {"frem", Domain::Float, 2},
    {"sqrt", Domain::Float, 1}, {"abs", Domain::Both, 1},
    {"ceil", Domain::Float, 1}, {"floor", Domain::Float, 1},
    {"truncate", Domain::Float, 1}, {"round", Domain::Float, 1},
    {"sin", Domain::Float, 1}, {"cos", Domain::Float, 1},
};
} // namespace

OpPtr Compute::parse(std::span<const std::string_view> lines, size_t &index, LineState &line) {
    const auto header = string::trim(string::removeComment(lines[index]));
    if (!header.ends_with('{')) throw ParseException(i18n("ir.compute.header"));
    const auto target = string::trim(header.substr(7, header.size() - 8));
    if (target.empty()) throw ParseException(i18n("ir.compute.header"));
    auto result = std::make_unique<Compute>(Registers::fromName(target).get());
    HashMap<u32, size_t> locals;
    const auto lookup = [&](std::string_view name) {
        const auto it = locals.find(localId(name));
        if (it == locals.end()) throw ParseException(i18nFormat("ir.compute.undefined", name));
        return it->second;
    };
    bool yielded = false;
    while (index + 1 < lines.size()) {
        ++index;
        ++line.lineNumber;
        const auto body = string::trim(string::removeComment(lines[index]));
        if (body.empty()) continue;
        if (body == "}") {
            if (!yielded) throw ParseException(i18n("ir.compute.yield"));
            // Only live leaves are read. Walk backwards once even for shared
            // subexpressions; expand into a tree only during final emission.
            std::vector<bool> live(result->nodes.size());
            live[result->root] = true;
            for (size_t i = result->root + 1; i-- > 0;) {
                if (!live[i]) continue;
                for (const auto &arg : result->nodes[i].inputs) {
                    if (auto ref = std::get_if<Ref>(&arg)) live[ref->index] = true;
                    if (auto reg = std::get_if<const Register *>(&arg)) result->reads.push_back(*reg);
                }
            }
            return result;
        }
        if (yielded) throw ParseException(i18n("ir.compute.yield"));
        const auto parts = string::split(body, ' ', 2);
        const auto op = string::toLowerCase(parts[0]);
        const auto args = parts.size() == 2 ? string::trim(parts[1]) : std::string_view{};
        if (op == "yield") {
            result->root = lookup(args);
            if (result->nodes[result->root].floating)
                throw ParseException(i18n("ir.compute.float_result"));
            yielded = true;
            continue;
        }
        const auto *spec = std::find_if(std::begin(operations), std::end(operations),
                                       [&](const Operation &entry) { return entry.name == op; });
        if (spec == std::end(operations)) throw ParseException(i18nFormat("ir.compute.op", op));
        const auto fields = string::split(args, ',');
        if (fields.size() != spec->arity + 1 || args.ends_with(','))
            throw ParseException(i18nFormat("ir.invalid_op", body));
        const auto name = string::trim(fields.front());
        const auto id = localId(name);
        if (locals.contains(id)) throw ParseException(i18nFormat("ir.compute.duplicate", name));
        Node node{id, op, {}, false, 1, 1};
        bool firstFloat = false;
        for (size_t i = 1; i < fields.size(); ++i) {
            const auto arg = string::trim(fields[i]);
            if (arg.empty()) throw ParseException(i18nFormat("ir.invalid_op", body));
            bool floating = false;
            if (arg.front() == '%') {
                const size_t ref = lookup(arg);
                const auto &source = result->nodes[ref];
                node.inputs.emplace_back(Ref{ref});
                floating = source.floating;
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
                node.inputs.emplace_back(Registers::fromName(arg).get());
            }
            if (i == 1) firstFloat = floating;
            if (firstFloat != floating ||
                (floating && (spec->domain == Domain::Integer || spec->domain == Domain::ToFloat)) ||
                (!floating && (spec->domain == Domain::Float || spec->domain == Domain::ToInteger)))
                throw ParseException(i18nFormat("ir.compute.type", op));
        }
        // Bound both recursion and exponential fan-out before copying any JSON.
        if (node.depth > 64 || node.expanded > 4096)
            throw ParseException(i18n("ir.compute.size"));
        node.floating = spec->domain == Domain::ToFloat || (firstFloat && spec->domain != Domain::ToInteger);
        locals.emplace(id, result->nodes.size());
        result->nodes.push_back(std::move(node));
    }
    throw ParseException(i18n("ir.compute.unclosed"));
}

std::string Compute::toString() const {
    auto text = fmt::format("compute {} {{", dest->getName());
    for (const auto &node : nodes) {
        text += fmt::format("\n    {} %{}", node.op, node.id);
        for (const auto &arg : node.inputs) {
            text += ", ";
            if (const auto ref = std::get_if<Ref>(&arg)) text += fmt::format("%{}", nodes[ref->index].id);
            else if (const auto reg = std::get_if<const Register *>(&arg)) text += (*reg)->getName();
            else if (const auto val = std::get_if<i32>(&arg)) text += std::to_string(*val);
            else text += fmt::format("{}f", std::get<float>(arg));
        }
    }
    return text + fmt::format("\n    yield %{}\n}}", nodes[root].id);
}

Json Compute::provider(const Input &input) const {
    if (const auto value = std::get_if<i32>(&input)) return *value;
    if (const auto value = std::get_if<float>(&input)) return *value;
    if (const auto reg = std::get_if<const Register *>(&input))
        return {{"type", "minecraft:score"}, {"score", "vm_regs"}, {"fallback", 0},
                {"target", {{"type", "minecraft:fixed"}, {"name", (*reg)->getName()}}}};
    const auto &node = nodes[std::get<Ref>(input).index];
    auto op = node.op;
    if (op == "sdiv" || op == "fdiv") op = "div";
    if (op == "srem" || op == "frem") op = "mod";
    Json spec = {{"type", "minecraft:" + op}};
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
    return fmt::format("execute store result score {} vm_regs run compute default integer {}",
                       dest->getName(), provider(Ref{root}).dump());
}
