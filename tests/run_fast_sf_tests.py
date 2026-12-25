#!/usr/bin/env python3
"""Check IEEE-754 results and benchmark --enable-fast-sf.

Non-NaN arithmetic results are checked bit for bit. NaN results are
checked by classification because the fast path can canonicalize the payload.
"""
from __future__ import annotations

import importlib.util
import math
import struct
import subprocess
import sys
import tempfile
from fractions import Fraction
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
BIN = ROOT / "build" / "bin" / ("clang-mc.exe" if sys.platform == "win32" else "clang-mc")
INTERP_PATH = ROOT / "tools" / "foo-benchmark" / "mcfunc_interp.py"

QNAN_U32 = 0x7FC00000
POS_INF_U32 = 0x7F800000
NEG_INF_U32 = 0xFF800000
POS_ZERO_U32 = 0x00000000
NEG_ZERO_U32 = 0x80000000


def u32_to_i32(u: int) -> int:
    u &= 0xFFFFFFFF
    return u - 0x100000000 if (u & 0x80000000) else u


def i32_to_u32(i: int) -> int:
    return i & 0xFFFFFFFF


def f32_u32(val: float) -> int:
    return struct.unpack("<I", struct.pack("<f", val))[0]


def is_nan_u32(u: int) -> bool:
    return (u & 0x7FFFFFFF) > POS_INF_U32


def decode_f32(u: int):
    s = (u >> 31) & 1
    e = (u >> 23) & 0xFF
    m = u & 0x7FFFFF
    if e == 0xFF:
        return ("nan", 0) if m != 0 else ("inf", s)
    if e == 0:
        if m == 0:
            return ("zero", s)
        return ("num", Fraction(-m if s else m, 1 << 149))
    sig = -(m + (1 << 23)) if s else (m + (1 << 23))
    shift = e - 150
    return ("num", Fraction(sig << shift, 1) if shift >= 0 else Fraction(sig, 1 << (-shift)))


def round_fraction_to_f32_u32(val: Fraction, sign_if_zero: int = 0) -> int:
    if val == 0:
        return NEG_ZERO_U32 if sign_if_zero else POS_ZERO_U32
    sign = 1 if val < 0 else 0
    aval = -val if val < 0 else val

    # Find e = floor(log2(aval))
    num, den = aval.numerator, aval.denominator
    e = num.bit_length() - den.bit_length()
    if e >= 0:
        if num < (den << e):
            e -= 1
    else:
        if (num << (-e)) < den:
            e -= 1

    if e < -126:
        # Subnormal or underflow
        scaled = aval * (1 << 149)
        q = scaled.numerator // scaled.denominator
        rem = scaled - q
        half = Fraction(1, 2)
        if rem > half or (rem == half and (q & 1) == 1):
            q += 1
        if q == 0:
            return NEG_ZERO_U32 if sign else POS_ZERO_U32
        if q >= (1 << 23):
            return (sign << 31) | (1 << 23)
        return (sign << 31) | q

    # Normal range
    shift = 23 - e
    scaled = aval * (1 << shift) if shift >= 0 else aval / (1 << (-shift))
    q = scaled.numerator // scaled.denominator
    rem = scaled - q
    half = Fraction(1, 2)
    if rem > half or (rem == half and (q & 1) == 1):
        q += 1
    if q >= (1 << 24):
        q >>= 1
        e += 1
    exp_biased = e + 127
    if exp_biased >= 255:
        return (sign << 31) | POS_INF_U32
    return (sign << 31) | (exp_biased << 23) | (q - (1 << 23))


