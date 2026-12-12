# Mcasm C ABI v2

C uses little-endian ILP32. A data pointer is a byte address into the VM. A raw
Mcasm memory operand, static symbol, rsp or shp is a **slot index**. One slot
holds four consecutive bytes, starting in the least significant bits. The
same bytes must be observable through all access widths, including memcpy.

| Slot interval (end excluded) | Use |
| --- | --- |
| [0, 1) | null |
| [1, 0x4000) | downward-growing stack, initial rsp = 16384 |
| [0x4000, 0x20000) | static data, including padding |
| [0x20000, 0x800000) | allocator metadata and payload |

The ABI marker is `cabi 2`. Clang predefines `__MCASM_ABI_VERSION__` and embeds
the `mcasm-c-abi` module flag in bitcode. Rebuild all C inputs and runtime
libraries together. Unmarked legacy C files cannot be distinguished reliably
from handwritten Mcasm. Pure assembly programs retain the old slot layout.

Use byte offsets for C fields, GEP, data relocations and pointer arithmetic.
For raw assembly divide a data address by four to locate its slot and take
its remainder modulo four to locate the lane. Function pointers are opaque
MOVD identifiers with zero reserved for null. A register or stack argument
word carries 32 bits. The first eight words use r0 through r7. The in-memory
argument area advances in four-byte units, including the varargs save area.

## Linking and migration

- Use the LLVM revision in `.github/actions/setup-mcasm-clang/action.yml`.
  Run `bash ./build_compiler-rt.sh`, `bash ./build_libc.sh`,
  `bash ./build_libmc.sh` and `bash ./build_crt.sh` in `src/resources`, then
  `xmake` at the project root. Recompile all C translation units.
- A single ABI directive enables the C partition for the entire pack.
  A raw `static s "abc"` still allocates one slot per character and a terminator.
  The C representation occupies one slot with value `0x00636261`.
- A declaration such as `static pair align 8 [1,2]` requests byte alignment.
  The loader places every object's slots before invoking any `cinit` blocks.
  Relocations add byte offsets to data addresses or use `movd` for functions.
- Use `-fdeclspec` and matched `dllimport` / `dllexport` declarations for
  cross-file calls, or `-flto` with the matching bundled runtime bitcode.

## Reproducing the checks

`python tests/run_memory_abi_tests.py` runs 16 machine-verified compilations
with a ten-second timeout per invocation. It covers lengths 0–33 and 63–65,
alignments 1/2/4/8, constant and variable fills and copies at O0 through O3.
Pass `--interp <McfInterp checkout> --host-cc <native clang> --lto` to also
run the ABI and differential programs. The native and target checksums must
match. The NBT and string probes also exercise object lifetimes with the
precompiled runtime and with LTO. Inline commands calling a helper that
overwrites `rax` must declare that clobber, even if the template copies its
result to an `"=r"` output. The report is in `run/memory-abi/summary.json`.

Use `python tests/run_datapack_tests.py --case memory_abi_v2` on a dedicated
1.21.4 Fabric test server. The two fixtures expect `rax = 0` and `rsp = 16384`.
The scanf fixture keeps the original seven-byte zero initialization.

## Cost sample

Compile `benchmark/cases/memory_abi.c` with Clang `-target mcasm -S -O2
-fdeclspec -fno-builtin` and assemble with `clang-mc -O2`. After normal
initialization, profile each `_ll_shared:bench_*` entry independently in
McfInterp. Counts exclude VM startup and static loading.

| Export | Expected rax | Previous local toolchain | ABI v2 |
| --- | ---: | ---: | ---: |
| `bench_int` | 2016 | 1226 | 1425 |
| `bench_copy` | 102 | 1692 | 1840 |
| `bench_string` | 64 | 4177 | 2233 |
| `bench_format` | 18 | 5913 | 7051 |

The probe's own static data went from 468 slots to 120, excluding library
includes. These command counts compare local builds with different compiler
and library revisions. They are specific to these four inputs. Address
conversion and partial-slot updates add work. The zero-byte test used by
several string functions avoids a general bitwise helper on this target.
