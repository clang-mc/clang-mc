#!/usr/bin/env python3
"""Profile an exported clang-mc entry and repeated argument pairs with McfInterp."""
import argparse
from collections import Counter
import json
import os
from pathlib import Path
import sys


DEFAULT_TARGETS = (
    "a:c", "a:d", "a:e", "a:oj",
    "a:main/__muldi3", "a:main/__muldf3", "a:main/malloc",
)


def profile(pack, entry, targets):
    from mcasm_eval import Profiler, load_vm

    vm = load_vm(pack)
    if entry not in vm.funcs:
        raise ValueError(f"Entry {entry} not found in {pack}")
    pairs = {name: Counter() for name in targets}

    class Arguments(Profiler):
        def on_enter(self, name):
            super().on_enter(name)
            if name in pairs:
                pairs[name][vm.score.get("r0"), vm.score.get("r1")] += 1

    vm.host.commands.clear()
    vm.profiler = Arguments()
    result = vm.run_top(entry, None)
    return {
        "entry": entry, "return": result, "rax": vm.score.get("rax"),
        "commands": vm.profiler.counter, "external": vm.host.commands,
        "entries": dict(vm.profiler.fn_entries.most_common()),
        "arguments": {
            name: {"calls": sum(counts.values()), "distinct": len(counts),
                   "top": counts.most_common(3)}
            for name, counts in pairs.items()
        },
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("pack", type=Path, help="datapack zip or directory")
    parser.add_argument("targets", nargs="*", help="functions to sample at entry")
    parser.add_argument("--entry", default="_ll_shared:foo")
    parser.add_argument("--interp", type=Path, help="McfInterp checkout")
    parser.add_argument("--json", type=Path, help="save machine-readable results")
    args = parser.parse_intermixed_args()
    if args.interp:
        os.environ["MCFINTERP_DIR"] = str(args.interp.resolve())
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    report = profile(args.pack, args.entry, args.targets or DEFAULT_TARGETS)
    if args.json:
        args.json.write_text(json.dumps(report, indent=2) + "\n", encoding="utf8")
    print(f"{args.entry} return: {report['return']}  rax: {report['rax']}  "
          f"instruction count: {report['commands']}")
    print("Most frequently entered functions:")
    for name, count in list(report["entries"].items())[:15]:
        print(f"  {name}: {count}")
    if report["external"]:
        print(f"External commands ({len(report['external'])}), first 5:")
        for line in report["external"][:5]:
            print(f"  {line}")
    for name, stats in report["arguments"].items():
        calls, unique = stats["calls"], stats["distinct"]
        if not calls:
            print(f"{name}: 0 calls")
            continue
        hit = 100 * (calls - unique) / calls
        print(f"{name}: {calls} calls, {unique} distinct arg-pairs, "
              f"potential-memo-hit-rate={hit:.1f}%")
        print("    top repeats:", stats["top"])


if __name__ == "__main__":
    main()
