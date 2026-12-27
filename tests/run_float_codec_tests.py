#!/usr/bin/env python3
"""Check both binary32 conversions independently and their pack dependencies."""
import json
import tempfile
import zipfile
from pathlib import Path

from run_compute_tests import ROOT, compile_mcasm, compile_mcasm_raw, f32_u32, load_vm, u32_f32, u32_to_i32


TARGET = ["-O2", "--mc-version", "26.3"]
SOURCE = """api codec:decode:
    fdec f7, r0
    ret
api codec:encode:
    fenc rax, f7
    ret
"""
NESTED = """api codec:nested:
    compute f1 {
        fdec %0, r0
        fadd %1, %0, %0
        yield %1
    }
    compute rax {
        fenc %0, f7
        add %1, %0, 2
        yield %1
    }
    ret
"""
UNUSED = """export codec:unused:
    fdec f4, r4
    fenc rax, f4
    ret
"""


def providers(archive: Path) -> list[str]:
    with zipfile.ZipFile(archive) as pack:
        return sorted(n for n in pack.namelist() if "_provider/fp/" in n)


def check_pack(tmp: Path) -> Path:
    archive = compile_mcasm(SOURCE, tmp, "direct", TARGET)
    names = providers(archive)
    assert len(names) == len(set(names)) == 5, names
    for name, source in [("nested", NESTED), ("combined", SOURCE + NESTED + UNUSED)]:
        # Repeated nested references share one provider. Sources in dead
        # functions disappear even if their commands were compiled before DCE.
        assert providers(compile_mcasm(source, tmp, name, TARGET)) == names
    for name, op in [("integer", "add rax, 1"), ("literal", "fdec f0, 1")]:
        source = f"api codec:base:\n    {op}\n    ret\n" + UNUSED
        assert not providers(compile_mcasm(source, tmp, name, TARGET))

    extra = tmp / "extra" / names[0]
    extra.parent.mkdir(parents=True)
    extra.write_text("0", encoding="utf-8")
    proc, _ = compile_mcasm_raw(SOURCE, tmp, "collision", TARGET + ["-D", str(tmp / "extra")])
    assert proc.returncode and names[0] in proc.stdout + proc.stderr, (proc.stdout, proc.stderr)
    return archive


def check_words(archive: Path) -> int:
    m = load_vm(archive)
    count = 0
    for sign in (0, 0x80000000):
        for exponent in range(255):
            for mantissa in (0, 1, 0x3FFFFF, 0x400000, 0x7FFFFE, 0x7FFFFF):
                bits = sign | (exponent << 23) | mantissa
                # NBT may canonicalize negative zero to positive zero.
                expected = {bits, 0} if bits == 0x80000000 else {bits}
                m.score.set("r0", u32_to_i32(bits))
                m.run_top("codec:decode", None)
                decoded = f32_u32(m.store.get("std:fp", "regs.f7"))
                assert decoded in expected, ("fdec", hex(bits), hex(decoded))
                # A round trip alone could hide matching errors at both ends.
                m.store.set("std:fp", "regs.f7", u32_f32(bits))
                m.run_top("codec:encode", None)
                encoded = m.score.get("rax") & 0xFFFFFFFF
                assert encoded in expected, ("fenc", hex(bits), hex(encoded))
                count += 1
    return count


if __name__ == "__main__":
    run = ROOT / "run"
    run.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="tmp-codec-", dir=run) as directory:
        print("Checking provider references and unused functions")
        pack = check_pack(Path(directory))
        print("Checking every finite exponent with both signs")
        words = check_words(pack)
        print(json.dumps({"suite": "float_codec", "fdec": words, "fenc": words, "status": "passed"}))
