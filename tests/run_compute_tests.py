#!/usr/bin/env python3
"""Verify Minecraft 26.3 `/compute` arithmetic acceleration (Items 1 & 2):
  - Version gating (--mc-version 1.21.4 vs 26.3) & provider WPO
  - Bit-exact dynamic shifts (__pow2u, __bit_shl, __bit_sar, __bit_shr) & isqrt
  - Bit-exact IEEE-754 unpack/pack round-trip & <math.h> *f() hardware FPU accuracy
  - Native <mcfpu.h> fused ops (dot4, poly3, hypot, length3)
  - Head-to-head command count benchmark (1.21.4 vs 26.3 /compute)
"""
from __future__ import annotations

import importlib.util
import json
import math
import struct
import subprocess
import sys
import tempfile
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
BIN = ROOT / "build" / "bin" / ("clang-mc.exe" if sys.platform == "win32" else "clang-mc")
INTERP_PATH = ROOT / "tools" / "foo-benchmark" / "mcfunc_interp.py"

QNAN_U32 = 0x7FC00000
POS_INF_U32 = 0x7F800000
NEG_INF_U32 = 0xFF800000


def u32_to_i32(u: int) -> int:
    u &= 0xFFFFFFFF
    return u - 0x100000000 if (u & 0x80000000) else u


def i32_to_u32(i: int) -> int:
    return i & 0xFFFFFFFF


def f32_u32(v: float) -> int:
    return struct.unpack("<I", struct.pack("<f", v))[0]


def u32_f32(u: int) -> float:
    return struct.unpack("<f", struct.pack("<I", u & 0xFFFFFFFF))[0]


def is_nan_u32(u: int) -> bool:
    return (u & 0x7FFFFFFF) > POS_INF_U32


def ulp_dist(a_u32: int, b_u32: int) -> int:
    def to_ordered(u: int) -> int:
        return (u - 0x80000000) if (u & 0x80000000) == 0 else (0x80000000 - (u & 0x7FFFFFFF))
    return abs(to_ordered(a_u32) - to_ordered(b_u32))


def load_interp(zip_path: Path):
    old_argv = sys.argv
    sys.argv = ["mcfunc_interp.py", str(zip_path)]
    try:
        spec = importlib.util.spec_from_file_location("mcfunc_interp_compute", INTERP_PATH)
        mod = importlib.util.module_from_spec(spec)
        spec.loader.exec_module(mod)
        mod.run_init()
        return mod
    finally:
        sys.argv = old_argv


def compile_mcasm(src: str, tmp: Path, name: str, extra_args: list[str]) -> Path:
    src_path = tmp / f"{name}.mcasm"
    bdir = tmp / f"build_{name}"
    out_base = tmp / f"out_{name}"
    src_path.write_text(src, encoding="utf-8")
    cmd = [
        str(BIN),
        str(src_path),
        "-o", str(out_base),
        "-B", str(bdir),
        "-N", name,
        *extra_args,
    ]
    proc = subprocess.run(cmd, cwd=ROOT, capture_output=True, text=True)
    if proc.returncode != 0:
        raise AssertionError(
            f"clang-mc failed ({name}): rc={proc.returncode}\nSTDOUT:\n{proc.stdout}\nSTDERR:\n{proc.stderr}"
        )
    return Path(str(out_base) + ".zip")


