#!/usr/bin/env python3
"""Compile scalar conversion and math calls through Mcasm Clang and run their packs.

Use --report-dir DIR to retain the compiler log and JSON report. All generated
C, LLVM and datapack build artifacts stay in an isolated temporary directory.
"""
from __future__ import annotations

import argparse
import json
import math
import struct
import subprocess
import sys
import tempfile
import traceback
from collections import Counter
from contextlib import redirect_stderr, redirect_stdout
from pathlib import Path
from typing import NamedTuple

from run_compute_tests import BIN, ROOT, f32_u32, load_vm, u32_f32, u32_to_i32

SOURCE = Path(__file__).resolve().with_name("llvm_conversions.c")
MASK = 0xFFFFFFFF


def fp_bits(x: float, width: int) -> int:
    return f32_u32(x) if width == 32 else struct.unpack("<Q", struct.pack("<d", x))[0]


def fp_value(bits: int, width: int) -> float:
    return u32_f32(bits) if width == 32 else struct.unpack("<d", struct.pack("<Q", bits))[0]


def words(value: int, width: int) -> tuple[int, ...]:
    return tuple((value >> shift) & MASK for shift in range(0, width, 32))


def rounded_int(x: int, width: int) -> int:
    # Round directly to the destination precision. Going through binary64
    # first loses the deciding bit for e.g. 2**63 + 2**39 + 1 -> binary32.
    precision = 24 if width == 32 else 53
    if abs(x).bit_length() > precision:
        unit = 1 << (abs(x).bit_length() - precision)
        q, r = divmod(x, unit)
        if 2 * r > unit or (2 * r == unit and q & 1):
            q += 1
        x = q * unit
    return fp_bits(float(x), width)


class Case(NamedTuple):
    name: str
    args: tuple[int, ...]
    width: int
    want: int | None  # None means a quiet NaN with unspecified sign and payload.
    ulps: int = 0
    either_zero: bool = False

    def matches(self, got: int) -> bool:
        if self.want is None:
            quiet = 0x00400000 if self.width == 32 else 0x0008000000000000
            return math.isnan(fp_value(got, self.width)) and bool(got & quiet)
        if self.either_zero:
            return got in (0, 1 << (self.width - 1))
        # Bit distance is ULP distance within a sign. Opposite signs never
        # compare equal here, including the two zeros.
        return abs(got - self.want) <= self.ulps


def conversions():
    integers = {0, 1, 3, 0x12345678ABCDEF01, (1 << 64) - 1}
    for power in (24, 31, 32, 53, 63):
        integers.update((1 << power) + d for d in (-1, 0, 1, 3))
    for power in (62, 63):
        midpoint = (1 << power) + (1 << (power - 24))
        integers.update(midpoint + d for d in (-1, 0, 1))
    for width in (32, 64):
        for x in sorted(integers | {-x for x in integers if x <= 1 << 63}):
            args = words(x, 64)
            if -(1 << 63) <= x < 1 << 63:
                yield Case(f"i64_f{width}", args, width, rounded_int(x, width))
            if x >= 0:
                yield Case(f"u64_f{width}", args, width, rounded_int(x, width))

        magnitudes = {0, 1, fp_bits(0.75, width), fp_bits(1.75, width),
                      fp_bits(4294967295.75, width), fp_bits(0x123456789 + 0.75, width)}
        for power in (24, 31, 32, 53, 63, 64):
            boundary = fp_bits(float(1 << power), width)
            magnitudes.update((boundary - 1, boundary, boundary + 1))
        for mag in sorted(magnitudes):
            for bits in (mag, mag | (1 << (width - 1))):
                # Check the value *after* rounding to the input type. A cast
                # is defined only if its truncated integer fits the result.
                x = math.trunc(fp_value(bits, width))
                args = words(bits, width)
                if -(1 << 63) <= x < 1 << 63:
                    yield Case(f"f{width}_i64", args, 64, x & ((1 << 64) - 1))
                if 0 <= x < 1 << 64:
                    yield Case(f"f{width}_u64", args, 64, x)
                if 0 <= x < 1 << 32:
                    yield Case(f"f{width}_u32", args, 32, x)

    for high, low in [(0.0, 1.0), (2147483648.25, 4294967295.75),
                      (4294967295.0, 0.0), (0x89ABCDEF + 0.5, 0x12345678 + 0.25)]:
        args = words(fp_bits(high, 64), 64) + words(fp_bits(low, 64), 64)
        yield Case("pack", args, 64, (int(high) << 32) | int(low))


