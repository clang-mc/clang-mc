#!/usr/bin/env python3
"""Compile ordinary C float expressions and check the resulting datapacks."""
from __future__ import annotations

import argparse
from collections import Counter
from contextlib import redirect_stderr, redirect_stdout
import json
import math
from pathlib import Path
import re
import subprocess
import sys
import tempfile
import traceback

from run_compute_tests import BIN, ROOT, f32_u32, is_nan_u32, load_vm, u32_f32, u32_to_i32
from mcasm_eval import Profiler

SOURCE = Path(__file__).with_name("llvm_fpu.c").resolve()
SAVED = {f"x{i}": -90080 - i for i in range(16)}


def word(x: int | float) -> int:
    if isinstance(x, int):
        return x & 0xFFFFFFFF
    try:
        return f32_u32(x)
    except OverflowError:
        return f32_u32(math.copysign(math.inf, x))


def f32(x: float) -> float:
    return u32_f32(word(float(x)))


class Pack:
    """Observe executed commands and ABI boundaries without pinning allocation."""

    def __init__(self, archive: Path, native: bool, report: dict):
        self.name, self.native, self.report = archive.stem, native, report
        self.slots, self.reads, self.encodes = set(), [], []
        m = self.vm = load_vm(archive)
        self.peek, set_score, evaluate = m.store.get, m.score.set, m.providers.evaluate

        def read(ns, path):
            if ns == "std:vm" and path in self.slots:
                self.reads.append(path)
            return self.peek(ns, path)

        def write(reg, value):
            if reg == "rsp":
                self.framed = True
            return set_score(reg, value)

        def provider(spec, floating, seen=()):
            if not floating and isinstance(spec, str) and spec.startswith("std:fp/enc/"):
                self.encodes.append(len(self.reads))
            return evaluate(spec, floating, seen)

        m.store.get, m.score.set, m.providers.evaluate = read, write, provider

    def check(self, name, args, want, *, frameless=False, limit=None, sample=None, case="") -> int:
        m = self.vm
        for reg, value in SAVED.items():
            m.score.set(reg, value)
        for i, value in enumerate(args):
            m.score.set(f"r{i}", u32_to_i32(word(value)))
        expected = word(want) if want is not None else 0
        m.score.set("rax", u32_to_i32(~expected))
        rsp = m.score.get("rsp")
        self.reads.clear()
        self.encodes.clear()
        self.framed = False
        m.profiler = Profiler(500_000)
        m.run_top("_ll_shared:fp_" + name, None)
        got = m.score.get("rax") & 0xFFFFFFFF
        label = f"{self.name} {name}{args} {case}".rstrip()
        if isinstance(want, float) and math.isnan(want):
            if not is_nan_u32(got) or not got & 0x00400000:
                raise AssertionError(f"{label} expected quiet NaN, got {got:#x}")
        elif want is not None and got != expected:
            raise AssertionError(f"{label} expected {expected:#x}, got {got:#x}")
        for reg, value in dict(SAVED, rsp=rsp).items():
            if m.score.get(reg) != value:
                raise AssertionError(f"{label} clobbered {reg}: {value} -> {m.score.get(reg)}")
        if m.host.commands or (not self.native and self.encodes):
            raise AssertionError(f"{label} external={m.host.commands[:1]} encodes={self.encodes}")
        if frameless and self.framed:
            raise AssertionError(f"{label} adjusted rsp on a frameless path")
        if limit is not None and m.profiler.counter > limit:
            raise AssertionError(f"{label} cost {m.profiler.counter} exceeds {limit} commands")
        if sample:
            self.report["commands"][sample] = m.profiler.counter
        self.report["calls"] += 1
        return got


