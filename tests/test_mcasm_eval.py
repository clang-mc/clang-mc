"""Exercise clang-mc's McfInterp integration without a compiler or server."""
import json
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest
import zipfile

TOOLS = Path(__file__).resolve().parents[1] / "tools"
sys.path.insert(0, str(TOOLS))
sys.path.insert(0, str(TOOLS.parent / "benchmark"))
from mcasm_eval import Interpreter, Profiler, initialize, read_pack
from measure_memory_abi import measure


class DatapackTests(unittest.TestCase):
    def setUp(self):
        temp = tempfile.TemporaryDirectory()
        self.addCleanup(temp.cleanup)
        self.root = Path(temp.name)
        self.pack = self.root / "test.zip"
        files = {
            "minecraft/tags/function/load.json": json.dumps({"values": [
                {"id": "test:optional", "required": False}, "test:load",
            ]}),
            "test/function/load.mcfunction": (
                "schedule function std:init_vm 1t\n"
                "data remove storage std:fp regs\n"
                "schedule function test:static 1t\n"
                "schedule function test:start 2t\n"
            ),
            "std/function/init_vm.mcfunction": (
                "scoreboard players set rsp vm_regs 16384\n"
                "scoreboard players set r0 vm_regs 4\n"
                "execute if data storage std:fp regs run scoreboard players set r0 vm_regs -1\n"
            ),
            "test/function/static.mcfunction": "scoreboard players add r0 vm_regs 3\n",
            "test/function/start.mcfunction": "scoreboard players operation r1 vm_regs = r0 vm_regs\n",
            "_ll_shared/function/bench_zero.mcfunction": "scoreboard players set rax vm_regs 0\n",
            "_ll_shared/function/bench_empty.mcfunction": "return 0\n",
            "_ll_shared/function/foo.mcfunction": (
                "execute store result score rax vm_regs run function test:leaf\n"
                "return run function test:leaf\n"
            ),
            "test/function/leaf.mcfunction": (
                "execute if score r0 vm_regs matches 7 run return run scoreboard players get r1 vm_regs\n"
                "return fail\n"
            ),
        }
        with zipfile.ZipFile(self.pack, "w") as z:
            for path, text in files.items():
                z.writestr("data/" + path, text)

    def test_reload_and_vm_isolation(self):
        funcs, entries = read_pack(self.pack)
        vm = Interpreter(funcs)
        for _ in range(2):
            vm.store.set("std:fp", "regs.f0", 99.0)
            vm.store.set("std:fp", "user", 5)
            initialize(vm, entries, start_profiler=Profiler())
            self.assertFalse(vm.store.exists("std:fp", "regs"))
            self.assertEqual(vm.store.get("std:fp", "user"), 5)
            self.assertEqual(vm.score.get("r1"), 7)
            self.assertEqual(vm.profiler.fn_entries, {"test:start": 1})
            self.assertEqual(vm.profiler.counter, 1)
        other = Interpreter(funcs)
        initialize(other, entries)
        self.assertFalse(other.store.exists("std:fp", "user"))
        self.assertIsNone(other.profiler)

    def test_hotspot_includes_ordinary_and_tail_calls(self):
        report = self.root / "result.json"
        subprocess.run([sys.executable, TOOLS / "foo-benchmark/mcfunc_hotspot.py",
                        self.pack, "test:leaf", "--json", report], check=True, timeout=30)
        result = json.loads(report.read_text(encoding="utf8"))
        self.assertEqual((result["return"], result["rax"]), (7, 7))
        self.assertEqual(result["commands"], 4)
        self.assertEqual(result["external"], [])
        self.assertEqual(result["entries"], {"_ll_shared:foo": 1, "test:leaf": 2})
        self.assertEqual(result["arguments"]["test:leaf"]["top"], [[[7, 7], 2]])

    def test_missing_scheduled_body_is_an_error(self):
        funcs, entries = read_pack(self.pack)
        del funcs["test:static"]
        with self.assertRaisesRegex(ValueError, "test:static"):
            initialize(Interpreter(funcs), entries)

    def test_benchmark_requires_an_explicit_c_result(self):
        zero = dict(measure(self.pack, {"zero": 0}))["zero"]
        self.assertEqual((zero["rax"], zero["commands"]), (0, 1))
        with self.assertRaisesRegex(AssertionError, "empty"):
            dict(measure(self.pack, {"empty": 0}))
        with self.assertRaisesRegex(ValueError, "bench_missing"):
            dict(measure(self.pack, {"missing": 0}))


if __name__ == "__main__":
    unittest.main()
