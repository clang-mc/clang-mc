#!/usr/bin/env python3
"""End-to-end gate for the matching Mcasm Clang, llvm-link, opt and clang-mc."""
import subprocess
import tempfile
import zipfile
from pathlib import Path

from run_compute_tests import BIN, f32_u32, load_interp, u32_to_i32


def test_c_compute_blocks(tmp: Path) -> None:
    source = tmp / "blocks.c"
    source.write_text("""#define EXPORT __declspec(dllexport)
typedef unsigned char bytes __attribute__((ext_vector_type(4)));
typedef unsigned words __attribute__((ext_vector_type(4)));
EXPORT int clip(int a, int b) {
    int q = a / b;
    return q < 0 ? 0 : q > 255 ? 255 : q;
}
EXPORT unsigned average(unsigned a, unsigned b) {
    return (unsigned)(((a & 255) + (b & 255)) * 0.5f);
}
EXPORT int scale_int(int x) { return (int)((float)x * 0.25f); }
EXPORT int scale_in(float x) { return (int)(x * 0.25f); }
EXPORT float scale_out(int x) { return (float)x * 0.25f; }
EXPORT float scale_float(float x) { return x * 0.25f; }
EXPORT float root(float x) { return __builtin_sqrtf(x); }
EXPORT unsigned sat(unsigned a, unsigned b) {
    bytes x = __builtin_bit_cast(bytes, a), y = __builtin_bit_cast(bytes, b);
    return __builtin_bit_cast(unsigned, __builtin_elementwise_add_sat(x, y));
}
EXPORT int dot(unsigned a, unsigned b) {
    words x = __builtin_convertvector(__builtin_bit_cast(bytes, a), words);
    words y = __builtin_convertvector(__builtin_bit_cast(bytes, b), words);
    return __builtin_reduce_add(x * y);
}
EXPORT unsigned wrap(unsigned a, unsigned b) { return a * 3 + b; }
""", encoding="utf8")
    clang = BIN.with_name("clang" + BIN.suffix)
    for name, version, flags in [
        ("c_legacy", "1.21.4", []), ("c_native", "26.3", []), ("c_lto", "26.3", ["-flto"]),
    ]:
        archive = tmp / f"{name}.zip"
        subprocess.run([clang, "-target", "mcasm", "-O2", "-fdeclspec", *flags, source,
                        "-Xclang-mc", "--mc-version", "-Xclang-mc", version,
                        "-Xclang-mc", "-B", "-Xclang-mc", name, "-o", archive.name],
                       cwd=tmp, check=True)
        with zipfile.ZipFile(archive) as zf:
            for fn in ("clip", "average", "scale_int", "sat", "dot", "wrap"):
                body = zf.read(f"data/_ll_shared/function/{fn}.mcfunction").decode()
                if version == "26.3" and fn != "wrap":
                    assert body.count("run compute default integer ") == 1, (name, fn, body)
                    assert len(body.splitlines()) == 2, (name, fn, body)
                else:
                    assert "run compute " not in body, (name, fn, body)
        m = load_interp(archive)
        for fn, a, b, want in [
            ("clip", -7, -2, 3), ("average", -1, 0, 127),
            # A floating ABI value carries IEEE bits, while from_int and
            # from_float convert numeric values inside a provider tree.
            ("scale_int", -7, 0, -1),
            ("scale_in", f32_u32(-7.0), 0, -1),
            ("scale_out", -7, 0, f32_u32(-1.75)),
            ("scale_float", f32_u32(-7.0), 0, f32_u32(-1.75)),
            ("scale_float", f32_u32(-0.0), 0, f32_u32(-0.0)),
            ("root", f32_u32(2.25), 0, f32_u32(1.5)),
            ("sat", 0x80FF0102, 0x803001FF, 0xFFFF02FF),
            ("dot", -1, -1, 260100), ("wrap", 0x80000000, -1, 0x7FFFFFFF),
        ]:
            m.sset("r0", u32_to_i32(a))
            m.sset("r1", u32_to_i32(b))
            m.run_top("_ll_shared:" + fn, None)
            assert m.sget("rax") == u32_to_i32(want), (name, fn, m.sget("rax"), want)
    print("PASS c_compute_blocks")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="llvm_compute_") as td:
        test_c_compute_blocks(Path(td))
