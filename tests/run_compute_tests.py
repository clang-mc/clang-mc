#!/usr/bin/env python3
"""Verify Minecraft 26.3 `/compute` arithmetic acceleration (Items 1 & 2):
  - Version gating (--mc-version 1.21.4 vs 26.3) & provider WPO
  - Typed compute blocks, scalar float registers, conversion and register lifetime
  - Bit-exact dynamic shifts (__pow2u and C << / >>) & isqrt
  - Bit-exact IEEE-754 unpack/pack round-trip & <math.h> *f() hardware FPU accuracy
  - Native <mcfpu.h> fused ops (dot4, poly3, hypot, length3)
  - Head-to-head command count benchmark (1.21.4 vs 26.3 /compute)
"""
from __future__ import annotations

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

sys.path.insert(0, str(ROOT / "tools"))
from mcasm_eval import Profiler, initialize, load_vm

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


def compile_mcasm(src: str, tmp: Path, name: str, extra_args: list[str]) -> Path:
    proc, archive = compile_mcasm_raw(src, tmp, name, extra_args)
    if proc.returncode:
        raise AssertionError(f"clang-mc failed ({name}): {proc.stdout} {proc.stderr}")
    return archive


def compile_mcasm_raw(src: str, tmp: Path, name: str, extra_args: list[str]) -> tuple[subprocess.CompletedProcess[str], Path]:
    src_path = tmp / f"{name}.mcasm"
    bdir = tmp / f"build_{name}"
    out_base = tmp / f"out_{name}"
    src_path.write_text(src, encoding="utf-8")
    cmd = [
        str(BIN), str(src_path), "-o", str(out_base), "-B", str(bdir), "-N", name, *extra_args,
    ]
    proc = subprocess.run(cmd, cwd=ROOT, capture_output=True, text=True, encoding="utf-8", errors="replace")
    return proc, Path(str(out_base) + ".zip")


def test_version_gating_and_wpo(tmp: Path) -> None:
    src = """#include "_ll_libc"
api test_gate:run:
    mov r0, 1082130432
    call sqrtf
    ret
"""
    # 1) Explicit 1.21.4: pack_format 61, zero providers, zero compute cmds
    z1214 = compile_mcasm(src, tmp, "gate_1214", ["-O2", "--mc-version", "1.21.4"])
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
        assert "data/std/context_int_provider/bits/pow2_r0.json" not in names
        assert "data/std/context_int_provider/math/isqrt_r0.json" not in names
    for opt in ("-O0", "-O2"):
        zcompat = compile_mcasm(src, tmp, f"gate_compat_{opt[1:].lower()}", [opt])
        with zipfile.ZipFile(zcompat) as zf:
            names = zf.namelist()
            mcmeta = json.loads(zf.read("pack.mcmeta").decode("utf-8"))
            assert mcmeta["pack"]["pack_format"] == 61
            assert mcmeta["pack"]["min_format"] == 61
            assert mcmeta["pack"]["max_format"] == 121
            provs = [n for n in names if "context_int_provider" in n or "context_float_provider" in n or "/fpu_fn/" in n]
            assert not provs, f"compatible non-compute build ({opt}) must not package 26.3 compute assets: {provs}"
            for n in names:
                if n.endswith(".mcfunction"):
                    assert "compute default" not in zf.read(n).decode("utf-8")

    # Direct /compute and std:fpu_fn/* usage raises compatible-pack floor to 26.3
    # and produces a version diagnostic on explicit targets < 26.3.
    compute_probes = [
        ("cmd_compute", "api p:main:\n    inline execute store result score rax vm_regs run compute default integer std:bits/pow2_r0\n    ret\n"),
        ("data_compute", "api p:main:\n    inline data modify storage std:vm fpu_r set compute default float std:fpu/sqrt\n    ret\n"),
        ("fn_fpu", "api p:main:\n    inline function std:fpu_fn/isqrt\n    ret\n"),
    ]
    for tag, body in compute_probes:
        for old_ver in ("1.21.4", "26.2"):
            proc, _ = compile_mcasm_raw(body, tmp, f"{tag}_{old_ver.replace('.', '_')}", ["-O2", "--mc-version", old_ver])
            assert proc.returncode != 0, f"{tag} unexpectedly accepted on {old_ver}"
            assert "--mc-version 26.3.0" in proc.stdout + proc.stderr, proc.stdout + proc.stderr
        proc, zauto = compile_mcasm_raw(body, tmp, f"{tag}_auto", ["-O2"])
        assert proc.returncode == 0, f"{tag} auto failed:\n{proc.stdout}\n{proc.stderr}"
        with zipfile.ZipFile(zauto) as zf:
            meta = json.loads(zf.read("pack.mcmeta").decode("utf-8"))
            assert (meta["pack"]["min_format"], meta["pack"]["max_format"]) == (121, 121), (tag, meta)

    # Text mentions of compute must not trigger a 26.3 requirement.
    msg_src = 'api p:main:\n    inline say compute default float std:fpu/sqrt\n    inline data modify storage p:s msg set value "compute"\n    ret\n'
    proc, zmsg = compile_mcasm_raw(msg_src, tmp, "msg_only", ["-O2", "--mc-version", "1.21.4"])
    assert proc.returncode == 0, f"message-only compute failed:\n{proc.stdout}\n{proc.stderr}"
    with zipfile.ZipFile(zmsg) as zf:
        assert json.loads(zf.read("pack.mcmeta").decode("utf-8"))["pack"]["pack_format"] == 61
    raw = """api test_gate:run:
    inline data modify storage std:vm fpu_r set compute default float std:fpu/sqrt
    ret
"""
    for op in ("append", "prepend", "insert 0"):
        name = "gate_" + op.split()[0]
        with zipfile.ZipFile(compile_mcasm(raw.replace("set compute", op + " compute"), tmp, name, ["-O2"])) as zf:
            assert json.loads(zf.read("pack.mcmeta"))["pack"]["pack_format"] == 121
    # Whole-program LTO suppresses _ll_libc, but still includes _ll_std.
    slots = """#include "_ll_std"
api t_slots:root:
    call __mcfpu_isqrt
    ret
"""
    mod = load_vm(compile_mcasm(slots, tmp, "slots", ["-O2", "--mc-version", "26.3"]))
    mod.score.set("r0", 144)
    mod.run_top("t_slots:root", None)
    assert mod.score.get("rax") == 12
    # The single-use helper must fall through to the caller's addition after
    # inlining. A raw Minecraft return used to skip the addition.
    caller = """#include "_ll_std"
api t_caller:root:
    call __mcfpu_sar
    add rax, 7
    ret
"""
    mod = load_vm(compile_mcasm(caller, tmp, "caller", ["-O2", "--mc-version", "26.3"]))
    for shift, expected in [(2, 3), (31, 6), (32, 7)]:
        mod.score.set("r0", -16)
        mod.score.set("r1", shift)
        mod.run_top("t_caller:root", None)
        assert mod.score.get("rax") == expected, mod.score.get("rax")
    print("PASS version_gating_and_wpo")


