// Estimate scalar float value pressure from an optimized LLVM module.
// See README.md for the three hypothetical allocation policies.
#include "llvm/ADT/DenseMap.h"
#include "llvm/ADT/PostOrderIterator.h"
#include "llvm/ADT/STLExtras.h"
#include "llvm/ADT/SmallPtrSet.h"
#include "llvm/ADT/SmallVector.h"
#include "llvm/Config/llvm-config.h"
#include "llvm/IR/CFG.h"
#include "llvm/IR/IntrinsicInst.h"
#include "llvm/IR/Module.h"
#include "llvm/IR/Verifier.h"
#include "llvm/IRReader/IRReader.h"
#include "llvm/Support/JSON.h"
#include "llvm/Support/SourceMgr.h"
#include "llvm/Support/raw_ostream.h"
#include <algorithm>
#include <cstdint>
#include <string>
#include <utility>

using namespace llvm;

namespace {
using Live = SmallPtrSet<const Value *, 16>;
enum class Model { Eager, Fold, Delayed };

// Match the arithmetic vocabulary of McasmPrepareF32. This is a structural
// experiment, without the target's legality checks or profitability model.
bool arithmetic(const Instruction &I) {
  if (!I.getType()->isFloatTy())
    return false;
  switch (I.getOpcode()) {
  case Instruction::FAdd:
  case Instruction::FSub:
  case Instruction::FMul:
    return true;
  case Instruction::Call: {
    const auto *II = dyn_cast<IntrinsicInst>(&I);
    return II && !II->hasOperandBundles() && !II->isMustTailCall() &&
           !II->isConvergent() && !II->cannotDuplicate() &&
           (II->getIntrinsicID() == Intrinsic::fmuladd ||
            II->getIntrinsicID() == Intrinsic::sqrt);
  }
  default:
    return false;
  }
}

bool callBarrier(const Instruction &I) {
  return isa<CallBase>(I) && !arithmetic(I) && !isa<DbgInfoIntrinsic>(I) &&
         !I.isLifetimeStartOrEnd();
}

struct Region {
  SmallVector<const BasicBlock *, 16> Blocks;
  SmallPtrSet<const Instruction *, 16> Folded;
  unsigned Arithmetic = 0;

  explicit Region(const Function &F) {
    // Ignore blocks that cannot be reached from the entry.
    for (const BasicBlock *BB :
         ReversePostOrderTraversal<const Function *>(&F)) {
      Blocks.push_back(BB);
      SmallPtrSet<const Instruction *, 16> Candidates;
      for (const Instruction &I : *BB) {
        if (isa<DbgInfoIntrinsic>(I) || I.isLifetimeStartOrEnd())
          continue;
        if (!arithmetic(I)) {
          // Do not move a producer past an external call, an unrelated
          // intrinsic, a store, or a volatile operation.
          if (isa<CallBase>(I) || I.mayHaveSideEffects())
            Candidates.clear();
          continue;
        }
        ++Arithmetic;
        for (const Value *V : I.operand_values()) {
          const auto *Op = dyn_cast<Instruction>(V);
          if (Op && Candidates.contains(Op) && Op->hasOneUse())
            Folded.insert(Op);
        }
        Candidates.insert(&I);
      }
    }
  }
};

struct Pressure {
  const Region &R;
  const Model Mode;
  DenseMap<const BasicBlock *, Live> In;
  SmallVector<uint64_t, 16> Histogram;
  uint64_t Calls = 0, Across = 0;
  unsigned PeakAcross = 0, PeakBarrier = 0;

  Pressure(const Region &R, Model Mode) : R(R), Mode(Mode) {}

  bool folded(const Instruction *I) const {
    return Mode != Model::Eager && R.Folded.contains(I);
  }

  void add(const Value *V, Live &L) const {
    // Folding moves all leaf reads to the consumer. Avoid recursion even
    // for a long chain of single-use multiply/add pairs.
    SmallVector<const Value *, 8> Pending{V};
    while (!Pending.empty()) {
      const Value *Operand = Pending.pop_back_val();
      if (!Operand->getType()->isFloatTy() || isa<Constant>(Operand))
        continue;
      const auto *I = dyn_cast<Instruction>(Operand);
      if (Mode == Model::Delayed &&
          (isa<Argument, LoadInst>(Operand) || (I && callBarrier(*I))))
        continue;
      if (I && folded(I))
        append_range(Pending, I->operand_values());
      else
        L.insert(Operand);
    }
  }

