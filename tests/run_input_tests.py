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


def _view(files: dict[str, str], fmt: int) -> dict[str, str]:
    meta = json.loads(files["pack.mcmeta"])
    pack = meta["pack"]
    assert pack["min_format"] <= fmt <= pack["max_format"]
    view = {path: body for path, body in files.items() if path.startswith("data/")}
    entries = meta.get("overlays", {}).get("entries", [])
    legacy = any(item["min_format"] < 82 for item in entries)
    applied: set[str] = set()
    for item in entries:
        lo, hi = item["min_format"], item["max_format"]
        assert pack["min_format"] <= lo <= hi <= pack["max_format"]
        if legacy:
            assert item["formats"] == [lo, hi]
        else:
            assert "formats" not in item
        prefix = item["directory"] + "/"
        assert re.fullmatch(r"[a-z0-9_-]+/", prefix)
        layer = {p[len(prefix):]: body for p, body in files.items() if p.startswith(prefix)}
        if not layer:
            # A legacy-only empty range is required when replacements begin
            # after the metadata transition and the pack still supports 1.21.4.
            assert (lo, hi) == (pack["min_format"], 81) and len(entries) > 1
            assert all(other == item or other["min_format"] >= 82 for other in entries)
        if lo <= fmt <= hi:
            # A version-specific hook can replace the root load function or tick tag.
            assert not applied & layer.keys(), (fmt, prefix)
            applied.update(layer)
            view.update(layer)
    return view


def test_compatible_pack() -> None:
    versions = {"1.21.4": 61, "1.21.5": 71, "1.21.6": 80, "1.21.7": 81, "1.21.8": 81,
                "1.21.9": 88, "1.21.10": 88, "1.21.11": 94, "26.1": 101, "26.2": 107, "26.3": 121}
    source = ("api repro:main:\n    inline function std:input/read_sign\n"
              "    inline function std:input/player_keys\n    ret\n")
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        for opt in ("-O0", "-O1", "-O2"):
            proc, path = _compile(temp, "auto" + opt, source, [opt])
            assert proc.returncode == 0, proc.stdout + proc.stderr
            files = _zip_files(path)
            pack = json.loads(files["pack.mcmeta"])["pack"]
            assert (pack["pack_format"], pack["supported_formats"]) == (61, [61, 121])
            assert (pack["min_format"], pack["max_format"]) == (61, 121)
            for ver, fmt in versions.items():
                view = _view(files, fmt)
                _assert_no_dangling_functions(view, opt + ver)
                proc, exact = _compile(temp, "single" + opt + ver.replace(".", "_"),
                                       source, [opt, "--mc-version", ver])
                assert proc.returncode == 0, proc.stdout + proc.stderr
                single = _zip_files(exact)
                meta = json.loads(single["pack.mcmeta"])
                assert "overlays" not in meta and "supported_formats" not in meta["pack"]
                assert meta["pack"]["pack_format"] == fmt
                if fmt >= 82:
                    assert meta["pack"]["min_format"] == fmt == meta["pack"]["max_format"]
                else:
                    assert "min_format" not in meta["pack"] and "max_format" not in meta["pack"]
                runtime = {k: v for k, v in view.items() if k.startswith("data/std/")}
                expected = {k: v for k, v in single.items() if k.startswith("data/std/")}
                assert runtime == expected, (opt, ver, runtime.keys() ^ expected.keys())
                if opt != "-O0":
                    assert any("input_json_" in p for p in runtime) == (fmt == 61)
                assert "data/std/predicate/input/forward.json" in runtime


