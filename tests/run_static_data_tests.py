#!/usr/bin/env python3
"""Regression tests for static-data layout across multiple mcasm inputs."""
from __future__ import annotations

import re
import shutil
import subprocess
import sys
import tempfile
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
CASE_DIR = ROOT / "tests" / "static_data_cases"
BIN = ROOT / "build" / "bin" / ("clang-mc.exe" if sys.platform == "win32" else "clang-mc")


def compile_pack(*fixtures: str, opt: str) -> list[str]:
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        sources = []
        for fixture in fixtures:
            source = temp / fixture
            shutil.copyfile(CASE_DIR / fixture, source)
            sources.append(source)

        build_dir = temp / "build"
        output = temp / "pack"
        subprocess.run(
            [str(BIN), "-N", "static_data_test", "-B", str(build_dir), "-o", str(output), opt, *map(str, sources)],
            cwd=temp,
            check=True,
            capture_output=True,
            text=True,
            timeout=60,
        )
        return [
            path.read_text(encoding="utf-8")
            for path in build_dir.rglob("*.mcfunction")
        ]


def find_static_loader(functions: list[str], expected_writes: tuple[str, ...]) -> str:
    matches = [
        function
        for function in functions
        if all(write in function for write in expected_writes)
    ]
    if len(matches) != 1:
        raise AssertionError(f"expected one static-data loader with {expected_writes}, found {len(matches)}")
    return matches[0]


def test_multifile_layout(opt: str) -> None:
    functions = compile_pack("multifile_a.mcasm", "multifile_b.mcasm", opt=opt)
    loader = find_static_loader(
        functions,
        (
            "data modify storage std:vm heap[0] set value 111",
            "data modify storage std:vm heap[1] set value 222",
        ),
    )
    if "scoreboard players add shp vm_regs 2" not in loader:
        raise AssertionError("static-data loader did not advance shp by both data cells")

    static_base_plus_one = re.compile(
        r"scoreboard players operation s\d+ vm_regs = sb_[0-9a-f]+ vm_regs\n"
        r"scoreboard players add s\d+ vm_regs 1"
    )
    if not any(static_base_plus_one.search(function) for function in functions):
        raise AssertionError("no generated function reads the second static cell at static_base + 1")
    if not any(
        re.search(r"scoreboard players get sb_[0-9a-f]+ vm_regs", function)
        for function in functions
    ):
        raise AssertionError("no generated function reads the first static cell at static_base + 0")


def test_trailing_no_static_input() -> None:
    functions = compile_pack("single_static.mcasm", "no_static.mcasm", opt="-O0")
    find_static_loader(functions, ("data modify storage std:vm heap[0] set value 333",))


def test_abi_v2_layout(opt: str) -> None:
    functions = compile_pack("abi_v2_first.mcasm", "abi_v2_second.mcasm", opt=opt)
    loader = find_static_loader(functions, (
        "scoreboard players set shp vm_regs 16384",
        'data modify storage std:vm int2str_pool set value [""]',
        "data modify storage std:vm heap[16384] set value 111",
        "data modify storage std:vm heap[16385] set value 0",
        "data modify storage std:vm heap[16386] set value 222",
        "scoreboard players add shp vm_regs 3",
    ))
    after_load = loader.split("scoreboard players add shp vm_regs 3", 1)[1]
    calls = re.findall(r"^function (static_data_test:cinit/\S+)$", after_load, re.M)
    if len(set(calls)) != 2:
        raise AssertionError(f"expected two distinct post-load fixups, got {calls}")
    if not any(re.search(r"data get storage std:vm int2str_pool$", fn, re.M) for fn in functions):
        raise AssertionError("movd must query the list length without numeric scaling")


def test_shared_operands() -> None:
    functions = compile_pack("abi_v2_first.mcasm", "abi_v2_operands.mcasm", opt="-O2")
    loader = find_static_loader(functions, ("scoreboard players set shp vm_regs 16384",))
    before_cinit = loader.split("function static_data_test:cinit/", 1)[0]
    joined = "\n".join(functions)
    for number in [4, -2147483648]:
        setup = f"scoreboard players set #mc_i{number} vm_regs {number}"
        assert before_cinit.count(setup) == joined.count(setup) == 1
    for reg in ("rax", "r0", "r1"):
        setup = f"data modify storage std:vm mc_mem_{reg} set value"
        assert before_cinit.count(setup) == joined.count(setup) == 1
        assert f"with storage std:vm mc_mem_{reg}" in joined
    for op in ("/=", "%="):
        assert f"{op} #mc_i4 vm_regs" in joined
    for opt in ("-O0", "-O1"):
        body = "\n".join(compile_pack("abi_v2_operands.mcasm", opt=opt))
        assert "mc_mem_" not in body and "#mc_i" not in body


def test_invalid_abi() -> None:
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        for source in ("cabi 1", "cabi 3", "cinit\nret", "cabi 2\nstatic x align 6 [1]",
                       "cabi 2\nstatic x align 524288 [1]"):
            (temp / "bad.mcasm").write_text(source + "\n", encoding="utf-8")
            result = subprocess.run([str(BIN), "-E", "bad.mcasm"], cwd=temp, capture_output=True, timeout=10)
            if result.returncode != 1:
                raise AssertionError(f"expected diagnostic for {source!r}, got {result.returncode}")


def main() -> int:
    if not BIN.exists():
        print(f"clang-mc not found at {BIN}; build first.", file=sys.stderr)
        return 2

    checks = (
        ("multifile_static_layout_o0", lambda: test_multifile_layout("-O0")),
        ("multifile_static_layout_o1", lambda: test_multifile_layout("-O1")),
        ("abi_v2_layout_o0", lambda: test_abi_v2_layout("-O0")),
        ("abi_v2_layout_o2", lambda: test_abi_v2_layout("-O2")),
        ("shared_operands", test_shared_operands),
        ("invalid_abi", test_invalid_abi),
        ("trailing_no_static_preserves_loader", test_trailing_no_static_input),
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
