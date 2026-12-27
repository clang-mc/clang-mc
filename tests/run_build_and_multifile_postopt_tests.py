#!/usr/bin/env python3
"""Regression tests for -B build-directory safety and multi-file -O2 postopt."""
from __future__ import annotations

import re
import subprocess
import sys
import tempfile
import zipfile
from pathlib import Path


ROOT = Path(__file__).resolve().parents[1]
BIN = ROOT / "build" / "bin" / ("clang-mc.exe" if sys.platform == "win32" else "clang-mc")
MARKER = ".clang-mc-build"

_FILE_RE = re.compile(r"data/([^/]+)/function/(.+)\.mcfunction$")
_FN_RE = re.compile(r"function\s+([a-z0-9_\-.]+:[a-z0-9_\-./]+)")


def _funcs(root: Path) -> dict[str, str]:
    out: dict[str, str] = {}
    for p in root.rglob("*.mcfunction"):
        m = _FILE_RE.search(p.relative_to(root).as_posix())
        if m:
            out[f"{m.group(1)}:{m.group(2)}"] = p.read_text(encoding="utf-8", errors="replace")
    return out


def _dangling_calls(funcs: dict[str, str]) -> list[str]:
    existing = set(funcs)
    called: set[str] = set()
    for body in funcs.values():
        called.update(_FN_RE.findall(body))
    return sorted(called - existing)


def _run_asm(args: list[str], cwd: Path) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        [str(BIN), *args],
        cwd=cwd,
        capture_output=True,
        text=True,
        timeout=60,
    )


def test_b_refuses_nonempty_dir_without_marker() -> None:
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        src = temp / "main.mcasm"
        src.write_text("_start:\n    ret\n", encoding="utf-8")

        docs = temp / "docs"
        docs.mkdir()
        sentinel = docs / "important.txt"
        sentinel.write_text("do not delete", encoding="utf-8")

        res = _run_asm([str(src), "-c", "-N", "repro", "-B", str(docs)], temp)
        if res.returncode == 0:
            raise AssertionError("expected non-zero exit code for non-empty -B without marker")
        if not sentinel.exists() or sentinel.read_text(encoding="utf-8") != "do not delete":
            raise AssertionError("user file inside non-empty -B directory was modified or deleted")
        if (docs / "data").exists():
            raise AssertionError("compiler wrote output into refused -B directory")


def test_b_refuses_regular_file() -> None:
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        src = temp / "main.mcasm"
        src.write_text("_start:\n    ret\n", encoding="utf-8")

        target = temp / "not_a_dir"
        target.write_text("keep me", encoding="utf-8")

        res = _run_asm([str(src), "-c", "-N", "repro", "-B", str(target)], temp)
        if res.returncode == 0:
            raise AssertionError("expected non-zero exit code when -B points to a regular file")
        if not target.is_file() or target.read_text(encoding="utf-8") != "keep me":
            raise AssertionError("regular file passed to -B was modified")