def test_version_gating_and_wpo(tmp: Path) -> None:
    src = """#include "_ll_libc"
api test_gate:run:
    mov r0, 1082130432
    call sqrtf
    ret
"""
    # 1) Default 1.21.4: pack_format 61, zero providers, zero compute cmds
    z1214 = compile_mcasm(src, tmp, "gate_1214", ["-O2"])
    with zipfile.ZipFile(z1214) as zf:
        names = zf.namelist()
        mcmeta = json.loads(zf.read("pack.mcmeta").decode("utf-8"))
        assert mcmeta["pack"]["pack_format"] == 61, f"expected pack_format 61, got {mcmeta}"
        provs = [n for n in names if "context_int_provider" in n or "context_float_provider" in n]
        assert not provs, f"1.21.4 must not package 26.3 providers: {provs}"
        for n in names:
            if n.endswith(".mcfunction"):
                txt = zf.read(n).decode("utf-8")
                assert "compute default" not in txt, f"1.21.4 emitted /compute in {n}"

    # 2) --mc-version 26.3 -O2: pack_format 121, ONLY referenced providers packaged!
    z263 = compile_mcasm(src, tmp, "gate_263", ["-O2", "--mc-version", "26.3"])
    with zipfile.ZipFile(z263) as zf:
        names = set(zf.namelist())
        mcmeta = json.loads(zf.read("pack.mcmeta").decode("utf-8"))
        assert mcmeta["pack"]["pack_format"] == 121, f"expected pack_format 121, got {mcmeta}"
        assert "data/std/context_float_provider/fpu/sqrt.json" in names
        assert "data/std/context_float_provider/fpu/unpack_normal.json" in names
        assert "data/std/context_int_provider/fpu_int/sig_normal.json" in names
        # Unused providers must be pruned by WPO!
        assert "data/std/context_float_provider/fpu/dot4.json" not in names
        assert "data/std/context_float_provider/fpu/poly3.json" not in names
        assert "data/std/context_int_provider/bits/shr_neg_r0_r1.json" not in names
        assert "data/std/context_int_provider/math/isqrt_r0.json" not in names
    print("PASS version_gating_and_wpo")


