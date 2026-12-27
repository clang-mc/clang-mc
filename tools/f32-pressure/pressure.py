#!/usr/bin/env python3
"""Report hypothetical scalar f32 register pressure in LLVM IR or bitcode."""
from __future__ import annotations

import argparse
import hashlib
import json
import os
import shlex
import subprocess
import sys
import tempfile
from collections import Counter
from contextlib import nullcontext
from pathlib import Path

ROOT = Path(__file__).resolve().parent
MODES = ("eager", "fold", "delayed")
DEFAULT_SIZES = (2, 4, 8, 12, 16, 32)


def build(args, work: Path, log) -> Path:
    def config(*options: str) -> str:
        return subprocess.check_output([args.llvm_config, *options], text=True, stderr=log).strip()

    def flags(*options: str) -> list[str]:
        words = shlex.split(config(*options), posix=os.name != "nt")
        return [word.strip('"') for word in words]

    libs = ("core", "irreader", "support")
    binary = work / ("f32-pressure.exe" if os.name == "nt" else "f32-pressure")
    cxxflags = flags("--cxxflags")
    if not any(flag.startswith("-std=") for flag in cxxflags):
        cxxflags.append("-std=c++17")
    if config("--assertion-mode") == "OFF":
        cxxflags.append("-DNDEBUG")
    ldflags = flags("--ldflags")
    if any(f.upper().startswith(("-LIBPATH:", "/LIBPATH:")) for f in ldflags):
        # llvm-config emits MSVC linker options. Use absolute .lib paths
        # and the same dynamic CRT as the project's Windows build. This
        # project's --host-target may say "mcasm" even on Windows.
        ldflags = ["-fuse-ld=lld", "-fms-runtime-lib=dll"]
    # The compiler runs in the scratch directory, even for a relative --cxx.
    compiler = Path(args.cxx)
    command = [
        compiler.resolve() if compiler.is_file() else args.cxx,
        *cxxflags, "-O2", str(ROOT / "pressure.cpp"), "-o", str(binary),
        *ldflags, *flags("--libfiles", *libs), *flags("--system-libs", *libs),
    ]
    print(f"Building with {args.cxx} and LLVM {config('--version')}", file=log, flush=True)
    subprocess.run(command, cwd=work, check=True, stdout=log, stderr=log)
    return binary


def summary(functions: list[dict], mode: str, sizes: list[int]) -> dict:
    rows = [(f["name"], f[mode]) for f in functions]
    peaks = sorted(row["peak"] for _, row in rows)
    hist = Counter()
    for _, row in rows:
        for pressure, count in row["histogram"].items():
            hist[int(pressure)] += count
    points = sum(hist.values())
    percentiles = {}
    for q in (50, 90, 95, 99, 100):
        rank = (len(peaks) * q + 99) // 100
        percentiles["max" if q == 100 else f"p{q}"] = peaks[rank - 1] if peaks else None
    over = {}
    for n in sizes:
        count = sum(value for k, value in hist.items() if k > n)
        over[str(n)] = {
            "functions": sum(peak > n for peak in peaks),
            "points": count,
            "percent": round(100 * count / points, 2) if points else None,
        }
    return {
        "points": points,
        "peak": percentiles,
        "over": over,
        "max_call": max((row["peak_across"] for _, row in rows), default=0),
        "max_barrier": max((row["peak_barrier"] for _, row in rows), default=0),
        "live_call_fns": sum(row["peak_across"] > 0 for _, row in rows),
        "top": sorted(((row["peak"], name) for name, row in rows), reverse=True)[:8],
    }


def analyze(binary: Path, path: Path, sizes: list[int], log) -> dict:
    print(f"Analyzing {path}", file=log, flush=True)
    raw = json.loads(subprocess.check_output([binary, path], stderr=log))
    functions = raw["functions"]
    selected = [f for f in functions if f["arithmetic"]]
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(1024 * 1024), b""):
            digest.update(chunk)
    return {
        "input": str(path),
        "sha256": digest.hexdigest(),
        "llvm": raw["llvm"],
        "definitions": len(functions),
        "selected": len(selected),
        "summary": {mode: summary(selected, mode, sizes) for mode in MODES},
        "functions": functions,
    }


