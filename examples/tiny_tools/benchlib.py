"""A private 26.3 test world. The benchmark only talks to the JVM it starts."""

import argparse
import hashlib
import json
import re
import secrets
import shutil
import socket
import subprocess
import sys
import tempfile
import time
import traceback
from contextlib import contextmanager
from pathlib import Path

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / "tests"))
from run_datapack_tests import RconClient  # noqa: E402


def free_port():
    with socket.socket() as s:
        s.bind(("127.0.0.1", 0))
        return s.getsockname()[1]


class Console(RconClient):
    def __init__(self, port, key, log):
        super().__init__("127.0.0.1", port, key)
        self.log = log
        self.sock = socket.create_connection((self.host, port), timeout=2)
        self.sock.settimeout(330)
        self._send_packet(self.sock, 1, 3, key)
        if self._recv_packet(self.sock)[:2] != (1, 2):
            self.sock.close()
            raise RuntimeError("RCON auth failed")

    def cmd(self, text):
        self._request_id += 1
        self._send_packet(self.sock, self._request_id, 2, text)
        number, _, reply = self._recv_packet(self.sock)
        if number != self._request_id:
            raise RuntimeError("Out of sequence RCON reply")
        print(text, "=>", reply, file=self.log, flush=True)
        return reply

    def set(self, who, value, obj="vm_regs"):
        self.cmd(f"scoreboard players set {who} {obj} {value}")

    def has_cache(self):
        self.set("cache", -1, "tinybench")
        self.cmd("execute store success score cache tinybench run execute if data storage tiny:kv s")
        result = self.get("cache", "tinybench")
        assert result in (0, 1)
        return result == 1

    def get(self, who, obj="vm_regs"):
        raw = self.cmd(f"scoreboard players get {who} {obj}")
        match = re.search(r"(?<![\w.])-?\d+(?![\w.])", raw)
        if match is None:
            raise RuntimeError(raw)
        return int(match[0])

    def invoke(self, name, *values, prefix=""):
        for idx, value in enumerate(values):
            self.set("r" + str(idx), value)
        self.set("rax", -1618033988)
        result = self.cmd(f"{prefix}function _ll_shared:{name}")
        if "Unknown" in result or "failed" in result.lower():
            raise RuntimeError(result)
        val = self.get("rax")
        if val == -1618033988 or self.get("rsp") != 16384:
            raise RuntimeError(f"Unexpected exit from {name}: {val}")
        return val


@contextmanager
def server(args, log, report):
    """Start vanilla on loopback. No existing world or account settings are modified."""
    if not args.jar:
        raise ValueError("Supply the local Minecraft 26.3 server bundle with --jar.")
    with tempfile.TemporaryDirectory(dir=args.out.resolve(), prefix="world-") as root:
        with _world(args, log, report, Path(root)) as console:
            yield console


