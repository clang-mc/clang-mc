"""Send a local Minecraft server BPE IDs. No neural computation runs here."""

import argparse
import os
import time
from pathlib import Path

from benchlib import Console
from weights import file, lamp_inputs


def show(c, model, display, value):
    if not display:
        return
    x, y, z, expected = display
    if expected != value or value < 0:
        raise ValueError(
            f"Confirmation {expected} does not match prediction {value}. No edit requested."
        )
    prefix = f"execute positioned {x} {y} {z} run "
    fn = "loom_display" if model == "loom" else "lamp_apply"
    result = c.invoke(fn, expected, prefix=prefix)
    if model == "lamp" and result == 0:
        raise RuntimeError("Lamp unchanged. Check the marker, power cell and existing state.")
    if result < 0:
        raise RuntimeError(f"World action rejected ({result}). Check the marked board.")
    print(f"World action returned {result}")


def run(c, model, models, text, display=None):
    if model == "lamp":
        ids, regs = lamp_inputs(models, text)
        if 1 in ids:
            raise ValueError("Unknown word. No action requested.")
        code = c.invoke("lamp_plan", *regs)
        if code < 0:
            raise ValueError("Invalid lamp command")
        print("Plan", code, {11: "LED on", 21: "LED off"}.get(code, "No LED action"))
        show(c, model, display, code)
        return code
    from tokenizers import Tokenizer

    tok = Tokenizer.from_file(str(file(models, model + "/tokenizer.json")))

    def call(name, *args):
        return c.invoke(model + "_" + name, *args)

    def collect(first, limit):
        tokens = []
        current = first
        end = 0 if model == "loom" else 3
        for i in range(limit):
            if current < 0:
                raise RuntimeError(f"{model} rejected this step ({current})")
            if current == end:
                print()
                return tok.decode(tokens, skip_special_tokens=False)
            tokens.append(current)
            print(tok.decode([current], skip_special_tokens=False), end="", flush=True)
            if i + 1 < limit:
                current = call("next")
        raise RuntimeError("No end-of-turn token within the generation budget")

    def resume(entry, maximum):
        for _ in range(maximum):
            token = call(entry)
            if token != -1:
                return token
        raise RuntimeError("Invalid decoder state")

    if model == "fc":
        ids = tok.encode(text).ids
        if not 1 <= len(ids) <= 72 or min(ids) < 4:
            raise ValueError("FCtiny accepts 1–72 plain BPE tokens.")
        if display:
            raise ValueError("Search calls are display-only.")
    else:
        from loom_check import prompt

        # A scheduled tick may write rax between a command and the RCON read.
        status = c.cmd("data get storage tiny:loom state").strip()
        if status.endswith(('"reading"', '"decoding"', '"answering"')):
            raise RuntimeError("Model is in use. Finish or stop the current session first.")
        if not text.strip() or "<" in text or ">" in text:
            raise ValueError("Provide a plain user message without special tags.")
        ids = tok.encode(prompt(text), add_special_tokens=False).ids
        if len(ids) > 256:
            raise ValueError("Use a short prompt for interactive play (up to 256 template tokens).")
    state = call("start")
    if state == -2:
        raise RuntimeError("Model is in use. Finish or stop the current session first.")
    if state != (1 if model == "fc" else 0):
        raise RuntimeError("Failed to allocate model state")
    try:
        if model == "fc":
            for i, x in enumerate(ids):
                if call("prompt", x) != i + 2:
                    raise RuntimeError("Prompt rejected")
            route = call("route")
            if route == 0:
                print("none")
                return "none"
            if route != 1:
                raise RuntimeError("Invalid route")
            prefix = "web_search|query="
            print(prefix, end="", flush=True)
            return prefix + collect(resume("next", 6), 40)
        for i, x in enumerate(ids[:-1]):
            if call("push", x) != i + 1:
                raise RuntimeError("Prompt rejected")
        first = collect(call("first", ids[-1]), 48)
        value = call("calc")
        if value >= 0:
            print("Calculator returned", value)
            answer = collect(resume("reply", 12), 48)
            show(c, model, display, value)
            return first, value, answer
        if display:
            raise ValueError("No supported calculator call to show.")
        return first
    finally:
        if call("release") != 0:
            raise RuntimeError("Could not release model state")


if __name__ == "__main__":
    from run_datapack_tests import parse_server_properties

    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("model", choices=["loom", "fc", "lamp"])
    p.add_argument("message")
    p.add_argument(
        "--properties", type=Path, required=True, help="Local server.properties with RCON enabled"
    )
    p.add_argument("--models", type=Path, required=True, help="Directory for pinned tokenizers")
    p.add_argument(
        "--display",
        nargs=4,
        type=int,
        metavar=("X", "Y", "Z", "EXPECTED"),
        help="Explicitly confirm the numeric result and apply it at this marked board",
    )
    args = p.parse_args()
    props = parse_server_properties(args.properties)
    if props.get("enable-rcon", "false").lower() != "true":
        p.error("Enable RCON on a private local server first.")
    with open(os.devnull, "w") as log:
        console = Console(int(props.get("rcon.port", "25575")), props["rcon.password"], log)
        try:
            start = time.monotonic()
            run(console, args.model, args.models, args.message, args.display)
            print(f"{time.monotonic() - start:.2f} s wall time including RCON")
        finally:
            console.sock.close()