def self_test(binary: Path, log) -> None:
    data = analyze(binary, ROOT / "example.ll", [1, 2, 4], log)
    cases = {f["name"]: f for f in data["functions"]}

    def expect(actual, expected, label):
        if actual != expected:
            raise ValueError(f"{label}: expected {expected}, got {actual}")

    expect(cases["@tree"]["eager"]["histogram"],
           {"0": 1, "1": 1, "2": 1, "3": 1, "4": 1}, "unfolded tree")
    expect(cases["@tree"]["fold"]["histogram"], {"0": 1, "1": 1, "4": 1}, "leaf lifetimes")
    expect(cases["@tree"]["delayed"]["histogram"], {"0": 2, "1": 1}, "delayed arguments")
    expect(cases["@diamond"]["eager"]["peak"], 1, "edge-specific PHI uses")
    expect(cases["@loop"]["eager"]["histogram"], {"0": 1, "1": 1, "2": 5}, "backedge")
    for name in ("@call", "@store", "@shared", "@intrinsic"):
        expect(cases[name]["fold"]["folded"], 0, name)
    for mode in MODES:
        expect(cases["@call"][mode]["peak_across"], 1, "live through a call")
        expect(cases["@intrinsic"][mode]["peak_barrier"], 1, "intrinsic barrier")
        expect(cases["@intrinsic"][mode]["calls"], 0, "ordinary calls only")
    expect(cases["@unreachable"]["arithmetic"], 0, "dead block")
    expect(data["selected"], 7, "function filter")
    expect(data["summary"]["fold"]["over"]["4"]["functions"], 0, "capacity is inclusive")
    expect(data["summary"]["fold"]["over"]["2"]["points"], 1, "static point count")
    print("Self-test passed", file=log, flush=True)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("modules", type=Path, nargs="*", help="optimized .ll or .bc inputs")
    parser.add_argument("--llvm-config", default=os.getenv("LLVM_CONFIG", "llvm-config"))
    parser.add_argument("--cxx", default=os.getenv("CXX", "clang++"))
    parser.add_argument("--analyzer", type=Path, help="use a prebuilt pressure.cpp executable")
    parser.add_argument("--self-test", action="store_true", help="check example.ll before analysis")
    parser.add_argument("--capacity", type=int, action="append", help="register count (repeatable)")
    parser.add_argument("--summary-only", action="store_true", help="omit individual functions")
    parser.add_argument("-o", "--output", type=Path, help="write JSON here instead of stdout")
    parser.add_argument("--log", type=Path, help="write progress and compiler diagnostics here")
    args = parser.parse_args()
    if not args.modules and not args.self_test:
        parser.error("supply an LLVM module or --self-test")
    for module in args.modules:
        if not module.is_file():
            parser.error(f"expected an input file: {module}")
    sizes = sorted(set(args.capacity or DEFAULT_SIZES))
    if sizes[0] < 1:
        parser.error("capacities must be positive integers")
    inputs = [*args.modules, ROOT / "pressure.cpp", ROOT / "example.ll", Path(__file__)]
    if args.analyzer:
        inputs.append(args.analyzer)
    outputs = [p.resolve() for p in (args.log, args.output) if p]
    if len(set(outputs)) < len(outputs) or set(outputs).intersection(p.resolve() for p in inputs):
        parser.error("log and output must be distinct from each other and the inputs")

    report = {"capacities": sizes, "modules": []}
    with (args.log.open("w", encoding="utf-8") if args.log else nullcontext(sys.stderr)) as log:
        with tempfile.TemporaryDirectory(prefix="f32-pressure-") as work:
            binary = args.analyzer.resolve() if args.analyzer else build(args, Path(work), log)
            if args.self_test:
                self_test(binary, log)
                report["self_test"] = "passed"
            for path in args.modules:
                result = analyze(binary, path, sizes, log)
                if args.summary_only:
                    del result["functions"]
                report["modules"].append(result)
    text = json.dumps(report, ensure_ascii=False, indent=2)
    if args.output:
        args.output.write_text(text + "\n", encoding="utf-8")
    else:
        print(text)
    return 0


if __name__ == "__main__":
    try:
        sys.exit(main())
    except (OSError, ValueError, subprocess.CalledProcessError) as exc:
        sys.exit(f"f32-pressure: {exc}")
