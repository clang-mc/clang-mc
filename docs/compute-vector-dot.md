# LLVM 怎样把普通 C 的整数点积交给 compute

Minecraft 26.3 可以把固定系数编进资源包。输入元素先各读一次，放在计分板里，多行权重可以复用这组输入。每行只有一个整数结果。这适合定点推理、常量滤波器等运算，不能据此推算两个动态矩阵或浮点矩阵的吞吐量。

## 从 C 到指令

```c
// weights 是有完整初始化值的 static const int weights[48][32]。
void project(int *restrict out, const int *restrict x) {
    for (int i = 0; i < 48; ++i) {
        int sum = 0;
        for (int j = 0; j < 32; ++j)
            sum += weights[i][j] * x[j];
        out[i] = sum;
    }
}
```

在指针确实不重叠时使用 `restrict`。允许输出和输入重叠的函数必须能读到前面各行刚刚写入的值。8 行 32 列的展开测试中，带 `restrict` 时只生成 32 次 `vset`。取消它后生成了 256 次，这笔额外工作保留了别名语义。

1. Mcasm 通过 LLVM 的目标变换信息接口（TTI）声明可用输入容量、乘加归约成本、访存成本和展开偏好。对显式指定 26.3 的速度优化构建，256 个分数槽按 8 组、每组 32 个 i32 建模。槽是调用者保存的临时输入。普通 C 内存布局、浮点寄存器和调用 ABI 均未改变。
2. LLVM 的 LoopVectorize 产生向量乘法和 `llvm.vector.reduce.add`。LoopUnroll 决定是否展开。向量化之后，后端还安排 LLVM 自带的 SimpleLoopUnswitch、SimplifyCFG、EarlyCSE 和 LICM，让常量分支和无冲突的重复读取有机会在行循环外处理。没有新增负责匹配 C 循环的优化 pass。
3. 现有的指令选择前准备 pass 在 `llvm/lib/Target/Mcasm/McasmVector.cpp` 中调用目标专用的 IR 降低逻辑。它识别的是乘法归约操作数。ScalarEvolution 给出起始地址、步长和循环上界，或证明动态字节偏移对齐到一行。常量按目标 DataLayout 读取。输入在原向量 load 的位置分解为标量读取和 `vset`，避免同时占用 32 个通用寄存器。遇到可能覆盖槽的调用，不能跨调用复用。
4. 机器指令保留真实的寄存器操作数，系数保存在每个机器函数的表里。汇编器只为仍被引用的 [`vdot` 指令](mcasm-compute.md#integer-dot-products-with-constant-coefficients)生成资源。单行直接求值，多行根据行号调度。系数表还有普通内存引用时，必须保留原静态对象。

### 整数溢出

Minecraft 的整数 provider 遇到超范围结果会失败。LLVM 的 i32 归约允许模 2³² 回绕，向量分块后即使最终数学结果在范围内，某一块也可能溢出。代码同时保存 `compute` 的结果和成功标志。仅在失败时用计分板重算当前行，成功返回零无需重算。此路径会增加包体和失败行的执行时间。不能把任意大整数数据的性能等同于有界的定点权重。

### 限制

* 固定宽度 i32、普通地址空间、可证明的常量系数、简单且对齐的 load 是主要适用条件。可变权重、易失访问和不满足条件的归约保留通用代码生成。生成 `vector.reduce.add` 不保证一定能选择 `vdot`。
* 汇编指令最多 4096 行，输入槽 0 到 255。后端对单函数的系数预算为 262144 项。当前对不同输入 SSA 值分配不同槽，不做跨生命期的槽复用。宽度超出槽容量时，LLVM 仍可分块，可能需要逐块重新装入输入。
* SLP 的最大向量因子限制为 1。目标没有通用 SIMD 写回能力。把独立 store 全部打成向量会在后端重新拆开。额外的标准循环优化也会作用到其他 26.3 速度优化函数，需要在更多实际程序上跟踪代码大小和命令数。
* `-O0`、`-O1`、按大小优化和旧版目标不主动选择这条快速路径。比较同一份普通 C 时可用 `-mllvm -mcasm-const-matrix=false` 关闭这组目标偏好和降低逻辑。示例的 `--paired` 仍用于历史手写对照。

## 26.3 真服复测

同一份 tinyGRU 预训练权重、三种编译方式、同一数据包和 JVM。构建命令见[示例](../examples/tiny_tools/README.md#用普通-c-检验-llvm-的自动点积)，逐次时间、执行顺序、输入及结果见[原始记录](compute-vector-dot-results.json)。这次用本地 LLVM、clang-mc 和 McfInterp 工作树，基线提交分别为 `7f6eb5fb979`、`7f721719f`、`43f8bed`。复现使用本页对应的 clang-mc 提交、[LLVM 2e9eee31357](https://github.com/clang-mc/llvm-project/commit/2e9eee3135777012053d7065e2cae7df2272bfc9) 和 [McfInterp 6add675](https://github.com/clang-mc/McfInterp/commit/6add675f54327ff025405d34933a062a9da5eaff)。

| 编译方式 | 单次推理中位耗时 | 逐对加速比中位数 | 开灯一次的解释器命令数 |
| --- | ---: | ---: | ---: |
| 同一份 C，关闭常量矩阵优化 | 7,183.5 ms | 1.00× | 4,052,459 |
| 手动转权重，关闭自动选取 | 564 ms | 12.48× | 285,990 |
| 同一份 C，自动选取 | 458 ms | 14.75× | 203,657 |

* 运行原版 26.3 专用服，Zulu 25.0.4，3 个可用处理器，最大堆 1728 MiB。每种实现都预热 3 次，再测 18 次。开灯、关灯、电机各重复 6 次，轮换顺序。计时区间为 `lamp_plan` 内的 `infer`，包括投影、门控和分类，不含装包、RCON 或执行世界动作。
* 每一组先计算标量耗时除以对应版本耗时，再对 18 个比值取中位数。因此不能用表中的两个独立中位耗时直接计算这个比值。自动版 18 组均快于标量版，17 组快于手写版。手写耗时除以自动耗时的逐对中位数为 1.17。自动版的 18 个样本耗时在 284 至 550 ms 之间。
* 三版的动作码和 Q10 输出逐次一致。开灯为 `11 / 538`，关灯为 `21 / 512`，电机为 `12 / 632`。参考模型还校验了动作码和输出误差。服务器正常退出，没有记录执行错误，出现 8 次跟不上目标 tick 速度的警告。计时包含机器负载波动，不代表稳定的每 tick 吞吐率。
* 命令数用 McfInterp 加载同一 SHA-256 的 ZIP，单独执行首个开灯输入，统计整个导出函数。它与服务器时间的口径不同。单独构建的普通 C 包也得到 203,657 条命令。两条非标量路径的计算范围有区别，手写版只预生成 GRU 的权重行，自动版也能处理分类头。不能用这张表推算单条指令的速度。
* 本次与早先 12.33 倍的测试使用不同的对照。这里允许内联 `dot`，三路对比共用一个包，为给静态数据留出空间去掉三版都不使用的 libmc。此前的 `--paired` 保持历史对照，不能直接拿跨轮绝对耗时算增益。

## 还没解决的成本

在 48 行、固定行宽的独立 C 样例里，宽度 13 保持原标量代码。宽度 47 使用了 5 组 8 路点积，余下的标量运算仍有 2 个静态 Spill 标记。宽度 512 需要循环装入各个分块。更多槽位、尾部成本、资源去重与通用动态矩阵都还需要分别评估。对任一新负载，先检查 TTI 和标准优化的决策，再比较实际包体和动态命令数。

## 排查优化没有发生的原因

以本仓库配套 LLVM 为准。可编译的普通 C 用例在 [run_llvm_compute_tests.py](../tests/run_llvm_compute_tests.py) 的 `test_c_constant_dot`。将其生成的输入保存为 `projection.c` 后，在临时目录执行以下命令。

```powershell
$bin = "D:/clang-mc/build/bin"
$flags = @("-target", "mcasm", "-O2", "-fdeclspec", "-Xclang-mc", "--mc-version=26.3")
& "$bin/clang.exe" @flags -S -emit-llvm projection.c -o projection.ll -Rpass=loop-vectorize -Rpass-missed=loop-vectorize -Rpass-analysis=loop-vectorize -Rpass=loop-unroll
& "$bin/clang.exe" @flags -S projection.c -o projection.mcasm -mllvm -verify-machineinstrs
& "$bin/clang.exe" @flags -flto '-###' projection.c
& "$bin/opt.exe" -mtriple=mcasm -codegen-opt-level=2 -mcasm-compute-blocks '-passes=default<O2>' -debug-pass-manager -disable-output projection.ll
& "$bin/opt.exe" -mtriple=mcasm -codegen-opt-level=2 -mcasm-compute-blocks '-passes=print<cost-model>' -cost-kind=code-size -disable-output projection.ll
```

最后两条用于检查目标和成本。重放优化时应使用目标阶段之前的位码。对已经优化过的 `projection.ll` 再运行流水线只能观察后续还有哪些变换可做。

| 现象 | 应查位置和本次发现 |
| --- | --- |
| pass 管理器打印了名称，却没有任何 missed remark | `LoopVectorize.cpp` 的 `runImpl` 在向量寄存器为零且标量交错因子小于 2 时直接返回。即使强制宽度也越不过入口。`SLPVectorizer.cpp` 和 `VectorCombine.cpp` 也有独立的零寄存器检查。 |
| 普通编译有归约，LTO 没有 | 用 `-###` 逐阶段核对目标。此版本的 `opt` 将 IR 流水线和 CodeGenOptLevel 分开设置。仅有 `default<O2>` 时，TTI 仍可见到 0 级。对同一份链接位码补上 `-codegen-opt-level=2` 后，32 路归约出现。驱动现在也把 compute 能力传到预链接、链接优化和最终生成三个阶段。 |
| `-O3` 反而丢掉归约 | 先看 `-Rpass=loop-unroll`。32 项内层循环曾在向量化之前完全展开。通过 `getUnrollingPreferences` 为可获益的标量乘加保留向量化机会，向量化后允许更大的展开预算。 |
| 向量 IR 存在，最终却大量溢出到栈 | 追踪 `ExpandReductions.cpp`、`shouldExpandReduction`、目标降低和汇编。早期版本在 192、256、512 宽度的样例各有 62 个静态 Spill 标记。补全动态行号和展开偏好后，三例均降为 0。静态标记数量不等于动态指令数。 |
| 有向量化 remark 但没有复用 | 核对输入 load 在循环内外的位置和别名关系。再看 `vset` 是否在行循环外。不能在后端绕过 LLVM 的别名和控制流结论。 |

这些声明位于 `llvm/lib/Target/Mcasm/McasmTargetMachine.cpp` 中实际使用的 `McasmTTIImpl`。同目录的 `McasmTargetTransformInfo.cpp` 未列入当前目标的 CMake 源文件。