def scalars(p: Pack):
    p.check("empty", (), None, frameless=True, limit=1, sample="empty")
    p.check("stack", (0,), 0, frameless=True, limit=3, sample="stack_zero")
    p.check("stack", (9,), 10)
    p.check("caller", (9, -4), 60, frameless=True, sample="internal_call")
    # Neither the native guard nor the software calls may run on the bypass edge.
    p.check("bypass", (0, 1.25, -3.5, 0.5), 0.0, frameless=True, limit=3, sample="bypass_zero")
    p.check("bypass", (1, 1.25, -3.5, 0.5), -3.875)

    for i, args in enumerate([
        (1.25, -3.5, 0.5), (-0.0, 1.0, -0.0), (0.0, -1.0, 0.0),
        (u32_f32(1), 1.0, 0.0), (u32_f32(0x00800000), 0.5, -0.0),
        (1.0 + 2**-23, 1.0 - 2**-23, -1.0),
        (u32_f32(0x7F7FFFFF), 2.0, -1.0), (math.inf, 0.0, 1.0),
        (-math.inf, 1.0, math.inf), (1.0, math.nan, -2.0),
    ]):
        a, b, c = args
        # Round each operation separately, including intermediate overflow.
        madd = f32(f32(a * b) + c)
        inner = f32(f32(madd * a) + b)
        poly = f32(f32(inner * a) + c)
        for name, result in [("madd", madd), ("submul", f32(f32(a - b) * c)), ("poly", poly)]:
            p.check(name, args, result, sample=name if not i else None,
                    limit=10 if not i and p.native else None)


def single_ops(p: Pack):
    tiny = u32_f32(1)
    maximum = u32_f32(0x7f7fffff)
    for i, (a, b) in enumerate([
        (1.25, -3.5), (-0.0, -0.0), (-0.0, 0.0), (1.0, -0.0),
        (-tiny, 0.5), (-tiny, 2.0), (tiny, -tiny), (1.0, tiny),
        (maximum, 2.0), (maximum, 0.5), (maximum, maximum),
        (math.inf, math.inf), (-1.0, math.inf), (math.nan, 2.0),
    ]):
        if b == 0:
            div = math.nan if a == 0 else math.copysign(math.inf, a * b)
        else:
            div = a / b
        for name, expected in (("add", a+b), ("sub", a-b), ("mul", a*b), ("div", div)):
            p.check(name, (a, b), f32(expected), sample=name if not i else None,
                    limit=12 if not i and p.native else None)


def comparisons_and_casts(p: Pack):
    for i, (x, y) in enumerate([
        (0.0, -0.0), (-0.0, 0.0), (u32_f32(1), 0.0), (-1.0, -2.0),
        (1.0, u32_f32(0x3F800001)), (math.inf, math.inf), (-math.inf, 1.0),
        (math.nan, 0.0), (0.0, math.nan), (math.nan, math.nan),
    ]):
        tests = (x == y, x != y, x < y, x <= y, x > y, x >= y)
        mask = sum(int(v) << bit for bit, v in enumerate(tests))
        p.check("cmp", (x, y), mask, sample="cmp_zero" if not i else None,
                limit=40 if not i and p.native else None)
    # Pass signaling NaNs as raw ABI words to avoid quieting them on the host.
    p.check("cmp", (0x7F800001, 1.0), 2)
    p.check("cmp", (0.0, 0xFF800001), 2)
    for x in (-2**31, -16777219, -1, 0, 1, 16777217, 2**31 - 1):
        p.check("from_i", (x,), float(x))
    # Rounding the signed word before adding 2**32 double-rounds 0x80000081.
    for x in (0, 1, 2**31 - 1, 2**31, 0x80000080, 0x80000081, 0xFFFFFF7F, 0xFFFFFFFF):
        p.check("from_u", (x,), float(x), sample="from_u" if x == 0x80000081 else None,
                limit=8 if p.native else None)
    for bits in (0, 0x80000000, 1, 0x80000001, word(-0.75), word(-3.75), word(3.75),
                 0xCF000000, 0x4EFFFFFF, 0x4F000000, 0x4F000001, 0x4F7FFFFF):
        # Out-of-range casts are undefined. Check the rounded input first.
        result = math.trunc(u32_f32(bits))
        if -2**31 <= result < 2**31:
            p.check("to_i", (bits,), result)
        if 0 <= result < 2**32:
            p.check("to_u", (bits,), result, sample="to_u" if bits == 0x4F7FFFFF else None,
                    limit=8 if p.native else None)


