"""Compare the pretrained bidirectional GRU with a fixed-point port."""

import statistics
import sys
import time

import numpy as np
from benchlib import ROOT, main, options, server
from weights import gru_weights, lamp_inputs

ON = "turn on the led"
OFF = "turn off the led"
MOTOR = "turn on the motor"


def reference(params, ids, number):
    def sigmoid(x):
        return 1 / (1 + np.exp(-x))

    states = []
    for suffix, words in [("", ids), ("_REV", reversed(ids))]:

        def layer(name, v, suffix=suffix):
            return (
                params["GRU_W_" + name + suffix].reshape(288, -1) @ v + params["GRU_B_" + name + suffix]
            )

        h = np.zeros(96, dtype=np.float32)
        for token in words:
            ix = layer("IH", params["EMBED_W"].reshape(118, 32)[token])
            hx = layer("HH", h)
            r, z = np.split(sigmoid(ix[:192] + hx[:192]), 2)
            h = (1 - z) * np.tanh(ix[192:] + r * hx[192:]) + z * h
        states.append(h)
    h = np.concatenate(states)

    def head(prefix, v):
        return params[prefix + "_W"].reshape(-1, len(v)) @ v + params[prefix + "_B"]

    action, target = (int(head(k, h).argmax()) for k in ("ACTION", "TARGET"))
    value = sigmoid(head("VALUE", np.r_[h, max(0, number) / 180.0, number >= 0]))
    return 10 * (action + 1) + target + 1, float(value[0])


def cases(root, texts):
    params = gru_weights(root)
    for text in texts:
        ids, regs = lamp_inputs(root, text)
        code, value = reference(params, ids, regs[3])
        yield {"text": text, "ids": ids, "regs": regs, "reference": code, "value": value}


def offline(args, log, report):
    sys.path.insert(0, str(ROOT / "tools"))
    from mcasm_eval import Profiler, load_vm

    vm = load_vm(args.pack)
    report["summary"] = []
    for item in cases(args.models, [ON, OFF, MOTOR]):
        for i, x in enumerate(item["regs"]):
            vm.score.set("r" + str(i), x)
        vm.profiler = Profiler(10_000_000)
        vm.run_top("_ll_shared:lamp_plan", None)
        code, cmds = vm.score.get("rax"), vm.profiler.counter
        vm.run_top("_ll_shared:lamp_value", None)
        value = vm.score.get("rax")
        stats = {
            "text": item["text"],
            "code": code,
            "expected": item["reference"],
            "commands": cmds,
            "value": value,
            "reference_value": item["value"],
        }
        report["summary"].append(stats)
        print(stats, file=log, flush=True)
        assert vm.score.get("rsp") == 16384
        assert code == item["reference"] and abs(value / 1024 - item["value"]) < 0.01


