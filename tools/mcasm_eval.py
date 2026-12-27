"""Bootstrap clang-mc datapacks for tests and benchmarks using McfInterp."""
from __future__ import annotations

import json
import os
from pathlib import Path
import sys

_CHECKOUT = Path(os.environ.get("MCFINTERP_DIR", Path(__file__).resolve().parents[2] / "McfInterp"))
if not (_CHECKOUT / "src" / "vm.py").is_file():
    raise SystemExit(
        f"McfInterp checkout missing at {_CHECKOUT}. Set MCFINTERP_DIR to a checkout of "
        "https://github.com/clang-mc/McfInterp (revision in .github/workflows/build.yml)."
    )

sys.path.insert(0, str(_CHECKOUT.resolve()))
from src import Interpreter, load_all, resolve_root
from src.evaluator import Profiler, RecordingHost


def read_pack(path: Path):
    """Load once so multiple trials can use the same code with independent VMs."""
    root = Path(resolve_root(str(path)))
    funcs = load_all(root)
    tag = json.loads((root / "data/minecraft/tags/function/load.json").read_text(encoding="utf8"))
    entries = []
    for ref in tag["values"]:
        name = ref if isinstance(ref, str) else ref["id"]
        if name not in funcs:
            if isinstance(ref, dict) and not ref.get("required", True):
                continue
            raise ValueError(f"Missing load function {name} in {path}")
        entries.append(name)
    return funcs, entries


def initialize(vm: Interpreter, entries: list[str], *, start_profiler: Profiler | None = None):
    """Honor Builder's load protocol. McfInterp executes immediate commands but ignores schedule."""
    vm.profiler = None
    vm.host = RecordingHost()
    scheduled = []
    for entry in entries:
        vm.run_top(entry, None)
        for instr in vm.funcs[entry]:
            if instr.head == "schedule":
                args = instr.argv
                if len(args) != 4 or args[1] != "function" or args[3] not in ("1t", "2t"):
                    raise ValueError(f"Unexpected load schedule: {instr.raw}")
                scheduled.append((args[3], args[2]))
    if ("1t", "std:init_vm") not in scheduled:
        raise ValueError(f"Missing scheduled VM initialization: {scheduled}")
    if start_profiler is not None and sum(t == "2t" for t, _ in scheduled) != 1:
        raise ValueError(f"Expected one scheduled program start: {scheduled}")
    for tick, name in sorted(scheduled, key=lambda step: step[0]):
        if name not in vm.funcs:
            raise ValueError(f"Missing scheduled function {name}")
        if tick == "2t":
            vm.profiler = start_profiler
        vm.run_top(name, None)


def load_vm(path: Path, *, start_profiler: Profiler | None = None) -> Interpreter:
    funcs, entries = read_pack(path)
    vm = Interpreter(funcs)
    initialize(vm, entries, start_profiler=start_profiler)
    return vm