def vectors():
    # Each case uses two slices of one C array. Include exact and partial aliasing.
    normal = [1.25, -2.5, 3.75, 4.5, -5.0, 6.5, 7.0, 8.0] + [0.5, 2.0, -1.0, 3.0] * 2
    for n, offset in [(0, 8), (1, 8), (8, 8), (5, 0), (5, 1)]:
        yield f"n{n}_offset{offset}", n, offset, normal, None
    tiny = [2**-74, -0.0, u32_f32(1)] + [0.0]*5 + [0.0, 0.0, -1.0] + [0.0]*5
    yield "tiny", 3, 8, tiny, None
    for index in (0, 2, 4):
        # A finite guard miss keeps the prefix and suffix significant, so
        # skipping or redoing the failing iteration changes the result.
        for kind, x, y in [("large", 2.0**54, 2.0**47), ("inf", math.inf, 0.0),
                           ("nan", math.nan, 3.0)]:
            data = [float((i+1)*2**44) for i in range(16)]
            data[index], data[8+index] = x, y
            yield kind + str(index), 5, 8, data, index


def reductions(p: Pack):
    base = p.check("buffer", (), None)
    if base % 4 or base // 4 + 16 > len(p.vm.store.get("std:vm", "heap")):
        raise AssertionError(f"{p.name} invalid float buffer address {base:#x}")
    slots = [f"heap[{base // 4 + i}]" for i in range(16)]
    p.slots.update(slots)
    for i, value in enumerate([-0.0, 0.0, -0.0]):
        p.vm.store.set("std:vm", slots[i], u32_to_i32(word(value)))
        p.check("reverse_sub", (base, i+1), value, case=f"signed zero at {i}")
        if p.reads != slots[:i+1]:
            raise AssertionError(f"{p.name} reverse_sub input reads: {p.reads}")
    # A count-down loop can accept a larger term on its final eight steps.
    # Test both ends of the exponent guard and a nonempty prefix.
    wide = u32_f32((189 << 23) - 1)
    for case, data, encode_at in [
        ("wide8", [wide] * 8, 8),
        ("wide9", [wide] * 9, 1),
        ("prefix8", [1.0] + [wide] * 8, 9),
        ("outside", [2.0**62] * 8, 1),
    ]:
        expected = 0.0
        for path, value in zip(slots, data):
            p.vm.store.set("std:vm", path, u32_to_i32(word(value)))
            expected = f32(expected + f32(value * value))
        p.check("sum2", (base, len(data)), expected, case=case, sample=case,
                frameless=p.native and encode_at == len(data))
        if p.reads != slots[:len(data)] or (p.native and p.encodes != [encode_at]):
            raise AssertionError(f"{p.name} {case} reads={p.reads} encodes={p.encodes}")
    for case, n, offset, data, bail in vectors():
        values = [u32_to_i32(word(x)) for x in data]
        for path, value in zip(slots, values):
            p.vm.store.set("std:vm", path, value)
        for name in ("dot", "sum2", "dist2"):
            result = 0.0
            for a, b in zip(data[:n], data[offset:]):
                if name == "dist2":
                    a = b = f32(a - b)
                elif name == "sum2":
                    b = a
                result = f32(result + f32(a * b))
            args = (base, n) if name == "sum2" else (base, base + 4 * offset, n)
            p.check(name, args, result, case=case, sample=name + "_8" if n == 8 else None,
                    limit=(78 if name == "sum2" else 112) if n == 8 and p.native else None,
                    frameless=not n or (p.native and bail is None))
            reads = slots[:n] + ([] if name == "sum2" else slots[offset:offset+n])
            if Counter(p.reads) != Counter(reads):
                raise AssertionError(f"{p.name} {name} {case} input reads: {p.reads}")
            if p.native:
                # Encode once at normal exit or at the first rejected pair.
                # The continuation must consume that pair without reloading it.
                steps = n if bail is None else bail + 1
                expected = steps * (1 if name == "sum2" else 2)
                # A wider finite fast path may also finish the large case.
                allowed = [[expected] if n else []]
                if case.startswith("large"):
                    allowed.append([len(reads)])
                if p.encodes not in allowed:
                    raise AssertionError(f"{p.name} {name} {case} encodes: {p.encodes}")
            if [p.peek("std:vm", path) for path in slots] != values:
                raise AssertionError(f"{p.name} {name} {case} modified its input")


