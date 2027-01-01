# Tiny Tools · 在 Minecraft Java 26.3 运行现成的小模型

[Textile Labs Loom Planck 300K](https://huggingface.co/textilelabs/Loom-Planck-300k) 有 **313,920 个参数**。它用自己的词表逐个生成工具名和参数。数据包验证表达式，算出整数结果，按原模型的模板回填，再让模型生成回答。你可以在看完结果后，把数字显示到八盏红石灯上。

推理全过程在原版服务器执行。游戏内入口包含输入分词、注意力、前馈层、贪心解码、计算器和输出显示。无需模组、RCON、Python 或外部推理服务。样例只做了定点转换，没有训练或微调模型。

想用一句英文开关灯，可以跳到 [tinyGRU](#lamp)。[FCtiny](#fc) 单独展示搜索工具的路由和参数生成。[矩阵测试](#matrix) 使用普通 C 的单精度运算，和模型的定点推理分开测。

## 先试 Loom

**请使用独立测试世界，四个 ZIP 每次只装一个。** 它们共享 `std:vm`、`vm_regs`、`_ll_shared`、`tiny` 和 `tiny_vector`。加载会重置 clang-mc 的 VM。单步推理可能占用主线程几秒钟，实测有 tick 落后告警。切换包前关服，不要在运行中覆盖 ZIP。

1. 在 Minecraft Java **26.3** 的测试世界启用命令。先执行 `/gamerule minecraft:max_command_sequence_length 10000000`。在专用服务器上可先从控制台设好规则后关服。仅靠默认命令链上限无法完成实测中的解码步。
2. 把 `loom-26.3.zip` 放进该世界的 `datapacks/`。源码构建产物叫 `loom.zip`。进世界或 `/reload` 后等待初始化完成，执行 `/scoreboard players get rsp vm_regs` 应看到 `16384`。首次加载包含数千个 provider，请留出时间。
3. 在主世界选择一个已加载、没有其他红石信号的空处。以下指令以 `0 100 0` 为最左灯的位置。请先靠近这里，或在独立测试世界临时执行 `/forceload add 0 0`。如果换位置，建板和确认都使用同一组坐标。

```mcfunction
/execute positioned 0 100 0 run function _ll_shared:loom_make_board
/data modify storage tiny:loom input set value "8 x 8"
/function _ll_shared:loom_ask
```

建板会先检查沿 +X 方向的 8 列，每隔两格一列，检查每列的灯位、下方电源位和再下一格的金块位。24 格必须都是空气，否则拒绝建板。仅提问可以跳过建板。

输入为一行 1–64 个可打印 ASCII 字符，去掉两端空格后不能为空，禁止 `<` 和 `>`。调用者可以看到问题、生成中的内容和最终回答。控制台也可以查下面的存储项。

```mcfunction
/data get storage tiny:loom state
/data get storage tiny:loom question
/data get storage tiny:loom tokens
/data get storage tiny:loom call
/data get storage tiny:loom value
/data get storage tiny:loom answer
```

`state` 依次为 `reading`、`decoding`、`answering` 和 `ready`。普通聊天会跳过 `answering`。`call` 和 `answer` 是可以顺序拼接的词片列表。`value` 为 `-1` 表示没有执行可接受的计算。`/function _ll_shared:loom_stop` 可以取消、清除待确认结果并释放缓存。一次只允许一轮会话，遇到 `invalid` 请检查文本。单独调用 `loom_encode` 可以只看分词，开始新输入会使上一次的确认失效。

当回答完成且你认可这次计算时执行以下命令。它直接使用计算器已经核对过格式并算出的值，**不需要再输入数字**。

```mcfunction
/execute positioned 0 100 0 run function _ll_shared:loom_confirm
```

从左到右高位在前，`8 x 8` 显示 `01000000`。每次确认只消费一个结果。灯位必须是红石灯，底座必须是金块，电源位只能是空气或红石块。先检查整排，再逐格控制电源。若为了这次测试临时强制加载了区块，结束后可执行 `/forceload remove 0 0`。

### 测过的输入与失败案例

| 提问 | 模型首轮输出 | 计算器 | 真服上的结果 |
|---|---|---:|---|
| `calculate 6 * 7` | `<tool>calc 6 * 7</tool>` | 42 | `The answer is 42. (sure)`，确认后 `00101010` |
| `15% of 840` | `<tool>calc 840 * 15 / 100</tool>` | 126 | `It's 126. (sure)`，确认后 `01111110` |
| `what is 2 + 3?` | `<tool>calc 2 * 2</tool>` | 4 | 模型选错表达式。用期望值 5 确认失败，灯板保持 126 |
| `8 x 8` | `<tool>calc 8 * 8</tool>` | 64 | `It's 64. (sure)`，普通确认后 `01000000` |
| `hello` | `Hi there.` | 无 | 无待确认操作，灯板保持 64 |

前三题有快捷入口 `loom_multiply`、`loom_percent` 和 `loom_add`，与 `loom_ask` 走同一份游戏内分词代码。答案和工具参数都由模型输出。自定义问题也可以试 `what is 3 * 4?`。换个说法可能得到不同结果。

**模型会自信地犯错。** `loom_confirm` 表示人已经审阅结果，不会判断题意。需要自动校验时，使用带期望值的 `loom_display`。下面两条命令可以在 `loom_add` 进入 `ready` 后演示拒绝错误答案。失败也会消费待确认结果。

```mcfunction
/scoreboard players set r0 vm_regs 5
/execute positioned 0 100 0 run function _ll_shared:loom_display
```

工具白名单只接受完整的 `calc a op b`，以及 `calc a * b / d`。操作数是 1–4 位十进制非负整数，运算符限 `+ - * /`，只接受整除，结果限 0–255。拒绝多余 token、除零、日期、搜索和其他动作。输出文本不能变成任意 Minecraft 命令。

<a id="lamp"></a>
## tinyGRU · 用英文控制单盏灯

[Aziz Marnissi 的 tinyGRU-esp32](https://github.com/Aziz-Marnissi/tinyGRU-esp32/tree/2e99c1d10fe77dc79611927b7743411ea5e1b476) 是 **80,974 参数**的双向 GRU，输出动作、目标和数值。它做一次意图分类，没有自回归 token 速度。使用部署版本的 `src/vocab.h` 及 `src/weights_float.h`。

换一个独立测试世界，只装 `tinygru-26.3.zip`（构建产物 `lamp.zip`）。在已加载的空位手工搭一盏灯，留出中间的空气。建好后输入文本。

```mcfunction
/setblock 0 98 0 minecraft:gold_block keep
/setblock 0 100 0 minecraft:redstone_lamp keep
/data modify storage tiny:lamp input set value "Switch on the light!"
/function _ll_shared:lamp_ask
/data get storage tiny:lamp plan
```

`11` 表示开灯，`21` 表示关灯。看完建议后确认。

```mcfunction
/execute positioned 0 100 0 run function _ll_shared:lamp_confirm
```

把输入换成 `TURN OFF the LAMP!`，再次执行 `lamp_ask` 和 `lamp_confirm`。真服分别读到 `lit=true` 和 `lit=false`。支持最多 12 个词、64 个可打印 ASCII 字符。未知词或过长输入会清空计划。`turn on the motor` 和 `set brightness to 90` 能得到其他类别，但不会改动灯。词表只有 118 项，不能把它当作通用自然语言理解器。

<a id="fc"></a>
## FCtiny 与可选的本地客户端

[Safeeq/FCtiny](https://huggingface.co/Safeeq/FCtiny) 有 **471,760 参数**。遵循[作者的解码流程](https://github.com/Safeeq008/tiny-fc-lm/blob/2b62766e6b47f59ae1d7cd577bc04ea73b1c479f/infer.py#L91-L114)，模型先决定是否搜索。选中搜索后强制输入 `web_search|query=` 的 6 个 token，再生成查询和时效参数。示例只显示调用，不发起网络搜索。`hello` 返回 `none`，`bitcoin price` 生成 `web_search|query=bitcoin|recency=any`。对应数据包是 `fctiny-26.3.zip`（构建产物 `fc.zip`）。

`play.py` 面向已经在本机运行、已开启 RCON 的私有测试服，只连接 `127.0.0.1`。它读取本机的 `server.properties`，只负责分词、逐步调用导出函数、解码与显示。每次运行前只装对应的一个包。Loom 的游戏内用法不需要这个客户端。

```powershell
$E = "examples/tiny_tools"
$D = "run/tiny-tools"
$P = "本机测试服目录/server.properties"
python "$E/play.py" fc "bitcoin price" --models "$D/models" --properties $P
python "$E/play.py" loom "8 x 8" --models "$D/models" --properties $P --display 0 100 0 64
python "$E/play.py" lamp "turn on the led" --models "$D/models" --properties $P --display 0 100 0 11
```

不传 `--display` 时只预览。最后一个参数是期望值，必须匹配预测。Loom 客户端支持最多 256 个模板 token，FCtiny 支持最多 72 个输入 token，过长序列可能耗尽剩余上下文。多个客户端不要并发使用同一 VM。

## 26.3 实测

下面是一次本机复现，处理器为 Ryzen 7 5700G，系统为 Windows x64。原版专用服使用 Zulu Java 25.0.4、`-XX:ActiveProcessorCount=3 -Xms512M -Xmx1728M`，独立超平坦世界，无在线玩家。测试使用 RCON 调用 `__declspec(dllexport)` 的函数，保留 Builder 生成的加载、静态数据和启动流程。服务端 `stopwatch` 仅覆盖 C 程序的受测区间。计时结果以微秒记账，实际读数受毫秒粒度和机器负载影响。

### Loom 的同服配对结果

两轮分别交换启动顺序。每种实现得到 2 次 `hello` 和 8 次工具调用。表中的生成速度排除首 token 和结束标志。首 token 时间包括初始化和提示词预填。整轮时间包括初次解码、计算器、结果回填、回答和两次结束标志，排除 RCON 往返、灯板确认、用户等待及客户端显示。

| 指标 | C 堆中的 K、V | 16 位置分块的 K、V |
|---|---:|---:|
| 生成工具调用，98 个后续 token | 0.470 token/s | **0.775 token/s** |
| 仅通过确认的调用，78 个后续 token | 0.424 token/s | 0.776 token/s |
| 收到计算结果后生成回答，78 个后续 token | 0.437 token/s | 0.616 token/s |
| 工具调用首 token 中位等待 | 21.33 s | 13.27 s |
| 生成完整工具调用的中位耗时 | 45.86 s | 29.73 s |
| 完整两轮问答中位耗时 | 99.23 s | **71.01 s** |

分块版 8 对问答都更快，逐对相除再取中位数为 **1.40 倍**。逐 token 的收益有波动。速率用后续 token 总数除以它们的总执行时间，分块版即 `98 / 126.455`。保留了两次答错加法的样本。服务器记录 52 次 tick 落后告警，不适合以此推断多人服延迟。

在无计时插桩的安装包里，`8 x 8` 从游戏内发起到观测到 `ready` 约 39.8 秒。这个数字包含游戏内分词、调度与状态查询，状态每 4 秒读取一次。测试用 RCON 逐灯读取了 `lit` 属性，未用图形客户端验收聊天栏的视觉效果。

### 为什么能加速

- **固定权重**。`weights.py` 从冻结的模型权重生成 `context_int_provider`。`dense.h` 把输入向量写入私有计分板 `tiny_vector`，每个输出行只需一次原生 `compute` 求值。写输入、访问内存、循环与调用仍要执行命令。tinyGRU 在同一 JVM 里交替运行两条路径，预热后 12 对都更快，逐对加速比中位数为 **12.33 倍**。普通 C 的推理耗时中位数为 5,012.5 ms，固定权重路径为 486.5 ms。
- **动态注意力**。`kv.h` 将每层历史分成 16 个位置一块，按需追加 K、V。把当前块放在 `tiny:kv s.tile`，一组固定路径就能复用到所有层。先计算查询向量和每个键的点积，再计算加权值。键的每次乘积分别保留有符号舍入，值的各块先相加再统一取整。半满的块只读有效项，滑动窗口左侧过期位置的权重清零。
- **释放**。分块版 C 堆只为注意力分数分配 2,048 个 32 位元素，历史数据仍占 NBT 空间。正常完成、取消和客户端释放都移除 `tiny:kv s`，并释放 C 缓存。真服连续四次读取分配器高水位均为 `133125`，每轮验证缓存路径消失。`tiny_vector` 是固定大小的工作区，同一目标重复覆盖。整个 VM 仍保留自己的堆。以上是短会话的验证，没对 2,048 位置满窗口做真服压力测试。
- **生成边界**。模型的主矩阵是定点格式，Loom 使用 Q12 权重和 Q10 归一化输入。转换器为两种注意力分别生成 Q7、Q10 刻度的指数表。LLVM 负责 C 控制流、寄存器分配、循环和标量算术。固定行与分块表达式来自本例的专用导出器，普通 C 尚不会自动得到这种特化。

同一个配对 ZIP 用 McfInterp 回放真服 `8 x 8` 的 49 个导出步骤，重新计算每一步并核对返回值。两条路径都执行 188,416 个固定权重行计算。总命令数 **34,109,320 → 19,437,708**，减少 43.0%。动态读堆辅助函数调用 **3,390,069 → 1,349,125**，减少 60.2%。分块的代价包括 17,296 个键点积、46,080 个分块值点积和更多向量写入。整棵表达式树只计一条 `compute` 命令，实际耗时仍需真服测量。

### 对照和局限

- 以参数总量比较能生成工具名及参数的已有模型。本次合并 Hugging Face 六个工具相关标签，去重后得到 14,382 个条目，7,697 个有 Safetensors 计数。分片、量化打包和附加分类头会干扰排序。Loom 是这次找到并跑通的最小生成式候选，未证明全网最小。[Loom Atom](https://huggingface.co/textilelabs/Loom-Atom) 只有 22,392 参数，仅判断是否需要工具。
- 主机上的定点 C 逐 token 对照原始权重。Loom 对照 Transformers 的 FP32 输出，30/30 个首轮输出、12/12 个回填回答相同。FCtiny 对照独立 NumPy FP32 实现，32/32 条相同。**这些是移植一致性数据，不能用作答题准确率。** 游戏内 ASCII 分词另测 49 条有效、7 条无效输入。主机端覆盖 5,049 条有效输入及 6 条无效输入。
- FCtiny 三轮共 6 次发出搜索请求文本，33 个后续 token 用了 38.074 秒，约 **0.867 token/s**。路由和强制前缀的开销计入首 token 等待，不计入解码速度。两种模型的词表、工具格式和工作量不同。

<a id="matrix"></a>
## 单精度矩阵乘法

`matrix.c` 是普通 C 的三重循环。输入 B 已转置，转置和初始化在计时外。两组浮点输入是相同整数的 1/8，点积结果为整数点积的 1/64，在样本范围内都可精确表示。`int32` 行给出用相同整数直接相乘的参照，省略最后的比例换算。

| 方阵 | 软件 float | 原生 float | float 加速比 | int32 | 软件 / 原生 float 命令数 |
|---|---:|---:|---:|---:|---:|
| 4×4 | 27 ms | 4.5 ms | 6.00× | 2.4375 ms | 23,475 / 1,526 |
| 8×8 | 120 ms | 20 ms | 6.00× | 14.5 ms | 186,461 / 8,742 |
| 16×16 | 882 ms | 110 ms | 8.02× | 83 ms | 1,572,111 / 60,806 |

全部使用 `-O2 -ffp-contract=off`，软件对照额外传 `-mllvm -mcasm-compute-f32=false`。每组先跑一次单次预热和一次批量预热，再以随机顺序测 9 轮。小矩阵做批量平均，表中是批次总时长除以次数后的中位数。时间包含内核调用与循环，不含结果校验。命令数是 McfInterp 单次执行的整数计数，包含包装、计时命令和校验。三组实现的 1,008 个输出单元全部通过逐项核对，真服每批核对校验和并抽查元素。

## 从源码复现

测试使用 [clang-mc 82a7d8321](https://github.com/clang-mc/clang-mc/commit/82a7d83219b1a7325e52ae416ae5c2e528f07e1e)、[LLVM 7f6eb5fb9](https://github.com/clang-mc/llvm-project/commit/7f6eb5fb97991f9398baec7c4af4ea02fb1fd1ed) 和 [McfInterp 43f8bed1](https://github.com/clang-mc/McfInterp/commit/43f8bed1321a481b79e5e08dd1da53b78f756c49)。将示例放在此工具链源码树的 `examples/tiny_tools/` 下。下列 PowerShell 命令均从仓库根执行。准备好项目自己的 `build/bin/clang`、`llvm-link`、`opt` 和 `llc` 后，按仓库规则刷新运行库与打包工具。

```powershell
Push-Location src/resources
bash ./build_libc.sh
bash ./build_crt.sh
Pop-Location
xmake

$E = "examples/tiny_tools"
$D = "run/tiny-tools"
$env:MCFINTERP_DIR = (Resolve-Path ../McfInterp).Path
$env:PYTHONUTF8 = "1"
$env:OMP_NUM_THREADS = "1"
$env:OPENBLAS_NUM_THREADS = "1"
python -m pip install numpy==2.2.1 tokenizers==0.22.2 safetensors==0.7.0
```

本机使用 Python 3.13。完整 FP32 对照额外使用 PyTorch 2.11.0 和 Transformers 5.9.0。用本机 C 编译器执行主机对照，`--cc` 必须指向能编译本机可执行文件的 clang。模型资产由 `weights.py` 首次按需下载，固定上游提交与 SHA‑256，命中缓存后无需重新下载。它只读取数据，拒绝不匹配文件。下载及测试请勿使用 `python -O`。

```powershell
python -m pip install torch==2.11.0 transformers==5.9.0
python "$E/loom_check.py" --models "$D/models" --out "$D/host" --cc clang
python "$E/host_check.py" --models "$D/models" --out "$D/host" --cc clang

python "$E/build.py" loom   --out "$D/loom"   --models "$D/models" --providers --kv-tiles
python "$E/build.py" lamp   --out "$D/lamp"   --models "$D/models" --providers
python "$E/build.py" fc     --out "$D/fc"     --models "$D/models" --providers
python "$E/build.py" matrix --out "$D/matrix"
```

### 测试正式包和计时包

`--jar` 指向已备好的原版 26.3 服务端，`--eula` 指向自己已接受的协议文件。示例测试只在临时目录启动独立回环服务器，结束时清理测试世界。每个 `--label` 产生对应的 JSON 与日志。测试耗时较长，建议顺序执行。以下的 `$S` 是 PowerShell 参数数组。

```powershell
$S = @("--java","java","--jar","本机路径/server-26.3.jar","--eula","run/server/eula.txt","--ram","1728")
python "$E/test_input.py" "$D/loom/loom.zip" --models "$D/models" --out "$D/bpe" --label bpe --cc clang @S
python "$E/test_demo.py" "$D/loom/loom.zip" --out "$D/loom" --label scheduled @S
foreach ($model in "loom","lamp","fc") {
    python "$E/test_play.py" "$D/$model/$model.zip" --model $model --models "$D/models" --out "$D/$model" --label cli @S
}
python "$E/bench_matrix.py" "$D/matrix/matrix.zip" --out "$D/matrix" --label offline
python "$E/bench_matrix.py" "$D/matrix/matrix.zip" --out "$D/matrix" --label live --rounds 9 @S

python "$E/build.py" loom --bench --providers --kv-tiles --paired --models "$D/models" --out "$D/paired"
python "$E/bench_loom.py" "$D/paired/loom.zip" --models "$D/models" --reference "$D/host/loom_check.json" --out "$D/paired" --label live --rounds 2 @S
python "$E/profile_loom.py" "$D/paired/loom.zip" --trace "$D/paired/live.json" --out "$D/paired" --label heap
python "$E/profile_loom.py" "$D/paired/loom.zip" --trace "$D/paired/live.json" --out "$D/paired" --label tiles --tiles

python "$E/build.py" lamp --bench --providers --paired --models "$D/models" --out "$D/gru-pair"
python "$E/bench_lamp.py" "$D/gru-pair/lamp.zip" --models "$D/models" --out "$D/gru-pair" --label live --rounds 6 --paired @S
python "$E/build.py" fc --bench --providers --models "$D/models" --out "$D/fc-bench"
python "$E/bench_fc.py" "$D/fc-bench/fc.zip" --models "$D/models" --out "$D/fc-bench" --label live --rounds 3 @S
```

`build.py` 在 ZIP 里补充数据驱动的行表达式和许可说明。安装与计时请使用生成的 **ZIP**，中间的 `pack/` 目录不含这些附加资源。`--paired` 版本由同一 JVM 内的导出函数切换后端，不能与正式包同时安装。`profile_loom.py` 要求 ZIP 哈希与真服记录完全匹配。测新的构建时，先用相同的包生成新的真服记录。

## 来源与许可

- [Loom Planck 300K 的固定修订](https://huggingface.co/textilelabs/Loom-Planck-300k/tree/1b46b5c85c699ba53205cfb6e44b4bcda4104cc4)。数据包附带 Textile Labs 的 MIT 许可及 `ATTRIBUTION.md`，再分发需保留署名。
- [FCtiny 的固定修订](https://huggingface.co/Safeeq/FCtiny/tree/93c6960a55cb1daa361ffb3b228341e0f6c2843b) 和[对应参考代码](https://github.com/Safeeq008/tiny-fc-lm/tree/2b62766e6b47f59ae1d7cd577bc04ea73b1c479f)。包中附带参考项目的 MIT 许可。
- [tinyGRU-esp32 的固定修订](https://github.com/Aziz-Marnissi/tinyGRU-esp32/tree/2e99c1d10fe77dc79611927b7743411ea5e1b476)。上游 README 标示 MIT，包中标出作者、权重来源和转换说明。
- clang-mc 的许可及第三方说明随数据包置于 `notices/`。服务端、世界存档、RCON 密钥及本地配置不随示例分发。

### 用普通 C 检验 LLVM 的自动点积

`lamp.c` 默认允许 LLVM 内联普通 C 的 `dot`。同时设置 `--providers --paired` 时保留原先禁止内联的标量对照。要复测 LLVM 的增益，请用配套版本的工具链在上面的 PowerShell 环境中运行以下命令。

```powershell
python "$E/build.py" lamp --bench --compare-compiler --models "$D/models" --out "$D/gru-compiler"
python "$E/bench_lamp.py" "$D/gru-compiler/lamp.zip" --models "$D/models" --out "$D/gru-compiler" --compare-compiler --label live --rounds 6 @S
```

三种实现共用一个 26.3 进程和一份数据包。`scalar` 与 `auto` 编译相同的 C 源码，前者关闭常量矩阵优化。`manual` 使用已有的手工权重转换和 `dense.h`。每版先跑三次预热，再轮换顺序执行开灯、关灯和电机请求，每轮三组。这里仅测推理，不执行方块操作。脚本要求三版动作与参考模型一致且定点输出逐次相同。逐次耗时与逐对加速比写进 `live.json`。详见[优化条件、成本和实测数据](../../docs/compute-vector-dot.md)。