def test_shifts_and_isqrt(tmp: Path) -> None:
    src = """#include "_ll_std"
api t_shift:pow2u:
    call __pow2u
    ret
api t_shift:shl:
    call __bit_shl
    ret
api t_shift:sar:
    call __bit_sar
    ret
api t_shift:shr:
    call __bit_shr
    ret
api t_shift:isqrt:
    inline function std:fpu_fn/isqrt
    ret
"""
    z263 = compile_mcasm(src, tmp, "shifts_263", ["-O2", "--mc-version", "26.3"])
    src_1214 = """#include "_ll_std"
api t_shift:pow2u:
    call __pow2u
    ret
api t_shift:shl:
    call __bit_shl
    ret
api t_shift:sar:
    call __bit_sar
    ret
api t_shift:shr:
    call __bit_shr
    ret
"""
    z1214 = compile_mcasm(src_1214, tmp, "shifts_1214", ["-O2"])

    m263 = load_interp(z263)
    m1214 = load_interp(z1214)

    def call_op(mod, fn, r0, r1=0):
        mod.sset("r0", r0)
        mod.sset("r1", r1)
        mod.counter = 0
        mod.counting = True
        mod.run_top(fn, None)
        mod.counting = False
        return mod.sget("rax"), mod.counter

    # Exhaustive __pow2u
    p2_old, p2_new = [], []
    for b in list(range(-2, 34)):
        got, c263 = call_op(m263, "t_shift:pow2u", b)
        exp, c1214 = call_op(m1214, "t_shift:pow2u", b)
        assert got == exp, f"__pow2u({b}): got {got}, expected {exp}"
        if 0 <= b <= 31:
            p2_old.append(c1214)
            p2_new.append(c263)

    # Exhaustive shift matrix
    vals = [
        0, 1, -1, 2, -2, 3, -3, 7, -7, 255, -256,
        0x12345678, -0x12345678, 0x55555555, u32_to_i32(0xAAAAAAAA),
        0x7FFFFFFF, -0x80000000, -0x7FFFFFFF,
    ]
    shifts = [-1, 0, 1, 2, 7, 15, 16, 23, 30, 31, 32]
    stats = {k: ([], []) for k in ("shl", "sar", "shr")}

    for a in vals:
        for b in shifts:
            # shl
            got, c263 = call_op(m263, "t_shift:shl", a, b)
            exp, c1214 = call_op(m1214, "t_shift:shl", a, b)
            assert got == exp, f"__bit_shl({a}, {b}): got {got}, expected {exp}"
            if 0 <= b <= 31:
                stats["shl"][0].append(c1214)
                stats["shl"][1].append(c263)

            # sar (valid C range 0..31)
            if 0 <= b <= 31:
                got, c263 = call_op(m263, "t_shift:sar", a, b)
                exp, c1214 = call_op(m1214, "t_shift:sar", a, b)
                assert got == exp, f"__bit_sar({a}, {b}): got {got}, expected {exp}"
                stats["sar"][0].append(c1214)
                stats["sar"][1].append(c263)

                got, c263 = call_op(m263, "t_shift:shr", a, b)
                exp, c1214 = call_op(m1214, "t_shift:shr", a, b)
                assert got == exp, f"__bit_shr({a}, {b}): got {got}, expected {exp}"
                stats["shr"][0].append(c1214)
                stats["shr"][1].append(c263)

    # Exact isqrt including tricky float rounding boundary squares
    isqrt_cases = [
        -100, -1, 0, 1, 2, 3, 4, 8, 9, 15, 16, 255, 256, 65535, 65536,
        16777215, 16777216, 16785408, 16785409, 16785410,
        99999999, 100000000, 100000001,
        2147395599, 2147395600, 2147395601, 2147483647,
    ]
    isqrt_cmds = []
    for x in isqrt_cases:
        got, c263 = call_op(m263, "t_shift:isqrt", x)
        exp = math.isqrt(x) if x > 0 else 0
        assert got == exp, f"isqrt({x}): got {got}, expected {exp}"
        if x > 0:
            isqrt_cmds.append(c263)

    print("Shift & Integer Builtin Benchmark (avg MC cmds/call, -O2):")
    print(f"  __pow2u  : 1.21.4={sum(p2_old)/len(p2_old):6.1f}  26.3={sum(p2_new)/len(p2_new):5.1f}  ({(sum(p2_old)/len(p2_old))/(sum(p2_new)/len(p2_new)):5.1f}x)")
    for k in ("shl", "sar", "shr"):
        o = sum(stats[k][0]) / len(stats[k][0])
        n = sum(stats[k][1]) / len(stats[k][1])
        print(f"  __bit_{k}: 1.21.4={o:6.1f}  26.3={n:5.1f}  ({o/n:5.1f}x)")
    print(f"  mc_isqrt : 26.3 avg={sum(isqrt_cmds)/len(isqrt_cmds):5.1f} cmds (exact for all {len(isqrt_cases)} cases)")
    print("PASS shifts_and_isqrt")