def test_b_accepts_fresh_empty_and_marked_rebuild() -> None:
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        src = temp / "main.mcasm"
        src.write_text("_start:\n    ret\n", encoding="utf-8")

        fresh = temp / "fresh_build"
        pack1 = temp / "pack1"
        res1 = _run_asm([str(src), "-N", "repro", "-B", str(fresh), "-o", str(pack1)], temp)
        if res1.returncode != 0:
            raise AssertionError(f"fresh build failed: {res1.stderr}\n{res1.stdout}")
        if not (fresh / MARKER).is_file():
            raise AssertionError(f"marker {MARKER} was not created in fresh build dir")
        zip1 = Path(f"{pack1}.zip")
        if not zip1.is_file():
            raise AssertionError("pack1.zip was not created")
        with zipfile.ZipFile(zip1) as zf:
            if any(name.endswith(MARKER) for name in zf.namelist()):
                raise AssertionError(f"marker {MARKER} leaked into output zip")

        empty_dir = temp / "empty_build"
        empty_dir.mkdir()
        res2 = _run_asm([str(src), "-c", "-N", "repro", "-B", str(empty_dir)], temp)
        if res2.returncode != 0:
            raise AssertionError(f"empty dir build failed: {res2.stderr}\n{res2.stdout}")
        if not (empty_dir / MARKER).is_file():
            raise AssertionError(f"marker {MARKER} was not created in empty build dir")

        stale = fresh / "stale.txt"
        stale.write_text("stale artifact", encoding="utf-8")
        pack2 = temp / "pack2"
        res3 = _run_asm([str(src), "-N", "repro", "-B", str(fresh), "-o", str(pack2)], temp)
        if res3.returncode != 0:
            raise AssertionError(f"rebuild into marked dir failed: {res3.stderr}\n{res3.stdout}")
        if stale.exists():
            raise AssertionError("stale file in marked build dir was not cleaned on rebuild")
        if not (fresh / MARKER).is_file():
            raise AssertionError(f"marker {MARKER} missing after rebuild")
        with zipfile.ZipFile(Path(f"{pack2}.zip")) as zf:
            if any(name.endswith(MARKER) for name in zf.namelist()):
                raise AssertionError(f"marker {MARKER} leaked into pack2.zip")


def _compile_multifile(temp: Path, name: str, extra_flags: list[str]) -> dict[str, str]:
    a_src = temp / "a.mcasm"
    b_src = temp / "b.mcasm"
    a_src.write_text(
        "extern repro:single_b:\n"
        "extern repro:multi_b:\n\n"
        "_start:\n"
        "    call repro:single_b\n"
        "    call repro:multi_b\n"
        "    call repro:multi_b\n"
        "    ret\n",
        encoding="utf-8",
    )
    b_src.write_text(
        "export repro:single_b:\n"
        "    call helper_in_b\n"
        "    call helper_in_b\n"
        "    ret\n\n"
        "helper_in_b:\n"
        "    inline say helper_ran\n"
        "    ret\n\n"
        "export repro:multi_b:\n"
        "    inline say multi_ran\n"
        "    ret\n\n"
        "export repro:dead_b:\n"
        "    inline say dead_ran\n"
        "    ret\n\n"
        "export repro:datadir_b:\n"
        "    inline say datadir_ran\n"
        "    ret\n",
        encoding="utf-8",
    )
    data_dir = temp / "extra_data"
    hook = data_dir / "data" / "extra" / "function" / "hook.mcfunction"
    hook.parent.mkdir(parents=True, exist_ok=True)
    hook.write_text("function repro:datadir_b\n", encoding="utf-8")

    build_dir = temp / f"build_{name}"
    out_zip = temp / f"pack_{name}"
    res = _run_asm(
        [
            str(a_src), str(b_src),
            "-N", "repro",
            "-D", str(data_dir),
            "-B", str(build_dir),
            "-o", str(out_zip),
            *extra_flags,
        ],
        temp,
    )
    if res.returncode != 0:
        raise AssertionError(f"{name} compile failed:\n{res.stderr}\n{res.stdout}")
    return _funcs(build_dir)