def extrema():
    for width, suffix in [(32, "f"), (64, "")]:
        sign = 1 << (width - 1)
        one = fp_bits(1.0, width)
        inf = fp_bits(math.inf, width)
        nan = fp_bits(math.nan, width) | 0x123
        # Adjacent doubles differ only in their low word. Narrowing to
        # binary32 and extending back cannot preserve both results.
        pairs = [
            (0, 0), (sign, sign), (0, sign), (sign, 0), (one, one + 1),
            (one + 1, one), (one | sign, one), (1, sign | 1), (inf, sign | inf),
            (inf - 1, inf), (nan, one), (one, nan), (nan, sign),
            (sign, sign | nan), (nan, sign | nan),
        ]
        for a, b in pairs:
            x, y = fp_value(a, width), fp_value(b, width)
            args = words(a, width) + words(b, width)
            for op, select in [("fmin", min), ("fmax", max)]:
                result = y if math.isnan(x) else x if math.isnan(y) else select(x, y)
                want = None if math.isnan(result) else fp_bits(result, width)
                # Clang marks minnum/maxnum nsz. Zero must still beat NaN,
                # but its sign is unconstrained. The inverse functions below
                # exercise both zero signs under their regular IEEE contract.
                yield Case(op + suffix, args, width, want, either_zero=(result == 0))