def test_compatible_features_and_custom_data() -> None:
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        dialog = "api repro:main:\n    inline function std:input/dialog_open\n    ret\n"
        proc, path = _compile(temp, "dialog", dialog, ["-O2"])
        assert proc.returncode == 0, proc.stdout + proc.stderr
        files = _zip_files(path)
        pack = json.loads(files["pack.mcmeta"])["pack"]
        assert (pack["min_format"], pack["supported_formats"]) == (80, [80, 121])
        assert "data/std/dialog/input_text.json" in _view(files, 80)
        proc, _ = _compile(temp, "legacy", dialog, ["--mc-version", "1.21.5"])
        assert proc.returncode != 0 and "--mc-version 1.21.6" in proc.stdout + proc.stderr

        extra = temp / "extra"
        name = "data/std/function/input/char_at.mcfunction"
        (extra / name).parent.mkdir(parents=True)
        (extra / name).write_text("say custom\n", encoding="utf-8")
        meta = {"pack": {"description": "keep me", "pack_format": 61}, "extra": {"key": 7}}
        (extra / "pack.mcmeta").write_text(json.dumps(meta), encoding="utf-8")
        msg = "api repro:main:\n    inline say dialog show @s std:input_text\n    ret\n"
        proc, path = _compile(temp, "custom", msg, ["-O0", "-D", str(extra)])
        assert proc.returncode == 0, proc.stdout + proc.stderr
        files = _zip_files(path)
        info = json.loads(files["pack.mcmeta"])
        assert info["pack"]["description"] == "keep me" and info["extra"] == meta["extra"]
        assert info["pack"]["min_format"] == 61
        for fmt in (61, 71, 121):
            assert "say custom" in _view(files, fmt)[name]
        meta["overlays"] = {"entries": []}
        (extra / "pack.mcmeta").write_text(json.dumps(meta), encoding="utf-8")
        proc, _ = _compile(temp, "overlap", msg, ["-D", str(extra)])
        assert proc.returncode != 0 and "--mc-version" in proc.stdout + proc.stderr
        proc, path = _compile(temp, "explicit", msg, ["-D", str(extra), "--mc-version", "1.21.4"])
        assert proc.returncode == 0 and json.loads(_zip_files(path)["pack.mcmeta"]) == meta


def test_custom_resource_selection() -> None:
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        extra = temp / "extra"
        source = "api repro:main:\n    inline function std:input/read_sign\n    ret\n"
        args = ["-O2", "-D", str(extra)]
        (extra / "docs").mkdir(parents=True)
        (extra / "docs/demo.mcfunction").write_text("stopwatch query std:mono 1000\n", encoding="utf-8")
        meta = {"pack": {"description": "custom", "pack_format": 61}}
        metadata = extra / "Pack.mcmeta"
        metadata.write_text(json.dumps(meta), encoding="utf-8")
        proc, path = _compile(temp, "alias", source, args)
        assert proc.returncode == 0, proc.stdout + proc.stderr
        files = _zip_files(path)
        info = json.loads(files["pack.mcmeta"])
        assert info["pack"]["description"] == "custom" and info["overlays"]["entries"]
        assert "Pack.mcmeta" not in files and "docs/demo.mcfunction" in files
        for fmt in (61, 80, 121):
            _assert_no_dangling_functions(_view(files, fmt), str(fmt))

        name = "data/demo/function/t.mcfunction"
        for directory, body in (("v80", "dialog clear @a"), ("v61", "function std:input/player_keys"),
                                ("v94", "function std:sched/start"), ("", "dialog clear @a")):
            fn = extra / directory / name
            fn.parent.mkdir(parents=True, exist_ok=True)
            fn.write_text(body, encoding="utf-8")
        meta["overlays"] = {"entries": [
            {"directory": "v80", "formats": [80, 81], "min_format": 80, "max_format": 81},
            {"directory": "v61", "formats": 61, "min_format": 61, "max_format": 61},
            {"directory": "v94", "formats": [94, 121], "min_format": [94, 0], "max_format": 121},
        ]}
        metadata.write_text(json.dumps(meta), encoding="utf-8")
        for version in ("1.21.4", "1.21.6", "26.3"):
            proc, path = _compile(temp, "layers" + version.replace(".", "_"), source,
                                  [*args, "--mc-version", version])
            assert proc.returncode == 0, proc.stdout + proc.stderr
            files = _zip_files(path)
            assert json.loads(files["pack.mcmeta"]) == meta
            assert all(folder + "/" + name in files for folder in ("v61", "v80", "v94"))
            assert ("data/std/function/input/player_keys.mcfunction" in files) == (version == "1.21.4")
            assert ("data/minecraft/tags/function/tick.json" in files) == (version == "26.3")


