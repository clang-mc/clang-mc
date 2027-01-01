# Typed compute blocks and floating-point registers

Each live `compute` block emits one Minecraft 26.3 command and writes one register. A general-purpose destination receives an integer score. A floating-point destination receives a native NBT float.

```mcasm
api demo:clip:
    compute rax {
        sdiv %0, r0, r1
        max %1, %0, 0
        min %2, %1, 255
        yield %2
    }
    ret

api demo:muladd:
    compute f3 {
        fmul %0, f0, f1
        fadd %1, %0, f2
        yield %1
    }
    ret
```

The first block clips a signed quotient to a byte. The second computes `f0 * f1 + f2` with two binary32 roundings, one after each operation. It does not implement single-rounding IEEE FMA.

## Types and operands

The mnemonic fixes every operation's input and result types. Each `%N` is defined once, scoped to the block, and available only after its definition. The final `yield` selects a local of the destination's type. All inputs are read before the write, so the destination may also be a source. A block cannot contain pointers, calls, inline commands or control transfers.

| Inputs | Operations | Result |
| --- | --- | --- |
| Two signed integers | `add`, `sub`, `mul`, `min`, `max`, `pow` | Integer |
| Two signed integers | `sdiv`, `srem` truncate toward zero. `floor_div`, `floor_mod` use floor division like scoreboard `div`, `rem`. | Integer |
| One signed integer | `abs` | Integer |
| Two floats | `fadd`, `fsub`, `fmul`, `fdiv`, `frem`, `fmin`, `fmax`, `fpow` | Float |
| One float | `fmov`, `fabs`, `fneg`, `fsqrt`, `fsin`, `fcos`, `fceil`, `ffloor`, `fround`, `ftrunc` | Float |
| Signed integer | `itof` converts the numeric value to binary32. | Float |
| Float | `ftoi` truncates the numeric value toward zero. | Integer |
| Integer register or signed integer literal | `fdec` decodes a finite IEEE binary32 bit pattern. | Float |
| Floating-point register | `fenc` encodes a finite binary32 value. | Integer |

Integer operands include scores such as `r0` and signed 32-bit literals. Float operands include `f0` through `f7` and finite single-precision literals such as `0.25f` or `2f`. A literal without the `f` suffix is never implicitly converted. Both types can also come from a previously defined local, except for the direct-source restrictions on `fdec` and `fenc`.

The floating operations and conversions also work as standalone instructions. Replace the block-local destination with a register. For example, the two instructions below perform the same arithmetic as `demo:muladd` above, writing `f3` twice.

```mcasm
fmul f3, f0, f1
fadd f3, f3, f2
```

## Numerical conversion and bit encoding

A C `float` crossing the integer ABI or residing in ordinary C memory occupies one 32-bit word. Choose the operation according to what that word represents.

```mcasm
mov r0, 1065353216
itof f0, r0         // f0 = 1065353216.0f
fdec f1, r0         // f1 = 1.0f
fadd f1, f1, 0.5f
ftoi r1, f1         // r1 = 1
fenc r2, f1         // r2 = 1069547520, the bits of 1.5f
```

The game provider IDs for `itof` and `ftoi` remain `minecraft:from_int` and `minecraft:from_float`. A register-based `fdec` or `fenc` references generated providers shared by all uses of that source. Decoding a literal happens at assembly time. The assembler rejects nonfinite bit-pattern literals. Register inputs must also be finite. Zero may lose its sign. Keep raw words in the integer domain for byte copies, NaN payloads or exact signed-zero preservation.

Decoding can be part of a larger block. This example uses one command for a numeric result and never accesses the floating-point register bank.

```mcasm
compute rax {
    fdec %0, r0
    fmul %1, %0, 0.25f
    ftoi %2, %1
    yield %2
}
```

## Storage and cost

Floating-point registers occupy fixed paths `regs.f0` through `regs.f7` in `std:fp`. A missing path reads as `0.0f`. Programs with live register accesses issue one `data remove storage std:fp regs` on load. Paths are created on first write and reused. Integer-only programs and blocks with only local float intermediates require no register initialization. Ordinary C memory keeps its word layout and pays no register-type check on loads or stores.