def fused():
    for width, suffix in [(32, "f"), (64, "")]:
        sign = 1 << (width - 1)
        precision = 24 if width == 32 else 53
        normal = 1 << (precision - 1)
        one = fp_bits(1.0, width)
        half = fp_bits(0.5, width)
        two = fp_bits(2.0, width)
        tie = fp_bits(2.0 ** -precision, width)
        inf = fp_bits(math.inf, width)
        largest = inf - 1
        cases = [
            # (1 + ulp) * (1 - ulp) - 1. A separately rounded product
            # loses the entire nonzero result.
            (one + 1, one - 2, sign | one, fp_bits(-(2.0 ** (2 - 2 * precision)), width)),
            (one, one, sign | one, 0),
            (one, one, tie, one),
            (one + 1, one, tie, one + 2),
            (largest, two, sign | largest, largest),
            (largest, two, sign | inf, sign | inf),
            (largest, two, 0, inf),
            (sign | largest, two, 0, sign | inf),
            (1, one, 0, 1),
            (1, half, 0, 0),
            (sign | 1, half, 0, sign),
            (1, half, 1, 2),
            (1, half, normal - 1, normal),
            (normal, half, 0, normal // 2),
            (sign, one, sign, sign),
            (sign, sign | one, sign, 0),
            (0, sign | one, 0, 0),
            (inf, 0, one, None),
            (0, sign | inf, one, None),
            (inf, one, sign | inf, None),
            (inf, sign | one, sign | inf, sign | inf),
            (one, one, inf, inf),
            (inf | 1, one, one, None),
            (one, sign | inf | 2, one, None),
            (one, one, inf | (normal // 2) | 3, None),
        ]
        if width == 32:
            # Even binary64 intermediates lose the bit deciding this tie.
            x = fp_bits(1.0 + 2.0 ** -12, width)
            cases.append((x, x, fp_bits(2.0 ** -53, width), 0x3F801001))
        for x, y, z, want in cases:
            args = words(x, width) + words(y, width) + words(z, width)
            for prefix in ("", "builtin_"):
                yield Case(prefix + "fma" + suffix, args, width, want)


def inverse():
    for mag in (0, 1, 0x39800000, 0x3EFFFFFF, 0x3F000000, 0x3F000001,
                0x3F7FFFFF, 0x3F800000, 0x3F800001, 0x7F800000, 0x7FC00123):
        for bits in (mag, mag | 0x80000000):
            x = u32_f32(bits)
            for name, reference in [("asinf", math.asin), ("acosf", math.acos)]:
                want = f32_u32(reference(x)) if abs(x) <= 1 else None
                exact = abs(x) in (0, 1) or (name == "asinf" and mag == 1)
                yield Case(name, (bits,), 32, want, 0 if exact else 1)

    for y, x in [(0, 0), (0, 1), (1, 0), (1, 1), (math.inf, math.inf),
                 (math.inf, 1), (1, math.inf), (1, 3), (3, 2), (2, 1),
                 (u32_f32(1), u32_f32(3)), (u32_f32(0x7F7FFFFF), u32_f32(0x7F7FFFFE))]:
        for ys in (float(y), -float(y)):
            for xs in (float(x), -float(x)):
                exact = y == 0 or x == 0 or math.isinf(x) or math.isinf(y)
                yield Case("atan2f", (f32_u32(ys), f32_u32(xs)), 32,
                           f32_u32(math.atan2(ys, xs)), 0 if exact else 2)
    yield Case("atan2f", (0x7FC00123, 0), 32, None)
    yield Case("atan2f", (0, 0xFFC00123), 32, None)


def execute(m, case: Case, mode: str) -> None:
    # Inputs and returns are little-endian words. Seed both return registers
    # so a missing high-word write cannot pass by reusing an earlier result.
    seed = 0 if case.want is None else ~case.want
    m.score.set("rax", u32_to_i32(seed))
    m.score.set("t0", u32_to_i32(seed >> 32))
    for index, word in enumerate(case.args):
        m.score.set(f"r{index}", u32_to_i32(word))
    rsp = m.score.get("rsp")
    m.run_top("_ll_shared:cv_" + case.name, None)
    got = m.score.get("rax") & MASK
    if case.width == 64:
        got |= (m.score.get("t0") & MASK) << 32
    if not case.matches(got) or m.score.get("rsp") != rsp:
        expected = "quiet NaN" if case.want is None else hex(case.want)
        raise AssertionError(
            f"{mode} {case.name} inputs={tuple(map(hex, case.args))} "
            f"expected={expected} tolerance={case.ulps} got={got:#x} "
            f"rsp={rsp}->{m.score.get('rsp')}")


def run_matrix(clang: Path, tmp: Path, log, report: dict) -> None:
    cases = [*conversions(), *extrema(), *inverse(), *fused()]
    report["cases_per_pack"] = dict(Counter(c.name for c in cases))
    for version in ("1.21.4", "26.3"):
        for lto in (False, True):
            mode = version.replace(".", "_") + ("_lto" if lto else "_direct")
            archive = tmp / (mode + ".zip")
            # Request LLVM math intrinsics so late-inserted calls also need
            # their library definitions after whole-program dead stripping.
            cmd = [clang, "-target", "mcasm", "-O2", "-fdeclspec", "-fno-math-errno",
                   *(["-flto"] if lto else []), SOURCE, "-Xclang-mc", "--mc-version",
                   "-Xclang-mc", version, "-Xclang-mc", "-B", "-Xclang-mc", mode,
                   "-o", archive.name]
            print(subprocess.list2cmdline(cmd), file=log, flush=True)
            report["packs"][mode] = 0
            subprocess.run(cmd, cwd=tmp, check=True, stdout=log, stderr=log)
            m = load_vm(archive)
            for case in cases:
                execute(m, case, mode)
                report["packs"][mode] += 1
            print(f"PASS {mode} {len(cases)} cases", file=log, flush=True)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bin-dir", default=BIN.parent, type=Path)
    parser.add_argument("--report-dir", type=Path, help="retain conversions.log and conversions.json")
    args = parser.parse_args()
    clang = args.bin_dir.resolve() / ("clang" + BIN.suffix)
    report = {"suite": "llvm_conversions", "status": "failed", "packs": {}}
    (ROOT / "run").mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="llvm_conversions_", dir=ROOT / "run") as path:
        tmp = Path(path)
        out = args.report_dir or tmp
        out.mkdir(parents=True, exist_ok=True)
        log_path = out / "conversions.log"
        with log_path.open("w", encoding="utf8") as log, redirect_stdout(log), redirect_stderr(log):
            try:
                run_matrix(clang, tmp, log, report)
                report["status"] = "passed"
            except Exception as exc:
                report["error"] = str(exc)
                traceback.print_exc()
        if report["status"] != "passed":
            print(log_path.read_text(encoding="utf8", errors="replace")[-5000:], file=sys.stderr)
        text = json.dumps(report, ensure_ascii=False)
        (out / "conversions.json").write_text(text + "\n", encoding="utf8")
        print(text)
    return int(report["status"] != "passed")


if __name__ == "__main__":
    sys.exit(main())