def test_multifile_postopt_o2_and_datadir() -> None:
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        o0 = _compile_multifile(temp, "o0", ["-O0"])
        o2_g = _compile_multifile(temp, "o2_g", ["-O2", "-g"])
        o2 = _compile_multifile(temp, "o2", ["-O2"])

        for label, funcs in (("-O0", o0), ("-O2 -g", o2_g), ("-O2", o2)):
            dangling = _dangling_calls(funcs)
            if dangling:
                raise AssertionError(f"{label} produced dangling function calls: {dangling}")

        for req in ("repro:single_b", "repro:multi_b", "repro:dead_b", "repro:datadir_b"):
            if req not in o0:
                raise AssertionError(f"-O0 baseline missing {req}")

        for label, funcs in (("-O2 -g", o2_g), ("-O2", o2)):
            if "repro:multi_b" not in funcs:
                raise AssertionError(f"{label} pruned cross-TU live function repro:multi_b")
            if "repro:datadir_b" not in funcs:
                raise AssertionError(f"{label} pruned data-dir referenced function repro:datadir_b")
            if "repro:dead_b" in funcs:
                raise AssertionError(f"{label} failed to prune unreferenced export repro:dead_b")
            if "repro:single_b" in funcs:
                raise AssertionError(f"{label} failed to inline single-use export repro:single_b")

        if "repro:b/helper_in_b" not in o2_g:
            raise AssertionError("-O2 -g should retain repro:b/helper_in_b (called twice by inlined single_b)")
        if "repro:b/helper_in_b" in o2:
            raise AssertionError("-O2 without -g should have renamed internal function repro:b/helper_in_b")
        if not any("helper_ran" in body for body in o2.values()):
            raise AssertionError("-O2 lost helper_in_b body")

        overlay = temp / "extra_data" / "data" / "repro" / "function" / "single_b.mcfunction"
        overlay.parent.mkdir(parents=True, exist_ok=True)
        overlay.write_text("say datadir_override\n", encoding="utf-8")
        for name, flags in (("o2_overlay", ["-O2"]), ("o2_g_overlay", ["-O2", "-g"])):
            funcs = _compile_multifile(temp, name, flags)
            if funcs.get("repro:single_b", "").strip() != "say datadir_override":
                raise AssertionError(f"{name} lost the -D override")
            calls = {"function repro:single_b", "return run function repro:single_b"}
            if not any(line.strip() in calls for body in funcs.values() for line in body.splitlines()):
                raise AssertionError(f"{name} inlined past the -D override")


def test_b_refuses_directory_symlink() -> None:
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        src = temp / "main.mcasm"
        src.write_text("_start:\n    ret\n", encoding="utf-8")

        real_dir = temp / "real_target"
        real_dir.mkdir()
        (real_dir / MARKER).write_text("clang-mc build directory\n", encoding="utf-8")
        sentinel = real_dir / "keep_me.txt"
        sentinel.write_text("intact", encoding="utf-8")

        link_dir = temp / "link_build"
        created = False
        try:
            link_dir.symlink_to(real_dir, target_is_directory=True)
            created = True
        except OSError:
            if sys.platform == "win32":
                r = subprocess.run(
                    ["cmd", "/c", "mklink", "/J", str(link_dir), str(real_dir)],
                    capture_output=True,
                    text=True,
                )
                created = r.returncode == 0
        if not created:
            return

        for arg in (str(link_dir), f"{link_dir}/", f"{link_dir}/."):
            res = _run_asm([str(src), "-c", "-N", "repro", "-B", arg], temp)
            if res.returncode == 0:
                raise AssertionError(f"expected non-zero exit for symlink -B {arg!r}")
            if not sentinel.exists() or sentinel.read_text(encoding="utf-8") != "intact":
                raise AssertionError(f"symlink -B {arg!r} deleted or modified target contents")


