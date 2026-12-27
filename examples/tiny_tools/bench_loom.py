"""Run the pretrained calculator model and verify both generated IDs and the lamps."""

import json
import statistics
import time
import zipfile
from pathlib import Path

from benchlib import main, options, server
from weights import file


class Board:
    """This fixture is only for the throwaway superflat test world."""

    prefix = "execute positioned 0 100 0 run "

    def __init__(self, console, *, prepare=True):
        self.c = console
        if not prepare:
            return
        self.c.cmd("forceload add 0 0")
        time.sleep(0.75)
        for x in range(0, 16, 2):
            self.set(x, 98, "gold_block")
            self.set(x, 100, "redstone_lamp")
        assert self.read() == 0

    def set(self, x, y, kind):
        self.c.cmd(f"setblock {x} {y} 0 minecraft:{kind}")

    def read(self):
        n = 0
        for x in range(0, 16, 2):
            self.c.set("matches", -1, "tinybench")
            self.c.cmd(
                f"execute store success score matches tinybench run execute if block {x} 100 0 minecraft:redstone_lamp[lit=true]"
            )
            digit = self.c.get("matches", "tinybench")
            assert digit in (0, 1)
            if not digit:
                self.c.cmd(
                    f"execute store success score matches tinybench run execute if block {x} 100 0 minecraft:redstone_lamp[lit=false]"
                )
                assert self.c.get("matches", "tinybench") == 1
            n = 2 * n + digit
        return n


def describe(steps, start):
    predicted = [s for s in steps if s["name"] in ("first", "next", "reply") and s["id"] >= 0]
    assert predicted and predicted[-1]["id"] == 0
    regular = predicted[1:-1]
    us = sum(s["us"] for s in regular)
    result = {
        "content": len(predicted) - 1,
        "first_us": predicted[0]["end"] - start,
        "eos_us": predicted[-1]["us"],
        "decode_tokens": len(regular),
        "decode_us": us,
        "total_us": predicted[-1]["end"] - start,
    }
    if us:
        result.update(
            tok_s=1e6 * len(regular) / us, median_us=statistics.median(s["us"] for s in regular)
        )
    return result


