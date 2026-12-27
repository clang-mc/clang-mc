"""Measure a real decoder's token latency with the 26.3 in-game stopwatch."""

import statistics
import sys
from contextlib import contextmanager
from time import perf_counter

from benchlib import ROOT, main, options, server
from fc_reference import END, PREFIX, load, predict


@contextmanager
def runner(args, log, report):
    if args.jar:
        with server(args, log, report) as c:

            def call(name, *values):
                c.set("us", -1, "tinybench")
                result = c.invoke("fc_" + name, *values)
                amount = c.get("us", "tinybench") if name != "release" else 0
                if amount < 0:
                    raise RuntimeError((name, result, "missing stopwatch result"))
                return result, amount

            yield call
    else:
        sys.path.insert(0, str(ROOT / "tools"))
        from mcasm_eval import Profiler, load_vm

        vm = load_vm(args.pack)

        def call(name, *values):
            for i, x in enumerate(values):
                vm.score.set("r" + str(i), x)
            vm.score.set("rax", -1618033988)
            vm.profiler = Profiler(10_000_000)
            vm.run_top("_ll_shared:fc_" + name, None)
            if vm.score.get("rsp") != 16384:
                raise RuntimeError("Stack imbalance")
            return vm.score.get("rax"), vm.profiler.counter

        yield call


def benchmark(args, log, report):
    texts = args.prompt or ["hello", "tokyo weather today", "bitcoin price"]
    model = load(args.models)
    refs = [predict(model, t) for t in texts]
    tok = model[0]
    report["unit"] = "us" if args.jar else "commands"
    report["samples"] = []
    report["summary"] = []
    with runner(args, log, report) as call:
        for _ in range(args.rounds):
            for ref in refs:
                samples = []
                output = []
                detail = {"reference": ref, "steps": samples, "output": output}
                report["samples"].append(detail)

                def step(label, name, *args, samples=samples):
                    y, count = call(name, *args)
                    row = {"label": label, "name": name, "input": args, "result": y, "cost": count}
                    samples.append(row)
                    print(row, file=log, flush=True)
                    return y

                t0 = perf_counter()
                assert step("user", "start") == 1
                for i, t in enumerate(ref["prompt"][1:-1]):
                    assert step("prompt", "prompt", t) == i + 2
                route = step("route", "route")
                assert route in (0, 1) and route == int(ref["route"]), ("route", ref["text"], route)
                summary = {"text": ref["text"], "route_cost": sum(s["cost"] for s in samples)}
                if route:
                    for i in range(len(ref["forced"])):
                        first = i == len(ref["forced"]) - 1
                        y = step("first" if first else "forced", "next")
                        if not first:
                            assert y == -1, (i, y)
                    summary["ttft"] = sum(s["cost"] for s in samples)
                    output.append(y)
                    while output[-1] != END and len(output) < 40:
                        y = step("decode", "next")
                        if y < 0:
                            raise RuntimeError(("Generation stopped early", output))
                        output.append(y)
                    assert output[-1] == END, output
                    samples[-1]["label"] = "end"
                    decoded = [s["cost"] for s in samples if s["label"] == "decode"]
                    count = sum(decoded)
                    summary.update(
                        forced=len(ref["forced"]),
                        tokens=len(output) - 1,
                        decode_cost=count,
                        eos=samples[-1]["cost"],
                        call=PREFIX + tok.decode(output),
                    )
                    if args.jar and count:
                        summary.update(
                            tok_per_s=len(decoded) * 1e6 / count,
                            median_token_us=statistics.median(decoded),
                        )
                else:
                    summary["call"] = "none"
                summary["total"] = sum(s["cost"] for s in samples)
                summary["wall_s"] = round(perf_counter() - t0, 3)
                summary["same_ids"] = output == ref["generated"]
                report["summary"].append(summary)
                assert step("release", "release") == 0
                if not summary["same_ids"]:
                    raise RuntimeError((ref["text"], output, ref["generated"]))
    if args.jar:
        active = [x for x in report["summary"] if x.get("decode_cost")]
        if active:
            report["aggregate"] = {
                "tokens": sum(s["tokens"] - 1 for s in active),
                "decode_us": sum(s["decode_cost"] for s in active),
                "ttft_us": [s["ttft"] for s in active],
                "eos_us": [s["eos"] for s in active],
            }
            r = report["aggregate"]
            r["tok_per_s"] = r["tokens"] * 1e6 / r["decode_us"]


if __name__ == "__main__":
    p = options()
    p.add_argument("--models", required=True)
    p.add_argument("--prompt", action="append")
    p.set_defaults(rounds=1)
    args = p.parse_args()
    main(args, benchmark)