The register bank is shared across calls. Treat all float registers as caller-clobbered. The optimizer tracks typed reads and writes, and treats calls and `inline` as barriers. Integer `mov`, pointer addressing, `push` and `pop` cannot use a float register.

Native rounding, trigonometric approximations and failure behavior apply. Checked integer overflow or division by zero can cancel evaluation and store zero. Keep operands in range when wrapping arithmetic is required. Repeated references to a local expand to repeated provider subtrees. A block is limited to 64 operation levels and 4096 expanded operations per local. A single command can cost more time than a few scoreboard operations.

## Generating blocks from C

Use matching Mcasm builds of Clang and clang-mc. For example, compile the following function with `clang -target mcasm -O2 -S -Xclang-mc --mc-version -Xclang-mc 26.3 clip.c -o clip.mcasm`.

```c
int clip(int x, int y) {
    int q = x / y;
    return q < 0 ? 0 : q > 255 ? 255 : q;
}
```

The target combines expressions before software float and vector legalization. It considers signed arithmetic with known bounds or LLVM signed no-wrap facts, shifted bit fields, min/max, division, conversions and bounded float arithmetic. It can also lower packed four-byte unsigned saturating add/subtract, min/max and widening dot products. These operate on four lanes within one 32-bit score. The target still has scalar registers.

### Local f32 lowering

A C `float` arrives in a 32-bit integer word. LLVM can read that word with a nested `fdec`. For example, the native arithmetic in `float muladd(float x, float y, float z) { return x * y + z; }` with `-ffp-contract=off` can look like this.

```mcasm
compute f0 {
    fdec %0, r0
    fdec %1, r1
    fmul %2, %0, %1
    fdec %3, r2
    fadd %4, %2, %3
    yield %4
}
fenc rax, f0
```

This excerpt omits input checks, signed-zero handling and the software fallback. The backend can guard selected local expressions when the inputs lack a sufficient range guarantee. Selection depends on legality and cost. Strict floating-point functions, non-IEEE denormal modes and double precision are outside this native single-precision path.

LLVM allocates the eight caller-clobbered registers in `FPR32`. Standalone operations and short expressions often need only one register between `COMPUTE_F32` and `fenc`. Integer-result expressions can keep all intermediates inside the provider tree. A spill uses a private four-byte stack slot and a pair of conversions. Ordinary C loads and stores have no tag or extra branch.

For a read-only dot product, sum or squared distance with a single accumulator, the backend can keep the loop PHI in an FPR. Each iteration decodes the newly loaded words in the expression. The normal exit encodes the accumulator once. A rejected term transfers the partial sum and the already loaded words to software, which finishes the loop in order. A zero trip count bypasses the frame and the FPR setup. See the [backend evaluation](compute-fpu-backend.md) and the [register pressure model](../tools/f32-pressure/README.md).

A single binary32 addition, subtraction, multiplication or division can justify the guarded path. An explicit `fmaf` requires one rounding and uses the software library. To compare with software on the same target, use `-mllvm -mcasm-compute-f32=false`. To isolate loop promotion use `-mllvm -mcasm-f32-reductions=false`.

### Target selection and tests

Automatic selection requires an explicit 26.3 or newer target and an optimized backend at `-O2` or higher. Both direct compilation and the final LTO backend support it. For standalone `llc`, use `-mtriple=mcasm -O2 -mcasm-compute-blocks`. Hand-written blocks and standalone floating-point instructions require 26.3 even at `-O0`. Automatic pack selection raises its minimum version as needed. An explicitly older target rejects them.

Datapack tests use [McfInterp](../tools/foo-benchmark/README.md) from a sibling checkout or `MCFINTERP_DIR`. Use the revision pinned in `.github/workflows/build.yml`. Run `python tests/run_compute_tests.py` for assembly, diagnostics and runtime tests. Run `python tests/run_float_codec_tests.py` for the binary32 boundary cases and provider dependencies. With the matching Clang, llvm-link and opt in `build/bin`, run `python tests/run_llvm_compute_tests.py` for end-to-end C, LTO and legacy pack checks. Run `python tests/run_llvm_conversion_tests.py` for numerical conversions and math helpers, then `python tests/run_llvm_fpu_tests.py` for command budgets, signed zeros, guard failures, and input read counts.