def live(args, log, report):
    from tokenizers import Tokenizer

    with zipfile.ZipFile(args.pack) as pack:
        has_tiles = "data/tiny/context_int_provider/key/0.json" in pack.namelist()
        paired = "data/_ll_shared/function/loom_backend.mcfunction" in pack.namelist()
    report.update(paired=paired, kv_tiles=has_tiles)
    tok = Tokenizer.from_file(str(file(args.models, "loom/tokenizer.json")))
    validation = json.loads(args.reference.read_text(encoding="utf8"))
    cases = {row["question"]: row for row in validation["cases"]}
    questions = args.question or ["hello", "calculate 6 * 7", "15% of 840", "what is 2 + 3?", "8 x 8"]
    show = {"calculate 6 * 7": 42, "15% of 840": 126, "what is 2 + 3?": 5, "8 x 8": 64}
    entries = report["samples"] = []
    summary = report["summary"] = []
    with server(args, log, report) as c:
        board = Board(c)
        for iteration in range(args.rounds):
            # Rotate prompt order. No KV state or pending action survives release.
            start = iteration % len(questions)
            plan = []
            for q in questions[start:] + questions[:start]:
                modes = [False, True] if (iteration + questions.index(q)) % 2 == 0 else [True, False]
                plan.extend((q, m) for m in (modes if paired else [has_tiles]))
            for question, tiled in plan:
                if paired:
                    assert c.invoke("loom_backend", int(tiled)) == int(tiled)
                row = cases[question]
                steps = []
                detail = {
                    "question": question,
                    "steps": steps,
                    "initial_board": board.read(),
                    "round": iteration + 1,
                    "tiled": tiled,
                }
                entries.append(detail)

                def step(name, *inputs, steps=steps):
                    c.set("us", -1, "tinybench")
                    t = c.invoke("loom_" + name, *inputs)
                    elapsed = c.get("us", "tinybench")
                    end = (steps[-1]["end"] if steps else 0) + max(0, elapsed)
                    steps.append({"name": name, "inputs": inputs, "id": t, "us": elapsed, "end": end})
                    if elapsed < 0 and not (name == "calc" and t == -1):
                        raise AssertionError((name, t, elapsed))
                    return t

                def generate(t):
                    if t < 0:
                        raise RuntimeError(("bad first token", t))
                    ids = [t]
                    while ids[-1] != 0 and len(ids) < 48:
                        y = step("next")
                        if y < 0:
                            raise RuntimeError(("unexpected exit", ids, y))
                        ids.append(y)
                    if ids[-1] != 0:
                        raise RuntimeError("No EOT in 48 tokens")
                    return ids

                wall = time.monotonic()
                assert step("start") == 0
                for idx, token in enumerate(row["ids"][:-1]):
                    assert step("push", token) == idx + 1
                first = generate(step("first", row["ids"][-1]))
                detail["generated"] = first
                assert first == row["tokens"], (question, first, row["tokens"])
                stats = describe(steps, 0)
                stats.update(
                    round=iteration + 1,
                    tiled=tiled,
                    question=question,
                    call=tok.decode(first[:-1], skip_special_tokens=False),
                    fp32_match=first == row["expected"],
                )
                summary.append(stats)
                val = step("calc")
                assert val == row["value"], (question, val, row["value"])
                detail["value"] = val
                if val >= 0:
                    stats["tool_us"] = steps[-1]["us"]
                    cut = len(steps)
                    then = steps[-1]["end"]
                    t = -1
                    while t == -1 and len(steps) - cut < 12:
                        t = step("reply")
                    reply = generate(t)
                    detail["reply"] = reply
                    assert reply == row["reply"], (question, reply, row["reply"])
                    stats["reply"] = describe(steps[cut:], then)
                    stats["answer"] = tok.decode(reply[:-1], skip_special_tokens=False)
                    stats["reply_fp32_match"] = reply == row["expected_reply"]
                stats["end_to_end_us"] = steps[-1]["end"]
                stats["wall_s"] = round(time.monotonic() - wall, 3)
                assert board.read() == detail["initial_board"]
                if val >= 0 and question in show:
                    intended = show[question]
                    c.set("action", -1, "tinybench")
                    code = c.invoke("loom_display", intended, prefix=board.prefix)
                    if val == intended:
                        assert code == intended, (intended, code)
                        stats["action_us"] = c.get("action", "tinybench")
                    else:
                        assert code == -1
                        stats["confirmation_mismatch"] = True
                    time.sleep(0.45)
                    detail["final_board"] = board.read()
                    assert detail["final_board"] == (
                        val if val == intended else detail["initial_board"]
                    )
                    stats["lamps"] = format(detail["final_board"], "08b")
                    assert c.invoke("loom_display", intended, prefix=board.prefix) == -1
                if tiled:
                    assert c.has_cache()
                assert c.invoke("loom_release") == 0
                assert not c.has_cache()
                detail["cache_released"] = True
                assert c.invoke("loom_next") == -2
                assert c.invoke("loom_display", 42, prefix=board.prefix) == -1
                detail["allocator_end"] = c.cmd("data get storage std:vm heap[131073]")
    assert len({r["allocator_end"] for r in entries}) == 1
    if paired:
        report["heap"] = aggregate([s for s in summary if not s["tiled"]])
        report["tiles"] = aggregate([s for s in summary if s["tiled"]])
        ratios = []
        for a, b in zip(summary[::2], summary[1::2], strict=True):
            assert a["call"] == b["call"] and a.get("answer") == b.get("answer")
            if "reply" in a:
                old, new = (b, a) if a["tiled"] else (a, b)
                ratios.append(old["end_to_end_us"] / new["end_to_end_us"])
        if ratios:
            report["comparison"] = {
                "ratios": ratios,
                "median": statistics.median(ratios),
                "wins": sum(x > 1 for x in ratios),
                "pairs": len(ratios),
            }
    else:
        report.update(aggregate(summary))


def aggregate(summary):
    report = {}
    for name, all_stats in [
        ("tool_calls", [r for r in summary if "reply" in r]),
        ("confirmed_calls", [r for r in summary if "action_us" in r]),
        ("answers", [r["reply"] for r in summary if "reply" in r]),
    ]:
        n = sum(v["decode_tokens"] for v in all_stats)
        us = sum(v["decode_us"] for v in all_stats)
        if n and us:
            report[name] = {"tokens": n, "decode_us": us, "tok_per_s": n * 1e6 / us}
    return report


if __name__ == "__main__":
    parser = options()
    parser.add_argument("--models", required=True)
    parser.add_argument("--reference", type=Path, required=True)
    parser.add_argument("--question", action="append")
    parser.set_defaults(rounds=1)
    args = parser.parse_args()
    main(args, live)
