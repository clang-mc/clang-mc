#!/usr/bin/env python3
"""mcasm(IR)级优化/混淆的轻量回归测试。

对每个 fixture 用 `clang-mc -E` 生成 IR（.mci），断言优化/混淆前后的关键变换。
无需 Minecraft 服务器，快速、确定性强。服务器端语义等价测试见 run_datapack_tests.py。

用法：
    python tests/run_ir_opt_tests.py
"""
from __future__ import annotations

import subprocess
import sys
import tempfile
from dataclasses import dataclass, field
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CASE_DIR = ROOT / "tests" / "ir_cases"
BIN = ROOT / "build" / "bin" / ("clang-mc.exe" if sys.platform == "win32" else "clang-mc")


@dataclass(frozen=True)
class Check:
    name: str
    fixture: str
    flags: tuple[str, ...]
    contains: tuple[str, ...] = field(default_factory=tuple)
    absent: tuple[str, ...] = field(default_factory=tuple)


CHECKS: list[Check] = [
    # 基线：-O0 不应改动 IR（内联/折叠都不发生）。
    Check(
        "opt_probe_o0_untouched",
        "opt_probe.mcasm",
        ("-O0",),
        contains=("add r0, 5", "call single_use", "calld r5", "single_use:", "mul r2, 0"),
    ),
    # 预处理器：字符串中的转义引号不能提前结束字符串范围；保留其中连续空格。
    Check(
        "preprocessor_escaped_quote_preserves_whitespace",
        "preprocessor_escaped_quote_whitespace.mcasm",
        ("-O0",),
        contains=(r'inline tellraw @a {"text":"a\"b  c"}',),
    ),
    # 字符串内的另一种引号不是结束符，连续空格也必须保留。
    Check(
        "preprocessor_mixed_quote_preserves_whitespace",
        "preprocessor_mixed_quote_whitespace.mcasm",
        ("-O0",),
        contains=("inline tellraw @a {\"text\":\"'  \"}",),
    ),
    # -O1：五个 pass 全部生效。
    Check(
        "opt_probe_o1_optimized",
        "opt_probe.mcasm",
        ("-O1",),
        contains=("mov r0, 15", "mov r1, 15", "mov r2, 0", "mov r6, 8", "call helper", "mov rax, r1"),
        absent=("add r0, 5", "call single_use", "single_use:", "calld r5", "mov r4, r4", "add r3, 0"),
    ),

    # --- DeadCodePass 正向+负向（该 pass 此前零覆盖）---
    # 正向：直线死存储首条被删；负向：rax 豁免 / 算术读旧值 / movd 副作用，三类均保留。
    Check(
        "dce_dead_store_removed_and_kept",
        "dce_probe.mcasm",
        ("-O1",),
        contains=(
            "mov r0, 222",              # 覆写者存活
            "mov rax, 33", "mov rax, 44",  # rax 存储豁免 DCE，两条都在
            "mov r1, 77", "add r1, r2",    # 算术读旧值 -> 存储保留
            "movd r3, sink",               # movd 有副作用 -> 即便被覆写也保留
        ),
        absent=("mov r0, 111",),        # 死存储被删（成为 nop）
    ),

    # --- DevirtualizePass 负向：无前置 movd 的裸 calld / 隔着 call 屏障的 calld 均不去虚拟化 ---
    Check(
        "devirt_neg_bare_and_barrier",
        "devirt_neg_probe.mcasm",
        ("-O1",),
        contains=("calld r5", "call keep"),  # calld 保持；屏障(keep 调 2 次故不被内联)持久
        absent=("call helper",),             # 绝不产生直接 call helper
    ),

    # --- ConstantHidingPass + IndirectCallPass 负向（--enable-obf）---
    # rsp 立即数不被隐藏；高 fan-in / 循环体内的 call 不改写为间接调用。
    Check(
        "obf_neg_stack_ptr_fanin_loop",
        "obf_neg_probe.mcasm",
        ("--enable-obf",),
        contains=(
            "mov rsp, 16384",   # 栈指针立即数保留（不可跟踪，不隐藏）
            "call multi",       # 高 fan-in(=2) 冷调用保持直接
            "call loopfn",      # 循环体内调用保持直接
            "call cold",        # 热根内调用保持直接
            "calld",            # 正控：cold 单 fan-in 的 call solo 被改写为间接调用
        ),
        absent=(
            "mov r0, 4242",     # 正控：可跟踪寄存器立即数被隐藏
            "call solo",        # 正控：被改写为 movd+calld
        ),
    ),

    # --- InlinePass 负向：被调 2 次 / 非叶子体 / 可被落入(fall-through) 三类均不内联 ---
    Check(
        "inline_neg_multi_nonleaf_fallthrough",
        "inline_neg_probe.mcasm",
        ("-O1",),
        contains=(
            "call twice", "twice:",        # 被调 2 次 -> 不内联
            "call nonleaf", "nonleaf:",    # 非叶子体（含 call）-> 不内联
            "call fallthru", "fallthru:",  # 可被顺序落入 -> 不内联
        ),
    ),

    # --- ValuePropagation：sub/mul 恒等、div/rem floor 语义、零除保留与加法环绕 ---
    Check(
        "cfold_extra_identities_div_wrap",
        "cfold_probe.mcasm",
        ("-O1",),
        contains=(
            "mov r2, 4",              # 8 floorDiv 2
            "mov r4, -3", "mov r5, 2",  # -7 floorDiv/floorMod 3
            "mov r6, -3", "mov r7, -2", # 7 floorDiv/floorMod -3
            "div x0, 0", "rem x1, 0",  # 不抹除原版零除失败行为
            "mov r3, -2147483648",    # INT_MAX + 1 环绕
        ),
        absent=(
            "sub r0, 0",   # 代数恒等 -> nop
            "mul r1, 1",   # 代数恒等 -> nop
            "add r3, 1",   # 已折叠为环绕后的 mov
            "div r2, 2", "rem r5, 3",
        ),
    ),
    Check(
        "cfg_constant_branches_and_unreachable_blocks",
        "cfg_probe.mcasm",
        ("-O1",),
        contains=("jmp je_taken", "jmp jl_taken", "jmp jge_taken", "jmp jle_taken", "mov r1, 2", "mov r1, 4"),
        absent=("je r0", "jne r0", "jl r0", "jg r0", "jge r0", "jle r0", "mov r1, 1", "mov r1, 3", "mov r1, 5", "mov r1, 6", "unused:", "mov r7, 99"),
    ),
]


