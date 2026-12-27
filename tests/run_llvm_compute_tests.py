#!/usr/bin/env python3
"""End-to-end gate for the matching Mcasm Clang, llvm-link, opt and clang-mc."""
import math
import subprocess
import tempfile
import zipfile
from pathlib import Path
from unittest.mock import patch

from run_compute_tests import BIN, f32_u32, load_vm, u32_f32, u32_to_i32


def test_c_compute_blocks(tmp: Path) -> None:
    source = tmp / "blocks.c"
    source.write_text("""#include <complex.h>
#include <errno.h>
#include <math.h>
#define EXPORT __declspec(dllexport)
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
EXPORT void set_error(int value) { errno = value; }
EXPORT int get_error(void) { return errno; }
EXPORT float mag(float x, float y) {
    float _Complex z;
    __real__ z = x;
    __imag__ z = y;
    return cabsf(z);
}
EXPORT float copy_sign(float x, float y) { return copysignf(x, y); }
EXPORT float absolute(float x) { return fabsf(x); }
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
        ("c_legacy_lto", "1.21.4", ["-flto"]),
    ]:
        archive = tmp / f"{name}.zip"
        # Exercise calls inside the packaged libc even when the front end could
        # replace the public entry with an intrinsic.
        subprocess.run([clang, "-target", "mcasm", "-O2", "-fdeclspec", *flags,
                        "-fno-builtin-cabsf", "-fno-builtin-copysignf", "-fno-builtin-fabsf", source,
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
        m = load_vm(archive)
        cases = [
            ("clip", -7, -2, 3), ("average", -1, 0, 127),
            # A floating ABI value carries IEEE bits, while from_int and
            # from_float convert numeric values inside a provider tree.
            ("scale_int", -7, 0, -1),
            ("scale_in", f32_u32(-7.0), 0, -1),
            ("scale_out", -7, 0, f32_u32(-1.75)),
            ("scale_float", f32_u32(-7.0), 0, f32_u32(-1.75)),
            ("scale_float", f32_u32(-0.0), 0, f32_u32(-0.0)),
            ("root", f32_u32(2.25), 0, f32_u32(1.5)),
            ("mag", f32_u32(3), f32_u32(4), f32_u32(5)),
            ("copy_sign", 0x80000000, f32_u32(1), 0),
            ("copy_sign", 0x80000000, f32_u32(-1), 0x80000000),
            ("copy_sign", 0xFFC12345, f32_u32(1), 0x7FC12345),
            ("absolute", 0x80000000, 0, 0),
            ("absolute", 0xFFC12345, 0, 0x7FC12345),
            ("sat", 0x80FF0102, 0x803001FF, 0xFFFF02FF),
            ("dot", -1, -1, 260100), ("wrap", 0x80000000, -1, 0x7FFFFFFF),
        ]
        for exp in (-40, 50):
            scale = 2.0 ** exp
            cases.append(("mag", f32_u32(3 * scale), f32_u32(4 * scale), f32_u32(5 * scale)))
        cases.append(("mag", f32_u32(2.0 ** -74), f32_u32(2.0 ** -74), f32_u32(2.0 ** -73.5)))
        # Test both exponent parities and the subnormal/normal boundary.
        for word in (0, 0x80000000, 1, 2, 3, 0x007FFFFF, 0x00800000, 0x00800001,
                     0x3F7FFFFF, 0x3F800001, 0x3FF4B74A, 0x40000000, 0x7F7FFFFF, 0x7F800000):
            cases.append(("root", word, 0, f32_u32(math.sqrt(u32_f32(word)))))
        cases.append(("root", f32_u32(-1), 0, 0x7FC00000))
        for fn, a, b, want in cases:
            m.score.set("r0", u32_to_i32(a))
            m.score.set("r1", u32_to_i32(b))
            if fn == "mag" and a == f32_u32(3):
                with patch.object(m.providers, "evaluate", wraps=m.providers.evaluate) as calls:
                    m.run_top("_ll_shared:" + fn, None)
                used_sqrt = any(call.args[:2] == ("std:fpu/sqrt", True) for call in calls.call_args_list)
                assert used_sqrt == (version == "26.3"), (name, fn, used_sqrt)
            else:
                m.run_top("_ll_shared:" + fn, None)
            assert m.score.get("rax") == u32_to_i32(want), (name, fn, m.score.get("rax"), want)
        # Separate exported callers must see the same errno as the selected library.
        for word, want in [(f32_u32(-1), 33), (0xFF800000, 33), (0x80000000, 7),
                           (0xFFC12345, 7), (0x7FC12345, 7), (f32_u32(4), 7)]:
            m.score.set("r0", 7)
            m.run_top("_ll_shared:set_error", None)
            m.score.set("r0", u32_to_i32(word))
            m.run_top("_ll_shared:root", None)
            m.run_top("_ll_shared:get_error", None)
            assert m.score.get("rax") == want, (name, "errno", hex(word), m.score.get("rax"), want)
    print("PASS c_compute_blocks")


if __name__ == "__main__":
    with tempfile.TemporaryDirectory(prefix="llvm_compute_") as td:
        test_c_compute_blocks(Path(td))