def test_fpu_and_mathf(tmp: Path) -> None:
    src = """#include "_ll_libc"
api t_fpu:roundtrip:
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_a
    inline data modify storage std:vm fpu_r set from storage std:vm fpu_a
    inline function std:fpu_fn/pack_r
    ret
api t_fpu:fabsf:
    call fabsf
    ret
api t_fpu:sqrtf:
    call sqrtf
    ret
api t_fpu:sinf:
    call sinf
    ret
api t_fpu:cosf:
    call cosf
    ret
api t_fpu:tanf:
    call tanf
    ret
api t_fpu:expf:
    call expf
    ret
api t_fpu:powf:
    call powf
    ret
api t_fpu:fmodf:
    call fmodf
    ret
api t_fpu:floorf:
    call floorf
    ret
api t_fpu:ceilf:
    call ceilf
    ret
api t_fpu:truncf:
    call truncf
    ret
api t_fpu:roundf:
    call roundf
    ret
api t_fpu:dot4:
    inline data modify storage std:vm fpu_r set compute default float std:fpu/dot4
    ret
api t_fpu:poly3:
    inline data modify storage std:vm fpu_r set compute default float std:fpu/poly3
    ret
api t_fpu:hypot:
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_a
    inline scoreboard players operation t0 vm_regs = r1 vm_regs
    inline function std:fpu_fn/unpack_b
    inline data modify storage std:vm fpu_r set compute default float std:fpu/hypot
    inline function std:fpu_fn/pack_r
    ret
api t_fpu:length3:
    inline scoreboard players operation t0 vm_regs = r0 vm_regs
    inline function std:fpu_fn/unpack_a
    inline scoreboard players operation t0 vm_regs = r1 vm_regs
    inline function std:fpu_fn/unpack_b
    inline scoreboard players operation t0 vm_regs = r2 vm_regs
    inline function std:fpu_fn/unpack_c
    inline data modify storage std:vm fpu_r set compute default float std:fpu/length3
    inline function std:fpu_fn/pack_r
    ret
"""
    z263 = compile_mcasm(src, tmp, "mathf_263", ["-O2", "--mc-version", "26.3"])
    m = load_interp(z263)

    def call_f(fn, u0, u1=0, u2=0):
        m.sset("r0", u32_to_i32(u0))
        m.sset("r1", u32_to_i32(u1))
        m.sset("r2", u32_to_i32(u2))
        m.counter = 0
        m.counting = True
        m.run_top(fn, None)
        m.counting = False
        return i32_to_u32(m.sget("rax")), m.counter

    # 1) Bit-exact IEEE-754 unpack/pack round-trip
    rt_bits = [
        0x00000000,  # +0.0
        0x00000001,  # min subnormal 2^-149
        0x80000001,  # -min subnormal
        0x00400000,  # mid subnormal
        0x007FFFFF,  # max subnormal
        0x00800000,  # FLT_MIN (2^-126)
        0x80800000,  # -FLT_MIN
        f32_u32(1e-20), f32_u32(-1e-20),
        f32_u32(0.5), f32_u32(-0.5),
        f32_u32(1.0), f32_u32(-1.0),
        f32_u32(1.9999999), f32_u32(-1.9999999),
        f32_u32(3.1415927), f32_u32(-12345.625),
        f32_u32(1e20), f32_u32(-1e30),
        0x7F7FFFFF,  # FLT_MAX
        0xFF7FFFFF,  # -FLT_MAX
    ]
    for u in rt_bits:
        got, _ = call_f("t_fpu:roundtrip", u)
        assert got == u, f"roundtrip(0x{u:08X} = {u32_f32(u)}): got 0x{got:08X} ({u32_f32(got)})"

    # 2) <math.h> *f() verification & command count stats
    cmd_stats = {}

    # fabsf (bit-exact!)
    cs = []
    for x in [0.0, -0.0, 1.5, -1.5, -1e-40, -3.4e38, float("-inf")]:
        u = f32_u32(x)
        got, c = call_f("t_fpu:fabsf", u)
        assert got == (u & 0x7FFFFFFF), f"fabsf({x}): got 0x{got:08X}"
        cs.append(c)
    cmd_stats["fabsf"] = sum(cs) / len(cs)

    # Unary transcendental & rounding tests
    unary_specs = [
        ("sqrtf", [0.0, 0.25, 1.0, 2.0, 9.0, 123.456, 1e12, 1e-20], lambda x: math.sqrt(x), 1),
        ("sinf", [0.0, 0.5, 1.0, -1.2345, 3.1415927, -6.2831855, 10.0], lambda x: math.sin(x), 1),
        ("cosf", [0.0, 0.5, 1.0, -1.2345, 3.1415927, -6.2831855, 10.0], lambda x: math.cos(x), 1),
        ("tanf", [0.0, 0.25, -0.5, 1.0, -1.2, 2.5], lambda x: math.tan(x), 2),
        ("expf", [0.0, 1.0, -1.0, 2.5, -5.0, 10.0, -20.0, 50.0], lambda x: math.exp(x), 20),
        ("floorf", [0.0, 1.0, 1.1, 1.9, -0.1, -1.0, -1.1, -1.9, 12345.75, -12345.25, 1e10], lambda x: math.floor(x), 0),
        ("ceilf", [0.0, 1.0, 1.1, 1.9, -0.1, -1.0, -1.1, -1.9, 12345.25, -12345.75, 1e10], lambda x: math.copysign(float(math.ceil(x)), x), 0),
        ("truncf", [0.0, 1.1, 1.9, -0.1, -1.1, -1.9, 12345.9, -12345.9, 1e10], lambda x: math.copysign(float(math.trunc(x)), x), 0),
        ("roundf", [0.0, 0.4, 0.5, 0.6, 2.5, -0.4, -0.5, -0.6, -2.5, 123.5, -123.5],
         lambda x: math.copysign(math.floor(abs(x) + 0.5), x), 0),
    ]
    for name, inputs, ref_fn, max_ulp in unary_specs:
        cs = []
        for x in inputs:
            u = f32_u32(x)
            got, c = call_f(f"t_fpu:{name}", u)
            exp = f32_u32(ref_fn(u32_f32(u)))
            d = ulp_dist(got, exp)
            assert d <= max_ulp, f"{name}({x}): got {u32_f32(got)} (0x{got:08X}), exp {u32_f32(exp)} (0x{exp:08X}), ulp={d}"
            cs.append(c)
        cmd_stats[name] = sum(cs) / len(cs)

    # Edge cases: NaN, Inf, domain errors
    got, _ = call_f("t_fpu:sqrtf", f32_u32(-1.0))
    assert is_nan_u32(got), f"sqrtf(-1) should be NaN, got 0x{got:08X}"
    got, _ = call_f("t_fpu:sqrtf", POS_INF_U32)
    assert got == POS_INF_U32
    got, _ = call_f("t_fpu:expf", f32_u32(100.0))
    assert got == POS_INF_U32
    got, _ = call_f("t_fpu:expf", f32_u32(-200.0))
    assert got == 0
    got, _ = call_f("t_fpu:fmodf", f32_u32(5.0), 0)
    assert is_nan_u32(got), f"fmodf(5, 0) should be NaN"
    got, _ = call_f("t_fpu:powf", f32_u32(-2.0), f32_u32(0.5))
    assert is_nan_u32(got), f"powf(-2, 0.5) should be NaN"

    # Binary powf & fmodf
    for name, pairs, ref_fn, max_ulp in [
        ("powf", [(2.0, 0.0), (2.0, 3.0), (2.0, 10.0), (3.5, 2.5), (10.0, -2.0), (1.0, 99.0), (-2.0, 3.0)],
         lambda a, b: math.pow(a, b), 2),
        ("fmodf", [(5.5, 2.0), (-5.5, 2.0), (10.25, 3.5), (-10.25, -3.5), (4.0, 2.0), (-4.0, 2.0)],
         lambda a, b: math.fmod(a, b), 1),
    ]:
        cs = []
        for a, b in pairs:
            ua, ub = f32_u32(a), f32_u32(b)
            got, c = call_f(f"t_fpu:{name}", ua, ub)
            exp = f32_u32(ref_fn(u32_f32(ua), u32_f32(ub)))
            d = ulp_dist(got, exp)
            assert d <= max_ulp, f"{name}({a},{b}): got {u32_f32(got)}, exp {u32_f32(exp)}, ulp={d}"
            cs.append(c)
        cmd_stats[name] = sum(cs) / len(cs)

    # hypot & length3
    got, c_hyp = call_f("t_fpu:hypot", f32_u32(3.0), f32_u32(4.0))
    assert ulp_dist(got, f32_u32(5.0)) == 0
    got, c_len3 = call_f("t_fpu:length3", f32_u32(2.0), f32_u32(3.0), f32_u32(6.0))
    assert ulp_dist(got, f32_u32(7.0)) == 0

    # Fused 1-command dot4 & poly3 directly in native FPU slots
    m.STORAGE.update({
        "fpu_a": 2.0, "fpu_a0": 1.5, "fpu_a1": -2.0, "fpu_a2": 3.0, "fpu_a3": 4.5,
        "fpu_b0": 2.0, "fpu_b1": 4.0, "fpu_b2": -1.0, "fpu_b3": 2.0,
    })
    m.counter = 0; m.counting = True
    m.run_top("t_fpu:dot4", None)
    m.counting = False
    c_dot4 = m.counter
    got_dot4 = m.STORAGE["fpu_r"]
    # 1.5*2 + (-2)*4 + 3*(-1) + 4.5*2 = 3 - 8 - 3 + 9 = 1.0
    assert abs(got_dot4 - 1.0) < 1e-6, f"dot4 got {got_dot4}"

    m.counter = 0; m.counting = True
    m.run_top("t_fpu:poly3", None)
    m.counting = False
    c_poly3 = m.counter
    got_poly3 = m.STORAGE["fpu_r"]
    # 1.5*8 - 2*4 + 3*2 + 4.5 = 12 - 8 + 6 + 4.5 = 14.5
    assert abs(got_poly3 - 14.5) < 1e-6, f"poly3 got {got_poly3}"

    print("MC 26.3 /compute <math.h> *f() & <mcfpu.h> Benchmark (avg MC cmds/call, -O2):")
    for k, v in cmd_stats.items():
        print(f"  {k:<8s}: {v:5.1f} cmds (0 macros)")
    print(f"  hypot   : {c_hyp:5.1f} cmds (unpack+compute+pack)")
    print(f"  length3 : {c_len3:5.1f} cmds (unpack+compute+pack)")
    print(f"  dot4    : {c_dot4:5.1f} cmd  (native FPU slot!)")
    print(f"  poly3   : {c_poly3:5.1f} cmd  (native FPU slot!)")
    print("PASS fpu_and_mathf")


