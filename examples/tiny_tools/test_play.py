"""Run the shipped command-line client against an isolated vanilla 26.3 world."""

import json
import os
import subprocess
import sys
import time
from pathlib import Path

from bench_loom import Board
from benchlib import HERE, main, options, server


def exercise(args, log, report):
    results = report["summary"] = []
    with server(args, log, report) as c:

        def ask(message, expected, *, display=None, fails=False):
            cmd = [
                sys.executable,
                "-B",
                str(HERE / "play.py"),
                args.model,
                message,
                "--properties",
                str(c.properties_path),
                "--models",
                str(args.models),
            ]
            if display is not None:
                cmd.extend(["--display", "0", "100", "0", str(display)])
            start = time.monotonic()
            p = subprocess.run(
                cmd,
                stdout=subprocess.PIPE,
                stderr=subprocess.STDOUT,
                text=True,
                encoding="utf8",
                env={**os.environ, "PYTHONUTF8": "1"},
                timeout=600,
            )
            print(message, "=>", p.stdout, file=log, flush=True)
            results.append(
                {
                    "input": message,
                    "wall_s": round(time.monotonic() - start, 3),
                    "confirm": display,
                    "output": p.stdout.strip().splitlines()[-1] if fails else p.stdout.strip(),
                    "rejected": p.returncode != 0,
                }
            )
            assert bool(p.returncode) == fails and all(x in p.stdout for x in expected), results[-1]

        if args.model == "loom":
            c.cmd("forceload add 0 0")
            time.sleep(0.75)
            assert c.invoke("loom_make_board", prefix=Board.prefix) == 8
            board = Board(c, prepare=False)
            c.cmd("function _ll_shared:loom_multiply")
            ask("hello", ["Model is in use"], fails=True)
            c.cmd("function _ll_shared:loom_stop")
            assert c.invoke("loom_start") == 0
            ask("hello", ["Model is in use"], fails=True)
            assert c.invoke("loom_release") == 0
            ask(
                "8 x 8",
                [
                    "<tool>calc 8 * 8</tool>",
                    "Calculator returned 64",
                    "It's 64. (sure)",
                    "World action returned 64",
                ],
                display=64,
            )
            time.sleep(0.55)
            results[-1]["lit"] = format(board.read(), "08b")
            assert results[-1]["lit"] == "01000000"
            assert not c.has_cache()
            assert c.invoke("loom_display", 64, prefix=Board.prefix) == -1
            ask("hello", ["Hi there."])
            assert board.read() == 64
            assert not c.has_cache()
        elif args.model == "fc":
            assert c.invoke("fc_start") == 1
            ask("hello", ["Model is in use"], fails=True)
            assert c.invoke("fc_release") == 0
            ask("hello", ["none"])
            ask("bitcoin price", ["web_search|query=bitcoin|recency=any"])
        else:
            c.cmd("forceload add 0 0")
            time.sleep(0.75)
            board = Board(c, prepare=False)
            board.set(0, 100, "redstone_lamp")

            def check(lit):
                time.sleep(0.55)
                state = str(lit).lower()
                c.cmd(
                    f"execute store success score ok tinybench run execute if block 0 100 0 minecraft:redstone_lamp[lit={state}]"
                )
                assert c.get("ok", "tinybench") == 1
                results[-1]["lit"] = lit

            ask("turn on the led", ["Lamp unchanged"], display=11, fails=True)
            check(False)
            board.set(0, 98, "gold_block")
            assert c.invoke("lamp_apply", 11, prefix=board.prefix) == -1
            ask("switch on the light", ["Plan 11", "World action returned 1"], display=11)
            check(True)
            ask("turn off the lamp", ["Plan 21", "World action returned 1"], display=21)
            check(False)
            ask("turn on the snarf", ["Unknown word"], display=11, fails=True)
            check(False)

            # The same pack also accepts text directly in game. This path
            # never receives token IDs or a target action from the client.
            for text, expected, old, new in [
                ("Switch on the light!", 11, False, True),
                ("turn on the motor", 12, True, True),
                ("set brightness to 90", 31, True, True),
                ("do not turn off the lamp", -1, True, True),
                ("TURN OFF the LAMP!", 21, True, False),
                ("turn on the snarf", -1, False, False),
                ("led " * 13, -1, False, False),
                ("a" * 65, -1, False, False),
            ]:
                c.cmd("data modify storage tiny:lamp input set value " + json.dumps(text))
                start = time.monotonic()
                code = c.invoke("lamp_ask")
                results.append(
                    {"input": text, "native_plan": code, "wall_s": round(time.monotonic() - start, 3)}
                )
                assert code == expected, (text, code, expected)
                assert c.cmd("data get storage tiny:lamp plan").strip().endswith(" " + str(code))
                check(old)
                changed = c.invoke("lamp_confirm", prefix=board.prefix)
                assert changed == (1 if old != new else -1 if code < 0 else -2), (text, changed)
                check(new)
                assert c.invoke("lamp_confirm", prefix=board.prefix) == -1


if __name__ == "__main__":
    parser = options()
    parser.add_argument("--model", choices=["loom", "fc", "lamp"], required=True)
    parser.add_argument("--models", type=Path, required=True)
    args = parser.parse_args()
    main(args, exercise)
