"""Build a comparison pack with the checkout's own Clang."""

import argparse
import json
import os
import subprocess
import sys
import traceback
import zipfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
BIN = ROOT / "build" / "bin"


def exe(name):
    return str(BIN / (name + (".exe" if os.name == "nt" else "")))


def notices(path, kind, models):
    """Put notices alongside pack.mcmeta, outside the data tree."""
    with zipfile.ZipFile(path, "a", compression=zipfile.ZIP_DEFLATED) as z:
        for name in (
            "LICENSE",
            "THIRD_PARTY_LICENSES.md",
            "licenses/LICENSE.MIT",
            "licenses/LICENSE.AL",
        ):
            z.write(ROOT / name, "notices/clang-mc/" + name)
        if kind == "matrix":
            return
        from weights import FILES, file

        source = {
            "loom": "loom/model.safetensors",
            "fc": "fc/model.safetensors",
            "lamp": "gru/src/weights_float.h",
        }[kind]
        label = {
            "loom": "Loom Planck 300K by Textile Labs",
            "fc": "TinyLM-FC by Safeeq",
            "lamp": "tinyGRU-esp32 by Aziz Marnissi",
        }[kind]
        z.writestr(
            "notices/MODEL.txt",
            label
            + "\n"
            + FILES[source][0]
            + "\nConverted to fixed-point coefficients for clang-mc. No training or fine-tuning.\n",
        )
        for item in {
            "loom": ["loom/LICENSE", "loom/ATTRIBUTION.md"],
            "fc": ["fc-code/LICENSE"],
            "lamp": [],
        }[kind]:
            z.write(file(models, item), "notices/" + item)


