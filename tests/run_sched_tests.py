#!/usr/bin/env python3
"""Regression tests for /stopwatch version gating, std:time/init, and tick.json merging."""
from __future__ import annotations

import json
import subprocess
import sys
import tempfile
import zipfile
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
BIN = ROOT / "build" / "bin" / ("clang-mc.exe" if sys.platform == "win32" else "clang-mc")


def _compile(temp: Path, name: str, mcasm: str, extra_args: list[str]) -> tuple[subprocess.CompletedProcess[str], Path, Path]:
    src = temp / f"{name}.mcasm"
    build_dir = temp / f"build_{name}"
    out_base = temp / f"out_{name}"
    src.write_text(mcasm, encoding="utf-8")
    cmd = [str(BIN), str(src), "-B", str(build_dir), "-o", str(out_base), "-N", "repro", *extra_args]
    proc = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8", errors="replace")
    return proc, build_dir, out_base.with_suffix(".zip")


def _zip_files(zip_path: Path) -> dict[str, str]:
    with zipfile.ZipFile(zip_path, "r") as zf:
        return {name: zf.read(name).decode("utf-8") for name in zf.namelist() if not name.endswith("/")}


def test_minimal_pack_has_no_stopwatch() -> None:
    minimal_mcasm = "api repro:main:\n    mov rax, 0\n    ret\n"
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        for ver_args in ([], ["--mc-version", "1.21.4"], ["--mc-version", "26.3"]):
            for opt in ("-O0", "-O1", "-O2"):
                tag = f"min_{'_'.join(ver_args) or 'default'}_{opt}".replace(".", "_")
                proc, _, zpath = _compile(temp, tag, minimal_mcasm, [*ver_args, opt])
                assert proc.returncode == 0, f"compile failed ({tag}):\n{proc.stdout}\n{proc.stderr}"
                files = _zip_files(zpath)
                init_vm = files.get("data/std/function/init_vm.mcfunction", "")
                assert init_vm, f"missing std:init_vm in {tag}"
                assert "stopwatch" not in init_vm, f"std:init_vm contains stopwatch in {tag}:\n{init_vm}"
                for path, body in files.items():
                    assert not path.startswith("data/std/function/sched/"), f"unexpected sched fn {path} in {tag}"
                    assert not path.startswith("data/std/function/time/"), f"unexpected time fn {path} in {tag}"
                    assert "stopwatch" not in body, f"unexpected stopwatch command in {path} ({tag})"
                assert "data/minecraft/tags/function/tick.json" not in files, f"unexpected tick.json in {tag}"


def test_time_init_packaged_and_scheduled_only_when_used_and_supported() -> None:
    time_mcasm = (
        "api repro:main:\n"
        "    inline execute unless score time_mono_init vm_regs matches 1 run function std:time/init\n"
        "    inline execute store result score rax vm_regs run stopwatch query std:mono 1000\n"
        "    ret\n"
    )
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        # 1.21.4: must reject stopwatch / std:time/init across all optimization levels
        for opt in ("-O0", "-O1", "-O2"):
            proc, _, _ = _compile(temp, "time_1214_" + opt, time_mcasm, ["--mc-version", "1.21.4", opt])
            assert proc.returncode != 0, f"unsupported stopwatch accepted at {opt}"
            assert "--mc-version 1.21.11" in proc.stdout + proc.stderr

        # Default target (1.21.4) must also reject unimplemented std:sched/start calls,
        # while still permitting a user-provided -D override.
        sched_start_mcasm = "api repro:main:\n    inline function std:sched/start\n    ret\n"
        for opt in ("-O0", "-O2"):
            proc, _, _ = _compile(temp, "sched_start_default_" + opt, sched_start_mcasm, [opt])
            assert proc.returncode != 0, f"unsupported std:sched/start accepted at {opt}"
            assert "--mc-version 1.21.11" in proc.stdout + proc.stderr

        custom_sched_dir = temp / "custom_sched"
        custom_start = custom_sched_dir / "data" / "std" / "function" / "sched" / "start.mcfunction"
        custom_start.parent.mkdir(parents=True, exist_ok=True)
        custom_start.write_text("say custom_sched_start\n", encoding="utf-8")
        proc, _, z_custom = _compile(
            temp,
            "sched_start_custom_1214",
            sched_start_mcasm,
            ["--mc-version", "1.21.4", "-O2", "-D", str(custom_sched_dir)],
        )
        assert proc.returncode == 0, f"custom -D std:sched/start rejected on 1.21.4:\n{proc.stdout}\n{proc.stderr}"
        assert "say custom_sched_start" in _zip_files(z_custom)["data/std/function/sched/start.mcfunction"]

        # 1.21.11 and 26.3 (-O0 and -O2): MUST package std:time/init and schedule it on load, without tick.json
        for ver in ("1.21.11", "26.3"):
            for opt in ("-O0", "-O2"):
                tag = f"time_{ver}_{opt}".replace(".", "_")
                proc, _, zpath = _compile(temp, tag, time_mcasm, ["--mc-version", ver, opt])
                assert proc.returncode == 0, f"{tag} failed:\n{proc.stdout}\n{proc.stderr}"
                files = _zip_files(zpath)
                assert "data/std/function/time/init.mcfunction" in files, f"missing std:time/init in {tag}"
                assert "stopwatch create std:mono" in files["data/std/function/time/init.mcfunction"]
                assert "stopwatch" not in files["data/std/function/init_vm.mcfunction"]
                assert "data/minecraft/tags/function/tick.json" not in files
                load_json = json.loads(files["data/minecraft/tags/function/load.json"])
                on_load_ref = load_json["values"][0]
                ns, fn = on_load_ref.split(":", 1)
                on_load_body = files[f"data/{ns}/function/{fn}.mcfunction"]
                assert "schedule function std:time/init 1t" in on_load_body, f"on_load missing std:time/init in {tag}:\n{on_load_body}"