def run(clang, tmp, log, report):
    for mode, version, flags in [
        ("native", "26.3", []), ("lto", "26.3", ["-flto"]),
        ("disabled", "26.3", ["-mllvm", "-mcasm-compute-f32=false"]),
        ("legacy", "1.21.4", []), ("legacy_lto", "1.21.4", ["-flto"]),
        ("strict", "26.3", ["-ffp-model=strict"]),
    ]:
        cmd = [clang, "-target", "mcasm", "-O2", "-fdeclspec", *flags, SOURCE,
               "-Xclang-mc", "--mc-version", "-Xclang-mc", version]
        if mode == "strict":
            cmd += ["-S", "-o", "strict.mcasm"]
        else:
            cmd += ["-Xclang-mc", "-B", "-Xclang-mc", mode, "-o", mode + ".zip"]
        print(subprocess.list2cmdline(cmd), file=log, flush=True)
        subprocess.run(cmd, cwd=tmp, check=True, stdout=log, stderr=log)
        if mode == "strict":
            asm = (tmp / "strict.mcasm").read_text(encoding="utf8")
            if "__mulsf3" not in asm or re.search(r"^\s*(?:fenc|fdec|fmov|compute\s+f\d+)\b", asm, re.M):
                raise AssertionError("strict floating-point code must use software arithmetic")
            report["strict"] = "compiled"
            continue
        stats = report["packs"][mode] = {"calls": 0, "commands": {}}
        p = Pack(tmp / (mode + ".zip"), mode in ("native", "lto"), stats)
        scalars(p)
        single_ops(p)
        comparisons_and_casts(p)
        reductions(p)
        print(f"PASS {mode}: {stats}", file=log, flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bin-dir", type=Path, default=BIN.parent)
    parser.add_argument("--report-dir", type=Path, help="retain fpu.log and fpu.json")
    args = parser.parse_args()
    report = {"suite": "llvm_fpu", "status": "failed", "packs": {}}
    (ROOT / "run").mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="llvm_fpu_", dir=ROOT / "run") as work:
        tmp = Path(work)
        out = args.report_dir or tmp
        out.mkdir(parents=True, exist_ok=True)
        log_path = out / "fpu.log"
        with log_path.open("w", encoding="utf8") as log, redirect_stdout(log), redirect_stderr(log):
            try:
                run(args.bin_dir.resolve() / ("clang" + BIN.suffix), tmp, log, report)
                report["status"] = "passed"
            except Exception as exc:
                report["error"] = str(exc)
                traceback.print_exc()
        if report["status"] != "passed":
            print(log_path.read_text(encoding="utf8", errors="replace")[-3000:], file=sys.stderr)
        text = json.dumps(report, ensure_ascii=False)
        (out / "fpu.json").write_text(text + "\n", encoding="utf8")
        print(text)
    return int(report["status"] != "passed")


if __name__ == "__main__":
    sys.exit(main())
