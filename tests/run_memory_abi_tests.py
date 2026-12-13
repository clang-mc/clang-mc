#!/usr/bin/env python3
"""Compile the Mcasm memory matrix. Optionally compare datapacks with native C."""
import argparse
import json
import subprocess
import sys
import tempfile
import time
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
BUILD = ROOT / "build"
CLANG = BUILD / "bin" / ("clang.exe" if sys.platform == "win32" else "clang")
ABI = ROOT / "tests/cases/memory_abi_v2.c"
DIFF = ROOT / "tests/memory_abi/differential.c"
ALLOC = DIFF.with_name("allocation_strings.c")
INLINE = DIFF.with_name("inline_memory.c")
LENGTHS = [*range(34), 63, 64, 65]
FLAGS = ["-target", "mcasm", "-fdeclspec", "-nostdinc"]
for directory in ("include", "libmc/include", "libc/include"):
    FLAGS.extend(["-I", BUILD / directory])


def matrix(align):
    lines = ["#if __MCASM_ABI_VERSION__ != 2", "#error incompatible Mcasm ABI", "#endif",
             "extern void consume(void *);"]
    for i, n in enumerate(LENGTHS):
        # All lengths include both constant and run-time fills. In particular,
        # the seven-byte zero initializer used to hang legalization at -O0.
        lines.append(f"""void test_{n}(unsigned char *p, int c) {{
    _Alignas({align}) unsigned char buf[{max(1, n)}] = {{0}};
    consume(buf);
    __builtin_memset(buf, c, {n});
    consume(buf);
    __builtin_memcpy(buf, p + {i % 4}, {n});
    consume(buf);
    __builtin_memset(p + {i % 4}, {(0, 1, 127, 128, 255)[i % 5]}, {n});
}}""")
    return "\n".join(lines)


def interpret(directory, interp):
    sys.path.insert(0, str(interp.resolve()))
    from src.evaluator import Profiler, RecordingHost
    from src.loader import load_all
    from src.vm import Interpreter

    pack = directory / "pack"
    with zipfile.ZipFile(directory / "test.zip") as archive:
        archive.extractall(pack)
    funcs = load_all(pack)
    tag = json.loads((pack / "data/minecraft/tags/function/load.json").read_text())
    load = funcs[tag["values"][0]]
    # McfInterp does not implement schedule. Run the generated init, static
    # loader and start in their scheduled order, with no synthetic VM seed.
    steps = [cmd.argv[2] for cmd in load if cmd.head == "schedule"]
    if len(steps) < 3 or steps[0] != "std:init_vm":
        raise AssertionError(steps)
    vm = Interpreter(funcs)
    vm.host = RecordingHost()
    for step in steps[:-1]:
        vm.run_top(step, None)
    vm.profiler = Profiler(10_000_000)
    vm.run_top(steps[-1], None)
    if vm.host.commands or vm.score.get("rsp") != 16384:
        raise AssertionError((vm.host.commands[:3], vm.score.get("rsp")))
    return vm.score.get("rax"), vm.profiler.counter


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--interp", type=Path, help="McfInterp checkout for differential execution")
    parser.add_argument("--host-cc", default="clang", help="native compiler supporting Clang flags")
    parser.add_argument("--lto", action="store_true", help="also test the bundled LLVM linker and bitcode")
    args = parser.parse_args()
    if args.lto and not args.interp:
        parser.error("--lto requires --interp")
    logs = ROOT / "run/memory-abi"
    logs.mkdir(parents=True, exist_ok=True)
    report = {"passed": False, "checks": []}

    def run(name, cmd, cwd, timeout=10):
        start = time.monotonic()
        log = logs / (name + ".log")
        with log.open("wb") as stream:
            subprocess.run(cmd, cwd=cwd, stdout=stream, stderr=subprocess.STDOUT,
                           timeout=timeout, check=True)
        report["checks"].append({"name": name, "seconds": round(time.monotonic() - start, 3)})
        return log

    try:
        with tempfile.TemporaryDirectory(dir=logs) as temp:
            work = Path(temp)
            for align in (1, 2, 4, 8):
                source = work / "matrix.c"
                source.write_text(matrix(align), encoding="utf-8")
                for opt in range(4):
                    run(f"align{align}-O{opt}", [CLANG, *FLAGS, "-S", f"-O{opt}", "-mllvm",
                        "-verify-machineinstrs", source, "-o", "matrix.mcasm"], work)

            if args.interp:
                native = work / ("native.exe" if sys.platform == "win32" else "native")

                def reference(source):
                    label = source.stem
                    run(label + "-host", [args.host_cc, source, "-O2", "-DHOST", "-o", native], work, 30)
                    return int(run(label + "-reference", [native], work).read_text().strip())

                expected = report["reference"] = reference(DIFF)
                alloc = report["allocation_reference"] = reference(ALLOC)
                modes = (0, 1, 2, 3, "lto") if args.lto else (0, 1, 2, 3)
                # The slot allocators overwrite rax. Check that a live malloc
                # result survives both a precompiled call and LTO inlining.
                slot_modes = (2, "lto") if args.lto else (2,)
                for source, oracle, options in (
                    (ABI, 0, modes),
                    (DIFF, expected, modes),
                    (ALLOC, alloc, modes),
                    (INLINE, 0, modes),
                    (ABI.parent / "libmc_nbt_heap_probe.c", 0, slot_modes),
                    (ABI.parent / "libmc_mcf_release_probe.c", 0, slot_modes),
                ):
                    for opt in options:
                        name = f"{source.stem}-{opt}"
                        dest = work / name
                        dest.mkdir()
                        flags = ["-O2", "-flto"] if opt == "lto" else [f"-O{opt}"]
                        if source == ALLOC:
                            flags.append("-fno-builtin")
                        run(name, [CLANG, *FLAGS, *flags, source, "-Xclang-mc=-N",
                            "-Xclang-mc=abi", "-Xclang-mc=--mc-version", "-Xclang-mc=1.21.4",
                            "-o", "test.zip"], dest, 90)
                        result, count = interpret(dest, args.interp)
                        report["checks"][-1].update(rax=result, commands=count)
                        if result != oracle:
                            raise AssertionError(f"{name} returned {result}, expected {oracle}")
            report["passed"] = True
    finally:
        (logs / "summary.json").write_text(json.dumps(report, indent=2), encoding="utf-8")
    print(f"PASS {len(report['checks'])} memory ABI checks")


if __name__ == "__main__":
    main()