def build(kind, out, log, bench=False, models=None, providers=False, paired=False, tiles=False, compare_compiler=False):
    out = Path(out).resolve()
    out.mkdir(parents=True, exist_ok=True)
    if not __debug__:
        raise RuntimeError("Run with assertions enabled (omit python -O / PYTHONOPTIMIZE).")
    if kind != "matrix" and not models:
        raise ValueError("Supply --models to cache the pinned checkpoints.")
    if compare_compiler and (kind != "lamp" or not bench or providers or paired):
        raise ValueError("--compare-compiler requires lamp --bench without --providers or --paired")
    if paired and not (bench and providers and (kind == "lamp" or tiles)):
        raise ValueError("--paired needs --bench --providers and either lamp or loom --kv-tiles")
    if tiles and kind != "loom":
        raise ValueError("--kv-tiles requires Loom")
    flags = [
        exe("clang"),
        "-target",
        "mcasm",
        "-O2",
        "-ffp-contract=off",
        "-fdeclspec",
        "-Xclang-mc",
        "--mc-version=26.3",
        "-mllvm",
        "-verify-machineinstrs",
        "-S",
        "-I",
        str(out),
    ]
    bench = bench or kind == "matrix"
    if bench:
        flags.append("-DBENCH")
    if paired:
        flags.append("-DPAIRED")

    def run(cmd):
        print(subprocess.list2cmdline(cmd), file=log, flush=True)
        subprocess.run(cmd, cwd=out, check=True, timeout=900, stdout=log, stderr=subprocess.STDOUT)

    bank = None
    if providers:
        if kind == "matrix":
            raise ValueError("Static weight specialization needs a model")
        from weights import Providers

        bank = Providers()
        flags.append("-DPROVIDERS")
    sources = []

    def compile_c(src, name, *extra):
        run([*flags, *extra, str(HERE / src), "-o", name])
        sources.append(name)

    if kind == "matrix":
        for tag, args in [
            ("native", []),
            ("soft", ["-mllvm", "-mcasm-compute-f32=false"]),
            ("int", ["-DINTEGER"]),
        ]:
            compile_c("matrix.c", tag + ".mcasm", "-DKERNEL=" + tag + "_mm", "-Ddot=dot_" + tag, *args)
        compile_c("matrix_driver.c", "driver.mcasm")
    elif compare_compiler:
        from weights import Providers, generate_gru

        # All three TUs share the C ABI and libc. Omitting the unused libmc
        # bundle leaves room for three copies of the model in the static area.
        bank = Providers()
        flags.extend(["-fmcasm-anonymize-static-data", "-Xclang", "-fmcasm-no-ll-libmc"])
        for mode in ("scalar", "auto", "manual"):
            generate_gru(models, out / "gru_data.h", bank if mode == "manual" else None)
            extra = [f"-D{symbol}={mode}_{symbol}"
                     for symbol in ("lamp_plan", "lamp_value", "lamp_apply", "scan", "project")]
            if mode != "auto":
                extra.extend(["-mllvm", "-mcasm-const-matrix=false"])
            if mode == "manual":
                extra.append("-DPROVIDERS")
            compile_c("lamp.c", mode + ".mcasm", *extra)
            asm = (out / (mode + ".mcasm")).read_text(encoding="utf8")
            if any(line.lstrip().startswith("vdot ") for line in asm.splitlines()) != (mode == "auto"):
                raise RuntimeError(f"Unexpected dot selection for {mode}. Check the matching LLVM build.")
    elif kind == "lamp":
        from weights import generate_gru, lamp_words

        if not bench:
            lamp_words(models, out / "words.h")
            flags.append("-DNATIVE_DEMO")
        generate_gru(models, out / "gru_data.h", bank, paired)
        compile_c("lamp.c", "lamp.mcasm")
    elif kind == "loom":
        if not bank:
            raise ValueError("Loom requires --providers to fit the static area.")
        from weights import KV_TILE, demo_tokens, generate_loom

        if tiles:
            flags.append(f"-DKV_TILE={KV_TILE}")
        if not bench:
            demo_tokens(models, out / "demo_data.h")
            flags.append("-DNATIVE_DEMO")
        generate_loom(models, out / "loom_data.h", bank)
        compile_c("loom.c", "loom.mcasm")
    elif kind == "fc":
        if not bank:
            raise ValueError("FCtiny requires --providers to fit the static area.")
        from weights import generate_fc

        generate_fc(models, out / "fc_data.h", bank)
        compile_c("fctiny.c", "fc.mcasm")
    else:
        raise ValueError(kind)
    run(
        [
            exe("clang-mc"),
            "-O2",
            "--mc-version",
            "26.3",
            "-N",
            "tiny",
            "-B",
            "pack",
            "-o",
            kind,
            *sources,
        ]
    )
    result = out / (kind + ".zip")
    if bank is not None:
        bank.write(result, tiles)
    notices(result, kind, models)
    with zipfile.ZipFile(result) as z:
        assert "data/minecraft/tags/function/load.json" in z.namelist()
        exports = sorted(
            x.split("/")[-1].split(".")[0]
            for x in z.namelist()
            if x.startswith("data/_ll_shared/function/")
            and x.count("/") == 3
            and x.endswith(".mcfunction")
        )
        if not exports:
            raise RuntimeError("Missing exported functions")
    return {
        "file": result.name,
        "bytes": result.stat().st_size,
        "bench": bench,
        "providers": bank is not None,
        "compare_compiler": compare_compiler,
        "kv_tiles": tiles,
        "exports": exports,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("kind", choices=["matrix", "lamp", "fc", "loom"])
    parser.add_argument("--out", type=Path, required=True)
    parser.add_argument("--bench", action="store_true")
    parser.add_argument("--models", type=Path)
    parser.add_argument("--paired", action="store_true")
    parser.add_argument("--compare-compiler", action="store_true")
    parser.add_argument("--providers", action="store_true")
    parser.add_argument(
        "--kv-tiles", action="store_true", help="Use tiled compute providers for Loom attention"
    )
    args = parser.parse_args()
    args.out.mkdir(parents=True, exist_ok=True)
    report = {"ok": False}
    with (args.out / "build.log").open("w", encoding="utf8") as log:
        try:
            report.update(
                build(
                    args.kind,
                    args.out,
                    log,
                    args.bench,
                    args.models,
                    args.providers,
                    args.paired,
                    args.kv_tiles,
                    args.compare_compiler,
                )
            )
            report["ok"] = True
        except Exception as e:  # noqa: BLE001 - preserve the failure in the test report
            report["error"] = str(e)
            traceback.print_exc(file=log)
    (args.out / "build.json").write_text(json.dumps(report, indent=2), encoding="utf8")
    print(report)
    return 0 if report["ok"] else 1


if __name__ == "__main__":
    sys.exit(main())