def oracle_add_u32(a: int, b: int) -> int:
    ka, va = decode_f32(a)
    kb, vb = decode_f32(b)
    if ka == "nan" or kb == "nan":
        return QNAN_U32
    if ka == "inf" and kb == "inf":
        return QNAN_U32 if va != vb else ((va << 31) | POS_INF_U32)
    if ka == "inf":
        return (va << 31) | POS_INF_U32
    if kb == "inf":
        return (vb << 31) | POS_INF_U32
    if ka == "zero" and kb == "zero":
        return NEG_ZERO_U32 if (va == 1 and vb == 1) else POS_ZERO_U32
    fa = Fraction(0) if ka == "zero" else va
    fb = Fraction(0) if kb == "zero" else vb
    return round_fraction_to_f32_u32(fa + fb, sign_if_zero=0)


def oracle_sub_u32(a: int, b: int) -> int:
    return oracle_add_u32(a, b ^ 0x80000000)


def oracle_mul_u32(a: int, b: int) -> int:
    ka, va = decode_f32(a)
    kb, vb = decode_f32(b)
    sa = (a >> 31) & 1
    sb = (b >> 31) & 1
    s = sa ^ sb
    if ka == "nan" or kb == "nan":
        return QNAN_U32
    if (ka == "inf" and kb == "zero") or (ka == "zero" and kb == "inf"):
        return QNAN_U32
    if ka == "inf" or kb == "inf":
        return (s << 31) | POS_INF_U32
    if ka == "zero" or kb == "zero":
        return (s << 31) | POS_ZERO_U32
    return round_fraction_to_f32_u32(va * vb, sign_if_zero=s)


def oracle_div_u32(a: int, b: int) -> int:
    ka, va = decode_f32(a)
    kb, vb = decode_f32(b)
    sa = (a >> 31) & 1
    sb = (b >> 31) & 1
    s = sa ^ sb
    if ka == "nan" or kb == "nan":
        return QNAN_U32
    if (ka == "inf" and kb == "inf") or (ka == "zero" and kb == "zero"):
        return QNAN_U32
    if ka == "inf" or kb == "zero":
        return (s << 31) | POS_INF_U32
    if kb == "inf" or ka == "zero":
        return (s << 31) | POS_ZERO_U32
    return round_fraction_to_f32_u32(va / vb, sign_if_zero=s)


def oracle_lesf2(a: int, b: int) -> int:
    ka, va = decode_f32(a)
    kb, vb = decode_f32(b)
    if ka == "nan" or kb == "nan":
        return 1
    if ka == "zero" and kb == "zero":
        return 0
    if ka == "inf" and kb == "inf":
        if va == vb:
            return 0
        return -1 if va == 1 else 1
    if ka == "inf":
        return -1 if va == 1 else 1
    if kb == "inf":
        return 1 if vb == 1 else -1
    fa = Fraction(0) if ka == "zero" else va
    fb = Fraction(0) if kb == "zero" else vb
    return -1 if fa < fb else (0 if fa == fb else 1)


def oracle_gesf2(a: int, b: int) -> int:
    ka, _ = decode_f32(a)
    kb, _ = decode_f32(b)
    if ka == "nan" or kb == "nan":
        return -1
    return oracle_lesf2(a, b)


def oracle_unordsf2(a: int, b: int) -> int:
    return 1 if (is_nan_u32(a) or is_nan_u32(b)) else 0


def oracle_floatsisf(i: int) -> int:
    return round_fraction_to_f32_u32(Fraction(i), sign_if_zero=0)


