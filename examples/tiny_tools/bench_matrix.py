"""Run the same dense products in McfInterp or time them with Minecraft's stopwatch."""

import random
import statistics
import struct
import sys

from benchlib import ROOT, main, options, server


def reference(n, integer):
    a = [(i * 13 + i // 7 + 3) % 23 - 11 for i in range(n * n)]
    b = [(i * 17 + i // 3 + 5) % 29 - 14 for i in range(n * n)]
    out = []
    h = 17
    for i in range(n):
        for j in range(n):
            val = sum(a[i * n + k] * b[j * n + k] for k in range(n))
            bits = val if integer else struct.unpack("<i", struct.pack("<f", val / 64))[0]
            out.append(bits)
            h = (h * 33 + bits) & 0xFFFFFFFF
    return out, (h if h < 2**31 else h - 2**32)


VARIANTS = ("fp", "soft", "int")
SIZES = (4, 8, 16)


def offline(args, log, report):
    sys.path.insert(0, str(ROOT / "tools"))
    from mcasm_eval import Profiler, load_vm

    v = load_vm(args.pack)

    def call(name, *inputs):
        for i, x in enumerate(inputs):
            v.score.set("r" + str(i), x)
        v.score.set("rax", -1618033988)
        v.profiler = Profiler(10_000_000)
        v.run_top("_ll_shared:matrix_" + name, None)
        assert v.score.get("rsp") == 16384
        return v.score.get("rax"), v.profiler.counter

    assert call("init")[0] == 256
    data = report["summary"] = {}
    for n in SIZES:
        for kind in VARIANTS:
            expected, checksum = reference(n, kind == "int")
            got, count = call(kind, n, 1)
            print(n, kind, got, checksum, count, file=log, flush=True)
            assert got == checksum, (n, kind, got, checksum)
            for i, x in enumerate(expected):
                cell, _ = call("cell", i, int(kind == "int"))
                assert cell == x, (kind, n, i, x, cell)
            data[f"{n}-{kind}"] = {"commands": count, "cells": n * n}
    report["host_commands"] = list(map(str, v.host.commands[:5]))


def live(args, log, report):
    samples = report["timings"] = {}
    report["summary"] = {}
    rng = random.Random(7331)
    with server(args, log, report) as c:
        assert c.invoke("matrix_init") == 256
        for n in SIZES:

            def trial(kind, reps, n=n):
                _, checksum = reference(n, kind == "int")
                c.set("us", -1, "tinybench")
                got = c.invoke("matrix_" + kind, n, reps)
                us = c.get("us", "tinybench")
                if got != checksum or us <= 0:
                    raise RuntimeError((kind, n, reps, got, checksum, us))
                return us

            for kind in VARIANTS:
                val = trial(kind, 1)
                samples[f"{n}-{kind}"] = {"warmup_us": val, "reps": 1, "batch_us": []}
                # Batch short tests to reduce the effect of millisecond quantization.
                samples[f"{n}-{kind}"]["reps"] = (
                    {4: 2, 8: 1, 16: 1} if kind == "soft" else {4: 16, 8: 4, 16: 1}
                )[n]
                expected, _ = reference(n, kind == "int")
                for i in (0, n * n // 2, n * n - 1):
                    assert c.invoke("matrix_cell", i, int(kind == "int")) == expected[i]
            order = list(VARIANTS)
            for i in range(args.rounds + 1):
                rng.shuffle(order)
                for kind in order:
                    obs = samples[f"{n}-{kind}"]
                    t = trial(kind, obs["reps"])
                    if i:
                        obs["batch_us"].append(t)
                    else:
                        obs["warmup_batch_us"] = t
            for kind in VARIANTS:
                key = f"{n}-{kind}"
                obs = samples[key]
                med = statistics.median(obs["batch_us"]) / obs["reps"]
                report["summary"][key] = {"median_us": med, "mac_per_second": round(n**3 * 1e6 / med)}


if __name__ == "__main__":
    args = options().parse_args()
    main(args, live if args.jar else offline)
