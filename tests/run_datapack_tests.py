from __future__ import annotations

import argparse
import json
import re
import shutil
import socket
import struct
import subprocess
import sys
import time
from dataclasses import dataclass
from pathlib import Path
from typing import Any, Iterable, Mapping


@dataclass(frozen=True)
class Case:
    name: str
    source: str
    opt: str = "-O0"
    wait_seconds: int = 20
    # 传给 clang-mc 的额外参数（如 mcasm 级优化/混淆等级 "-O1"/"-O2"/"--enable-obf"）。
    # 缺省为空，即 clang-mc 以 -O0 运行（与历史行为一致）。
    mc_opt: tuple[str, ...] = ()


ROOT = Path(__file__).resolve().parents[1]
TEST_DIR = ROOT / "tests"
CASE_DIR = TEST_DIR / "cases"
EXPECTATIONS_PATH = TEST_DIR / "datapack_expectations.json"
FIXTURE_REGISTRY_PATH = TEST_DIR / "datapack_fixture_registry.json"
RUN_DIR = ROOT / "run"
TMP_DIR = RUN_DIR / "tmp-test-suite"
SERVER_DIR = RUN_DIR / "server"
WORLD_DATAPACKS = SERVER_DIR / "world" / "datapacks"
ACTIVE_PACK = WORLD_DATAPACKS / "a.zip"
ACTIVE_DIR_PACK = WORLD_DATAPACKS / "file"
BIN_DIR = ROOT / "build" / "bin"
LIBMC_INCLUDE = ROOT / "build" / "libmc" / "include"
PUBLIC_INCLUDE = ROOT / "build" / "include"
LIBC_INCLUDE = ROOT / "src" / "resources" / "libc" / "include"

CLANG = BIN_DIR / ("clang.exe" if sys.platform == "win32" else "clang")
ASM = BIN_DIR / ("clang-mc.exe" if sys.platform == "win32" else "clang-mc")

ERROR_PATTERNS = (
    "Command execution stopped",
    "Aborted",
    "crashed",
    "Failed to load function",
    "Failed to parse",
    "Failed to execute",
    "Couldn't load tag",
    "Non [a-z0-9/._-] character in path",
    "Exception in server tick loop",
    "Exception in thread",
    "Error executing task",
    "Error occurred while enabling",
    "Error occurred while disabling",
)

# These catch the common Java/Minecraft forms that are not stable enough to
# enumerate as literal strings.  Keep them intentionally narrow: a bare
# "error" also appears in benign mod diagnostics and would make the suite
# noisy.
ERROR_PATTERN_REGEXES = (
    re.compile(r"\b(?:ERROR|FATAL)\b"),
    re.compile(r"\b(?:[A-Za-z_][\w.]*Exception|[A-Za-z_][\w.]*Error)\b"),
)

IGNORED_LOG_PATTERNS = (
    "COM exception querying Win32_Processor",
    "COM exception querying Win32_PhysicalMemory",
    "Invalid registry value type detected for PerfOS counters",
    "Failed to request yggdrasil public key",
    "Couldn't look up profile properties",
    "SERVER IS RUNNING IN OFFLINE/INSECURE MODE",
    "The server will make no attempt to authenticate usernames",
    "While this makes the game possible to play without internet access",
    "To change this, set \"online-mode\" to \"true\"",
    "Can't keep up! Is the server overloaded?",
    "Missing data pack file/file",
)