def oracle_fixsfsi(a: int) -> int:
    ka, va = decode_f32(a)
    sa = (a >> 31) & 1
    if ka == "nan" or ka == "inf":
        return -2147483648 if sa else 2147483647
    if ka == "zero":
        return 0
    # Truncate toward zero
    if va >= 0:
        t = va.numerator // va.denominator
        return 2147483647 if t >= 2147483648 else t
    t = -((-va).numerator // (-va).denominator)
    return -2147483648 if t <= -2147483648 else t


HARNESS_MCASM = """#include "_ll_std"

_start:
    ret

api fast_sf_test:unord:
    call __unordsf2
    ret

api fast_sf_test:le:
    call __lesf2
    ret

api fast_sf_test:ge:
    call __gesf2
    ret

api fast_sf_test:eq:
    call __eqsf2
    ret

api fast_sf_test:lt:
    call __ltsf2
    ret

api fast_sf_test:gt:
    call __gtsf2
    ret

api fast_sf_test:add:
    call __addsf3
    ret

api fast_sf_test:sub:
    call __subsf3
    ret

api fast_sf_test:mul:
    call __mulsf3
    ret

api fast_sf_test:div:
    call __divsf3
    ret

api fast_sf_test:i2f:
    call __floatsisf
    ret

api fast_sf_test:u2f:
    call __floatunsisf
    ret

api fast_sf_test:f2i:
    call __fixsfsi
    ret

api fast_sf_test:f2u:
    call __fixunssfsi
    ret

api fast_sf_test:d2i:
    call __fixdfsi
    ret
"""


def _compile_harness(temp: Path, tag: str, extra_flags: list[str]) -> Path:
    src = temp / "harness.mcasm"
    src.write_text(HARNESS_MCASM, encoding="utf-8")
    build_dir = temp / f"build_{tag}"
    out_zip = temp / f"pack_{tag}"
    res = subprocess.run(
        [
            str(BIN), str(src),
            "-N", "fast_sf_test",
            "-B", str(build_dir),
            "-o", str(out_zip),
            *extra_flags,
        ],
        cwd=temp,
        capture_output=True,
        text=True,
        timeout=120,
    )
    if res.returncode != 0:
        raise AssertionError(f"compile {tag} failed:\n{res.stderr}\n{res.stdout}")
    return build_dir


def _load_interp(build_dir: Path):
    old_argv = sys.argv
    try:
        sys.argv = [str(INTERP_PATH), str(build_dir)]
        spec = importlib.util.spec_from_file_location("mcfunc_interp_inst", INTERP_PATH)
        mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(mod)
        mod.run_init()
        return mod
    finally:
        sys.argv = old_argv


def _call_interp(interp, fn: str, r0: int, r1: int = 0) -> tuple[int, int]:
    # Seed callee-saved registers & rsp to verify fast_sf preserves them
    sentinels = {f"x{k}": 0x1000 + k for k in range(16)}
    sentinels["rsp"] = 65536
    for reg, val in sentinels.items():
        interp.sset(reg, val)
    interp.sset("r0", r0)
    interp.sset("r1", r1)
    interp.counting = True
    interp.counter = 0
    interp.run_top(fn, None)
    interp.counting = False
    for reg, val in sentinels.items():
        if interp.sget(reg) != val:
            raise AssertionError(f"{fn} clobbered callee-saved {reg}: expected {val}, got {interp.sget(reg)}")
    return interp.sget("rax"), interp.counter


def test_cli_selection() -> None:
    # Compare the selected body against each source after preprocessing.
    # Register allocation and stack size can change with any LLVM rebuild.
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)

        def addsf3(tag: str, includes: str, *flags: str) -> list[str]:
            src = temp / f"{tag}.mcasm"
            src.write_text(includes + "\n_start:\n    call __addsf3\n    ret\n", encoding="utf-8")
            subprocess.run(
                [str(BIN), str(src), *flags, "-N", "repro", "-E", "-B", str(temp / tag)],
                cwd=temp, capture_output=True, text=True, timeout=60, check=True,
            )
            lines = src.with_suffix(".mci").read_text(encoding="utf-8").splitlines()
            body = []
            for line in lines[lines.index("__addsf3:") + 1:]:
                if line.endswith(":") and not line.startswith("__addsf3."):
                    break
                if line and line != "nop":
                    body.append(line)
            return body

        default = addsf3("default", '#include "_ll_std"')
        fast = addsf3("fast", '#include "_ll_std"', "--enable-fast-sf")
        if not default or default == fast:
            raise AssertionError("expected distinct __addsf3 implementations")
        rt_includes = '#include "compiler_rt/fp_mode.mch"\n#include "compiler_rt/addsf3.mch"'
        if default != addsf3("rt", rt_includes):
            raise AssertionError("default -E did not select compiler-rt __addsf3")
        if fast != addsf3("sf", '#include "fast_sf/addsf3.mch"'):
            raise AssertionError("--enable-fast-sf did not select fast_sf __addsf3")


