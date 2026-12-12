#!/usr/bin/env python3
"""检查 C 位运算使用 LLVM 生成的查表函数，且调试和发行数据包均无悬空引用。"""
from __future__ import annotations

import re
import subprocess
import sys
import tempfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CASE_DIR = ROOT / "tests" / "cases"
BIN_DIR = ROOT / "build" / "bin"
CLANG = BIN_DIR / ("clang.exe" if sys.platform == "win32" else "clang")
ASM = BIN_DIR / ("clang-mc.exe" if sys.platform == "win32" else "clang-mc")
LIBMC_INCLUDE = ROOT / "build" / "libmc" / "include"
PUBLIC_INCLUDE = ROOT / "build" / "include"
LIBC_INCLUDE = ROOT / "src" / "resources" / "libc" / "include"

SOURCE = "bits_probe.c"
NAMESPACE = "a"
LOOKUP = "function std:_internal/bit_and_nibble with storage std:vm bitand"

_FILE_RE = re.compile(r"data/([^/]+)/function/(.+)\.mcfunction$")
_FN_RE = re.compile(r"function\s+([a-z0-9_\-.]+:[a-z0-9_\-./]+)")
_STR_RE = re.compile(r'"([a-z0-9_\-.]+:[a-z0-9_\-./]+)"')


def _compile(mcasm: Path, out_dir: Path, debug: bool) -> None:
    args = [str(ASM), str(mcasm), "-N", NAMESPACE, "-c", "-O2", "-B", str(out_dir)]
    if debug:
        args.insert(-2, "-g")
    subprocess.run(args, cwd=mcasm.parent, capture_output=True, text=True, timeout=120, check=True)


def _funcs(root: Path) -> dict[str, str]:
    out: dict[str, str] = {}
    for p in root.rglob("*.mcfunction"):
        m = _FILE_RE.match(p.relative_to(root).as_posix())
        if m:
            out[f"{m.group(1)}:{m.group(2)}"] = p.read_text(encoding="utf-8", errors="replace")
    return out


def _dangling(funcs: dict[str, str]) -> tuple[list[str], list[str]]:
    existing = set(funcs)
    fn_ns = {e.split(":", 1)[0] for e in existing}
    direct: set[str] = set()
    pooled: set[str] = set()
    for body in funcs.values():
        direct.update(_FN_RE.findall(body))
        pooled.update(s for s in _STR_RE.findall(body) if s.split(":", 1)[0] in fn_ns)
    # std:/_ll* 为运行时库函数，链接阶段注入，compile-only 下不在产物中，属预期缺失。
    dd = sorted(x for x in direct - existing if not x.startswith("std:") and not x.startswith("_ll"))
    dp = sorted(pooled - existing)
    return dd, dp


def main() -> int:
    for tool in (CLANG, ASM):
        if not tool.exists():
            print(f"missing tool {tool}; build first.", file=sys.stderr)
            return 2

    problems: list[str] = []
    with tempfile.TemporaryDirectory() as tmp:
        for opt in ("-O0", "-O1", "-O2", "-O3", "-Os", "-Oz"):
            tmp_path = Path(tmp) / opt[1:]
            tmp_path.mkdir()
            mcasm = tmp_path / "bits.mcasm"
            subprocess.run(
                [str(CLANG), str(CASE_DIR / SOURCE), "-target", "mcasm", opt,
                 "-I", str(LIBMC_INCLUDE), "-I", str(PUBLIC_INCLUDE), "-I", str(LIBC_INCLUDE),
                 "-S", "-o", str(mcasm)],
                cwd=tmp_path, capture_output=True, text=True, timeout=120, check=True,
            )
            text = mcasm.read_text(encoding="utf-8")
            if "__bit_" in text:
                problems.append(f"{opt} 仍引用旧位运算例程")
            if text.count("__mcasm_and_255:") != 1 or LOOKUP not in text:
                problems.append(f"{opt} 缺少共享的 32 位查表函数或重复定义")

            for debug in (True, False):
                mode = "o2g" if debug else "o2"
                dest = tmp_path / mode
                _compile(mcasm, dest, debug)
                funcs = _funcs(dest)
                if not any(LOOKUP in body for body in funcs.values()):
                    problems.append(f"{opt} {mode} 未保留查表调用")
                direct, pooled = _dangling(funcs)
                if direct or pooled:
                    problems.append(f"{opt} {mode} 悬空引用 {direct=} {pooled=}")

    for problem in problems:
        print("FAIL", problem)
    if problems:
        return 1
    print("PASS bitwise lowering (6 clang levels, debug and release)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