def live(args, log, report):
    trials = report["calls"] = []
    prefix = "execute positioned 0 100 0 run "
    with server(args, log, report) as c:

        def check(block):
            c.set("matches", -1, "tinybench")
            c.cmd("execute store success score matches tinybench run execute if block " + block)
            assert c.get("matches", "tinybench") == 1, block

        c.cmd("forceload add 0 0")
        time.sleep(0.65)
        c.cmd("setblock 0 98 0 minecraft:gold_block")
        c.cmd("setblock 0 100 0 minecraft:redstone_lamp")
        check("0 100 0 minecraft:redstone_lamp[lit=false]")
        for row in cases(args.models, [ON, MOTOR, OFF] + [ON, OFF] * args.rounds):
            results = {}
            order = ([0, 1] if (max(0, len(trials) - 3) // 2) % 2 else [1, 0]) if args.paired else [1]
            for mode in order:
                if args.paired:
                    assert c.invoke("lamp_backend", mode) == mode
                c.set("us", -1, "tinybench")
                code = c.invoke("lamp_plan", *row["regs"])
                us = c.get("us", "tinybench")
                value = c.invoke("lamp_value")
                results[mode] = (code, value, us)
            if args.paired:
                assert results[0][:2] == results[1][:2]
                row.update(plain_us=results[0][2], factor=results[0][2] / results[1][2], order=order)
            code, value, us = results[1]
            row.update(code=code, us=us, value_q10=value)
            trials.append(row)
            assert us > 0 and code == row["reference"]
            assert abs(value / 1024 - row["value"]) < 0.01
            if row["text"] in [ON, OFF]:
                want = row["text"] == ON
                assert code == (11 if want else 21)
                check("0 100 0 minecraft:redstone_lamp[lit=" + str(not want).lower() + "]")
                changed = c.invoke("lamp_apply", code, prefix=prefix)
                assert changed == 1
                row["action_us"] = c.get("action", "tinybench")
                check("0 99 0 minecraft:" + ("redstone_block" if want else "air"))
                time.sleep(0.45)
                check("0 100 0 minecraft:redstone_lamp[lit=" + str(want).lower() + "]")
                row.update(lit=want)
                assert c.invoke("lamp_apply", code, prefix=prefix) == -1
            else:
                assert code == 12 and c.invoke("lamp_apply", code, prefix=prefix) == -2
                check("0 100 0 minecraft:redstone_lamp[lit=true]")
        assert c.invoke("lamp_plan", 127, 0, 0, -1) == -1
        assert c.invoke("lamp_plan", *lamp_inputs(args.models, "do not turn on the led")[1]) == -1
        assert c.invoke("lamp_apply", 11, prefix=prefix) == -1
        check("0 100 0 minecraft:redstone_lamp[lit=false]")
    report["summary"] = {
        s: statistics.median(t["us"] for t in trials[3:] if t["text"] == s) for s in (ON, OFF)
    }
    if args.paired:
        report["summary"] = {
            "median_provider_us": statistics.median(t["us"] for t in trials[3:]),
            "median_plain_us": statistics.median(t["plain_us"] for t in trials[3:]),
            "paired_speedup": statistics.median(t["factor"] for t in trials[3:]),
            "wins": sum(t["factor"] > 1 for t in trials[3:]),
            "pairs": len(trials) - 3,
        }


def compare_compiler(args, log, report):
    """Three inference paths in the same JVM. No block changes during timing."""
    calls = report["calls"] = []
    modes = ["scalar", "auto", "manual"]
    with server(args, log, report) as c:
        for i, row in enumerate(cases(args.models, [ON, OFF, MOTOR] * (args.rounds + 1))):
            # Rotate the starting mode for each prompt and reverse alternate rounds.
            k = (i + i // 3) % 3
            order = modes[k:] + modes[:k]
            if (i // 3) % 2:
                order.reverse()
            row.update(order=order, us={})
            for mode in order:
                c.set("us", -1, "tinybench")
                code = c.invoke(mode + "_lamp_plan", *row["regs"])
                us = c.get("us", "tinybench")
                value = c.invoke(mode + "_lamp_value")
                assert us > 0 and code == row["reference"]
                assert abs(value / 1024 - row["value"]) < 0.01
                assert row.setdefault("value_q10", value) == value
                row["us"][mode] = us
            calls.append(row)
    samples = [row["us"] for row in calls[3:]]
    report["summary"] = {
        "pairs": len(samples),
        "median_us": {m: statistics.median(t[m] for t in samples) for m in modes},
        "paired_speedup": {
            m: statistics.median(t["scalar"] / t[m] for t in samples) for m in ("auto", "manual")
        },
        "auto_wins_over_manual": sum(t["auto"] < t["manual"] for t in samples),
    }


if __name__ == "__main__":
    p = options()
    p.add_argument("--models", required=True)
    p.add_argument("--paired", action="store_true")
    p.add_argument("--compare-compiler", action="store_true")
    a = p.parse_args()
    if a.compare_compiler and (not a.jar or a.paired):
        p.error("--compare-compiler requires --jar and a three-way pack instead of --paired")
    main(a, compare_compiler if a.compare_compiler else live if a.jar else offline)