CASES: list[Case] = [
    Case("libc_printf_o0", "libc_printf.c"),
    Case("memory_abi_v2_o0", "memory_abi_v2.c"),
    Case("memory_abi_v2_o2", "memory_abi_v2.c", "-O2", mc_opt=("-O2",)),
    Case("libc_scanf_buffer_o2", "libc_scanf_buffer.c", "-O2", mc_opt=("-O2",)),
    Case("loop_mix_o0", "loop_mix.c"),
    Case("recursion_factorial_o0", "recursion_factorial.c"),
    Case("mutual_recursion_o0", "mutual_recursion.c"),
    Case("float_arith_o0", "float_arith.c"),
    Case("float_ieee754_sum_o0", "float_ieee754_sum.c"),
    Case("function_pointer_direct_o0", "function_pointer_direct.c"),
    Case("function_pointer_basic_o0", "function_pointer_basic.c"),
    Case("float_format_o0", "float_format.c"),
    Case("o3_behavior_o0", "o3_behavior.c", "-O0"),
    Case("o3_behavior_o3", "o3_behavior.c", "-O3"),
    Case("libmc_mcf_quote_probe_o0", "libmc_mcf_quote_probe.c"),
    Case("libmc_mcf_numeric_probe_o0", "libmc_mcf_numeric_probe.c"),
    Case("libmc_mcf_release_probe_o0", "libmc_mcf_release_probe.c"),
    Case("libmc_nbt_heap_probe_o0", "libmc_nbt_heap_probe.c"),
    Case("libmc_nbt_float_probe_o0", "libmc_nbt_float_probe.c"),
    Case("libmc_data_probe_o0", "libmc_data_probe.c"),
    Case("libmc_item_probe_o0", "libmc_item_probe.c"),
    Case("libmc_team_bossbar_probe_o0", "libmc_team_bossbar_probe.c"),
    Case("libmc_scoreboard_probe_o0", "libmc_scoreboard_probe.c"),
    Case("libmc_execute_probe_o0", "libmc_execute_probe.c"),
    Case("libmc_string_release_probe_o0", "libmc_string_release_probe.c"),
    Case("libc_free_adjacent_probe_o0", "libc_free_adjacent_probe.c"),
    Case("libmc_say_trace_o0", "libmc_say_trace.c"),
    Case("libmc_say_only_o0", "libmc_say_only.c"),
    Case("libmc_header_smoke_o0", "libmc_header_smoke.c"),
    Case("libmc_setblock_fill_o0", "libmc_setblock_fill.c"),
    Case("libmc_tellraw_players_only_o0", "libmc_tellraw_players_only.c"),
    Case("libmc_tellraw_raw_only_o0", "libmc_tellraw_raw_only.c"),
    Case("libmc_tellraw_with_prior_msg_o0", "libmc_tellraw_with_prior_msg.c"),
    Case("libmc_target_chat_o0", "libmc_target_chat.c"),
    Case("libmc_summon_only_o0", "libmc_summon_only.c"),
    Case("libmc_summon_unsafe_probe_o0", "libmc_summon_unsafe_probe.c"),
    Case("libmc_tp_only_o0", "libmc_tp_only.c"),
    Case("libmc_tp_rot_only_o0", "libmc_tp_rot_only.c"),
    Case("libmc_summon_tp_rot_only_combo_o0", "libmc_summon_tp_rot_only_combo.c"),
    Case("libmc_tp_then_tp_rot_combo_o0", "libmc_tp_then_tp_rot_combo.c"),
    Case("libmc_summon_tp_trace_o0", "libmc_summon_tp_trace.c"),
    Case("libmc_summon_tp_alloc_trace_o0", "libmc_summon_tp_alloc_trace.c"),
    Case("libmc_target_mcf_after_numeric_release_o0", "libmc_target_mcf_after_numeric_release.c"),
    Case("libmc_float_after_summon_tp_repro_o0", "libmc_float_after_summon_tp_repro.c"),
    Case("libc_snprintf_target_corrupt_probe_o0", "libc_snprintf_target_corrupt_probe.c"),
    Case("libmc_summon_tp_o0", "libmc_summon_tp.c"),
    Case("libmc_exec_passthrough_o0", "libmc_exec_passthrough.c"),
    Case("libmc_clear_gamemode_o0", "libmc_clear_gamemode.c"),
    # gamemode_target(GameMode, Target): a compile-time enum switch + a single
    # ref parameter with no value operands. Its `$(target)` macro command used
    # to be left un-hoisted in the (non-`with`) function body, aborting the
    # function on the missing macro arg and leaking 24 bytes of rsp. Fixed by
    # generate.py now emitting an explicit `with storage` helper for it
    # (see GAMEMODE_TARGET_CODEGEN_BUG.md).
    Case("libmc_gamemode_target_only_o0", "libmc_gamemode_target_only.c"),
    Case("libmc_clear_only_o0", "libmc_clear_only.c"),
    Case("libmc_weather_time_o0", "libmc_weather_time.c"),
    Case("libmc_chat_commands_o0", "libmc_chat_commands.c"),
    Case("libmc_spawn_spectate_o0", "libmc_spawn_spectate.c"),
    Case("libmc_worldborder_o0", "libmc_worldborder.c"),
    Case("libmc_forceload_o0", "libmc_forceload.c"),
    Case("libmc_function_datapack_recipe_schedule_o0", "libmc_function_datapack_recipe_schedule.c"),
    Case("libmc_enchant_o0", "libmc_enchant.c"),
    Case("libmc_new_commands_o0", "libmc_new_commands.c"),
    # Code-review regression cases (CODE_REVIEW_REPORT.md).
    Case("jcc_const_fold_probe_o0", "jcc_const_fold_probe.c"),
    Case("jcc_imm_reg_probe_o0", "jcc_imm_reg_probe.c"),
    Case("jcc_imm_mem_probe_o0", "jcc_imm_mem_probe.c"),
    Case("arith_mem_mem_probe_o0", "arith_mem_mem_probe.c"),
    Case("ptr_index_scale_disp_probe_o0", "ptr_index_scale_disp_probe.c"),
    Case("opt_selector_merge_probe_o0", "opt_selector_merge_probe.c"),
    Case("preprocessor_macro_args_o0", "preprocessor_macro_args_probe.c"),
    Case("preprocessor_objmacro_boundary_o0", "preprocessor_objmacro_boundary_probe.c"),
    Case("preprocessor_once_o0", "preprocessor_once_probe.c"),
    Case("movd_preserve_rax_probe_o0", "movd_preserve_rax_probe.c"),
    Case("static_parse_edge_probe_o0", "static_parse_edge_probe.c"),
    # mcasm(IR)级优化的语义等价用例：同一程序在 clang-mc -O1/-O2 下应与 -O0 得到
    # 完全一致的 rax/rsp。覆盖直接/间接调用、互递归、循环等对优化 pass 敏感的场景。
    Case("function_pointer_direct_mcO1", "function_pointer_direct.c", mc_opt=("-O1",)),
    Case("function_pointer_direct_mcO2", "function_pointer_direct.c", mc_opt=("-O2",)),
    Case("function_pointer_basic_mcO1", "function_pointer_basic.c", mc_opt=("-O1",)),
    Case("mutual_recursion_mcO1", "mutual_recursion.c", mc_opt=("-O1",)),
    Case("mutual_recursion_mcO2", "mutual_recursion.c", mc_opt=("-O2",)),
    Case("loop_mix_mcO1", "loop_mix.c", mc_opt=("-O1",)),
    Case("recursion_factorial_mcO2", "recursion_factorial.c", mc_opt=("-O2",)),
    # ------------------------------------------------------------------
    # 重量级、需服务器、Task4 新增：mcasm(IR)级混淆（--enable-obf）语义等价用例。
    # 断言同一程序在 `--enable-obf`（以及叠加 -O2）下的运行时 rax/rsp 与 -O0 基线一致，
    # 即两种混淆（常量隐藏 + 冷代码间接调用）严格保持语义。混淆开关经现有 mc_opt 通道
    # 转发给 clang-mc（与 -O1/-O2 同理），故无需新增字段。
    # 【只写不跑】——服务器很慢，请用户自行择时运行 run_datapack_tests.py。
    Case("obf_probe_enable_obf", "obf_probe.c", mc_opt=("--enable-obf",)),
    Case("obf_probe_enable_obf_O2", "obf_probe.c", mc_opt=("--enable-obf", "-O2")),
    Case("function_pointer_direct_enable_obf", "function_pointer_direct.c", mc_opt=("--enable-obf",)),
    Case("recursion_factorial_enable_obf", "recursion_factorial.c", mc_opt=("--enable-obf",)),
    Case("recursion_factorial_enable_obf_O2", "recursion_factorial.c", mc_opt=("--enable-obf", "-O2")),
    Case("mutual_recursion_enable_obf", "mutual_recursion.c", mc_opt=("--enable-obf",)),
    Case("loop_mix_enable_obf", "loop_mix.c", mc_opt=("--enable-obf",)),
    Case("loop_mix_enable_obf_O2", "loop_mix.c", mc_opt=("--enable-obf", "-O2")),
    # ------------------------------------------------------------------
    # 重量级、需服务器、Task5 新增：整程序优化（WPO / 链接期 stdlib 死函数消除）语义
    # 等价用例。Builder::link() 在 optLevel>=1 时以“全程序非 stdlib 函数（含 onLoad
    # 调度的 std:init_vm）”为根做可达性分析，剪掉本程序用不到的手写库函数（如无函数指针
    # 时删 std:_internal/calld、无字符串时删 std:_internal/mcstr_*）。这些用例断言剪枝后
    # 的数据包在真实服务器上的 rax/rsp 与 -O0 基线完全一致——即 DCE 只删死函数、WPO 严格
    # 保持运行时语义（不同 fixture 有不同 stdlib 足迹，覆盖“删对/留对”两侧）：
    #   - recursion_factorial：纯整数直接递归，无字符串/函数指针，触发最强剪枝；
    #   - libc_printf：使用字符串/堆，WPO 须保留其实际用到的字符串/堆库函数，仅剪其余；
    #   - loop_mix：循环 + 混合运算，验证栈自旋相关库函数在剪枝后仍完好。
    # 结构层面的“确有剪枝 + 零悬空 + 入口链完好”已由无服务器的 tests/run_wpo_tests.py 覆盖；
    # 此处补运行时等价的最终确认。
    # 【只写不跑】——服务器很慢，请用户自行择时运行 run_datapack_tests.py。
    Case("recursion_factorial_wpo_O1", "recursion_factorial.c", mc_opt=("-O1",)),
    Case("libc_printf_wpo_O2", "libc_printf.c", mc_opt=("-O2",)),
    Case("loop_mix_wpo_O2", "loop_mix.c", mc_opt=("-O2",)),
]


