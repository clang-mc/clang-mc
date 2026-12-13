#!/usr/bin/env python3
"""Regression tests for stdlib input version overlays, escaping, empty-read flags, and -D JSON predicate reachability."""
from __future__ import annotations

import json
import re
import subprocess
import sys
import tempfile
import zipfile
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
BIN = ROOT / "build" / "bin" / ("clang-mc.exe" if sys.platform == "win32" else "clang-mc")
FUNC_REF_RE = re.compile(r"\bfunction\s+([a-z0-9_.-]+:[a-z0-9_./-]+)")


def _compile(temp: Path, name: str, mcasm: str, extra_args: list[str]) -> tuple[subprocess.CompletedProcess[str], Path]:
    src = temp / f"{name}.mcasm"
    build_dir = temp / f"build_{name}"
    out_base = temp / f"out_{name}"
    src.write_text(mcasm, encoding="utf-8")
    cmd = [str(BIN), str(src), "-B", str(build_dir), "-o", str(out_base), "-N", "repro", *extra_args]
    proc = subprocess.run(cmd, capture_output=True, text=True, encoding="utf-8", errors="replace")
    return proc, out_base.with_suffix(".zip")


def _zip_files(zip_path: Path) -> dict[str, str]:
    with zipfile.ZipFile(zip_path, "r") as zf:
        return {name: zf.read(name).decode("utf-8") for name in zf.namelist() if not name.endswith("/")}


def _assert_no_dangling_functions(files: dict[str, str], label: str) -> None:
    defined: set[str] = set()
    for path in files:
        if path.startswith("data/") and "/function/" in path and path.endswith(".mcfunction"):
            rest = path[len("data/"):]
            ns, fn = rest.split("/function/", 1)
            defined.add(f"{ns}:{fn[:-len('.mcfunction')]}")
    for path, body in files.items():
        if not path.endswith(".mcfunction"):
            continue
        for line in body.splitlines():
            s = line.strip()
            if not s or s.startswith("#") or s.startswith("$"):
                continue
            for m in FUNC_REF_RE.finditer(s):
                ref = m.group(1)
                assert ref in defined, f"dangling function ref {ref} in {path} ({label})"


def test_version_overlays_and_snbt_safety() -> None:
    driver_mcasm = (
        "api repro:main:\n"
        "    inline function std:input/read_item_name\n"
        "    inline function std:input/read_sign\n"
        "    inline function std:input/char_at\n"
        "    mov rax, 0\n"
        "    ret\n"
    )
    dialog_mcasm = (
        "api repro:main:\n"
        "    inline function std:input/dialog_open\n"
        "    mov rax, 0\n"
        "    ret\n"
    )
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        for ver in ("1.21.4", "1.21.5", "1.21.6", "26.2", "26.3"):
            for opt in ("-O0", "-O2"):
                tag = f"drv_{ver}_{opt}".replace(".", "_")
                proc, zpath = _compile(temp, tag, driver_mcasm, ["--mc-version", ver, opt])
                assert proc.returncode == 0, f"{tag} failed:\n{proc.stdout}\n{proc.stderr}"
                files = _zip_files(zpath)
                _assert_no_dangling_functions(files, tag)

                # Unsafe raw macro concatenation must not exist in any target
                assert "data/std/function/_internal/input_concat_text.mcfunction" not in files, (
                    f"unsafe input_concat_text still packaged in {tag}"
                )

                extract_fn = files["data/std/function/_internal/input_extract_text.mcfunction"]
                esc_loop = files["data/std/function/_internal/input_push_esc_loop.mcfunction"]
                char_at = files["data/std/function/input/char_at.mcfunction"]
                has_json_helpers = any("input_json_" in p for p in files)

                if ver == "1.21.4":
                    assert "std:_internal/input_json_try_decode" in extract_fn, f"1.21.4 missing JSON decode hook ({tag})"
                    assert has_json_helpers, f"1.21.4 missing input_json_* helpers ({tag})"
                    if opt == "-O0":
                        render = files["data/std/function/_internal/input_keyboard_render.mcfunction"]
                        preview = next(line for line in render.splitlines() if "input.chars[]" in line)
                        assert '"interpret":true' not in preview and '"separator":""' in preview
                    # 1.21.4 SNBT rejects \t, \n, \r escapes inside double-quoted strings
                    for bad_esc in ('"\\t"', '"\\n"', '"\\r"'):
                        assert bad_esc not in char_at, f"1.21.4 char_at has invalid SNBT escape {bad_esc}"
                        assert bad_esc not in esc_loop, f"1.21.4 esc_loop has invalid SNBT escape {bad_esc}"
                    decode = files["data/std/function/_internal/input_json_str_u.mcfunction"]
                    escapes = files["data/std/function/_internal/input_json_str_esc.mcfunction"]
                    for code in range(32, 127):
                        encoded = json.dumps(json.dumps(chr(code))[1:-1])
                        for key in (f"{code:04x}", f"{code:04X}"):
                            row = next(line for line in decode.splitlines() if f'jch:"{key}"' in line)
                            assert row.endswith(f"append value {encoded}"), row
                    for short, code in zip("btnfr", (8, 9, 10, 12, 13)):
                        marker = chr(0x2400 + code)
                        assert any(f'jch:"{short}"' in line and line.endswith(f'"{marker}"') for line in escapes.splitlines())
                        assert any(f'sub:"{marker}"' in line and line.endswith(f"vm_regs {code}") for line in char_at.splitlines())
                    assert "data/std/dialog/input_text.json" not in files
                else:
                    assert "std:_internal/input_json_try_decode" not in extract_fn, f"{ver} should use native SNBT extract ({tag})"
                    compound = files["data/std/function/_internal/input_extract_compound.mcfunction"]
                    assert "input.node.text" in compound and "input.node.extra[]" in compound
                    if ver == "26.3":
                        # The command parser rejects empty NBT keys. Mixed lists
                        # supply native strings to the normal queue handler.
                        assert 'input.node.""' not in compound
                        queue = files["data/std/function/_internal/input_extract_queue.mcfunction"]
                        assert "input.piece set from storage std:vm input.node" in queue
                        assert "function std:_internal/input_append_piece" in queue
                    else:
                        assert 'input.node.""' in compound
                    if opt == "-O2":
                        assert not has_json_helpers, f"{ver} -O2 should prune input_json_* helpers via WPO"

        # Dialog resource included on 1.21.6+ and excluded on 1.21.5
        proc_ok, z_dlg = _compile(temp, "dlg_26_3_o2", dialog_mcasm, ["--mc-version", "26.3", "-O2"])
        assert proc_ok.returncode == 0, f"dlg_26_3_o2 failed:\n{proc_ok.stdout}\n{proc_ok.stderr}"
        dlg_files = _zip_files(z_dlg)
        _assert_no_dangling_functions(dlg_files, "dlg_26_3_o2")
        assert "data/std/dialog/input_text.json" in dlg_files, "missing dialog resource on 26.3"