def _run_bit_exact_suite(interp, label: str) -> dict[str, float]:
    stats: dict[str, list[int]] = {
        "cmp": [], "i2f": [], "f2i": [], "add": [], "sub": [], "mul": [], "div": []
    }

    # 1) Compare vectors
    cmp_vals = [
        POS_ZERO_U32, NEG_ZERO_U32,
        0x00000001, 0x80000001,      # +/- smallest subnormal
        0x007FFFFF, 0x807FFFFF,      # +/- largest subnormal
        0x00800000, 0x80800000,      # +/- smallest normal
        f32_u32(1.0), f32_u32(-1.0),
        f32_u32(1.5), f32_u32(-1.5),
        f32_u32(100.25), f32_u32(-100.25),
        POS_INF_U32, NEG_INF_U32,
        QNAN_U32, 0xFFFFFFFF, 0x7F800001,
    ]
    for a in cmp_vals:
        for b in cmp_vals:
            got_le, c_le = _call_interp(interp, "fast_sf_test:le", u32_to_i32(a), u32_to_i32(b))
            exp_le = oracle_lesf2(a, b)
            if got_le != exp_le:
                raise AssertionError(f"[{label}] __lesf2(0x{a:08x}, 0x{b:08x}): got {got_le}, exp {exp_le}")
            stats["cmp"].append(c_le)

            got_ge, c_ge = _call_interp(interp, "fast_sf_test:ge", u32_to_i32(a), u32_to_i32(b))
            exp_ge = oracle_gesf2(a, b)
            if got_ge != exp_ge:
                raise AssertionError(f"[{label}] __gesf2(0x{a:08x}, 0x{b:08x}): got {got_ge}, exp {exp_ge}")
            stats["cmp"].append(c_ge)

            got_un, _ = _call_interp(interp, "fast_sf_test:unord", u32_to_i32(a), u32_to_i32(b))
            exp_un = oracle_unordsf2(a, b)
            if got_un != exp_un:
                raise AssertionError(f"[{label}] __unordsf2(0x{a:08x}, 0x{b:08x}): got {got_un}, exp {exp_un}")

    # Verify alias symbols
    for alias, exp_fn in (("eq", oracle_lesf2), ("lt", oracle_lesf2), ("gt", oracle_gesf2)):
        for a, b in ((f32_u32(1.0), f32_u32(2.0)), (f32_u32(2.0), f32_u32(2.0)), (QNAN_U32, f32_u32(1.0))):
            got, _ = _call_interp(interp, f"fast_sf_test:{alias}", u32_to_i32(a), u32_to_i32(b))
            if got != exp_fn(a, b):
                raise AssertionError(f"[{label}] __{alias}sf2 mismatch")

    # 2) int -> float
    i2f_vals = [
        0, 1, -1, 2, -2, 3, -3, 7, -7, 255, -255, 256, -256,
        65535, 65536, (1 << 23) - 1, (1 << 23), (1 << 23) + 1,
        (1 << 24) - 1, (1 << 24), (1 << 24) + 1, (1 << 24) + 2, (1 << 24) + 3,
        -((1 << 24) + 1), -((1 << 24) + 3),
        (1 << 25) + 2, (1 << 25) + 6,
        0x7FFFFF80, 0x7FFFFFBF, 0x7FFFFFC0,
        2147483647, -2147483647, -2147483648,
    ]
    for v in i2f_vals:
        got_i, c = _call_interp(interp, "fast_sf_test:i2f", v)
        got_u = i32_to_u32(got_i)
        exp_u = oracle_floatsisf(v)
        if got_u != exp_u:
            raise AssertionError(f"[{label}] __floatsisf({v}): got 0x{got_u:08x}, exp 0x{exp_u:08x}")
        stats["i2f"].append(c)

    # Unsigned inputs use the same 32 score bits. Exercise halfway cases
    # with both parities, and the carry into the exponent at 2**32.
    for v in (
        0, 1, 255, (1 << 24) + 1, (1 << 24) + 3, 0x7FFFFFFF, 0x80000000,
        0x8000007F, 0x80000080, 0x80000081, 0x80000180,
        0xFFFFFF7F, 0xFFFFFF80, 0xFFFFFFFF,
    ):
        got_i, _ = _call_interp(interp, "fast_sf_test:u2f", u32_to_i32(v))
        got_u = i32_to_u32(got_i)
        exp_u = oracle_floatsisf(v)
        if got_u != exp_u:
            raise AssertionError(f"[{label}] __floatunsisf({v}): got 0x{got_u:08x}, exp 0x{exp_u:08x}")

    # 3) float -> int
    f2i_vals = [
        POS_ZERO_U32, NEG_ZERO_U32,
        0x00000001, 0x007FFFFF, f32_u32(0.5), f32_u32(-0.5),
        f32_u32(0.9999999), f32_u32(-0.9999999),
        f32_u32(1.0), f32_u32(-1.0),
        f32_u32(12345.75), f32_u32(-12345.75),
        f32_u32(float(1 << 23)), f32_u32(-float(1 << 23)),
        f32_u32(float(0x7FFFFF80)), f32_u32(-float(0x7FFFFF80)),
        0xCF000000,  # -2^31 exact
        0x4F000000,  # +2^31 (saturates)
        0x4F000001, 0xCF000001, 0x4FFFFFFF, 0xCFFFFFFF,
        0x50000000, 0xD0000000,
        POS_INF_U32, NEG_INF_U32, QNAN_U32,
    ]
    for u in f2i_vals:
        got, c = _call_interp(interp, "fast_sf_test:f2i", u32_to_i32(u))
        exp = oracle_fixsfsi(u)
        if got != exp:
            raise AssertionError(f"[{label}] __fixsfsi(0x{u:08x}): got {got}, exp {exp}")
        stats["f2i"].append(c)

    for u, expected in [
        (0x00000001, 0), (0xBF800000, 0), (0x3FC00000, 1),
        (0x4EFFFFFF, 0x7FFFFF80), (0x4F000000, 0x80000000),
        (0x4F000001, 0x80000100), (0x4F7FFFFF, 0xFFFFFF00),
        (0x4F800000, 0xFFFFFFFF), (POS_INF_U32, 0xFFFFFFFF),
    ]:
        got, _ = _call_interp(interp, "fast_sf_test:f2u", u32_to_i32(u))
        assert got == u32_to_i32(expected), (label, "__fixunssfsi", hex(u), got)

    # 4) add & sub
    arith_vals = [
        POS_ZERO_U32, NEG_ZERO_U32,
        0x00000001, 0x80000001,
        0x00000002, 0x80000003,
        0x007FFFFF, 0x807FFFFF,
        0x00800000, 0x80800000,
        0x00800001, 0x80800001,
        f32_u32(1.0), f32_u32(-1.0),
        f32_u32(1.0 + 2**-23), f32_u32(2**-24), f32_u32(2**-24 + 2**-47),
        f32_u32(-2**-25), f32_u32(-(2**-25 + 2**-48)),
        f32_u32(3.5), f32_u32(-2.25),
        f32_u32(1e-20), f32_u32(1e20),
        0x7F7FFFFF, 0xFF7FFFFF,  # +/- FLT_MAX
        POS_INF_U32, NEG_INF_U32, QNAN_U32, 0x7F812345,
    ]
    for a in arith_vals:
        for b in arith_vals:
            got_add_i, c_add = _call_interp(interp, "fast_sf_test:add", u32_to_i32(a), u32_to_i32(b))
            got_add = i32_to_u32(got_add_i)
            exp_add = oracle_add_u32(a, b)
            if is_nan_u32(exp_add):
                if not is_nan_u32(got_add):
                    raise AssertionError(f"[{label}] __addsf3(0x{a:08x}, 0x{b:08x}): got 0x{got_add:08x}, exp NaN")
            elif got_add != exp_add:
                raise AssertionError(f"[{label}] __addsf3(0x{a:08x}, 0x{b:08x}): got 0x{got_add:08x}, exp 0x{exp_add:08x}")
            stats["add"].append(c_add)

            got_sub_i, c_sub = _call_interp(interp, "fast_sf_test:sub", u32_to_i32(a), u32_to_i32(b))
            got_sub = i32_to_u32(got_sub_i)
            exp_sub = oracle_sub_u32(a, b)
            if is_nan_u32(exp_sub):
                if not is_nan_u32(got_sub):
                    raise AssertionError(f"[{label}] __subsf3(0x{a:08x}, 0x{b:08x}): got 0x{got_sub:08x}, exp NaN")
            elif got_sub != exp_sub:
                raise AssertionError(f"[{label}] __subsf3(0x{a:08x}, 0x{b:08x}): got 0x{got_sub:08x}, exp 0x{exp_sub:08x}")
            stats["sub"].append(c_sub)

    # 5) mul & div
    muldiv_vals = [
        POS_ZERO_U32, NEG_ZERO_U32,
        0x00000001, 0x80000001,
        0x00400000, 0x007FFFFF,
        0x00800000, 0x80800000,
        f32_u32(0.5), f32_u32(-0.5),
        f32_u32(1.0), f32_u32(-1.0),
        f32_u32(1.5), f32_u32(3.0), f32_u32(7.0), f32_u32(-0.1),
        f32_u32(1.0 + 2**-23), f32_u32(1.0 + 2**-22),
        f32_u32(2**-64), f32_u32(2**-85), f32_u32(2**100),
        0x7F7FFFFF, 0xFF7FFFFF,
        POS_INF_U32, NEG_INF_U32, QNAN_U32,
    ]
    for a in muldiv_vals:
        for b in muldiv_vals:
            got_mul_i, c_mul = _call_interp(interp, "fast_sf_test:mul", u32_to_i32(a), u32_to_i32(b))
            got_mul = i32_to_u32(got_mul_i)
            exp_mul = oracle_mul_u32(a, b)
            if is_nan_u32(exp_mul):
                if not is_nan_u32(got_mul):
                    raise AssertionError(f"[{label}] __mulsf3(0x{a:08x}, 0x{b:08x}): got 0x{got_mul:08x}, exp NaN")
            elif got_mul != exp_mul:
                raise AssertionError(f"[{label}] __mulsf3(0x{a:08x}, 0x{b:08x}): got 0x{got_mul:08x}, exp 0x{exp_mul:08x}")
            stats["mul"].append(c_mul)

            got_div_i, c_div = _call_interp(interp, "fast_sf_test:div", u32_to_i32(a), u32_to_i32(b))
            got_div = i32_to_u32(got_div_i)
            exp_div = oracle_div_u32(a, b)
            if is_nan_u32(exp_div):
                if not is_nan_u32(got_div):
                    raise AssertionError(f"[{label}] __divsf3(0x{a:08x}, 0x{b:08x}): got 0x{got_div:08x}, exp NaN")
            elif got_div != exp_div:
                raise AssertionError(f"[{label}] __divsf3(0x{a:08x}, 0x{b:08x}): got 0x{got_div:08x}, exp 0x{exp_div:08x}")
            stats["div"].append(c_div)

    return {k: sum(v) / len(v) for k, v in stats.items()}