def test_fast_sf_with_mc263(tmp: Path) -> None:
    """Ensure --enable-fast-sf works cleanly alongside --mc-version 26.3 (via 26.3 pow2u_helper)."""
    src = """#include "_ll_std"
api t_fsf:i2f:
    call __floatsisf
    ret
api t_fsf:add:
    call __addsf3
    ret
api t_fsf:mul:
    call __mulsf3
    ret
api t_fsf:div:
    call __divsf3
    ret
"""
    z = compile_mcasm(src, tmp, "fsf_263", ["-O2", "--enable-fast-sf", "--mc-version", "26.3"])
    m = load_interp(z)

    def run2(fn, a, b=0):
        m.sset("r0", a)
        m.sset("r1", b)
        m.run_top(fn, None)
        return i32_to_u32(m.sget("rax"))

    fa, fb = u32_f32(f32_u32(12.345)), u32_f32(f32_u32(3.25))
    ua, ub = u32_to_i32(f32_u32(fa)), u32_to_i32(f32_u32(fb))
    assert run2("t_fsf:i2f", 123456) == f32_u32(123456.0)
    assert run2("t_fsf:add", ua, ub) == f32_u32(fa + fb)
    assert run2("t_fsf:mul", ua, ub) == f32_u32(fa * fb)
    assert run2("t_fsf:div", ua, ub) == f32_u32(fa / fb)
    print("PASS fast_sf_with_mc263")


def main() -> int:
    with tempfile.TemporaryDirectory(prefix="compute_test_") as td:
        tmp = Path(td)
        test_version_gating_and_wpo(tmp)
        test_shifts_and_isqrt(tmp)
        test_fpu_and_mathf(tmp)
        test_fast_sf_with_mc263(tmp)
    print("\n4/4 compute test suites passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