def test_shifts_and_isqrt(tmp: Path) -> None:
    # Test the actual LLVM lowering. ABI v2 no longer links __bit_* helpers.
    source = tmp / "shifts.c"
    source.write_text("""
__declspec(dllexport) int sar(int x, int n) { return x >> n; }
__declspec(dllexport) unsigned shr(unsigned x, int n) { return x >> n; }
__declspec(dllexport) unsigned shl(unsigned x, int n) { return x << n; }
""", encoding="utf8")
    asm = tmp / "shifts.mcasm"
    clang = BIN.with_name("clang" + BIN.suffix)
    subprocess.run([clang, "-target", "mcasm", "-S", "-O2", "-fdeclspec",
                    "-mllvm", "-verify-machineinstrs", source, "-o", asm], cwd=tmp, check=True)
    src = asm.read_text(encoding="utf8") + """
api t_shift:pow2u:
    call __pow2u
    ret
"""
    z1214 = compile_mcasm(src, tmp, "shifts_1214", ["-O2", "--mc-version", "1.21.4"])
    src += """
api t_shift:mc_shl:
    call __mcfpu_shl
    ret
api t_shift:mc_sar:
    call __mcfpu_sar
    ret
api t_shift:mc_shr:
    call __mcfpu_shr
    ret
api t_shift:isqrt:
    inline function std:fpu_fn/isqrt
    ret
"""
    z263 = compile_mcasm(src, tmp, "shifts_263", ["-O2", "--mc-version", "26.3"])

    m263 = load_vm(z263)
    m1214 = load_vm(z1214)

    def call_op(mod, fn, r0, r1=0):
        mod.score.set("r0", r0)
        mod.score.set("r1", r1)

        mod.profiler = Profiler()
        mod.run_top(fn, None)
        return mod.score.get("rax"), mod.profiler.counter

    # Keep wrapping arithmetic on the scoreboard when a provider would fail.
    chain = """api t_chain:eval:
    mov rax, r0
    div rax, 4
    rem rax, 256
    mul rax, -17
    sub rax, 9
    ret
api t_chain:wrap:
    mov rax, r0
    div rax, 2
    mul rax, 4
    add rax, 1
    rem rax, 7
    ret
"""
    packed = load_vm(compile_mcasm(chain, tmp, "chain", ["-O2", "--mc-version", "26.3"]))
    assert len(packed.funcs["t_chain:eval"]) == 2
    assert not any("run compute" in line.raw for line in packed.funcs["t_chain:wrap"])
    for x in (-2147483648, -1234567, -1, 0, 1, 255, 2147483647):
        assert call_op(packed, "t_chain:eval", x)[0] == (x // 4 % 256) * -17 - 9
        assert call_op(packed, "t_chain:wrap", x)[0] == u32_to_i32(x // 2 * 4 + 1) % 7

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
    stats = {k: ([], []) for k in ("shl", "sar", "shr")}
    native = {k: [] for k in stats}
    for a in vals:
        for b in (-1, 32):
            for op in native:
                assert call_op(m263, "t_shift:mc_" + op, a, b)[0] == 0
        for b in range(32):
            for op, expected in (("shl", u32_to_i32(a << b)), ("sar", a >> b),
                                 ("shr", i32_to_u32(a) >> b)):
                got, cmds = call_op(m263, "t_shift:mc_" + op, a, b)
                assert got == u32_to_i32(expected), ("mc_" + op, a, b, got, expected)
                if b in (0, 1, 2, 7, 15, 16, 23, 30, 31):
                    native[op].append(cmds)
                for idx, mod in enumerate((m1214, m263)):
                    got, cmds = call_op(mod, "_ll_shared:" + op, a, b)
                    assert got == u32_to_i32(expected), (op, a, b, got, expected)
                    stats[op][idx].append(cmds)

    # PR #14 averages are rounded. Compare totals over its exact matrix.
    native_limits = {"shr": 792, "sar": 522, "shl": 828}
    for op, samples in native.items():
        assert len(samples) == 162 and sum(samples) <= native_limits[op], (op, sum(samples))
        print(f"  mc_{op}: {sum(samples)} commands / {len(samples)} calls (native helper)")

    # Exact isqrt including tricky float rounding boundary squares
    isqrt_cases = [
        -100, -1, 0, 1, 2, 3, 4, 8, 9, 15, 16, 255, 256, 65535, 65536,
        16777215, 16777216, 16785408, 16785409, 16785410,
        99999999, 100000000, 100000001, 123456789,
        2147395599, 2147395600, 2147395601, 2147483647,
    ]
    isqrt_cmds = []
    for x in isqrt_cases:
        got, c263 = call_op(m263, "t_shift:isqrt", x)
        exp = math.isqrt(x) if x > 0 else 0
        assert got == exp, f"isqrt({x}): got {got}, expected {exp}"
        if x == 123456789:
            assert c263 <= 13, c263
        if x > 0:
            isqrt_cmds.append(c263)

    print("Shift & Integer Builtin Benchmark (avg MC cmds/call, -O2):")
    print(f"  __pow2u  : 1.21.4={sum(p2_old)/len(p2_old):6.1f}  26.3={sum(p2_new)/len(p2_new):5.1f}  ({(sum(p2_old)/len(p2_old))/(sum(p2_new)/len(p2_new)):5.1f}x)")
    for k in ("shl", "sar", "shr"):
        o = sum(stats[k][0]) / len(stats[k][0])
        n = sum(stats[k][1]) / len(stats[k][1])
        assert sum(stats[k][1]) < sum(stats[k][0]), (k, o, n)
        print(f"  {k}: 1.21.4={o:6.1f}  26.3={n:5.1f}  ({o/n:5.1f}x)")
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
    m = load_vm(z263)

    def call_f(fn, u0, u1=0, u2=0):
        m.score.set("r0", u32_to_i32(u0))
        m.score.set("r1", u32_to_i32(u1))
        m.score.set("r2", u32_to_i32(u2))

        m.profiler = Profiler()
        m.run_top(fn, None)
        return i32_to_u32(m.score.get("rax")), m.profiler.counter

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
    # Exercise every branch of the binary exponent search, including
    # both sides of every representable normal power of two.
    for exponent in range(1, 255):
        boundary = exponent << 23
        for sign in (0, 0x80000000):
            rt_bits.extend(sign | (boundary + delta) for delta in (-1, 0, 1))
    for u in rt_bits:
        got, _ = call_f("t_fpu:roundtrip", u)
        assert got == u, f"roundtrip(0x{u:08X} = {u32_f32(u)}): got 0x{got:08X} ({u32_f32(got)})"

    # PR #14 inputs and command ceilings, measured with operands in r0/r1.
    # Check the result too, so a cheaper early exit cannot pass the benchmark.
    for name, fn, args, limit in (
        ("powf", math.pow, (12.345, 3.25), 111),
        ("expf", math.exp, (1.5,), 82),
        ("sqrtf", math.sqrt, (12.345,), 80),
        ("tanf", math.tan, (1.5,), 79),
        ("sinf", math.sin, (1.5,), 78),
        ("cosf", math.cos, (1.5,), 78),
        ("fmodf", math.fmod, (12.345, 3.25), 108),
        ("roundf", round, (-2.75,), 80),
        ("floorf", math.floor, (-2.75,), 78),
    ):
        operands = tuple(map(f32_u32, args))
        expected = f32_u32(fn(*map(u32_f32, operands)))
        got, count = call_f("t_fpu:" + name, *operands)
        assert ulp_dist(got, expected) <= 1, (name, got, expected)
        assert count <= limit, (name, count, limit)
        print(f"  {name}{args}: {count} commands (PR #14: {limit})")

    # 2) <math.h> *f() verification & command count stats
    cmd_stats = {}

    # fabsf (bit-exact!)
    cs = []
    for x in [0.0, -0.0, 1.5, -1.5, -1e-40, -1.0, -2.0, -3.4e38, float("-inf")]:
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
    assert is_nan_u32(got), f"fmodf(5, 0) should be NaN, got 0x{got:08X}"
    got, _ = call_f("t_fpu:powf", f32_u32(-2.0), f32_u32(0.5))
    assert is_nan_u32(got), f"powf(-2, 0.5) should be NaN, got 0x{got:08X}"

    for a, b, result in [
        (-0.0, 3.0, -0.0), (-0.0, -3.0, -math.inf), (-0.0, 2.5, 0.0),
        (0.0, -3.0, math.inf), (-math.inf, -3.0, -0.0), (-math.inf, 3.0, -math.inf),
        (-1.0, math.inf, 1.0), (2.0, math.inf, math.inf), (-0.5, -math.inf, math.inf),
        (2.0, 128.0, math.inf), (-2.0, 129.0, -math.inf), (-2.0, -151.0, -0.0),
        (3.0, 4.0, 81.0), (3.0, 4.0, 81.0),
    ]:
        got, _ = call_f("t_fpu:powf", f32_u32(a), f32_u32(b))
        assert got == f32_u32(result), (a, b, hex(got), result)

    for x in [math.pi/2, -math.pi, 511.9, 512, -1024.25, 12345678.0, -1e20, 3.4e38]:
        u = f32_u32(x)
        for name, fn, limit in [("sinf", math.sin, 1), ("cosf", math.cos, 1), ("tanf", math.tan, 2)]:
            got, _ = call_f("t_fpu:" + name, u)
            assert ulp_dist(got, f32_u32(fn(u32_f32(u)))) <= limit, (name, x, hex(got))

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
    m.store.root("std:vm").update({
        "fpu_a": 2.0, "fpu_a0": 1.5, "fpu_a1": -2.0, "fpu_a2": 3.0, "fpu_a3": 4.5,
        "fpu_b0": 2.0, "fpu_b1": 4.0, "fpu_b2": -1.0, "fpu_b3": 2.0,
    })
    m.profiler = Profiler()
    m.run_top("t_fpu:dot4", None)
    c_dot4 = m.profiler.counter
    got_dot4 = m.store.get("std:vm", "fpu_r")
    # 1.5*2 + (-2)*4 + 3*(-1) + 4.5*2 = 3 - 8 - 3 + 9 = 1.0
    assert abs(got_dot4 - 1.0) < 1e-6, f"dot4 got {got_dot4}"

    m.profiler = Profiler()
    m.run_top("t_fpu:poly3", None)
    c_poly3 = m.profiler.counter
    got_poly3 = m.store.get("std:vm", "fpu_r")
    # 1.5*8 - 2*4 + 3*2 + 4.5 = 12 - 8 + 6 + 4.5 = 14.5
    assert abs(got_poly3 - 14.5) < 1e-6, f"poly3 got {got_poly3}"
    assert c_dot4 <= 3 and c_poly3 <= 3, (c_dot4, c_poly3)

    print("MC 26.3 /compute <math.h> *f() & <mcfpu.h> Benchmark (avg MC cmds/call, -O2):")
    for k, v in cmd_stats.items():
        print(f"  {k:<8s}: {v:5.1f} cmds (0 macros)")
    print(f"  hypot   : {c_hyp:5d} cmds (unpack+compute+pack)")
    print(f"  length3 : {c_len3:5d} cmds (unpack+compute+pack)")
    print(f"  dot4    : {c_dot4:5d} cmd  (native FPU slot!)")
    print(f"  poly3   : {c_poly3:5d} cmd  (native FPU slot!)")
    print("PASS fpu_and_mathf")


def test_inverse_float(tmp: Path) -> None:
    # The same software kernels call either the software or the 26.3 sqrtf.
    src = """#include "_ll_libc"
api t_inverse:asinf:
    call asinf
    ret
api t_inverse:acosf:
    call acosf
    ret
api t_inverse:atan2f:
    call atan2f
    ret
api t_inverse:errno:
    call __errno_location
    div rax, 4
    mov rax, [rax]
    ret
api t_inverse:reset:
    call __errno_location
    div rax, 4
    mov [rax], 7
    ret
"""
    unary = [
        0, 1, 0x007fffff, 0x00800000, 0x397fffff, 0x39800000,
        0x3effffff, 0x3f000000, 0x3f000001, 0x3f7fffff, 0x3f800000,
        0x3f800001, POS_INF_U32, QNAN_U32, 0x7f800123,
    ] + [f32_u32(i / 16.0) for i in range(1, 16, 2)]
    pairs = [
        (1, 3), (2, 3), (0x007fffff, 0x00800000), (0x7f7fffff, 0x7f7ffffe),
        (1, 0x7f7fffff), (0x7f7fffff, 1), (f32_u32(0.5), f32_u32(1.0)),
        (f32_u32(0.8), f32_u32(0.7)), (f32_u32(0.0822715685), f32_u32(0.6577183)),
        (QNAN_U32, 0), (POS_INF_U32, 0x7f800123),
    ]
    axes = [0, f32_u32(1.0), POS_INF_U32]
    pairs += [(a, b) for a in axes for b in axes]

    for version in ("1.21.4", "26.3"):
        name = "inverse_" + version.replace(".", "_")
        m = load_vm(compile_mcasm(src, tmp, name, ["-O2", "--mc-version", version]))

        def check(op: str, a: int, b: int = 0) -> None:
            x, y = u32_f32(a), u32_f32(b)
            domain = op != "atan2f" and abs(x) > 1
            m.run_top("t_inverse:reset", None)
            m.score.set("r0", u32_to_i32(a))
            m.score.set("r1", u32_to_i32(b))
            m.run_top("t_inverse:" + op, None)
            got = i32_to_u32(m.score.get("rax"))
            m.run_top("t_inverse:errno", None)
            case = (version, op, hex(a), hex(b), hex(got))
            assert m.score.get("rax") == (33 if domain else 7), (case, "errno", m.score.get("rax"))
            if domain or math.isnan(x) or math.isnan(y):
                assert is_nan_u32(got) and got & 0x00400000, case
                return
            if op == "atan2f":
                want = f32_u32(math.atan2(x, y))
                bound = 2
            else:
                want = f32_u32(math.asin(x) if op == "asinf" else math.acos(x))
                bound = 1
            if x == 0 or math.isinf(x) or (op == "atan2f" and (y == 0 or math.isinf(y))) or (
                op != "atan2f" and abs(x) == 1
            ):
                bound = 0
            assert abs(got - want) <= bound, (case, hex(want))

        for sign in (0, 0x80000000):
            for word in unary:
                check("asinf", word | sign)
                check("acosf", word | sign)
            for other in (0, 0x80000000):
                for a, b in pairs:
                    check("atan2f", a | sign, b | other)
    print("PASS inverse_float")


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
    m = load_vm(z)

    def run2(fn, a, b=0):
        m.score.set("r0", a)
        m.score.set("r1", b)
        m.run_top(fn, None)
        return i32_to_u32(m.score.get("rax"))

    fa, fb = u32_f32(f32_u32(12.345)), u32_f32(f32_u32(3.25))
    ua, ub = u32_to_i32(f32_u32(fa)), u32_to_i32(f32_u32(fb))
    assert run2("t_fsf:i2f", 123456) == f32_u32(123456.0)
    assert run2("t_fsf:add", ua, ub) == f32_u32(fa + fb)
    assert run2("t_fsf:mul", ua, ub) == f32_u32(fa * fb)
    assert run2("t_fsf:div", ua, ub) == f32_u32(fa / fb)
    print("PASS fast_sf_with_mc263")


def test_compute_blocks(tmp: Path) -> None:
    src = """api t_block:clip:
    compute rax {
        sdiv %0, r0, r1
        max %1, %0, 0
        min %2, %1, 255
        yield %2
    }
    ret
api t_block:reuse:
    compute r0 {
        floor_mod %7, r0, 256
        mul %12, %7, %7
        add %13, %12, %7
        yield %13
    }
    mov rax, r0
    ret
api t_block:scale:
    compute rax {
        itof %0, r0
        fmul %1, %0, 2.5e-1f
        ftoi %2, %1
        yield %2
    }
    ret
api t_block:chain:
    compute rax {
        add %0, r0, 2
        yield %0
    }
    compute rax {
        mul %0, rax, 3
        yield %0
    }
    ret
"""
    target = ["--mc-version", "26.3"]
    proc, _ = compile_mcasm_raw(src, tmp, "blocks_pre", ["-E", *target])
    assert proc.returncode == 0, proc.stderr
    canonical = (tmp / "blocks_pre.mci").read_text(encoding="utf8")
    assert "mul %12, %7, %7" in canonical and "yield %13" in canonical
    assert "fmul %1, %0, 0.25f" in canonical
    for name, source, args in [
        ("blocks_debug", src, ["-O0", "-g", *target]),
        ("blocks_opt", canonical, ["-O2", *target]),
        ("blocks_auto", src, ["-O2"]),
    ]:
        z = compile_mcasm(source, tmp, name, args)
        with zipfile.ZipFile(z) as zf:
            assert json.loads(zf.read("pack.mcmeta"))["pack"]["pack_format"] == 121
            for fn in ("clip", "reuse", "scale"):
                text = zf.read(f"data/t_block/function/{fn}.mcfunction").decode()
                assert text.count("run compute default integer ") == 1, text
                assert not any(line.lstrip().startswith(("yield ", "}", "mul %"))
                               for line in text.splitlines()), text
            chain = zf.read("data/t_block/function/chain.mcfunction").decode()
            assert chain.count("execute store result score rax vm_regs run compute default integer ") == 2, chain
        m = load_vm(z)
        for fn, x, y, want in [
            ("clip", -7, -2, 3), ("clip", -7, 2, 0), ("clip", 65535, 1, 255),
            ("reuse", -1, 0, 65280), ("reuse", 513, 0, 2),
            ("scale", -7, 0, -1), ("scale", 16777219, 0, 4194305),
            ("chain", 5, 0, 21), ("chain", -7, 0, -15),
        ]:
            m.score.set("r0", x)
            m.score.set("r1", y)
            m.run_top("t_block:" + fn, None)
            assert m.score.get("rax") == want, (name, fn, x, y, m.score.get("rax"), want)

    proc, _ = compile_mcasm_raw(src, tmp, "blocks_old", ["--mc-version", "1.21.4"])
    assert proc.returncode != 0 and "26.3" in proc.stderr + proc.stdout
    proc, _ = compile_mcasm_raw("api t_block:bad:\ncompute rax {\nadd %bad, r0, 1\n}\nret\n",
                                tmp, "blocks_local", target)
    assert proc.returncode != 0 and "%0" in proc.stderr + proc.stdout, proc.stderr
    expansion = "add %0, r0, 0\n" + "".join(
        f"add %{n}, %{n - 1}, %{n - 1}\n" for n in range(1, 14))
    for i, body in enumerate([
        "add %0, %1, 1\nyield %0", "add %0, r0, 1\nsub %0, %0, 1\nyield %0",
        "add %0, r0, 1", "add %0, 1, 2\nyield %0\nyield %0",
        "add %0, r0, 0.5f\nyield %0", "itof %0, r1\nyield %0",
        "ftoi %0, +-1.5f\nyield %0", "ftoi %0, 1e999f\nyield %0",
        "ftoi %0, 1.5junkf\nyield %0",
        "mul %0, r0, [r1]\nyield %0", "inline say hello", "jmp .exit",
        expansion + "yield %13",
    ]):
        source = "api t_block:bad:\ncompute rax {\n" + body + "\n}\nret\n"
        proc, _ = compile_mcasm_raw(source, tmp, f"blocks_bad_{i}", target)
        assert proc.returncode != 0, body
    print("PASS compute_blocks")


def test_float_register_load(tmp: Path) -> None:
    # A float operation inside a pure numeric block does not use FPR storage.
    for i, (body, uses_registers) in enumerate([
        ("mov rax, 123", False),
        ("compute rax {\nitof %0, r0\nftoi %1, %0\nyield %1\n}", False),
        ("compute rax {\nfdec %0, r0\nftoi %1, %0\nyield %1\n}", False),
        ("mov rax, 1\nret\nexport t_fp:dead:\nitof f0, r1\nfenc rax, f0", False),
        ("ftoi rax, f0", True), ("itof f0, r0", True), ("fenc rax, f0", True),
        ("itof f0, r0\nfmul f1, f0, 2f\nftoi rax, f1", True),
    ]):
        archive = compile_mcasm(f"api t_fp:load:\n{body}\nret\n", tmp, f"fp_load_{i}", ["-O2"])
        m = load_vm(archive)
        with zipfile.ZipFile(archive) as zf:
            entries = json.loads(zf.read("data/minecraft/tags/function/load.json"))["values"]
        lines = [line.raw for entry in entries for line in m.funcs[entry]]
        assert lines.count("data remove storage std:fp regs") == int(uses_registers), (body, lines)
        if uses_registers:
            m.store.set("std:fp", "regs.f0", 3.5)
            m.store.set("std:fp", "other", 7)
            initialize(m, entries)
            assert not m.store.exists("std:fp", "regs") and m.store.get("std:fp", "other") == 7
            m.run_top("t_fp:load", None)
            if body.startswith("ftoi"):
                assert m.score.get("rax") == 0
    print("PASS float_register_load")


def test_float_registers(tmp: Path) -> None:
    src = """api t_fp:numeric:
    itof f0, r0
    fmov f1, 0.25f
    fmul f0, f0, f1
    fadd f1, f0, -2.5f
    ftoi rax, f1
    ret
api t_fp:alias:
    fmov f0, 1.25f
    fmov f1, 4f
    fmov F7, -3f
    compute f0 {
        fmul %0, f0, f1
        fadd %1, %0, f7
        fadd %2, %1, f0
        yield %2
    }
    fmov f2, f0
    ftoi rax, f2
    ret
api t_fp:roundtrip:
    fdec f0, r0
    fenc rax, f0
    ret
api t_fp:literal:
    fdec f0, 0x3f800000
    fenc rax, f0
    ret
api t_fp:nested:
    compute f2 {
        fdec %0, r1
        fadd %1, %0, 0.5f
        yield %1
    }
    compute rax {
        fenc %0, f2
        add %1, %0, 1
        yield %1
    }
    ret
api t_fp:barrier:
    fmov f5, 4.25f
    call observe
    fmov f5, 7.5f
    inline data modify storage std:vm captured set from storage std:fp regs.f5
    fmov f5, 9.5f
    ftoi rax, f5
    ret
observe:
    ftoi r2, f5
    ret
api t_fp:overwrite:
    fdec f3, x15
    fmov f3, -8.5f
    ftoi rax, f3
    ret
"""
    cases = {
        "fadd": ("1.5f, 2f", 3.5), "fsub": ("1.5f, 2f", -0.5),
        "fmul": ("-1.5f, 2f", -3.0), "fdiv": ("7f, 2f", 3.5),
        "frem": ("-7.25f, 2f", -1.25), "fpow": ("2f, 3f", 8.0),
        "fmin": ("0.5f, -1.5f", -1.5), "fmax": ("0.5f, -1.5f", 0.5),
        "fabs": ("-3.25f", 3.25), "fneg": ("2.25f", -2.25),
        "fsqrt": ("6.25f", 2.5), "fceil": ("-1.25f", -1.0),
        "ffloor": ("-1.25f", -2.0), "fround": ("1.75f", 2.0),
        "ftrunc": ("-1.75f", -1.0), "fsin": ("0f", 0.0), "fcos": ("0f", 1.0),
    }
    for op, (args, _) in cases.items():
        src += f"api t_fp:{op}:\n    {op} f6, {args}\n    ret\n"
    target = ["--mc-version", "26.3"]
    proc, _ = compile_mcasm_raw(src, tmp, "fp_pre", ["-E", *target])
    assert proc.returncode == 0, proc.stderr
    canonical = (tmp / "fp_pre.mci").read_text(encoding="utf8")
    assert "fmov f7, -3f" in canonical and "compute f0 {" in canonical
    assert "fdec %0, r1" in canonical and "fenc %0, f2" in canonical
    for name, source, args in [
        ("fp_debug", src, ["-O0", "-g", *target]),
        ("fp_opt", canonical, ["-O2", *target]),
        ("fp_auto", src, ["-O2"]),
    ]:
        archive = compile_mcasm(source, tmp, name, args)
        with zipfile.ZipFile(archive) as zf:
            assert json.loads(zf.read("pack.mcmeta"))["pack"]["pack_format"] == 121
            text = zf.read("data/t_fp/function/nested.mcfunction").decode()
            assert text.count("set compute default float ") == 1, text
            assert text.count("run compute default integer ") == 1, text
            assert "std:fp regs.f2" in text and "std:fp/dec/r1" in text and "std:fp/enc/f2" in text
            moves = zf.read("data/t_fp/function/roundtrip.mcfunction").decode()
            assert "set compute default float std:fp/dec/r0" in moves, moves
            assert "run compute default integer std:fp/enc/f0" in moves, moves
            if "-O2" in args:
                assert not any("/fp/dec/x15." in path for path in zf.namelist())
        m = load_vm(archive)
        m.store.set("std:vm", "regs.f2", -1234.0)  # std:vm is disjoint from std:fp
        for op, (_, expected) in cases.items():
            m.run_top("t_fp:" + op, None)
            assert m.store.get("std:fp", "regs.f6") == expected, (name, op)
        for x, want in [(10, 0), (-7, -4), (16777219, 4194302)]:
            m.score.set("r0", x)
            m.run_top("t_fp:numeric", None)
            assert m.score.get("rax") == want, (name, x, m.score.get("rax"))
        m.run_top("t_fp:alias", None)
        assert m.score.get("rax") == 3 and m.store.get("std:fp", "regs.f2") == 3.25
        assert m.store.get("std:fp", "regs.f7") == -3.0 and m.store.get("std:vm", "regs.f2") == -1234.0
        m.run_top("t_fp:literal", None)
        assert m.score.get("rax") == f32_u32(1.0) and m.store.get("std:fp", "regs.f0") == 1.0
        m.score.set("r1", f32_u32(1.5))
        m.run_top("t_fp:nested", None)
        assert m.score.get("rax") == f32_u32(2.0) + 1 and m.store.get("std:fp", "regs.f2") == 2.0
        m.run_top("t_fp:barrier", None)
        assert (m.score.get("r2"), m.store.get("std:vm", "captured"), m.score.get("rax")) == (4, 7.5, 9)
        m.run_top("t_fp:overwrite", None)
        assert m.score.get("rax") == -8
        assert all(f"f{i}" not in m.score.scores for i in range(8))
        # The codec suite checks every exponent bin. Exercise register reuse
        # across calls here, including the subnormal/normal boundary.
        for bits in (0, 1, 0x007fffff, 0x00800000, 0x7f7fffff, 0x80000001, 0xbf800000, 0xff7fffff):
            m.score.set("r0", u32_to_i32(bits))
            m.run_top("t_fp:roundtrip", None)
            assert i32_to_u32(m.score.get("rax")) == bits, (name, hex(bits), m.score.get("rax"))
            assert m.store.get("std:fp", "regs.f0") == u32_f32(bits), (name, hex(bits))
    print("PASS float_registers")


def test_float_diagnostics(tmp: Path) -> None:
    old = "api t_fp:bad:\nitof f0, r0\nret\n"
    proc, _ = compile_mcasm_raw(old, tmp, "fp_old", ["--mc-version", "1.21.4"])
    assert proc.returncode != 0 and "26.3" in proc.stderr + proc.stdout
    bad = [
        "fadd f0, f1, 2", "fadd f0, r1, r2", "fadd r0, f1, f2", "fmov f8, f0",
        "fmov f0, %0", "fmov f0, 0", "fmov f00, 0f", "fmov r1, 0f",
        "ftoi f0, f1", "itof r1, r2", "itof f0, f1", "ftoi r1, r2",
        "fdec f0, 0x7f800000", "fdec f0, -1", "fdec f0, f1", "fenc r0, 1f",
        "fadd f0, f1", "fmov f0, 0f,", "itof f0, -", "itof f0, --1", "itof f0, 0x-1",
        "mov r0, f0", "mov f0, 0", "add f1, 1", "mov r0, [f0]", "mov r0, [r1+f2*4]",
        "push f0", "pop f0",
        "compute f0 {\nadd %0, r0, r1\nyield %0\n}",
        "compute rax {\nfmov %0, f0\nfenc %1, %0\nyield %1\n}",
        "compute f1 {\nadd %0, r0, 0\nfdec %1, %0\nyield %1\n}",
        "compute f1 {\nfrom_int %0, r0\nyield %0\n}",
        "compute r0 {\nfrom_float %0, 1.5f\nyield %0\n}",
    ]
    for op in ("add", "sub", "mul", "min", "max", "pow"):
        bad.append(f"compute f0 {{\n{op} %0, 2f, 3f\nyield %0\n}}")
    for op in ("abs", "sqrt", "sin", "cos", "ceil", "floor", "truncate", "round"):
        bad.append(f"compute f0 {{\n{op} %0, 2f\nyield %0\n}}")
    for i, body in enumerate(bad):
        proc, _ = compile_mcasm_raw(f"api t_fp:bad:\n{body}\nret\n", tmp, f"fp_bad_{i}",
                                    ["-E", "--mc-version", "26.3"])
        assert 0 < proc.returncode < 256 and (proc.stderr or proc.stdout), (body, proc.returncode)
    print("PASS float_diagnostics")


def test_vector_dot(tmp: Path) -> None:
    src = """api test_dot:run:
    vset 254, r0
    vset 255, r1
    vdot r2, r2, 254, 2, [1,2, -3,4, 0,0]
    mov rax, r2
    ret
api test_dot:fixed:
    vset 0, r0
    vdot rax, r1, 0, 1, [-2]
    ret
"""
    for opt in ("-O0", "-O2"):
        path = compile_mcasm(src, tmp, "dot_" + opt[-1], [opt, "--mc-version", "26.3"])
        with zipfile.ZipFile(path) as pack:
            body = pack.read("data/test_dot/function/fixed.mcfunction").decode()
            assert "compute default integer std:vdot/" in body and "with storage" not in body
        vm = load_vm(path)
        for row, want in enumerate((-6, -52, 0)):
            for reg, value in enumerate((8, -7, row)):
                vm.score.set(f"r{reg}", value)
            vm.run_top("test_dot:run", None)
            assert vm.score.get("rax") == want
        vm.score.set("r0", 2147483647)
        vm.score.set("r1", 0)
        vm.run_top("test_dot:fixed", None)
        assert vm.score.get("rax") == 2
    bad = ["vset 256, r0", "vset -1, r0", "vdot r0, r1, 255, 2, [1,2]",
           "vdot r0, r1, 0, 2, [1,2,3]", "vdot r0, r1, 0, 0, []", "vdot r0, r1, 0, 1, [1,]"]
    for i, op in enumerate(bad):
        proc, _ = compile_mcasm_raw(f"api t:bad:\n{op}\nret\n", tmp, f"bad_dot_{i}",
                                    ["-E", "--mc-version", "26.3"])
        assert 0 < proc.returncode < 256, op
    proc, _ = compile_mcasm_raw(src, tmp, "dot_old", ["-O2", "--mc-version", "1.21.4"])
    assert 0 < proc.returncode < 256
    print("PASS vector_dot")


def main() -> int:
    with tempfile.TemporaryDirectory(prefix="compute_test_") as td:
        tmp = Path(td)
        test_compute_blocks(tmp)
        test_vector_dot(tmp)
        test_float_register_load(tmp)
        test_float_registers(tmp)
        test_float_diagnostics(tmp)
        test_version_gating_and_wpo(tmp)
        test_shifts_and_isqrt(tmp)
        test_fpu_and_mathf(tmp)
        test_inverse_float(tmp)
        test_fast_sf_with_mc263(tmp)
    print("\n10/10 compute test suites passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