def _benchmark_commands(interp) -> dict[str, float]:
    pairs = [
        (f32_u32(1.5), f32_u32(2.25)),
        (f32_u32(-3.75), f32_u32(1.25)),
        (f32_u32(100.5), f32_u32(0.125)),
        (f32_u32(1e-20), f32_u32(1e20)),
        (0x00400000, f32_u32(0.5)),
    ]
    out: dict[str, list[int]] = {k: [] for k in ("cmp", "i2f", "f2i", "add", "sub", "mul", "div")}
    for a, b in pairs:
        _, c = _call_interp(interp, "fast_sf_test:le", u32_to_i32(a), u32_to_i32(b))
        out["cmp"].append(c)
        _, c = _call_interp(interp, "fast_sf_test:add", u32_to_i32(a), u32_to_i32(b))
        out["add"].append(c)
        _, c = _call_interp(interp, "fast_sf_test:sub", u32_to_i32(a), u32_to_i32(b))
        out["sub"].append(c)
        _, c = _call_interp(interp, "fast_sf_test:mul", u32_to_i32(a), u32_to_i32(b))
        out["mul"].append(c)
        _, c = _call_interp(interp, "fast_sf_test:div", u32_to_i32(a), u32_to_i32(b))
        out["div"].append(c)
        _, c = _call_interp(interp, "fast_sf_test:f2i", u32_to_i32(a))
        out["f2i"].append(c)
    for iv in (0, 1, -42, 123456789, -2147483647):
        _, c = _call_interp(interp, "fast_sf_test:i2f", iv)
        out["i2f"].append(c)
    return {k: sum(v) / len(v) for k, v in out.items()}


