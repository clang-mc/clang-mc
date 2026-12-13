#include "ControlFlowPass.h"

#include <algorithm>
#include <deque>
#include <optional>

#include "ir/IR.h"
#include "ir/opt/analysis/RegisterFacts.h"
#include "ir/ops/Je.h"
#include "ir/ops/Jne.h"
#include "ir/ops/Jl.h"
#include "ir/ops/Jg.h"
#include "ir/ops/Jge.h"
#include "ir/ops/Jle.h"

namespace opt {

namespace {

struct Block {
    size_t begin;
    size_t end;
    std::vector<size_t> successors;
    std::vector<size_t> references;
};

struct Graph {
    std::vector<Block> blocks;
    HashMap<Hash, size_t> labels;
    std::vector<size_t> roots;
};

const Op *lastMeaningful(const std::vector<OpPtr> &values, const Block &block) {
    for (size_t index = block.end; index > block.begin; --index) {
        const Op *op = values[index - 1].get();
        if (dynamic_cast<const Nop *>(op) == nullptr && dynamic_cast<const Special *>(op) == nullptr) return op;
    }
    return nullptr;
}

void appendTarget(const HashMap<Hash, size_t> &labels, std::vector<size_t> &out, Hash target) {
    const auto it = labels.find(target);
    if (it != labels.end() && std::find(out.begin(), out.end(), it->second) == out.end()) out.emplace_back(it->second);
}

Graph buildGraph(const std::vector<OpPtr> &values) {
    if (values.empty()) return {};
    auto starts = std::vector<size_t>{0};
    for (size_t index = 0; index < values.size(); ++index) {
        if (dynamic_cast<const Label *>(values[index].get()) != nullptr) starts.emplace_back(index);
        const Op *op = values[index].get();
        if ((dynamic_cast<const JmpLike *>(op) != nullptr || dynamic_cast<const Ret *>(op) != nullptr)
            && index + 1 < values.size()) {
            starts.emplace_back(index + 1);
        }
    }
    std::sort(starts.begin(), starts.end());
    starts.erase(std::unique(starts.begin(), starts.end()), starts.end());

    Graph graph;
    graph.blocks.reserve(starts.size());
    for (size_t index = 0; index < starts.size(); ++index) {
        graph.blocks.push_back({starts[index], index + 1 < starts.size() ? starts[index + 1] : values.size(), {}, {}});
        if (const auto *label = dynamic_cast<const Label *>(values[starts[index]].get())) {
            graph.labels.emplace(label->getLabelHash(), index);
            if (label->getLabelHash() == hash("_start") || label->getExport() || label->getApi() || label->getExtern()) {
                graph.roots.emplace_back(index);
            }
        }
    }
    if (graph.roots.empty() && !graph.blocks.empty()) graph.roots.emplace_back(0);

    for (size_t index = 0; index < graph.blocks.size(); ++index) {
        auto &block = graph.blocks[index];
        const Op *last = lastMeaningful(values, block);
        if (const auto *jmp = dynamic_cast<const Jmp *>(last)) {
            appendTarget(graph.labels, block.successors, jmp->getLabelHash());
        } else if (const auto *branch = dynamic_cast<const JmpLike *>(last)) {
            appendTarget(graph.labels, block.successors, branch->getLabelHash());
            if (index + 1 < graph.blocks.size()) block.successors.emplace_back(index + 1);
        } else if (dynamic_cast<const Ret *>(last) == nullptr && index + 1 < graph.blocks.size()) {
            block.successors.emplace_back(index + 1);
        }

        for (size_t opIndex = block.begin; opIndex < block.end; ++opIndex) {
            const Op *op = values[opIndex].get();
            if (const auto *call = dynamic_cast<const Call *>(op)) {
                appendTarget(graph.labels, block.references, call->getLabelHash());
            } else if (const auto *movd = dynamic_cast<const Movd *>(op)) {
                appendTarget(graph.labels, block.references, movd->getLabelHash());
            }
        }
    }
    return graph;
}

std::vector<bool> reachableBlocks(const Graph &graph) {
    auto reachable = std::vector<bool>(graph.blocks.size(), false);
    auto pending = std::deque<size_t>();
    for (const size_t root : graph.roots) pending.emplace_back(root);
    while (!pending.empty()) {
        const size_t current = pending.front();
        pending.pop_front();
        if (reachable[current]) continue;
        reachable[current] = true;
        for (const size_t next : graph.blocks[current].successors) pending.emplace_back(next);
        for (const size_t next : graph.blocks[current].references) pending.emplace_back(next);
    }
    return reachable;
}

void recordForCfg(RegisterFacts &facts, const Op *op) {
    // Labels and direct jumps are CFG edges, not fact barriers: their target
    // executes with the same persistent VM register state.
    if (dynamic_cast<const Label *>(op) != nullptr || dynamic_cast<const Jmp *>(op) != nullptr) return;
    facts.record(op);
}

bool branchResult(const JmpLike *branch, Int left, Int right) {
    const i32 lhs = left;
    const i32 rhs = right;
    if (dynamic_cast<const Je *>(branch) != nullptr) return lhs == rhs;
    if (dynamic_cast<const Jne *>(branch) != nullptr) return lhs != rhs;
    if (dynamic_cast<const Jl *>(branch) != nullptr) return lhs < rhs;
    if (dynamic_cast<const Jg *>(branch) != nullptr) return lhs > rhs;
    if (dynamic_cast<const Jge *>(branch) != nullptr) return lhs >= rhs;
    assert(dynamic_cast<const Jle *>(branch) != nullptr);
    return lhs <= rhs;
}

bool hasDirectReference(const std::vector<OpPtr> &values, const Block &block) {
    for (size_t index = block.begin; index < block.end; ++index) {
        const Op *op = values[index].get();
        if (dynamic_cast<const Call *>(op) != nullptr || dynamic_cast<const Movd *>(op) != nullptr) return true;
    }
    return false;
}

}  // namespace

bool simplifyControlFlow(IR &ir) {
    auto &values = ir.getValues();
    bool changed = false;

    // Rebuild after each branch rewrite so reachability observes the new edge.
    while (true) {
        const Graph graph = buildGraph(values);
        const auto reachable = reachableBlocks(graph);
        auto incoming = std::vector<std::optional<RegisterFacts>>(graph.blocks.size());
        auto pending = std::deque<size_t>();

        const auto addInput = [&](const size_t block, const RegisterFacts &facts) {
            if (!incoming[block]) {
                incoming[block] = facts;
                pending.emplace_back(block);
                return;
            }
            if (incoming[block]->intersectWith(facts)) pending.emplace_back(block);
        };

        RegisterFacts unknown;
        for (const size_t root : graph.roots) addInput(root, unknown);
        for (size_t index = 0; index < graph.blocks.size(); ++index) {
            if (reachable[index] && hasDirectReference(values, graph.blocks[index])) {
                for (const size_t target : graph.blocks[index].references) addInput(target, unknown);
            }
        }

        while (!pending.empty()) {
            const size_t index = pending.front();
            pending.pop_front();
            if (!reachable[index] || !incoming[index]) continue;
            RegisterFacts outgoing = *incoming[index];
            for (size_t opIndex = graph.blocks[index].begin; opIndex < graph.blocks[index].end; ++opIndex) {
                recordForCfg(outgoing, values[opIndex].get());
            }
            for (const size_t target : graph.blocks[index].successors) addInput(target, outgoing);
        }

        bool foldedBranch = false;
        for (size_t blockIndex = 0; blockIndex < graph.blocks.size() && !foldedBranch; ++blockIndex) {
            if (!reachable[blockIndex] || !incoming[blockIndex]) continue;
            RegisterFacts facts = *incoming[blockIndex];
            for (size_t opIndex = graph.blocks[blockIndex].begin; opIndex < graph.blocks[blockIndex].end; ++opIndex) {
                Op *op = values[opIndex].get();
                auto *branch = dynamic_cast<JmpLike *>(op);
                auto *cmp = dynamic_cast<CmpLike *>(op);
                if (branch != nullptr && dynamic_cast<Jmp *>(branch) == nullptr && cmp != nullptr) {
                    const auto left = facts.constantOf(cmp->getLeft());
                    const auto right = facts.constantOf(cmp->getRight());
                    if (left && right) {
                        if (branchResult(branch, *left, *right)) {
                            values[opIndex] = std::make_unique<Jmp>(INT_MIN, branch->getLabel());
                        } else {
                            values[opIndex] = std::make_unique<Nop>(INT_MIN);
                        }
                        changed = true;
                        foldedBranch = true;
                        break;
                    }
                }
                recordForCfg(facts, op);
            }
        }
        if (foldedBranch) continue;

        for (size_t blockIndex = 0; blockIndex < graph.blocks.size(); ++blockIndex) {
            if (reachable[blockIndex]) continue;
            const auto &block = graph.blocks[blockIndex];
            for (size_t opIndex = block.begin; opIndex < block.end; ++opIndex) {
                if (dynamic_cast<const Nop *>(values[opIndex].get()) == nullptr
                    && dynamic_cast<const Special *>(values[opIndex].get()) == nullptr) {
                    values[opIndex] = std::make_unique<Nop>(INT_MIN);
                    changed = true;
                }
            }
        }
        return changed;
    }
}

}  // namespace opt
