# Compatible datapacks

Run `clang hello.c` with the project's Mcasm Clang and matching `clang-mc` in the same `bin` directory. The driver finds the bundled headers and produces `a.zip`. Place it in the world's `datapacks` folder before opening the world. Run `/reload` with a player online to see startup messages.

| Input | Automatic range | Single release |
| --- | --- | --- |
| C | `clang hello.c` | `clang -Xclang-mc --mc-version -Xclang-mc 26.3 hello.c` |
| Assembly | `clang-mc -N demo hello.mcasm` | `clang-mc -N demo --mc-version 26.3 hello.mcasm` |

## Choosing a range

The linker starts at 1.21.4. Native dialogs require 1.21.6. Stopwatch commands, the bundled scheduler and the monotonic clock require 1.21.11. A known requirement raises the lower bound automatically. An explicit target below that requirement reports an error. The highest supported release is [26.3](https://www.minecraft.net/en-us/article/minecraft-java-edition-26-3).

A constant `scanf` or `vscanf` selector such as `SCANF_BUFFER` or `SCANF_SIGN(0, 300, 0, 0)` omits the dialog reader. A dynamic selector retains it. A nonconstant coordinate can also prevent Clang from proving the mode constant. Check the emitted assembly for `std:input/dialog_open` when investigating an unexpected minimum version.

The range covers the bundled runtime on supported releases. Check arbitrary inline commands, dynamically constructed resource names and additional content against each version you ship. Install a pack containing dialogs before server startup so the game can register its dialog resources. For custom data, files provided through `-D` override bundled paths. In automatic mode the linker sets the version fields in `pack.mcmeta` and preserves descriptions and unrelated sections. Use an explicit version to supply your own `overlays` or take full control of the metadata.

A tag entry marked `"required": false` leaves the minimum version unchanged. For example, a reference to `std:sched/start` links the scheduler and adds its tick handlers only on 1.21.11 and later. In a pack that also targets older releases, you may see an empty legacy overlay entry. This lets old readers parse the range fields even when all file changes apply to newer releases.

For an explicit target, the linker follows the root `data/` tree and the custom overlays active for that release, in declaration order. It preserves the other directories in the ZIP. For example, [26.2](https://www.minecraft.net/en-us/article/minecraft-java-edition-26-2) uses format `107.1`, so `"max_format": [107, 0]` excludes it while `"max_format": 107` includes it. Give the root metadata file its canonical name `pack.mcmeta`. The linker normalizes case variants and rejects duplicates. It copies binary files such as `pack.png` unchanged.

## Runtime selection

With an explicit 26.3 target, `clang -O2 -Xclang-mc --mc-version -Xclang-mc 26.3 demo.c` can select [compute blocks](mcasm-compute.md) for integer, mixed numeric and packed byte expressions. LLVM can keep a wrapping operation on the scoreboard and feed its result to a block. Automatic compatibility builds retain the software math implementations. Writing a live `compute` block explicitly raises the minimum pack version to 26.3.

The 26.3 runtime accelerates `fabsf`, `sqrtf`, `sinf`, `cosf`, `tanf`, `expf`, `powf`, `fmodf`, `floorf`, `ceilf`, `truncf` and `roundf` from `<math.h>`. The C trigonometric functions use argument reduction and polynomials. The slot operations in `<mcfpu.h>` expose Minecraft's own approximations and share scratch storage. Read the result before calling other code that uses the same slots. A failed native computation can write zero to storage.

Whole-program LTO links the bundled libc bitcode before assembling the datapack. Accelerating the standard math calls with `-flto` requires an Mcasm Clang and `opt` that support the `mcasm-compute-math` pass. Use `clang -###` with the same build arguments to check the selected pipeline.

The program is compiled once. Each release with resource changes inherits its predecessor's runtime. With optimizations enabled, the linker follows references separately for each version. For example, older signs need JSON decoding helpers that later versions can omit.

Files identical across all profiles live in `data/`. Each other file is stored once per contiguous range of identical contents in `clang_mc_<first>_<last>/data/`. Overlays cannot delete a base file. Keeping version-specific files out of the root lets later releases omit obsolete helpers. All matching entries apply. At most one overlay replaces a given path, including the load or tick hook for optional dependencies. If the reachable runtime is identical for every version, the metadata needs no overlays.

See the [official pack metadata rules](https://www.minecraft.net/en-us/article/minecraft-java-edition-1-21-9) for the legacy and current range fields. To add a release, update `src/cpp/builder/RuntimePack.h`, include any changed assets and extend `tests/run_input_tests.py`. The test expands the default pack at each supported release and compares the effective `data/std/` tree to an explicit build. Run `python tests/run_sched_tests.py` to check command detection and tick registration.
