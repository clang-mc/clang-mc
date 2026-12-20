"""Build the 26.3 binary32 math providers from their formulas."""
import json
import math
from pathlib import Path


def slot(name):
    return dict(type="minecraft:storage", storage="std:vm", path="fpu_" + name, fallback=0.0)


def int_score(name):
    return dict(type="minecraft:score", target=dict(type="minecraft:fixed", name=name),
                score="vm_regs", fallback=0)


def score(name):
    return dict(type="minecraft:from_int", input=int_score(name))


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


def exponent_providers():
    # floor(min(1, |x| / 2^e)) is exactly the comparison bit. Each
    # candidate is a normal power of two, so even the float immediately
    # below it compares correctly. Reserve -127 for subnormals.
    def bit(value):
        return dict(type="minecraft:floor", input=dict(type="minecraft:min", inputs=[1.0, value]))

    yield "exponent_start", add(-127, mul(127, bit(slot("abs"))))
    lo = score("fpu_lo")
    for step in (64, 32, 16, 8, 4, 2, 1):
        threshold = dict(type="minecraft:pow", base=2.0, exponent=add(lo, step))
        ratio = dict(type="minecraft:div", left=slot("abs"), right=threshold)
        yield f"exponent_{step}", add(lo, mul(step, bit(ratio)))


def bit_providers():
    # Integer floor division and modulo extract fields without converting
    # the original (possibly negative) 32-bit word to a lossy float.
    bits = int_score("t0")
    upper = dict(type="minecraft:floor_div", left=bits, right=1 << 23)
    negative = dict(type="minecraft:max", inputs=[-1, dict(type="minecraft:min", inputs=[0, bits])])
    yield "unpack_sign", add(1, mul(2, negative))
    yield "unpack_exp", dict(type="minecraft:floor_mod", left=upper, right=256)
    yield "unpack_man", dict(type="minecraft:floor_mod", left=bits, right=1 << 23)

    # The significand already contains the implicit leading bit. Bias by
    # 126 instead of 127 so a carry also advances the exponent naturally.
    yield "pack_normal", add(mul(int_score("fpu_sgn"), -(1 << 31)),
                             mul(add(int_score("fpu_lo"), 126), 1 << 23),
                             int_score("fpu_sig"))


def shift_providers():
    def div(a, b):
        return dict(type="minecraft:floor_div", left=a, right=b)

    def pow2(n):
        return dict(type="minecraft:pow", base=2, exponent=n)

    x, n = int_score("r0"), int_score("r1")
    # Split off the last bit for n == 31. Both divisors fit in a signed int.
    lo = dict(type="minecraft:min", inputs=[n, 30])
    hi = dict(type="minecraft:max", inputs=[1, add(n, -29)])
    yield "sar_r0_r1", div(div(x, pow2(lo)), hi)

    # For n >= 1, x >>> 1 fits in int32. Subtract INT_MIN from x >> 1
    # for negative x, then shift the non-negative result by n - 1.
    sign = dict(type="minecraft:max", inputs=[-1, dict(type="minecraft:min", inputs=[0, x])])
    negative = dict(type="minecraft:negate", input=sign)
    half = dict(type="minecraft:sub", left=div(x, 2), right=mul(negative, -(1 << 31)))
    yield "shr_r0_r1", div(half, pow2(add(n, -1)))


def build_math_providers(assets: Path):
    std = assets / "stdlib_overlays/mc_26_3/data/std"
    dest = std / "context_float_provider/fpu"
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
    providers.update(exponent_providers())
    for name, provider in providers.items():
        (dest / (name + ".json")).write_text(json.dumps(provider, indent=2) + "\n", encoding="utf8")
    for name, provider in bit_providers():
        path = std / "context_int_provider/fpu_int" / (name + ".json")
        path.write_text(json.dumps(provider, indent=2) + "\n", encoding="utf8")
    for name, provider in shift_providers():
        path = std / "context_int_provider/bits" / (name + ".json")
        path.write_text(json.dumps(provider, indent=2) + "\n", encoding="utf8")