def test_datadir_omitted_minecraft_namespace() -> None:
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        src = temp / "mc_ns.mcasm"
        src.write_text(
            "_start:\n"
            "    call minecraft:lookup_fn\n"
            "    ret\n\n"
            "export minecraft:lookup_fn:\n"
            "    inline say lookup_fn_ran\n"
            "    ret\n\n"
            "export repro:path/name:\n"
            "    inline say slash_ran\n"
            "    ret\n\n"
            "export minecraft:colon_fn:\n"
            "    inline say colon_fn_ran\n"
            "    ret\n\n"
            "export minecraft:colon_tag:\n"
            "    inline say colon_tag_ran\n"
            "    ret\n\n"
            "export minecraft:lookup_tag:\n"
            "    inline say lookup_tag_ran\n"
            "    ret\n",
            encoding="utf-8",
        )
        data_dir = temp / "overlay"
        caller = data_dir / "data" / "extra" / "function" / "caller.mcfunction"
        caller.parent.mkdir(parents=True, exist_ok=True)
        caller.write_text("function lookup_fn\nfunction :colon_fn\n", encoding="utf-8")
        tag = data_dir / "data" / "minecraft" / "tags" / "function" / "tick.json"
        tag.parent.mkdir(parents=True, exist_ok=True)
        tag.write_text('{"values": ["lookup_tag", ":colon_tag", "repro:path\\/name", "std:heap\\u002fexpand"]}\n', encoding="utf-8")

        build_dir = temp / "build_mc_ns"
        out_zip = temp / "pack_mc_ns"
        res = _run_asm(
            [str(src), "-N", "repro", "-O2", "-D", str(data_dir), "-B", str(build_dir), "-o", str(out_zip)],
            temp,
        )
        if res.returncode != 0:
            raise AssertionError(f"compile failed:\n{res.stderr}\n{res.stdout}")
        funcs = _funcs(build_dir)
        for name in ("minecraft:colon_fn", "minecraft:colon_tag", "repro:path/name", "std:heap/expand"):
            if name not in funcs:
                raise AssertionError(f"-O2 eliminated {name} referenced by -D")
        if "minecraft:lookup_fn" not in funcs:
            raise AssertionError("-O2 eliminated/inlined minecraft:lookup_fn referenced as 'function lookup_fn' in -D")
        if "minecraft:lookup_tag" not in funcs:
            raise AssertionError("-O2 eliminated minecraft:lookup_tag referenced as 'lookup_tag' in -D tag JSON")


def test_o2_rename_datadir_edge_cases_and_plain_text() -> None:
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        a_src = temp / "a.mcasm"
        b_src = temp / "b.mcasm"
        a_src.write_text(
            "extern repro:use_b:\n\n"
            "_start:\n"
            "    inline tellraw @a {\"text\":\"repro:b/helper\"}\n"
            "    inline say repro:b/helper\n"
            "    call repro:use_b\n"
            "    ret\n",
            encoding="utf-8",
        )
        b_src.write_text(
            "export repro:use_b:\n"
            "    call helper\n"
            "    call helper\n"
            "    call ext_internal\n"
            "    call ext_internal\n"
            "    ret\n\n"
            "helper:\n"
            "    inline say b_helper_body\n"
            "    ret\n\n"
            "ext_internal:\n"
            "    inline say b_ext_internal_body\n"
            "    ret\n",
            encoding="utf-8",
        )
        data_dir = temp / "overlay"
        # 1) -D references internal function repro:b/ext_internal
        hook = data_dir / "data" / "extra" / "function" / "hook.mcfunction"
        hook.parent.mkdir(parents=True, exist_ok=True)
        hook.write_text("function repro:b/ext_internal\n", encoding="utf-8")
        # 2) -D contains trailing-dot filename (extra:foo.) that must not crash occupied registration
        trailing_dot = data_dir / "data" / "extra" / "function" / "foo..mcfunction"
        trailing_dot.write_text("say trailing_dot_ok\n", encoding="utf-8")

        for opt in ("-O1", "-O2"):
            build_dir = temp / f"build_{opt}"
            out_zip = temp / f"pack_{opt}"
            res = _run_asm(
                [str(a_src), str(b_src), "-N", "repro", opt, "-D", str(data_dir), "-B", str(build_dir), "-o", str(out_zip)],
                temp,
            )
            if res.returncode != 0:
                raise AssertionError(f"{opt} compile failed:\n{res.stderr}\n{res.stdout}")
            funcs = _funcs(build_dir)
            dangling = _dangling_calls(funcs)
            if dangling:
                raise AssertionError(f"{opt} produced dangling calls: {dangling}")
            if "repro:b/ext_internal" not in funcs:
                raise AssertionError(f"{opt} renamed -D-referenced internal function repro:b/ext_internal")
            if "repro:b/helper" in funcs:
                raise AssertionError(f"{opt} failed to rename unreferenced internal function repro:b/helper")
            if funcs.get("extra:foo.", "").strip() != "say trailing_dot_ok":
                raise AssertionError(f"{opt} lost trailing-dot -D function extra:foo.")
            all_bodies = "\n".join(funcs.values())
            if '{"text":"repro:b/helper"}' not in all_bodies:
                raise AssertionError(f"{opt} corrupted tellraw plain text containing repro:b/helper")
            if "say repro:b/helper" not in all_bodies:
                raise AssertionError(f"{opt} corrupted say plain text containing repro:b/helper")


