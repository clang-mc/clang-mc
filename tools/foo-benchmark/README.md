# 离线测量 mcfunction 命令数和函数调用

脚本、浮点测试和访存基准共用 [McfInterp](https://github.com/clang-mc/McfInterp) 和 [同一个加载入口](../mcasm_eval.py)。默认在 clang-mc 的同级目录查找 McfInterp。可以用环境变量 `MCFINTERP_DIR` 或本脚本的 `--interp` 指定位置。

在 clang-mc 根目录中执行以下命令，检出与 [CI](../../.github/workflows/build.yml) 一致的版本。

```powershell
git clone https://github.com/clang-mc/McfInterp.git ../McfInterp
git -C ../McfInterp checkout 43f8bed1321a481b79e5e08dd1da53b78f756c49
python tools/foo-benchmark/mcfunc_hotspot.py build/a.zip
python tools/foo-benchmark/mcfunc_hotspot.py build/a.zip --entry _ll_shared:foo a:main/__muldi3 a:main/__muldf3 --json foo.json
```

输入可以是 zip 或解压后的数据包根目录。默认入口为 `_ll_shared:foo`，对应 C 里的 `__declspec(dllexport) void foo(void)`。使用 `-g` 保留内部函数名便于选择目标。混淆后的短名可能随构建变化。

- 脚本先执行加载标签中的即时命令，再按 Builder 安排的顺序运行第 1 和第 2 tick 的函数。生成器以外的通用调度逻辑和世界状态不在这个离线模型内。
- 初始化完成后才给指定入口挂上 McfInterp 的 Profiler。单次命令数是整数，包含实际走到的普通调用和尾调用。热点表按函数进入次数排序。输出分别显示函数的命令返回值与 C 的 `rax`。
- 指定目标函数会记录入口处的 `(r0, r1)`。重复率只表示二元参数的重复程度。评估缓存时还要检查函数是否读取其他参数或状态。
- 外部命令交给 RecordingHost 记录，JSON 保留完整列表。依赖玩家、实体或外部指令返回值的路径需用真服验证。命令数无法直接推算服务器时间。