def run_ir(fixture: str, flags: tuple[str, ...]) -> str:
    src = CASE_DIR / fixture
    with tempfile.TemporaryDirectory() as tmp:
        work = Path(tmp) / fixture
        work.write_text(src.read_text(encoding="utf-8"), encoding="utf-8")
        build = Path(tmp) / "b"
        subprocess.run(
            [str(BIN), str(work), "-N", "a", "-E", "-B", str(build), *flags],
            cwd=tmp, capture_output=True, text=True, encoding="utf-8", errors="replace", timeout=60,
        )
        mci = work.with_suffix(".mci")
        if not mci.exists():
            raise RuntimeError(f"{fixture} {flags}: no .mci produced")
        return mci.read_text(encoding="utf-8")


def check_empty_units() -> None:
    # A file may have no operations after preprocessing and ABI parsing.
    with tempfile.TemporaryDirectory() as tmp:
        root = Path(tmp)
        (root / "empty.mcasm").write_text("// no instructions\n", encoding="utf-8")
        (root / "marker.mcasm").write_text("cabi 2\n", encoding="utf-8")
        (root / "main.mcasm").write_text("_start:\n    mov rax, 42\n    ret\n", encoding="utf-8")
        units = (["empty.mcasm"], ["marker.mcasm"], ["empty.mcasm", "marker.mcasm", "main.mcasm"])
        for level in ("-O1", "-O2"):
            for index, inputs in enumerate(units):
                name = f"pack{level[2]}{index}"
                result = subprocess.run(
                    [str(BIN), *inputs, level, "-N", "demo", "-B", name + "-build", "-o", name],
                    cwd=tmp, capture_output=True, text=True, encoding="utf-8", errors="replace", timeout=60,
                )
                if result.returncode or not (root / (name + ".zip")).is_file():
                    raise RuntimeError(f"{inputs} {level} exited {result.returncode}: {result.stdout}{result.stderr}")


def main() -> int:
    if not BIN.exists():
        print(f"clang-mc not found at {BIN}; build first.", file=sys.stderr)
        return 2

    failures = 0
    for check in CHECKS:
        try:
            ir = run_ir(check.fixture, check.flags)
        except Exception as exc:  # noqa: BLE001
            print(f"FAIL {check.name}: {exc}")
            failures += 1
            continue

        problems = []
        for token in check.contains:
            if token not in ir:
                problems.append(f"missing '{token}'")
        for token in check.absent:
            if token in ir:
                problems.append(f"unexpected '{token}'")

        if problems:
            failures += 1
            print(f"FAIL {check.name}: " + "; ".join(problems))
        else:
            print(f"PASS {check.name}")

    try:
        check_empty_units()
        print("PASS empty_units")
    except Exception as exc:  # noqa: BLE001
        print(f"FAIL empty_units: {exc}")
        failures += 1

    total = len(CHECKS) + 1
    print(f"\n{total - failures}/{total} checks passed")
    return 1 if failures else 0


if __name__ == "__main__":
    raise SystemExit(main())