def test_o2_rename_preserves_datadir_internal_override() -> None:
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        src = temp / "main.mcasm"
        src.write_text(
            "_start:\n"
            "    call helper\n"
            "    call helper\n"
            "    ret\n\n"
            "helper:\n"
            "    inline say compiled_target\n"
            "    ret\n",
            encoding="utf-8",
        )
        data_dir = temp / "overlay"
        override_fn = data_dir / "data" / "repro" / "function" / "main" / "helper.mcfunction"
        override_fn.parent.mkdir(parents=True, exist_ok=True)
        override_fn.write_text("say external_target\n", encoding="utf-8")

        for opt in ("-O1", "-O2"):
            build_dir = temp / f"build_int_ov_{opt}"
            out_zip = temp / f"pack_int_ov_{opt}"
            res = _run_asm(
                [str(src), "-N", "repro", opt, "-D", str(data_dir), "-B", str(build_dir), "-o", str(out_zip)],
                temp,
            )
            if res.returncode != 0:
                raise AssertionError(f"{opt} compile failed:\n{res.stderr}\n{res.stdout}")
            funcs = _funcs(build_dir)
            dangling = _dangling_calls(funcs)
            if dangling:
                raise AssertionError(f"{opt} produced dangling calls: {dangling}")
            if funcs.get("repro:main/helper", "").strip() != "say external_target":
                raise AssertionError(f"{opt} lost -D override for repro:main/helper")
            if not any("function repro:main/helper" in body for body in funcs.values()):
                raise AssertionError(f"{opt} bypassed -D override by renaming repro:main/helper")
            if any("compiled_target" in body for body in funcs.values()):
                raise AssertionError(f"{opt} kept/renamed overridden compiled_target")


def test_o2_rename_execute_score_named_run() -> None:
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        src = temp / "main.mcasm"
        src.write_text(
            "_start:\n"
            "    inline execute if score run vm_regs matches 1 run function repro:main/helper\n"
            "    inline execute as run run function repro:main/helper\n"
            "    inline execute if data storage repro:state {q:']'} run function repro:main/helper\n"
            "    inline execute if data storage repro:state foo.']' run function repro:main/helper\n"
            "    inline execute at run if entity run run function repro:main/helper\n"
            "    inline execute store result score run vm_regs run function repro:main/helper\n"
            "    inline execute if data storage demo:state run run function repro:main/helper\n"
            "    call helper\n"
            "    call helper\n"
            "    ret\n\n"
            "helper:\n"
            "    inline say helper_named_run_ok\n"
            "    ret\n",
            encoding="utf-8",
        )
        for opt in ("-O1", "-O2"):
            build_dir = temp / f"build_score_run_{opt}"
            out_zip = temp / f"pack_score_run_{opt}"
            res = _run_asm(
                [str(src), "-N", "repro", opt, "-B", str(build_dir), "-o", str(out_zip)],
                temp,
            )
            if res.returncode != 0:
                raise AssertionError(f"{opt} compile failed:\n{res.stderr}\n{res.stdout}")
            funcs = _funcs(build_dir)
            dangling = _dangling_calls(funcs)
            if dangling:
                raise AssertionError(f"{opt} produced dangling calls with score holder 'run': {dangling}")
            if "repro:main/helper" in funcs:
                raise AssertionError(f"{opt} failed to rename repro:main/helper")
            if any("repro:main/helper" in body for body in funcs.values()):
                raise AssertionError(f"{opt} left stale repro:main/helper reference behind 'score run'")