class RconClient:
    def __init__(self, host: str, port: int, password: str) -> None:
        self.host = host
        self.port = port
        self.password = password
        self._request_id = 1

    def command(self, command: str) -> str:
        with socket.create_connection((self.host, self.port), timeout=5) as sock:
            sock.settimeout(5)
            self._send_packet(sock, self._request_id, 3, self.password)
            packet_id, packet_type, payload = self._recv_packet(sock)
            if packet_id == -1 or packet_type != 2:
                raise RuntimeError("RCON auth failed")

            self._request_id += 1
            self._send_packet(sock, self._request_id, 2, command)
            packet_id, _, payload = self._recv_packet(sock)
            if packet_id != self._request_id:
                raise RuntimeError("RCON response id mismatch")
            return payload

    @staticmethod
    def _send_packet(sock: socket.socket, packet_id: int, packet_type: int, payload: str) -> None:
        payload_bytes = payload.encode("utf-8")
        body = struct.pack("<ii", packet_id, packet_type) + payload_bytes + b"\x00\x00"
        sock.sendall(struct.pack("<i", len(body)) + body)

    @staticmethod
    def _recv_packet(sock: socket.socket) -> tuple[int, int, str]:
        raw_len = RconClient._recv_exact(sock, 4)
        (length,) = struct.unpack("<i", raw_len)
        body = RconClient._recv_exact(sock, length)
        packet_id, packet_type = struct.unpack("<ii", body[:8])
        payload = body[8:-2].decode("utf-8", errors="replace")
        return packet_id, packet_type, payload

    @staticmethod
    def _recv_exact(sock: socket.socket, size: int) -> bytes:
        chunks = bytearray()
        while len(chunks) < size:
            chunk = sock.recv(size - len(chunks))
            if not chunk:
                raise RuntimeError("RCON connection closed")
            chunks.extend(chunk)
        return bytes(chunks)