def test_fast_sf_exact_and_benchmark() -> None:
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        b_fast_o2 = _compile_harness(temp, "fast_o2", ["--enable-fast-sf", "-O2"])
        b_fast_o0 = _compile_harness(temp, "fast_o0", ["--enable-fast-sf", "-O0"])
        b_rt_o2 = _compile_harness(temp, "rt_o2", ["-O2"])

        interp_o0 = _load_interp(b_fast_o0)
        _run_bit_exact_suite(interp_o0, "fast_sf -O0")

        interp_o2 = _load_interp(b_fast_o2)
        _run_bit_exact_suite(interp_o2, "fast_sf -O2")
        fast_avg = _benchmark_commands(_load_interp(b_fast_o2))

        interp_rt = _load_interp(b_rt_o2)
        _run_bit_exact_suite(interp_rt, "compiler-rt -O2")
        # Both precisions share the signed conversion implementation.
        for value in (2**31 - 1.5, 2**31, 2**31 + 1, 2**32 - 1):
            for x in (value, -value):
                lo, hi = struct.unpack("<ii", struct.pack("<d", x))
                got, _ = _call_interp(interp_rt, "fast_sf_test:d2i", lo, hi)
                expected = max(-(2**31), min(2**31 - 1, int(x)))
                if got != expected:
                    raise AssertionError(f"__fixdfsi({x}) returned {got}, expected {expected}")
        rt_avg = _benchmark_commands(_load_interp(b_rt_o2))

        print("Benchmark (avg MC commands/call, -O2):")
        for op in ("cmp", "i2f", "f2i", "add", "sub", "mul", "div"):
            speedup = rt_avg[op] / fast_avg[op]
            print(f"  {op:4s}: compiler-rt={rt_avg[op]:7.1f}  fast_sf={fast_avg[op]:6.1f}  ({speedup:.1f}x)")
            if fast_avg[op] >= rt_avg[op]:
                raise AssertionError(f"fast_sf {op} was not faster than compiler-rt")


def main() -> int:
    if not BIN.exists():
        print(f"clang-mc not found at {BIN}; build first.", file=sys.stderr)
        return 2

    checks = (
        ("cli_selection", test_cli_selection),
        ("fast_sf_exact_and_benchmark", test_fast_sf_exact_and_benchmark),
    )
    failures = 0
    for name, check in checks:
        try:
            check()
        except Exception as exc:  # noqa: BLE001
            print(f"FAIL {name}: {exc}")
            failures += 1
        else:
            print(f"PASS {name}")

    print(f"\n{len(checks) - failures}/{len(checks)} checks passed")
    return 1 if failures else 0


if __name__ == "__main__":
    raise SystemExit(main())