@contextmanager
def _world(args, log, report, folder):
    jar = args.jar.resolve(strict=True)
    eula = args.eula.resolve(strict=True)
    if not re.search(r"(?im)^\s*eula\s*=\s*true\s*$", eula.read_text(encoding="utf8")):
        raise RuntimeError("Point --eula at your accepted Minecraft server EULA file.")
    player_port = free_port()
    port = free_port()
    while player_port == port:
        port = free_port()
    key = secrets.token_hex(20)
    (folder / "server.properties").write_text(
        "server-ip=127.0.0.1\nonline-mode=true\nenable-rcon=true\n"
        f"server-port={player_port}\nrcon.port={port}\nrcon.password={key}\n"
        "view-distance=2\nsimulation-distance=3\npause-when-empty-seconds=3600\nlevel-type=minecraft:flat\n"
        'generator-settings={"layers":[{"block":"minecraft:bedrock","height":1},'
        '{"block":"minecraft:stone","height":2},{"block":"minecraft:grass_block","height":1}],'
        '"biome":"minecraft:plains"}\ngenerate-structures=false\nmax-tick-time=300000\nspawn-protection=0\n'
        "broadcast-rcon-to-ops=false\nsync-chunk-writes=false\n",
        encoding="ascii",
    )
    shutil.copyfile(eula, folder / "eula.txt")
    report["pack_sha256"] = hashlib.sha256(args.pack.read_bytes()).hexdigest()
    report["heap_mib"] = args.ram
    console = None
    serverlog = args.out / (args.label + "-java.log")
    with serverlog.open("w", encoding="utf8") as out:
        proc = subprocess.Popen(
            [
                args.java,
                "-XX:ActiveProcessorCount=3",
                "-Xms512M",
                f"-Xmx{args.ram}M",
                "-jar",
                str(jar),
                "nogui",
            ],
            stdin=subprocess.PIPE,
            stdout=out,
            stderr=subprocess.STDOUT,
            cwd=folder,
            creationflags=getattr(subprocess, "CREATE_NO_WINDOW", 0),
        )
        try:
            end = time.monotonic() + 480
            while time.monotonic() < end:
                try:
                    console = Console(port, key, log)
                    break
                except OSError:
                    time.sleep(1)
            if console is None:
                raise TimeoutError("No RCON within 480s")
            c = console
            c.properties_path = folder / "server.properties"
            c.cmd("gamerule minecraft:max_command_sequence_length 10000000")
            c.cmd("gamerule minecraft:send_command_feedback false")
            c.cmd("scoreboard objectives add tinybench dummy")
            c.cmd("stopwatch create tiny:timer")
            target = folder / "world/datapacks/tiny.zip"
            target.parent.mkdir(exist_ok=True)
            shutil.copyfile(args.pack, target)
            c.cmd("reload")
            end = time.monotonic() + 300
            while time.monotonic() < end:
                time.sleep(1)
                if "16384" in c.cmd("scoreboard players get rsp vm_regs"):
                    time.sleep(0.3)
                    break
            else:
                raise TimeoutError("The VM did not initialize")
            if c.get("rsp") != 16384:
                raise RuntimeError("Bad initial stack pointer")
            yield c
        finally:
            if console is not None:
                console.sock.close()
            try:
                proc.communicate(b"stop\n", timeout=75)
            except subprocess.TimeoutExpired:
                proc.kill()
                proc.wait(timeout=15)
            report["server_exit"] = proc.returncode
    lines = serverlog.read_text(encoding="utf8", errors="replace").splitlines()
    report["lag_warnings"] = sum("Can't keep up!" in line for line in lines)
    report["version"] = next(
        (
            line.split("server version ")[-1]
            for line in lines
            if "Starting minecraft server version " in line
        ),
        None,
    )
    problems = (
        "Failed to load function",
        "Command execution stopped",
        "Aborted",
        "Failed to parse",
        "Failed to execute",
        "seconds, pausing",
        "Exception in server tick loop",
        "crashed",
        "Error executing",
        "/ERROR]",
    )
    report["errors"] = [x[:500] for x in lines if any(p in x for p in problems)][:12]
    if report["version"] != "26.3" or proc.returncode != 0 or report["errors"]:
        raise RuntimeError("Unexpected 26.3 server status. Inspect the Java log.")


def options():
    p = argparse.ArgumentParser()
    p.add_argument("pack", type=Path)
    p.add_argument("--out", required=True, type=Path)
    p.add_argument("--java", default="java")
    p.add_argument("--jar", type=Path, help="Vanilla Minecraft 26.3 server bundle")
    p.add_argument("--eula", type=Path, default=ROOT / "run/server/eula.txt")
    p.add_argument("--ram", type=int, default=1280)
    p.add_argument("--rounds", type=int, default=7)
    p.add_argument("--label", default="run")
    return p


def main(args, work):
    if args.rounds < 1:
        raise ValueError("At least one measurement is required.")
    if not __debug__:
        raise RuntimeError("Run with assertions enabled (omit python -O / PYTHONOPTIMIZE).")
    if not re.fullmatch(r"[a-zA-Z0-9_-]+", args.label):
        raise ValueError("Invalid log name")
    args.out.mkdir(parents=True, exist_ok=True)
    report = {"ok": False}
    with (args.out / (args.label + ".log")).open("w", encoding="utf8") as log:
        try:
            work(args, log, report)
            report["ok"] = True
        except Exception as e:  # noqa: BLE001 - preserve the failure in the test report
            report["exception"] = str(e)
            traceback.print_exc(file=log)
    (args.out / (args.label + ".json")).write_text(
        json.dumps(report, indent=2, ensure_ascii=False) + "\n", encoding="utf8"
    )
    print(
        json.dumps(
            {
                k: v
                for k, v in report.items()
                if k in ("ok", "exception", "errors", "summary", "version", "server_exit")
            },
            ensure_ascii=False,
        )
    )
    if not report["ok"]:
        sys.exit(1)
