#!/usr/bin/env python3
"""Profile the ABI v2 probes with McfInterp after normal scheduled initialization."""
import argparse
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parents[1]
BENCH = ROOT / "benchmark"
BUILD = ROOT / "build"
BIN = BUILD / "bin"
OUT = ROOT / "run/memory-profile"
SUFFIX = ".exe" if sys.platform == "win32" else ""


def compile_pack(work, name, flags, version="1.21.4"):
    asm = work / "probe.mcasm"
    with (OUT / (name + ".log")).open("wb") as log:
        def command(args):
            subprocess.run(args, cwd=work, stdout=log, stderr=subprocess.STDOUT,
                           timeout=120, check=True)

        command([BIN / ("clang" + SUFFIX), BENCH / "cases" / (name + ".c"),
                 "-target", "mcasm", "-S", "-O2", "-fdeclspec", "-nostdinc",
                 "-Xclang-mc", "--mc-version", "-Xclang-mc", version,
                 "-I", BUILD / "libc/include", "-I", BUILD / "include",
                 "-I", BUILD / "libmc/include", *flags, "-o", asm])
        command([BIN / ("clang-mc" + SUFFIX), asm, "-N", "abi", "-O2",
                 "--mc-version", version, "-B", "pack", "-o", "bench"])
    # Compiler-emitted static lists exclude library includes and loader padding.
    return sum(line.count(",") + 1 for line in asm.read_text(encoding="utf8").splitlines()
               if line.startswith("static "))


def measure(pack, cases):
    from mcasm_eval import Interpreter, Profiler, initialize, read_pack

    funcs, entries = read_pack(pack)
    for case, expected in cases.items():
        entry = "_ll_shared:bench_" + case
        if entry not in funcs:
            raise ValueError(f"Missing benchmark entry {entry} in {pack}")
        vm = Interpreter(funcs)
        initialize(vm, entries)
        if vm.score.get("rsp") != 16384:
            raise AssertionError("stack not restored after initialization")
        # CoreMark returns zero on success. A missing write must not pass on
        # the initial value of rax.
        vm.score.set("rax", ~expected)
        # Record the high-water mark through the scoreboard write interface.
        minimum = 16384
        assign = vm.score.set

        def track(player, value):
            nonlocal minimum
            result = assign(player, value)
            if player == "rsp":
                minimum = min(minimum, result)
            return result

        vm.score.set = track
        vm.profiler = Profiler(22_000_000)
        try:
            vm.run_top(entry, None)
        finally:
            vm.score.set = assign
        if vm.score.get("rax") != expected or vm.score.get("rsp") != 16384:
            raise AssertionError((case, vm.score.get("rax"), vm.score.get("rsp")))
        # Count each reached function body only once, including runtime helpers.
        yield case, {
            "rax": vm.score.get("rax"),
            "commands": vm.profiler.counter,
            "reached_body_lines": sum(len(funcs[n]) for n in vm.profiler.fn_entries),
            "peak_stack_slots": 16384 - minimum,
            "pack_static_slots": vm.score.get("shp") - 16384,
        }


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--interp", type=Path, help="McfInterp checkout")
    parser.add_argument("--mc-version", default="1.21.4", help="Minecraft version to target")
    args = parser.parse_args()
    if args.interp:
        os.environ["MCFINTERP_DIR"] = str(args.interp.resolve())
    sys.path.insert(0, str(ROOT / "tools"))
    OUT.mkdir(parents=True, exist_ok=True)
    summary = {"passed": False, "mc_version": args.mc_version, "packs": {}}
    packs = [
        ("memory_abi", ["-fno-builtin"], {"int": 2016, "copy": 102, "string": 64, "format": 18}),
        ("coremark_entry", ["-I", BENCH / "coremark_port", "-I", BENCH / "third_party/coremark",
                            "-DTOTAL_DATA_SIZE=2000", "-DPERFORMANCE_RUN=1", "-DITERATIONS=1"],
         {"coremark": 0}),
    ]
    try:
        for name, flags, cases in packs:
            with tempfile.TemporaryDirectory(dir=OUT) as dirname:
                work = Path(dirname)
                slots = compile_pack(work, name, flags, args.mc_version)
                summary["packs"][name] = {
                    "source_static_slots": slots,
                    "cases": dict(measure(work / "pack", cases)),
                }
        summary["passed"] = True
    finally:
        (OUT / "summary.json").write_text(json.dumps(summary, indent=2), encoding="utf8")
    print(json.dumps(summary))


if __name__ == "__main__":
    main()