def parse_server_properties(path: Path) -> dict[str, str]:
    props: dict[str, str] = {}
    for line in path.read_text(encoding="utf-8").splitlines():
        if not line or line.startswith("#") or "=" not in line:
            continue
        key, value = line.split("=", 1)
        props[key] = value
    return props


def run_logged(command: list[str], log_path: Path, cwd: Path) -> None:
    with log_path.open("w", encoding="utf-8") as log:
        proc = subprocess.run(command, cwd=cwd, stdout=log, stderr=subprocess.STDOUT, text=True)
    if proc.returncode != 0:
        raise RuntimeError(f"command failed: {' '.join(command)} -> {log_path}")


def stop_existing_server_processes() -> None:
    if sys.platform != "win32":
        return
    cmd = (
        "Get-CimInstance Win32_Process | "
        "Where-Object { $_.Name -like 'java*' -and $_.CommandLine -like '*-jar server.jar nogui*' } | "
        "ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }"
    )
    subprocess.run(["powershell", "-Command", cmd], check=False, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    time.sleep(2)


def remove_tree_with_retries(path: Path, retries: int = 5, delay_seconds: float = 1.0) -> None:
    for attempt in range(retries):
        try:
            shutil.rmtree(path)
            return
        except FileNotFoundError:
            return
        except (PermissionError, OSError):
            if attempt + 1 == retries:
                raise
            time.sleep(delay_seconds)


def unlink_with_retries(path: Path, retries: int = 5, delay_seconds: float = 1.0) -> None:
    for attempt in range(retries):
        try:
            path.unlink()
            return
        except FileNotFoundError:
            return
        except PermissionError:
            if attempt + 1 == retries:
                raise
            time.sleep(delay_seconds)


def cleanup_active_pack() -> None:
    if ACTIVE_PACK.exists():
        unlink_with_retries(ACTIVE_PACK)
    if ACTIVE_DIR_PACK.exists():
        remove_tree_with_retries(ACTIVE_DIR_PACK)


def wait_for_rcon(client: RconClient, timeout_seconds: int = 120) -> bool:
    deadline = time.time() + timeout_seconds
    while time.time() < deadline:
        time.sleep(1)
        try:
            client.command("list")
            return True
        except Exception:
            pass
    return False


def start_server(stdout_log: Path, stderr_log: Path) -> subprocess.Popen[str]:
    creationflags = getattr(subprocess, "CREATE_NO_WINDOW", 0)
    stdout_handle = stdout_log.open("w", encoding="utf-8")
    stderr_handle = stderr_log.open("w", encoding="utf-8")
    proc = subprocess.Popen(
        ["java", "-Xmx1G", "-Xms512M", "-jar", "server.jar", "nogui"],
        cwd=SERVER_DIR,
        stdout=stdout_handle,
        stderr=stderr_handle,
        text=True,
        creationflags=creationflags,
    )
    proc._stdout_handle = stdout_handle  # type: ignore[attr-defined]
    proc._stderr_handle = stderr_handle  # type: ignore[attr-defined]
    return proc


def stop_server(proc: subprocess.Popen[str] | None, client: RconClient) -> None:
    try:
        client.command("stop")
        time.sleep(5)
    except Exception:
        pass

    if proc is not None:
        try:
            proc.wait(timeout=10)
        except subprocess.TimeoutExpired:
            proc.kill()
            proc.wait(timeout=10)
        finally:
            getattr(proc, "_stdout_handle", None) and proc._stdout_handle.close()  # type: ignore[attr-defined]
            getattr(proc, "_stderr_handle", None) and proc._stderr_handle.close()  # type: ignore[attr-defined]

    stop_existing_server_processes()


def score(client: RconClient, name: str) -> int:
    output = client.command(f"scoreboard players get {name} vm_regs")
    marker = " has "
    tail = " [vm_regs]"
    if marker not in output or tail not in output:
        raise RuntimeError(f"unexpected scoreboard output: {output!r}")
    start = output.index(marker) + len(marker)
    end = output.index(tail, start)
    return int(output[start:end].strip())


def storage_value(client: RconClient, path: str) -> str:
    return storage_value_from(client, "std:vm", path)


def storage_value_from(client: RconClient, storage_id: str, path: str) -> str:
    try:
        return client.command(f"data get storage {storage_id} {path}")
    except Exception as exc:
        return f"<unavailable: {exc}>"


def scan_logs(paths: Iterable[Path]) -> list[str]:
    hits: list[str] = []
    for path in paths:
        if not path.exists():
            continue
        for line in path.read_text(encoding="utf-8", errors="replace").splitlines():
            if any(pattern in line for pattern in IGNORED_LOG_PATTERNS):
                continue
            if any(pattern in line for pattern in ERROR_PATTERNS) or any(
                pattern.search(line) for pattern in ERROR_PATTERN_REGEXES
            ):
                hits.append(f"{path.name}: {line}")
    return hits


def load_json_object(path: Path, description: str) -> dict[str, Any]:
    try:
        value = json.loads(path.read_text(encoding="utf-8"))
    except FileNotFoundError as exc:
        raise RuntimeError(f"missing {description}: {path}") from exc
    except json.JSONDecodeError as exc:
        raise RuntimeError(f"invalid {description} JSON at {path}: {exc}") from exc
    if not isinstance(value, dict):
        raise RuntimeError(f"{description} must be a JSON object: {path}")
    return value


def require_int(value: Any, location: str) -> int:
    if not isinstance(value, int) or isinstance(value, bool):
        raise RuntimeError(f"{location} must be an integer")
    return value


def load_expectations() -> dict[str, dict[str, Any]]:
    manifest = load_json_object(EXPECTATIONS_PATH, "datapack expectation manifest")
    cases = manifest.get("cases")
    if not isinstance(cases, dict):
        raise RuntimeError(f"{EXPECTATIONS_PATH}: 'cases' must be an object")
    result: dict[str, dict[str, Any]] = {}
    for name, expectation in cases.items():
        if not isinstance(name, str) or not isinstance(expectation, dict):
            raise RuntimeError(f"{EXPECTATIONS_PATH}: case expectations must be objects keyed by case name")
        for register in ("rax", "rsp"):
            if register not in expectation:
                raise RuntimeError(f"{EXPECTATIONS_PATH}: {name} is missing required {register} oracle")
            require_int(expectation[register], f"{name}.{register}")
        result[name] = expectation
    return result


def validate_expectation_shape(case_name: str, expectation: Mapping[str, Any]) -> None:
    """Reject unsupported declarative assertions before a slow server run."""
    allowed = {"rax", "rsp", "scoreboard", "storage", "chat", "rcon", "world"}
    unknown = set(expectation) - allowed
    if unknown:
        raise RuntimeError(f"{case_name}: unsupported expectation keys: {', '.join(sorted(unknown))}")
    for key in ("scoreboard", "storage", "chat", "rcon", "world"):
        assertions = expectation.get(key, [])
        if not isinstance(assertions, list):
            raise RuntimeError(f"{case_name}.{key} must be a list")
        for index, assertion in enumerate(assertions):
            if not isinstance(assertion, dict):
                raise RuntimeError(f"{case_name}.{key}[{index}] must be an object")
            if key == "scoreboard":
                required = {"player", "objective", "equals"}
            elif key == "storage":
                required = {"id", "path", "contains"}
            elif key == "chat":
                required = {"contains"}
            else:
                required = {"command", "contains"}
            missing = required - set(assertion)
            if missing:
                raise RuntimeError(f"{case_name}.{key}[{index}] missing: {', '.join(sorted(missing))}")
            extra = set(assertion) - required
            if extra:
                raise RuntimeError(f"{case_name}.{key}[{index}] has unsupported keys: {', '.join(sorted(extra))}")
            if key == "scoreboard":
                require_int(assertion["equals"], f"{case_name}.{key}[{index}].equals")
            for field in required - {"equals"}:
                if not isinstance(assertion[field], str) or not assertion[field]:
                    raise RuntimeError(f"{case_name}.{key}[{index}].{field} must be a non-empty string")


def validate_fixture_registry() -> None:
    registry = load_json_object(FIXTURE_REGISTRY_PATH, "datapack fixture registry")
    non_runtime = registry.get("non_runtime")
    if not isinstance(non_runtime, dict):
        raise RuntimeError(f"{FIXTURE_REGISTRY_PATH}: 'non_runtime' must be an object")
    runtime_sources = {case.source for case in CASES}
    known_sources = {path.name for path in CASE_DIR.glob("*.c")}
    orphans = known_sources - runtime_sources - set(non_runtime)
    stale = set(non_runtime) - known_sources
    overlaps = runtime_sources & set(non_runtime)
    if orphans or stale or overlaps:
        parts = []
        if orphans:
            parts.append("unregistered fixtures: " + ", ".join(sorted(orphans)))
        if stale:
            parts.append("registry entries without fixtures: " + ", ".join(sorted(stale)))
        if overlaps:
            parts.append("runtime fixtures incorrectly also non_runtime: " + ", ".join(sorted(overlaps)))
        raise RuntimeError("fixture registry invalid: " + "; ".join(parts))
    for source, entry in non_runtime.items():
        if not isinstance(entry, dict) or not isinstance(entry.get("disposition"), str) or not isinstance(entry.get("reason"), str):
            raise RuntimeError(f"{FIXTURE_REGISTRY_PATH}: {source} requires string disposition and reason")


def validate_test_contracts(expectations: Mapping[str, Mapping[str, Any]]) -> None:
    case_names = {case.name for case in CASES}
    missing = case_names - set(expectations)
    stale = set(expectations) - case_names
    if missing or stale:
        parts = []
        if missing:
            parts.append("cases missing expectations: " + ", ".join(sorted(missing)))
        if stale:
            parts.append("expectations without cases: " + ", ".join(sorted(stale)))
        raise RuntimeError("datapack expectation manifest invalid: " + "; ".join(parts))
    for case in CASES:
        validate_expectation_shape(case.name, expectations[case.name])
    validate_fixture_registry()


def evaluate_declarative_expectations(
    client: RconClient, expectation: Mapping[str, Any], log_paths: Iterable[Path]
) -> list[str]:
    failures: list[str] = []
    for assertion in expectation.get("scoreboard", []):
        # The VM registers use vm_regs, but external scoreboard probes can name
        # any objective.  Query it directly instead of pretending it is a VM register.
        if assertion["objective"] == "vm_regs":
            actual = score(client, assertion["player"])
        else:
            output = client.command(f"scoreboard players get {assertion['player']} {assertion['objective']}")
            marker = " has "
            tail = f" [{assertion['objective']}]"
            if marker not in output or tail not in output:
                failures.append(f"scoreboard unexpected output: {output!r}")
                continue
            actual = int(output[output.index(marker) + len(marker):output.index(tail)].strip())
        if actual != assertion["equals"]:
            failures.append(f"scoreboard {assertion['player']} {assertion['objective']}={actual}, expected={assertion['equals']}")
    for assertion in expectation.get("storage", []):
        actual = storage_value_from(client, assertion["id"], assertion["path"])
        if assertion["contains"] not in actual:
            failures.append(f"storage {assertion['id']} {assertion['path']} missing {assertion['contains']!r}: {actual!r}")
    log_text = "\n".join(path.read_text(encoding="utf-8", errors="replace") for path in log_paths if path.exists())
    for assertion in expectation.get("chat", []):
        if assertion["contains"] not in log_text:
            failures.append(f"chat/log output missing {assertion['contains']!r}")
    for key in ("rcon", "world"):
        for assertion in expectation.get(key, []):
            output = client.command(assertion["command"])
            if assertion["contains"] not in output:
                failures.append(f"{key} command {assertion['command']!r} missing {assertion['contains']!r}: {output!r}")
    return failures


def compile_case(case: Case) -> Path:
    case_dir = TMP_DIR / case.name
    case_dir.mkdir(parents=True, exist_ok=True)
    pack_build = case_dir / "pack-build"
    pack_zip = case_dir / "pack.zip.zip"
    if pack_build.exists():
        remove_tree_with_retries(pack_build)
    if pack_zip.exists():
        unlink_with_retries(pack_zip)

    mcasm_path = case_dir / f"{case.name}.mcasm"
    clang_log = case_dir / "clang.log"
    asm_log = case_dir / "asm.log"

    run_logged(
        [
            str(CLANG),
            str(CASE_DIR / case.source),
            "-target", "mcasm",
            case.opt,
            "-I", str(LIBMC_INCLUDE),
            "-I", str(PUBLIC_INCLUDE),
            "-I", str(LIBC_INCLUDE),
            "-S",
            "-o",
            str(mcasm_path),
        ],
        clang_log,
        ROOT,
    )
    run_logged(
        [str(ASM), str(mcasm_path), "-N", "a", "-B", str(pack_build), "-o", str(case_dir / "pack.zip"),
         *case.mc_opt],
        asm_log,
        ROOT,
    )
    return pack_zip


def run_case(case: Case, expectation: Mapping[str, Any], pack_zip: Path, client: RconClient) -> tuple[bool, str]:
    cleanup_active_pack()
    case_dir = TMP_DIR / case.name
    stdout_log = TMP_DIR / f"{case.name}.server.log"
    stderr_log = TMP_DIR / f"{case.name}.server.err.log"
    for path in (stdout_log, stderr_log):
        if path.exists():
            path.unlink()

    server_proc = start_server(stdout_log, stderr_log)
    try:
        if not wait_for_rcon(client):
            return False, "RCON not ready"

        client.command("gamerule maxCommandChainLength 10000000")
        client.command("player CodexBot spawn")
        shutil.unpack_archive(str(pack_zip), str(ACTIVE_DIR_PACK), "zip")
        client.command("reload")
        time.sleep(case.wait_seconds)

        rax = score(client, "rax")
        rsp = score(client, "rsp")
        log_hits = scan_logs((stdout_log, stderr_log))

        trace = storage_value(client, "trace")
        ls0 = storage_value(client, "ls0")
        trace_r2 = storage_value(client, "trace_r2")
        trace_tp_ls0 = storage_value(client, "trace_tp_ls0")
        trace_tp_cmd = storage_value(client, "trace_tp_cmd")
        trace_tp_ret = storage_value(client, "trace_tp_ret")
        trace_cmd = storage_value(client, "trace_cmd")
        mcstr_state = storage_value(client, "mcstr")
        trace_tp_slots = storage_value(client, "trace_tp_slots")
        trace_before_slot = storage_value(client, "trace_before_slot")
        trace_after_summon_slot = storage_value(client, "trace_after_summon_slot")
        trace_ptrs_before = storage_value(client, "trace_ptrs_before")
        trace_ptrs_after = storage_value(client, "trace_ptrs_after")
        trace_ptrs_created = storage_value(client, "trace_ptrs_created")
        diagnostics = f"trace={trace}, ls0={ls0}, trace_r2={trace_r2}, trace_tp_ls0={trace_tp_ls0}, trace_tp_cmd={trace_tp_cmd}, trace_tp_ret={trace_tp_ret}, trace_cmd={trace_cmd}, trace_tp_slots={trace_tp_slots}, before_slot={trace_before_slot}, after_summon_slot={trace_after_summon_slot}, ptrs_before={trace_ptrs_before}, ptrs_created={trace_ptrs_created}, ptrs_after={trace_ptrs_after}, mcstr={mcstr_state}"
        if rax != expectation["rax"]:
            return False, f"rax={rax}, expected={expectation['rax']}, {diagnostics}"
        if rsp != expectation["rsp"]:
            return False, f"rsp={rsp}, expected={expectation['rsp']}, {diagnostics}"
        if log_hits:
            return False, "log errors: " + " | ".join(log_hits[:3])
        assertion_failures = evaluate_declarative_expectations(client, expectation, (stdout_log, stderr_log))
        if assertion_failures:
            return False, "; ".join(assertion_failures) + f", {diagnostics}"
        return True, f"rax={rax} rsp={rsp}"
    finally:
        stop_server(server_proc, client)
        cleanup_active_pack()


def main() -> int:
    parser = argparse.ArgumentParser(description="Run clang-mc datapack runtime regression cases.")
    parser.add_argument("--case", dest="case_filter", help="Run only cases whose name contains this substring.")
    parser.add_argument("--keep-tmp", action="store_true", help="Keep run/tmp-test-suite after completion.")
    parser.add_argument("--validate-only", action="store_true", help="Validate manifests and fixture registration without starting Minecraft.")
    args = parser.parse_args()

    try:
        expectations = load_expectations()
        validate_test_contracts(expectations)
    except RuntimeError as exc:
        print(f"test contract error: {exc}", file=sys.stderr)
        return 2
    if args.validate_only:
        print(f"validated {len(CASES)} runtime case contracts and fixture registration")
        return 0

    props = parse_server_properties(SERVER_DIR / "server.properties")
    client = RconClient(
        props.get("server-ip") or "127.0.0.1",
        int(props.get("rcon.port", "25575")),
        props["rcon.password"],
    )

    selected = [case for case in CASES if not args.case_filter or args.case_filter in case.name]
    if not selected:
        print("没有匹配的测试用例。", file=sys.stderr)
        return 2

    stop_existing_server_processes()
    if TMP_DIR.exists():
        remove_tree_with_retries(TMP_DIR)
    TMP_DIR.mkdir(parents=True, exist_ok=True)

    try:
        compiled: dict[str, Path] = {}
        keep_tmp = args.keep_tmp
        for case in selected:
            print(f"[compile] {case.name}")
            compiled[case.name] = compile_case(case)

        failures: list[tuple[str, str]] = []
        for case in selected:
            print(f"[run] {case.name}")
            ok, detail = run_case(case, expectations[case.name], compiled[case.name], client)
            status = "PASS" if ok else "FAIL"
            print(f"{status} {case.name}: {detail}")
            if not ok:
                failures.append((case.name, detail))

        if failures:
            keep_tmp = True
            print("\n失败汇总:")
            for name, detail in failures:
                print(f"- {name}: {detail}")
            print(f"\n调试产物保留在: {TMP_DIR}")
            return 1

        print("\n全部测试通过。")
        return 0
    finally:
        if not keep_tmp and TMP_DIR.exists():
            shutil.rmtree(TMP_DIR, ignore_errors=True)


if __name__ == "__main__":
    raise SystemExit(main())