def test_finish_text_clears_stale_ready_flags() -> None:
    mcasm = (
        "api repro:main:\n"
        "    inline function std:input/read_item_name\n"
        "    mov rax, 0\n"
        "    ret\n"
    )
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        proc, zpath = _compile(temp, "finish_flags", mcasm, ["--mc-version", "1.21.4", "-O2"])
        assert proc.returncode == 0, f"finish_flags failed:\n{proc.stdout}\n{proc.stderr}"
        body = _zip_files(zpath)["data/std/function/_internal/input_finish_text.mcfunction"]
        lines = [l.strip() for l in body.splitlines() if l.strip() and not l.strip().startswith("#")]
        clr_ready = lines.index("scoreboard players set input_ready vm_regs 0")
        clr_source = lines.index("scoreboard players set input_source vm_regs 0")
        set_ready = lines.index("execute if score rax vm_regs matches 1.. run scoreboard players set input_ready vm_regs 1")
        set_source = lines.index("execute if score rax vm_regs matches 1.. run scoreboard players set input_source vm_regs 3")
        assert clr_ready < set_ready and clr_source < set_source, f"unexpected flag order:\n{body}"


def test_data_dir_json_predicate_reachability_o2() -> None:
    minimal_mcasm = "api repro:main:\n    mov rax, 0\n    ret\n"
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        data_dir = temp / "extra_data"
        pred = data_dir / "data" / "custom" / "predicate" / "test.json"
        pred.parent.mkdir(parents=True, exist_ok=True)
        pred.write_text(
            json.dumps({"condition": "minecraft:reference", "name": "std:input/forward"}).replace("/", r"\/"),
            encoding="utf-8",
        )
        for ver in ("1.21.4", "26.2", "26.3"):
            tag = f"pred_ref_{ver}".replace(".", "_")
            proc, zpath = _compile(temp, tag, minimal_mcasm, ["--mc-version", ver, "-O2", "-D", str(data_dir)])
            assert proc.returncode == 0, f"{tag} failed:\n{proc.stdout}\n{proc.stderr}"
            files = _zip_files(zpath)
            assert "data/custom/predicate/test.json" in files, f"missing custom predicate in {tag}"
            assert "data/std/predicate/input/forward.json" in files, f"WPO pruned std:input/forward in {tag}"
            assert "data/std/predicate/input/backward.json" not in files, f"WPO kept unreferenced predicate in {tag}"


def main() -> int:
    if not BIN.exists():
        print(f"clang-mc not found at {BIN}; build first.", file=sys.stderr)
        return 2
    checks = (
        ("version_overlays_and_snbt_safety", test_version_overlays_and_snbt_safety),
        ("finish_text_clears_stale_ready_flags", test_finish_text_clears_stale_ready_flags),
        ("data_dir_json_predicate_reachability_o2", test_data_dir_json_predicate_reachability_o2),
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
