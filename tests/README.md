# Runtime Tests

## Offline evaluation

The Python datapack tests and benchmark scripts use [McfInterp](../tools/foo-benchmark/README.md). Use the revision from [.github/workflows/build.yml](../.github/workflows/build.yml) in a sibling `McfInterp` directory or set `MCFINTERP_DIR`. Run `python tests/run_fast_tests.py` for the offline gates. The [compute tests](../docs/mcasm-compute.md#target-selection-and-tests) additionally exercise the matching Clang and full LTO pipeline.

[tools/mcasm_eval.py](../tools/mcasm_eval.py) runs the load tag and the generated tick-one initialization before measuring the scheduled program start or a separate exported entry. McfInterp owns all command execution and profiling. A single execution count is an integer. Averages in benchmark output are calculated across calls. Tests involving world state still need a server.

## Server tests

This directory contains end-to-end datapack runtime regression tests for `clang-mc`.

The cases under [`tests/cases`](D:\clang-mc\tests\cases) are small C programs that compile through:

1. `clang.exe -target mcasm`
2. `clang-mc.exe`
3. Minecraft datapack load + VM execution on the local server in `run/server`

The Python runner at [`tests/run_datapack_tests.py`](D:\clang-mc\tests\run_datapack_tests.py) performs the full loop:

- compile each case to `.mcasm`
- assemble it to a datapack zip
- start the local Fabric server with RCON
- install the datapack
- run `reload`
- wait for `std:init_vm` and scheduled program start
- read `rax` / `rsp`
- scan logs for runtime failures

## Runtime contracts

Every automatically-run case has an explicit `rax` and `rsp` oracle in
[`datapack_expectations.json`](D:\clang-mc\tests\datapack_expectations.json).
The same manifest can additionally assert scoreboard values, storage content,
chat/log output, arbitrary RCON responses, and world-query RCON responses.
Unsupported or malformed expectation keys fail before a server starts.

Fixtures not in the automatic runtime suite are deliberately listed in
[`datapack_fixture_registry.json`](D:\clang-mc\tests\datapack_fixture_registry.json),
with their current disposition. The runner rejects both unregistered and stale
fixture entries, so adding a C fixture cannot silently leave it orphaned.

Validate these contracts without launching Minecraft:

```powershell
python D:\clang-mc\tests\run_datapack_tests.py --validate-only
```

## Before Running

If you changed generated runtime sources, refresh artifacts first:

```powershell
cd D:\clang-mc\src\resources
bash ./build_libc.sh
bash ./build_crt.sh
cd D:\clang-mc
xmake
```

If you only changed test cases or the runner, rebuilding is not required.

## Usage

```powershell
python D:\clang-mc\tests\run_datapack_tests.py
```

Useful options:

```powershell
python D:\clang-mc\tests\run_datapack_tests.py --case float
python D:\clang-mc\tests\run_datapack_tests.py --keep-tmp
```

Parser-only regression tests do not require a Minecraft server. For example,
the immediate-number parsing regression for GitHub issue #5 can be run with:

```powershell
python D:\clang-mc\tests\run_number_parse_tests.py
```

Function-location and Verify-stage path-safety regressions (GitHub issue #3)
cover malformed `export` / `api` / `extern` labels, unsafe `-N` prefixes,
empty call-like targets, and ordinary-label sanitization. They use temporary
directories and do not need a Minecraft server:

```powershell
python D:\clang-mc\tests\run_verify_tests.py
```

The runner uses `run/server/server.properties` for RCON host, port, and password.
Temporary build/test artifacts are created under `run/tmp-test-suite/` and are deleted on success unless `--keep-tmp` is used.