def test_o2_rename_avoids_datadir_collision() -> None:
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        src = temp / "main.mcasm"
        src.write_text(
            "static counter [7]\n"
            "_start:\n"
            "    call helper_one\n"
            "    call helper_one\n"
            "    call helper_two\n"
            "    call helper_two\n"
            "    ret\n\n"
            "helper_one:\n"
            "    inline say compiled_one\n"
            "    ret\n\n"
            "helper_two:\n"
            "    inline say compiled_two\n"
            "    ret\n",
            encoding="utf-8",
        )
        data_dir = temp / "overlay"
        for short_name in ("a", "b", "c", "d"):
            fn = data_dir / "data" / "repro" / "function" / f"{short_name}.mcfunction"
            fn.parent.mkdir(parents=True, exist_ok=True)
            fn.write_text(f"say datadir_{short_name}\n", encoding="utf-8")

        build_dir = temp / "build_collision"
        out_zip = temp / "pack_collision"
        res = _run_asm(
            [str(src), "-N", "repro", "-O2", "-D", str(data_dir), "-B", str(build_dir), "-o", str(out_zip)],
            temp,
        )
        if res.returncode != 0:
            raise AssertionError(f"compile failed:\n{res.stderr}\n{res.stdout}")

        funcs = _funcs(build_dir)
        dangling = _dangling_calls(funcs)
        if dangling:
            raise AssertionError(f"dangling calls after rename: {dangling}")
        for short_name in ("a", "b", "c", "d"):
            ref = f"repro:{short_name}"
            if funcs.get(ref, "").strip() != f"say datadir_{short_name}":
                raise AssertionError(f"{ref} was overwritten by compiler output: {funcs.get(ref)!r}")
        for marker in ("compiled_one", "compiled_two"):
            if not any(marker in body for body in funcs.values()):
                raise AssertionError(f"missing compiled helper containing {marker}")


def test_execute_stores_keep_individual_results() -> None:
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        src = temp / "store.mcasm"
        prefixes = [
            "execute store result storage repro:tmp value int 1 run ",
            "execute store success score run vm_regs run ",
            "execute if score r2 vm_regs matches 1 store result score rax vm_regs run ",
        ]
        lines = [prefix + "scoreboard players get " + reg + " vm_regs"
                 for prefix in prefixes for reg in ("r0", "r1")]
        src.write_text("api repro:store:\n" + "".join(f"    inline {line}\n" for line in lines)
                       + "    ret\n", encoding="utf-8")
        build = temp / "build"
        result = _run_asm([str(src), "-c", "-N", "repro", "-O2", "-B", str(build)], temp)
        if result.returncode != 0:
            raise AssertionError(f"compile failed:\n{result.stderr}\n{result.stdout}")
        body = _funcs(build)["repro:store"]
        if [line for line in body.splitlines() if line.startswith("execute ")] != lines:
            raise AssertionError(f"execute stores were grouped or reordered:\n{body}")