  void sample(const Live &L) {
    if (Histogram.size() <= L.size())
      Histogram.resize(L.size() + 1);
    ++Histogram[L.size()];
  }

  Live transfer(const BasicBlock *BB, bool Measure) {
    Live L;
    for (const BasicBlock *Succ : successors(BB)) {
      const Live &Incoming = In[Succ];
      L.insert(Incoming.begin(), Incoming.end());
      for (const PHINode &Phi : Succ->phis())
        add(Phi.getIncomingValueForBlock(BB), L);
    }
    if (Measure)
      sample(L);
    for (const Instruction &I : llvm::reverse(*BB)) {
      if (isa<PHINode>(I))
        break;
      if (folded(&I) || isa<DbgInfoIntrinsic>(I))
        continue;
      L.erase(&I);
      // At this point neither a freshly defined return value nor arguments
      // whose last use is this call contribute to the live-through count.
      if (Measure && callBarrier(I)) {
        PeakBarrier = std::max(PeakBarrier, unsigned(L.size()));
        const auto &CB = cast<CallBase>(I);
        if (!CB.isInlineAsm() &&
            CB.getIntrinsicID() == Intrinsic::not_intrinsic) {
          ++Calls;
          Across += L.size();
          PeakAcross = std::max(PeakAcross, unsigned(L.size()));
        }
      }
      for (const Value *V : I.operand_values())
        add(V, L);
      if (Measure)
        sample(L);
    }
    // PHIs are simultaneous definitions. Each input is used only on the
    // corresponding predecessor edge, including loop backedges.
    for (const PHINode &Phi : BB->phis())
      L.erase(&Phi);
    return L;
  }

  json::Object run() {
    SmallVector<const BasicBlock *, 16> Work = R.Blocks;
    SmallPtrSet<const BasicBlock *, 16> Queued(Work.begin(), Work.end());
    for (const auto *BB : Work)
      In.try_emplace(BB);
    while (!Work.empty()) {
      const auto *BB = Work.pop_back_val();
      Queued.erase(BB);
      Live State = transfer(BB, false);
      if (State == In[BB])
        continue;
      In[BB] = std::move(State);
      for (const auto *Pred : predecessors(BB))
        if (In.contains(Pred) && Queued.insert(Pred).second)
          Work.push_back(Pred);
    }
    // Only sample after convergence. Otherwise loops would get extra weight.
    for (const auto *BB : R.Blocks)
      transfer(BB, true);
    json::Object Counts;
    for (unsigned N = 0; N < Histogram.size(); ++N)
      if (Histogram[N])
        Counts[std::to_string(N)] = Histogram[N];
    return json::Object{{"peak", Histogram.size() - 1},
                        {"calls", Calls},
                        {"across", Across},
                        {"peak_across", PeakAcross},
                        {"peak_barrier", PeakBarrier},
                        {"folded", Mode == Model::Eager ? 0u : R.Folded.size()},
                        {"histogram", std::move(Counts)}};
  }
};
} // namespace

int main(int argc, char **argv) {
  if (argc != 2) {
    errs() << "usage: f32-pressure <module.ll|module.bc>\n";
    return 2;
  }
  LLVMContext C;
  SMDiagnostic Diag;
  auto M = parseIRFile(argv[1], Diag, C);
  if (!M) {
    Diag.print("f32-pressure", errs());
    return 1;
  }
  if (verifyModule(*M, &errs()))
    return 1;
  json::Array Functions;
  for (const Function &F : *M) {
    if (F.isDeclaration())
      continue;
    Region R(F);
    std::string Name;
    raw_string_ostream OS(Name);
    F.printAsOperand(OS, false);
    Functions.push_back(
        json::Object{{"name", Name},
                     {"arithmetic", R.Arithmetic},
                     {"blocks", R.Blocks.size()},
                     {"eager", Pressure(R, Model::Eager).run()},
                     {"fold", Pressure(R, Model::Fold).run()},
                     {"delayed", Pressure(R, Model::Delayed).run()}});
  }
  outs() << json::Value(json::Object{{"llvm", LLVM_VERSION_STRING},
                                     {"functions", std::move(Functions)}})
         << '\n';
}
