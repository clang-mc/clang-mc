"""Build the 26.3 binary32 math providers from their formulas."""
import json
import math
from pathlib import Path


def slot(name):
    return dict(type="minecraft:storage", storage="std:vm", path="fpu_" + name, fallback=0.0)


def score(name):
    return dict(type="minecraft:from_int", input=dict(
        type="minecraft:score", target=dict(type="minecraft:fixed", name=name),
        score="vm_regs", fallback=0))


def mul(*args):
    return dict(type="minecraft:mul", inputs=args)


def add(*args):
    return dict(type="minecraft:add", inputs=args)


def polynomial(x, parity):
    # Horner expansion on [-pi/4, pi/4] through x^10 or x^11.
    result = -1 / math.factorial(10 + parity)
    for i in range(4, -1, -1):
        result = add((-1)**i / math.factorial(2*i + parity), mul(x, x, result))
    return mul(x, result) if parity else result


def build_math_providers(assets: Path):
    dest = assets / "stdlib_overlays/mc_26_3/data/std/context_float_provider/fpu"
    k = score("fpu_k")
    y = dict(type="minecraft:abs", input=slot("b"))
    providers = {
        # compute returns floor(value). The triangular wave reaches one
        # exactly at odd integers and stays below one everywhere else.
        "y_odd": dict(type="minecraft:sub", left=1.0, right=dict(type="minecraft:abs",
                      input=dict(type="minecraft:sub", left=dict(type="minecraft:mod",
                                 left=y, right=2.0), right=1.0))),
        "y_fractional": dict(type="minecraft:ceil", input=dict(type="minecraft:mod",
                             left=y, right=1.0)),
        "quadrant": dict(type="minecraft:round", input=mul(slot("a"), 2 / math.pi)),
        # Three non-overlapping pieces of pi/2. For |k| <= 326 the first two
        # products are exact, including cancellation close to a quadrant.
        "reduce": add(slot("a"), mul(k, -1.57080078125),
                      mul(k, 4.454515874385834e-6), mul(k, -6.077100506506192e-11)),
        "reduce_large": mul(math.pi/2, add(mul(score("t0"), 2.0**-30),
                                           mul(score("rax"), 2.0**-62))),
        "sin_poly": polynomial(slot("x"), 1),
        "cos_poly": polynomial(slot("x"), 0),
        "neg_s": dict(type="minecraft:negate", input=slot("s")),
        "neg_cx": dict(type="minecraft:negate", input=slot("cx")),
        "tan_even": dict(type="minecraft:div", left=slot("s"), right=slot("cx")),
        "tan_odd": dict(type="minecraft:div", left=slot("cx"), right=slot("s")),
    }
    for name, provider in providers.items():
        (dest / (name + ".json")).write_text(json.dumps(provider, indent=2) + "\n", encoding="utf8")