def test_execute_score_conditions_are_reevaluated() -> None:
    # The first write can change either side of the next predicate. Hoisting
    # it onto one helper call would use the original result for both writes.
    pairs = [
        ("if score r0 vm_regs < r1 vm_regs", "set r0 vm_regs 24"),
        ("unless score r0 vm_regs = r1 vm_regs", "operation r1 vm_regs = r0 vm_regs"),
        ("unless score r2 vm_regs matches 0..", "set r2 vm_regs 0"),
    ]
    lines = [f"execute {condition} run scoreboard players {command}"
             for condition, write in pairs for command in (write, "set rax vm_regs 13")]
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        src = temp / "conditions.mcasm"
        src.write_text("api repro:conditions:\n" + "".join(f"    inline {line}\n" for line in lines)
                       + "    ret\n", encoding="utf-8")
        build = temp / "build"
        result = _run_asm([str(src), "-c", "-N", "repro", "-O2", "-B", str(build)], temp)
        if result.returncode != 0:
            raise AssertionError(f"compile failed:\n{result.stderr}\n{result.stdout}")
        body = _funcs(build)["repro:conditions"]
        if [line for line in body.splitlines() if line.startswith("execute ")] != lines:
            raise AssertionError(f"score conditions were grouped or reordered:\n{body}")


def test_fallthrough_has_one_edge() -> None:
    # A conditional jump into a chain of fallthrough blocks tests the predicate
    # only once. The first target even changes the predicate's input.
    with tempfile.TemporaryDirectory() as tmp:
        temp = Path(tmp)
        src = temp / "edges.mcasm"
        src.write_text("""api repro:edges:
    je r0, 1, .first
    rz r0
    jmp .last
.first:
    add r0, 1
.second:
    add r0, 2
.last:
    mov rax, r0
    ret
""", encoding="utf-8")
        for opt in ("-O0", "-O2"):
            build = temp / opt[1:]
            result = _run_asm([str(src), "-c", "-N", "repro", opt, "-B", str(build)], temp)
            if result.returncode != 0:
                raise AssertionError(f"compile failed:\n{result.stderr}\n{result.stdout}")
            funcs = _funcs(build)
            entry = funcs["repro:edges"]
            if entry.count("if score r0 vm_regs matches 1 ") != 1:
                raise AssertionError(f"repeated predicate at {opt}:\n{entry}")
            if "if function " in entry or "return run return" in entry:
                raise AssertionError(f"redundant jump at {opt}:\n{entry}")
            if opt == "-O0":
                commands = entry.strip().splitlines()
                assert len(commands) == 3, entry
                assert commands[1] == "execute if score r0 vm_regs matches 0 run return 1", entry
                first = funcs[commands[0].split()[-1]]
                second = funcs[first.strip().split()[-1]]
                assert first.count("return run function ") == 1, first
                assert second.count("return run function ") == 1, second
                assert second.strip().split()[-1] == commands[-1].split()[-1], second


def main() -> int:
    if not BIN.exists():
        print(f"clang-mc not found at {BIN}; build first.", file=sys.stderr)
        return 2

    checks = (
        ("b_refuses_nonempty_dir_without_marker", test_b_refuses_nonempty_dir_without_marker),
        ("b_refuses_regular_file", test_b_refuses_regular_file),
        ("b_refuses_directory_symlink", test_b_refuses_directory_symlink),
        ("b_accepts_fresh_empty_and_marked_rebuild", test_b_accepts_fresh_empty_and_marked_rebuild),
        ("multifile_postopt_o2_and_datadir", test_multifile_postopt_o2_and_datadir),
        ("o2_rename_avoids_datadir_collision", test_o2_rename_avoids_datadir_collision),
        ("datadir_omitted_minecraft_namespace", test_datadir_omitted_minecraft_namespace),
        ("o2_rename_datadir_edge_cases_and_plain_text", test_o2_rename_datadir_edge_cases_and_plain_text),
        ("o2_rename_preserves_datadir_internal_override", test_o2_rename_preserves_datadir_internal_override),
        ("o2_rename_execute_score_named_run", test_o2_rename_execute_score_named_run),
        ("execute_stores_keep_individual_results", test_execute_stores_keep_individual_results),
        ("execute_score_conditions_are_reevaluated", test_execute_score_conditions_are_reevaluated),
        ("fallthrough_has_one_edge", test_fallthrough_has_one_edge),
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
