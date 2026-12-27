"""Use McfInterp to replay one real Loom session, verifying every returned ID."""

import hashlib
import json
import sys
from collections import Counter
from pathlib import Path

from benchlib import ROOT, main, options


def profile(args, log, report):
    sys.path.insert(0, str(ROOT / "tools"))
    from mcasm_eval import Profiler, load_vm

    raw = json.loads(args.trace.read_text(encoding="utf8"))
    report["pack_sha256"] = hashlib.sha256(args.pack.read_bytes()).hexdigest()
    if not raw["ok"] or report["pack_sha256"] != raw["pack_sha256"]:
        raise ValueError("Supply the successful bench_loom.py trace for this exact benchmark zip")
    run = next(
        s
        for s in raw["samples"]
        if s["question"] == args.question and (not raw.get("paired") or s["tiled"] == args.tiles)
    )
    vm = load_vm(args.pack)
    if raw.get("paired"):
        vm.score.set("r0", int(args.tiles))
        vm.run_top("_ll_shared:loom_backend", None)
        assert vm.score.get("rax") == int(args.tiles)
    # Count the emitted helpers by what they do. Their generated names are not an ABI.
    providers, bind, loads, stores, keys, values = set(), set(), set(), set(), set(), set()
    for name, body in vm.funcs.items():
        # The compiler appends "return 1" to generated inline macro functions.
        if not body or not body[0].macro or any(ins.raw != "return 1" for ins in body[1:]):
            continue
        line = body[0].raw
        if "compute default integer tiny:row/" in line:
            providers.add(name)
        elif "compute default integer tiny:key/" in line:
            keys.add(name)
        elif "compute default integer tiny:value/" in line:
            values.add(name)
        elif "scoreboard players set #v$(" in line and " tiny_vector " in line:
            bind.add(name)
        elif "data get storage std:vm heap[$(" in line:
            loads.add(name)
        elif "storage std:vm heap[$(" in line:
            stores.add(name)
    if not (providers and bind and loads and stores):
        raise ValueError("The helper layout changed. Re-check the operation counts.")
    report["question"] = args.question
    rows = report["steps"] = []
    totals = Counter()
    phase = "prompt"
    for s in run["steps"] + [{"name": "release", "inputs": [], "id": 0}]:
        name = s["name"]
        if name not in ("start", "push", "first", "next", "calc", "reply", "release"):
            raise ValueError(name)
        if name == "first":
            phase = "call"
        elif name == "reply":
            phase = "answer"
        for i, x in enumerate(s["inputs"]):
            vm.score.set("r" + str(i), x)
        vm.score.set("rax", -1618033988)
        vm.profiler = Profiler(10_000_000)
        vm.run_top("_ll_shared:loom_" + name, None)
        y = vm.score.get("rax")
        assert y == s["id"] and vm.score.get("rsp") == 16384, (name, y, s["id"])
        calls = vm.profiler.fn_entries
        counts = {
            "commands": vm.profiler.counter,
            "provider_rows": sum(calls[k] for k in providers),
            "key_dots": sum(calls[k] for k in keys),
            "value_dots": sum(calls[k] for k in values),
            "vector_writes": sum(calls[k] for k in bind),
            "heap_loads": sum(calls[k] for k in loads),
            "heap_stores": sum(calls[k] for k in stores),
        }
        row = {"name": name, "id": y, "phase": phase, "inputs": s["inputs"], **counts}
        print(row, file=log, flush=True)
        rows.append(row)
        totals.update(counts)
    assert all(x.startswith(("stopwatch restart ", "stopwatch query ")) for x in vm.host.commands)
    report["summary"] = {
        "steps": len(rows),
        "totals": totals,
        "next_token_commands": {
            p: [s["commands"] for s in rows if s["name"] == "next" and s["phase"] == p and s["id"] > 0]
            for p in ("call", "answer")
        },
    }


if __name__ == "__main__":
    parser = options()
    parser.add_argument("--trace", required=True, type=Path)
    parser.add_argument("--question", default="8 x 8")
    parser.add_argument("--tiles", action="store_true", help="Select the tiled half of a paired run")
    main(parser.parse_args(), profile)
