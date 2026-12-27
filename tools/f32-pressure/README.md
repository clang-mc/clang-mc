# Scalar f32 pressure in LLVM IR

Use this experiment to compare how many single-precision values would be live under three register policies. It reads LLVM IR before Mcasm instruction selection. The backend can already keep eligible loop accumulators in FPR32 registers across iterations. These three models estimate pressure if native values stay live across more expressions. Check post-allocation MIR for actual spills and reloads.

## Run from the repository root

Use Python 3.10 or newer, a host C++ compiler such as `clang++` and the headers, libraries and `llvm-config` from one LLVM installation. This tool has been tested with LLVM 23. The Python driver builds the analyzer once per invocation in a temporary directory. It does not build clang-mc or change an LLVM build.

~~~sh
python tools/f32-pressure/pressure.py --self-test tools/f32-pressure/example.ll --log pressure.log -o pressure.json
~~~

If the tools are outside `PATH`, pass `--llvm-config /path/to/llvm-config --cxx /path/to/clang++` or set `LLVM_CONFIG` and `CXX`. Use a host compiler even when your Mcasm Clang defaults to the Mcasm target. For MSVC-style LLVM builds the driver uses LLD and the dynamic release CRT. If your SDK needs different linker options, build `pressure.cpp` for the host with LLVM's `core`, `irreader` and `support` libraries, then pass `--analyzer /path/to/f32-pressure`.

To analyze a C translation unit, first save its optimized IR. Match the production target, optimization flags and floating-point contract. This example disables contraction to leave separate multiplies and adds.

~~~sh
clang -target mcasm -O2 -ffp-contract=off -S -emit-llvm kernel.c -o kernel.ll
python tools/f32-pressure/pressure.py kernel.ll --capacity 4 --capacity 8 --capacity 16 --summary-only
~~~

Multiple `.ll` or `.bc` inputs get separate reports. For LTO use the optimized linked module to include inlining. The analyzer verifies each module and exits nonzero on errors. JSON goes to standard output unless `-o` is set. Diagnostics go to standard error unless `--log` is set. Each module records its SHA-256 digest and the analyzer's LLVM version. Keep the input and compiler flags with your results.

## Hand-check the example

`example.ll` contains eight definitions. Seven enter the summary. The arithmetic in `@unreachable` is in a dead block. The tests also cover a diamond with a PHI, a loop backedge, a call, a volatile store, a shared expression and an intrinsic.

For `@tree` the two products feed one sum. The table lists the pressure **before** each remaining instruction in program order, followed by the block exit. The last two positions are the return and exit.

| Model | Live f32 counts | Peak |
| --- | --- | ---: |
| `eager` | 4, 3, 2, 1, 0 | 4 |
| `fold` | 4, 1, 0 | 4 |
| `delayed` | 0, 1, 0 | 1 |

Folding removes the product temporaries but moves all four input reads to the sum. Keeping the inputs in integer registers until use removes those four values from this count. In the full example, `summary.fold.over["2"].points` is 1 and `summary.fold.over["4"].points` is 0. `--self-test` verifies these counts, the individual histograms and several control-flow cases.

## What the models count

The analyzer visits blocks reachable from each function entry. The summary selects definitions with at least one scalar `float` addition, subtraction, multiplication, ordinary `llvm.fmuladd.f32` or `llvm.sqrt.f32`. It excludes constrained operations and calls with bundles, `musttail`, convergence or duplication restrictions from this arithmetic vocabulary. Arithmetic counts are structural. Selection does not imply that Mcasm can safely or profitably lower the expression.

| Model | Assumed representation |
| --- | --- |
| `eager` | Each live nonconstant scalar `float` SSA value occupies one floating-point register, including arguments, load results and call results. |
| `fold` | Additionally fold single-use arithmetic into an arithmetic consumer in the same block. Stop at stores, volatile operations, other side effects and noncandidate calls, including unrelated intrinsics. Ignore debug and lifetime markers for folding. Each leaf remains live until the consuming operation. |
| `delayed` | Start with `fold`. Leave arguments, load results and results of noncandidate calls in integer words until needed. Other live float results, including PHIs, still count. |

Liveness runs backward to a fixed point over the CFG. A block's exit set is the union of successor entry sets plus the operands selected on each outgoing PHI edge. Each instruction kills its own definition, then adds its operand uses. PHI results are simultaneous definitions at block entry. Folded nodes contribute their leaves at the consumer. The analyzer samples once per reachable block exit and once before each remaining non-PHI, non-debug instruction, including terminators. It samples only after convergence, so loop iterations carry no extra weight.

## Reading the JSON

- `definitions` counts all definitions. `selected` counts the subset in the summary. The optional `functions` array includes every definition, with per-model histograms keyed by live count and a `folded` node count.
- `peak` in a summary gives nearest-rank percentiles over **function peaks**, weighting each selected function equally. `top` lists up to eight high-pressure functions.
- `over[N]` counts selected functions and static sample points **strictly above** capacity `N`. Its percentage uses all selected points for that model as the denominator. The point count can change after folding. The default capacities are 2, 4, 8, 12, 16 and 32. Repeating `--capacity` replaces that list.
- `calls` counts ordinary direct or indirect IR call sites, excluding intrinsics and inline assembly. `across` sums live-through values at these sites and `peak_across` gives their maximum. A call's new result and arguments whose last use is the call are excluded. `peak_barrier` also covers inline assembly and noncandidate intrinsics except debug and lifetime markers. The summary reports the maxima as `max_call` and `max_barrier`, plus the number of functions with a value live through an ordinary call in `live_call_fns`.
- With no selected functions, peak percentiles and percentages are `null`.

The tool does not simulate register allocation, legalize operations, insert guards or software calls, or charge for integer registers, encoding, decoding, spills or provider expansion. It ignores vectors, double precision and the runtime frequency of each path. A point above a capacity shows potential pressure under the stated model. To assess an actual regression, inspect the generated Mcasm and measure an executable workload.