def test_custom_minor_formats_and_binary_files() -> None:
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        extra = temp / "extra"
        name = "data/demo/function/test.mcfunction"
        for folder, command in (("", "function std:input/player_keys"), ("changed", "say changed")):
            path = extra / folder / name
            path.parent.mkdir(parents=True)
            path.write_text(command, encoding="utf-8")
        png = b"\x89PNG\r\n\x1a\n\x00\x00\x00\rIHDR"
        (extra / "pack.png").write_bytes(png)
        cases = (("1.21.9", [88, 1], 88, False), ("1.21.11", [94, 0], [94, 0], False),
                 ("1.21.11", [94, 1], [94, 1], True), ("26.1", [101], [101], True),
                 ("26.2", 107, [107, 0], False), ("26.2", [107, 1], 107, True),
                 ("26.3", [121, 0], [121, 0], True))
        for i, (version, lo, hi, active) in enumerate(cases):
            entry = {"directory": "changed", "min_format": lo, "max_format": hi}
            meta = {"pack": {"description": "test", "min_format": 88, "max_format": 121},
                    "overlays": {"entries": [entry]}}
            (extra / "pack.mcmeta").write_text(json.dumps(meta), encoding="utf-8")
            proc, path = _compile(temp, f"minor_{i}", "api repro:main:\n    ret\n",
                                  ["-O2", "-D", str(extra), "--mc-version", version])
            assert proc.returncode == 0, proc.stdout + proc.stderr
            with zipfile.ZipFile(path) as archive:
                assert archive.read("pack.png") == png
                assert ("data/std/function/input/player_keys.mcfunction" in archive.namelist()) == (not active)


def test_optional_runtime_hooks() -> None:
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        data = temp / "extra"
        tick = "data/minecraft/tags/function/tick.json"
        tag = data / tick
        tag.parent.mkdir(parents=True)
        entries = [{"id": fn, "required": False} for fn in ("std:sched/start", "std:time/init")]
        tag.write_text(json.dumps({"replace": True, "values": entries}), encoding="utf-8")
        source = "api repro:main:\n    ret\n"
        for opt in ("-O0", "-O2"):
            args = [opt, "-D", str(data)]
            proc, path = _compile(temp, "opt" + opt, source, args)
            assert proc.returncode == 0, proc.stdout + proc.stderr
            files = _zip_files(path)
            overlays = json.loads(files["pack.mcmeta"])["overlays"]["entries"]
            assert all("formats" in item for item in overlays) and any(item["min_format"] == 61 for item in overlays)
            for version, fmt in (("1.21.4", 61), ("1.21.9", 88), ("1.21.11", 94), ("26.3", 121)):
                proc, single = _compile(temp, "opt" + opt + version.replace(".", "_"), source,
                                        [*args, "--mc-version", version])
                assert proc.returncode == 0, proc.stdout + proc.stderr
                for view in (_view(files, fmt), _zip_files(single)):
                    ns, fn = json.loads(view["data/minecraft/tags/function/load.json"])["values"][0].split(":")
                    load = view[f"data/{ns}/function/{fn}.mcfunction"]
                    assert ("schedule function std:time/init 1t" in load) == (fmt >= 94)
                    values = json.loads(view[tick])
                    assert values["replace"] and values["values"][:2] == entries
                    assert ("std:sched/tick_begin" in values["values"]) == (fmt >= 94)
                    for name in ("sched/start", "sched/tick_begin", "sched/slot_7", "time/init"):
                        assert (f"data/std/function/{name}.mcfunction" in view) == (fmt >= 94)


