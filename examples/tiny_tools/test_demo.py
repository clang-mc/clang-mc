"""Exercise the regular, non-instrumented pack through its scheduled public entries."""

import ast
import json
import time
import zipfile

from bench_loom import Board
from benchlib import main, options, server


def exercise(args, log, report):
    with zipfile.ZipFile(args.pack) as pack:
        has_tiles = "data/tiny/context_int_provider/key/0.json" in pack.namelist()
    summary = report["summary"] = []
    with server(args, log, report) as c:
        c.cmd("forceload add 0 0")
        time.sleep(0.6)
        # An occupied slot near the end must leave the beginning untouched.
        c.cmd("setblock 14 99 0 minecraft:stone")
        c.set("r0", 1)
        assert c.invoke("loom_make_board", prefix=Board.prefix) == -1
        c.cmd("execute store success score free tinybench run execute if block 0 98 0 air")
        assert c.get("free", "tinybench") == 1
        c.cmd("setblock 14 99 0 minecraft:air")
        assert c.invoke("loom_make_board", prefix=Board.prefix) == 8
        c.set("r0", 1)
        assert c.invoke("loom_make_board", prefix=Board.prefix) == -1
        for kind in ("if block", "run execute if block"):
            c.set("multi", 123, "tinybench")
            c.cmd(
                "execute store success score multi tinybench "
                + kind
                + " 0 100 0 air if block 0 99 0 air if block 0 98 0 air"
            )
            report[kind] = c.get("multi", "tinybench")
        board = Board(c, prepare=False)
        assert board.read() == 0

        def read(key):
            return c.cmd("data get storage tiny:loom " + key).split("contents: ", 1)[-1].strip()

        def text(key):
            values = ast.literal_eval(read(key))
            return "".join(values)

        def launch(name):
            reply = c.cmd("function _ll_shared:loom_" + name)
            if "Unknown" in reply or "failed" in reply.lower():
                raise RuntimeError(reply)

        # RCON invocation and the rax read are separate server commands. Keep
        # the scheduled callback out of that one register inspection.
        c.cmd("tick freeze")
        try:
            launch("multiply")
            assert c.has_cache() == has_tiles
            assert c.invoke("loom_start") == -2
            launch("stop")
        finally:
            c.cmd("tick unfreeze")
        assert "stopped" in read("state")
        assert not c.has_cache()
        assert c.invoke("loom_display", 42, prefix=board.prefix) == -1
        for name, question, expr, want, expected in [
            ("multiply", "calculate 6 * 7", "6 * 7", 42, 42),
            ("multiply", "calculate 6 * 7", "6 * 7", 42, 42),
            ("percent", "15% of 840", "840 * 15 / 100", 126, 126),
            ("add", "what is 2 + 3?", "2 * 2", 4, 5),
            ("ask", "8 x 8", "8 * 8", 64, 64),
            ("ask", "hello", None, -1, None),
        ]:
            before = board.read()
            if name == "ask":
                c.cmd("data modify storage tiny:loom input set value " + json.dumps(question))
            started = time.monotonic()
            launch(name)
            deadline = started + 600
            while time.monotonic() < deadline:
                time.sleep(4)
                state = read("state")
                if "ready" in state:
                    break
                if not any(s in state for s in ("reading", "decoding", "answering")):
                    raise RuntimeError(state)
            else:
                raise TimeoutError("Demo did not finish")
            observed = {
                "example": name,
                "question": read("question"),
                "call": text("call"),
                "value": read("value"),
                "answer": text("answer"),
                "before": before,
                "observed_s": round(time.monotonic() - started, 3),
            }
            summary.append(observed)
            assert not c.has_cache()
            observed["cache_released"] = True
            assert ast.literal_eval(observed["question"]) == question
            if expr is None:
                assert observed["answer"] == "Hi there."
                assert int(observed["value"]) == -1
                assert c.invoke("loom_confirm", prefix=board.prefix) == -1
                observed["after"] = board.read()
                assert observed["after"] == before
                continue
            assert observed["call"] == "<tool>calc " + expr + "</tool>"
            assert int(observed["value"]) == want
            assert str(want) in observed["answer"]
            assert board.read() == before
            if len(summary) == 1:
                board.set(14, 98, "air")
                assert c.invoke("loom_display", expected, prefix=board.prefix) == -2
                assert board.read() == before
                board.set(14, 98, "gold_block")
                observed["invalid_board_rejected"] = True
                assert c.invoke("loom_display", expected, prefix=board.prefix) == -1
                continue
            if name == "ask":
                code = c.invoke("loom_confirm", prefix=board.prefix)
                assert c.invoke("loom_confirm", prefix=board.prefix) == -1
            else:
                code = c.invoke("loom_display", expected, prefix=board.prefix)
            assert code == (want if want == expected else -1)
            time.sleep(0.6)
            observed["after"] = board.read()
            assert observed["after"] == (want if want == expected else before)
            assert c.invoke("loom_display", want, prefix=board.prefix) == -1
            report.setdefault("allocator", []).append(c.cmd("data get storage std:vm heap[131073]"))
        assert len(set(report["allocator"])) == 1


if __name__ == "__main__":
    args = options().parse_args()
    main(args, exercise)