## Measuring the effect

The table records a 26.3 Fabric server run with Java 25 before the introduction of floating-point registers. Each cell is the median wall time of six batches following three warm-ups. Both versions ran in the same pack, alternating which ran first. Each batch includes one loopback RCON round trip, the loop and calls. The two versions produced identical checksums for all 90 batch pairs.

| Kernel | Calls per batch | Baseline (ms) | LLVM blocks (ms) |
| --- | ---: | ---: | ---: |
| Signed division and clip | 15,000 | 134.03 | 66.65 |
| Clip to byte | 15,000 | 78.02 | 55.91 |
| Weighted byte blend | 15,000 | 76.00 | 54.57 |
| Sum of three squared 10-bit fields | 15,000 | 86.75 | 57.28 |
| Four-byte dot, scalar loop | 15,000 | 149.50 | 59.80 |
| Four-byte dot, vector reduction | 15,000 | 141.47 | 58.44 |
| Four-byte saturating add | 15,000 | 256.71 | 66.15 |
| Four-byte unsigned maximum | 15,000 | 294.61 | 55.62 |
| Integer to float, scale by 0.25, truncate | 800 | 76.23 | 11.06 |
| Three-channel float luminance | 100 | 74.40 | 1.84 |

To reproduce the comparison, give the two copies of each kernel distinct names and mark them `__attribute__((noinline))`. Compile both to assembly with `-target mcasm -O2 -fdeclspec -fno-builtin -ffp-contract=off`, adding `-Xclang-mc --mc-version -Xclang-mc 26.3` only to the second compilation. Assemble both together with `clang-mc -O2 --mc-version 26.3`. This keeps the same runtime and assembler optimizations on both sides. The exported loop for a two-input kernel looks like this.

```c
__declspec(dllexport) unsigned bench(unsigned n) {
    unsigned x = 773721u;
    for (unsigned j = 0; j < n; ++j)
        x = x * 1664525u + 1013904223u + kernel(x, x + 0xa03c29bcU);
    return x;
}
```

The division test uses `((x >> 16) & 255) + 1` as divisor. Three-input tests use `x + 257u` for the third input. The server used a 500 TPS target and a command sequence limit of 10 million. Short batches are sensitive to scheduling and RCON latency. In another run the optimized scale batch took 4.15 ms and the sum of squares took 66.20 ms. Whole-program gains depend on how much time the program spends in these kernels.

## Integer dot products with constant coefficients

The `vset` and `vdot` instructions require Minecraft 26.3. Both are separate mcasm instructions, outside a typed `compute` block.

```mcasm
api demo:project:
    vset 0, r0
    vset 1, r1
    vdot rax, r2, 0, 2, [1,2, -3,4]
    ret
```

`vset slot, src` copies one score into a private bank of 256 words. `vdot dst, row, first, width, [coefficients]` multiplies the consecutive words starting at `first` by the selected row and writes their sum modulo 2³². A row has `width` signed i32 coefficients. The example returns `r0 + 2*r1` for row 0 and `-3*r0 + 4*r1` for row 1.

* The bank is caller-clobbered. Initialize every input before use and reload it after calls. The bank is shared across invocations. The assembler reserves the score names `#vd0` through `#vd255`, `#vdok`, `#vdtmp` on `vm_regs`, the storage `std:vdot` and the generated function and provider paths under `std:vdot/`.
* The width must be positive and the last slot must be at most 255. Supply 1 to 4096 complete rows. The caller must supply a valid zero-based row index. The index register may alias the destination. A one-row table uses a direct provider reference.
* Dynamic dispatch selects a provider by row. A failing integer provider, including overflow of an individual product, causes that row to be recomputed with wrapping scoreboard operations. A successful zero never triggers this path. This differs from a single typed compute block, which always emits one command.

For the C compiler's selection rules and a reproducible measurement, see [LLVM constant integer reductions](compute-vector-dot.md).