def test_sched_tick_json_preserves_replace_and_object_entries() -> None:
    sched_mcasm = (
        "api repro:main:\n"
        "    inline function std:sched/init\n"
        "    mov rax, 0\n"
        "    ret\n"
    )
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        # 1) No existing tick.json: creates valid tick.json with all 9 scheduler entries
        proc, _, z_new = _compile(temp, "sched_new", sched_mcasm, ["--mc-version", "26.3", "-O2"])
        assert proc.returncode == 0, f"sched_new failed:\n{proc.stdout}\n{proc.stderr}"
        files_new = _zip_files(z_new)
        assert "data/std/function/sched/tick_begin.mcfunction" in files_new
        assert "data/std/function/sched/slot_7.mcfunction" in files_new
        tick_new = json.loads(files_new["data/minecraft/tags/function/tick.json"])
        assert tick_new["values"] == [
            "std:sched/tick_begin",
            *[f"std:sched/slot_{i}" for i in range(8)],
        ], f"unexpected tick.json values: {tick_new}"

        # 2) Existing --data-dir tick.json with replace:true and object entry + pre-existing sched entry
        data_dir = temp / "extra_data"
        tick_src = data_dir / "data" / "minecraft" / "tags" / "function" / "tick.json"
        tick_src.parent.mkdir(parents=True, exist_ok=True)
        tick_src.write_text(
            json.dumps({
                "replace": True,
                "values": [
                    {"id": "extra:optional", "required": False},
                    {"id": "std:sched/slot_0", "required": False},
                    "extra:always",
                ],
            }),
            encoding="utf-8",
        )
        proc, _, z_merge = _compile(
            temp,
            "sched_merge",
            sched_mcasm,
            ["--mc-version", "26.3", "-O2", "-D", str(data_dir)],
        )
        assert proc.returncode == 0, f"sched_merge failed:\n{proc.stdout}\n{proc.stderr}"
        files_merge = _zip_files(z_merge)
        tick_merge = json.loads(files_merge["data/minecraft/tags/function/tick.json"])
        assert tick_merge.get("replace") is True, f"lost replace flag: {tick_merge}"
        vals = tick_merge["values"]
        assert vals == [
            {"id": "extra:optional", "required": False},
            "extra:always",
            "std:sched/tick_begin",
            {"id": "std:sched/slot_0", "required": False},
            *[f"std:sched/slot_{i}" for i in range(1, 8)],
        ], f"incorrect scheduler order or altered tag entries: {vals}"

        # 3) Malformed (empty) existing tick.json fails build cleanly
        bad_dir = temp / "bad_data"
        bad_tick = bad_dir / "data" / "minecraft" / "tags" / "function" / "tick.json"
        bad_tick.parent.mkdir(parents=True, exist_ok=True)
        bad_tick.write_text("", encoding="utf-8")
        proc_bad, _, _ = _compile(
            temp,
            "sched_bad_tick",
            sched_mcasm,
            ["--mc-version", "26.3", "-O2", "-D", str(bad_dir)],
        )
        assert proc_bad.returncode != 0, "expected malformed empty tick.json to fail build"


def main() -> int:
    if not BIN.exists():
        print(f"clang-mc not found at {BIN}; build first.", file=sys.stderr)
        return 2
    checks = (
        ("minimal_pack_has_no_stopwatch", test_minimal_pack_has_no_stopwatch),
        ("time_init_packaged_and_scheduled_only_when_used_and_supported", test_time_init_packaged_and_scheduled_only_when_used_and_supported),
        ("sched_tick_json_preserves_replace_and_object_entries", test_sched_tick_json_preserves_replace_and_object_entries),
    )
    failures = 0
    for name, fn in checks:
        try:
            fn()
        except Exception as exc:  # noqa: BLE001
            print(f"FAIL {name}: {exc}")
            failures += 1
        else:
            print(f"PASS {name}")
    print(f"\n{len(checks) - failures}/{len(checks)} checks passed")
    return 1 if failures else 0


if __name__ == "__main__":
    raise SystemExit(main())