def test_continued_commands() -> None:
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        extra = temp / "extra"
        name = "data/demo/function/test.mcfunction"
        fn = extra / name
        fn.parent.mkdir(parents=True)
        src = "api repro:main:\n    ret\n"
        args = ["-O2", "-D", str(extra)]
        for floor, body in ((61, "# ignored \\\n  stopwatch query std:mono 1000\nsay ok"),
                            (80, "dia\\\n\tlog clear @a"),
                            (94, "function \\\n std:sch\\\n ed/start")):
            fn.write_text(body, encoding="utf-8")
            proc, path = _compile(temp, "continued" + str(floor), src, args)
            assert proc.returncode == 0, proc.stdout + proc.stderr
            files = _zip_files(path)
            assert json.loads(files["pack.mcmeta"])["pack"]["min_format"] == floor
            assert "\\" not in files[name]
            if floor == 94:
                assert "data/std/function/sched/start.mcfunction" in files
                proc, _ = _compile(temp, "continued_old", src, [*args, "--mc-version", "1.21.4"])
                assert proc.returncode != 0 and "--mc-version 1.21.11" in proc.stdout + proc.stderr


def test_c_driver_compatible_pack() -> None:
    clang = BIN.with_name("clang.exe" if sys.platform == "win32" else "clang")
    probes = (
        ('puts("Hello, World!")', 61),
        ('scanf(SOURCE, "%d", &x)', 61),
        ('scan_book("%d", &x)', 61),
        ('scanf(SCANF_SIGN(0, 300, 0, 0), "%d", &x)', 61),
        ('scanf(SCANF_DIALOG, "%d", &x)', 80),
        ('scanf(select_dialog ? SCANF_DIALOG_ALL : SCANF_BUFFER, "%d", &x)', 80),
    )
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        for i, (expr, floor) in enumerate(probes):
            for opt in ([], ["-O2"]):
                work = temp / f"probe_{i}_{len(opt)}"
                work.mkdir()
                (work / "hello.c").write_text(
                    "#include <stdio.h>\nvolatile int select_dialog;\n"
                    "#define SOURCE (ScanfMode){.kind=SCANF_MODE_BOOK,.index=3}\n"
                    "static inline int scan_book(const char *fmt, ...) {\n"
                    "    va_list ap; va_start(ap, fmt); int r = vscanf(SOURCE, fmt, ap);\n"
                    "    va_end(ap); return r;\n}\n"
                    f"int main(void) {{ int x; return {expr}; }}\n", encoding="utf-8",
                )
                proc = subprocess.run([str(clang), *opt, "hello.c"], cwd=work, capture_output=True,
                                      text=True, encoding="utf-8", errors="replace", timeout=60)
                assert proc.returncode == 0, proc.stdout + proc.stderr
                files = _zip_files(work / "a.zip")
                meta = json.loads(files["pack.mcmeta"])
                assert meta["pack"]["min_format"] == floor, (expr, opt, meta)
                view = _view(files, floor)
                assert "data/minecraft/tags/function/load.json" in view
                assert ("data/std/dialog/input_text.json" in view) == (floor == 80)
                if i == 0 and opt:
                    assert "overlays" not in meta


def main() -> int:
    if not BIN.exists():
        print(f"clang-mc not found at {BIN}; build first.", file=sys.stderr)
        return 2
    checks = (
        ("version_overlays_and_snbt_safety", test_version_overlays_and_snbt_safety),
        ("compatible_pack", test_compatible_pack),
        ("optional_runtime_hooks", test_optional_runtime_hooks),
        ("custom_minor_formats_and_binary_files", test_custom_minor_formats_and_binary_files),
        ("continued_commands", test_continued_commands),
        ("custom_resource_selection", test_custom_resource_selection),
        ("c_driver_compatible_pack", test_c_driver_compatible_pack),
        ("compatible_features_and_custom_data", test_compatible_features_and_custom_data),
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
