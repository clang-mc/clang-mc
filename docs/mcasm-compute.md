# Compute blocks

One live block emits one Minecraft 26.3 `compute` command with a single integer score as its result. For example, the following code divides two signed scores and clips the quotient to a byte.

```mcasm
api demo:clip:
    compute rax {
        sdiv %0, r0, r1
        max %1, %0, 0
        min %2, %1, 255
        yield %2
    }
    ret
```

Inputs are 32-bit register values, integer literals, finite single-precision literals such as `0.25f`, or previously defined local values. Each `%N` has a single definition and is scoped to one block. The last line must yield one integer local. All register reads precede the write, so a destination may also be an input. There is no memory access, call, inline command or control transfer inside a block.

| Inputs | Operations |
| --- | --- |
| Two integers or two floats | `add`, `sub`, `mul`, `min`, `max`, `pow` |
| Integer or float | `abs` |
| Two integers | `sdiv`, `srem` truncate toward zero. `floor_div`, `floor_mod` use floor division like scoreboard `div`, `rem`. |
| Two floats | `fdiv`, `frem` |
| One float | `sqrt`, `sin`, `cos`, `ceil`, `floor`, `round`, `truncate` |
| Conversion | `from_int` converts a signed score to float. `from_float` truncates toward zero to produce an integer. |

Conversions are numeric. A score containing the binary representation of an IEEE float cannot be passed to `from_int` to recover that float. Native rounding, trigonometric approximations and failure behavior apply. In particular, checked integer overflow or division by zero can cancel evaluation and store zero. Keep operands in range when wrapping arithmetic is required.

Repeated references to a local expand to repeated provider subtrees. A block is limited to 64 operation levels and 4096 expanded operations per local. A long expression can cost more time than a few scoreboard commands despite counting as one command.

## Generating blocks from C

Use matching Mcasm builds of Clang and clang-mc. For example, compile the following function with `clang -target mcasm -O2 -S -Xclang-mc --mc-version -Xclang-mc 26.3 clip.c -o clip.mcasm`.

```c
int clip(int x, int y) {
    int q = x / y;
    return q < 0 ? 0 : q > 255 ? 255 : q;
}
```

The target combines expressions before software float and vector legalization. It considers signed arithmetic with known bounds or LLVM signed no-wrap facts, shifted bit fields, min/max, division, conversions and bounded float arithmetic. It can also lower packed four-byte unsigned saturating add/subtract, min/max and widening dot products. These operate on four lanes within one 32-bit score. The target still has scalar registers.

Automatic selection requires an explicit 26.3 or newer target and an optimized backend at `-O2` or higher. Both direct compilation and the final LTO backend support it. For standalone `llc`, use `-mtriple=mcasm -O2 -mcasm-compute-blocks`. A hand-written block requires 26.3 even at `-O0`. Automatic pack selection raises its minimum version as needed. An explicitly older target rejects it.

Run `python tests/run_compute_tests.py` for assembly, diagnostics and runtime tests. With the matching Clang, llvm-link and opt in `build/bin`, run `python tests/run_llvm_compute_tests.py` for end-to-end C, LTO and legacy pack checks.

## Measuring the effect

The table shows one local run on a 26.3 Fabric server with Java 25. Each cell is the median wall time of six batches following three warm-ups. Both versions ran in the same pack, alternating which ran first. Each batch includes one loopback RCON round trip, the loop and calls. The two versions produced identical checksums for all 90 batch pairs.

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
