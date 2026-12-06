# OR Core pipeline 交接说明

给接手的 agent。读完这一页就能继续干活，细节再看 `tools/README.md` 和各脚本开头的注释。

通用版（不依赖本仓库、可用于全库）已打包成 skill：`skills/lean-core-builder/`。新接手的 agent 优先用那一份，本页记录的是 OR 上的过程和现状。

## 1. 要做什么

Prove2Me 平台上每个项目都自己重写一遍基础定义（随机矩阵、平稳分布、Nash 均衡……）。目标是从全库里挑出一个干净的 Core：500 到 1000 个最值得复用的定义和定理。

用户的要求：

- 现在在 OR 子集（本仓库，43,679 个定理文件，11,265 个定义文件，1,981 篇 work）上把流程写好，之后用户会给全平台约 1M 条的库，流程要能直接跑。
- 可用的信号：tag（`tags.json`），以及用各 mission 的 goal 和 milestone 定理做种子的 PageRank。
- 最后每一个入选项都要由 agent 自己逐个审一遍。
- Core 的单位是**整个已有的定义文件**，没错误就原样复用，不要逐个定义重写或抽取。一个文件里有很多定义没关系。
- 不强求全部 Lean 编译通过。
- Core 应该分层（上层定义引用下层定义）。

## 2. 现状

| 阶段 | 状态 |
|---|---|
| 1 到 5（排序、找副本、合并概念、挑选、生成草稿） | 在 OR 上跑通，结果见 `draft.md` |
| 6（Lean 检查等价） | 只跑了 Markov Chain 的 4 个概念，36 条里 25 条成立。全部 1,518 条没跑 |
| 7（逐个审） | 脚本写好，没跑过，没审过 |
| 8（输出 submission） | 脚本写好，没跑过 |

本目录下的 `README.md`、`layers.json`、`envs/` 还是更早一版的产物（只收逐字相同的副本，85 个定义，commit `b57be5925`）。`tools/hand.py`、`tools/curate.json`、`tools/rungs.py` 也只属于那一版。新流程的产物目前只有 `draft.md`。

分支：`claude/charming-hamilton-asdu2u`。没有开 PR，用户没要求就不要开。

## 3. 流程

从仓库根目录运行。`S` 是临时目录，`P` 是 Lean 工程（见第 7 节）。

```bash
submissions/orcore-layers/tools/run.sh draft S P 300 80
```

```bash
submissions/orcore-layers/tools/run.sh final S P submissions/orcore-layers
```

`draft` 依次跑阶段 1 到 7 的前半（生成审查表），`final` 读审查结论后重跑 5、6 并输出。只想跑不需要 Lean 的部分，就按 `run.sh` 里的顺序手动执行到 `build.py` 为止，OR 上总共几分钟。

| 阶段 | 脚本 | 做什么 | 输出 |
|---|---|---|---|
| 1 排序 | `rank.py` | 读 import 图、`seeds.json`、`milestones.json`。种子是每篇 work 的 goal 和 milestone 定理 | `S/rank.pkl`：`ch`（import 边）、`work_seeds`、`users`、`out` |
| 1 排序 | `shape.py` | 解析每个定义文件里的每个声明 | `S/layer/raw.pkl`：`decls[(模块, 名字)]` |
| 1 排序 | `ref.py` | 把图细化到声明：定理指向它正文里写到的定义，定义指向它写到的定义。算每个声明被几篇 work 用到，以及 PageRank（每篇 work 重启质量相同，阻尼 0.85） | `S/layer/dwork.pkl`：`dw`、`pr`、`tpr` |
| 2 副本 | `norm.py`、`clus.py` | 定义的 shape：局部名字按出现顺序重命名，类型变量抽象，引用换成目标的 shape。shape 相同就是逐字副本。层数：只依赖 Mathlib 为 0，否则 1 加上所引用的最高层 | `norm.pkl`、`clus.pkl` |
| 3 概念 | `concept.py` | 参数类型相同且名字词干相同的 shape 合成一个概念候选（如 `IsStationary`、`IsStationaryDist`）。这只是提议，是否真等价由 Lean 判定。同时从 tag 得出主题：至少 8 篇 work 带的 tag | `concepts.pkl` |
| 4 挑选 | `select.py` | 一张全局表（按 PageRank，占 40%）和每个主题一张表（按该主题的 work 数，占 60%）轮流取。定义要求至少 3 篇 work 用到。定理要求已证明且在至少 3 篇 work 的依赖锥里。单个项目最多占 8% | `sel.pkl` |
| 5 草稿 | `build.py` | 每个入选概念采用一份已有定义，它所在文件整个进 Core。有多份副本时，选文件里入选概念多且共用内容占比高的那份。其他每份副本生成一条等价 `副本 ↔ 采用的那份` | `S/layer/run/plan.pkl` |
| 6 Lean | `emit.py`、`check.sh`、`verdict.py` | 每条等价依次试 `Iff.rfl`、展开后 `tauto`、`simp_all`、`simp`。成立的副本才算属于这个概念 | `Bridges/B*.lean`、`out/*.log`、`verdict.pkl` |
| 7 审查 | `review.py` | `sheet` 生成每个候选一条的审查表。审查者在 `review.txt` 里每个候选写一行 `<id> <keep\|drop\|rename:新名字> <一句理由>`。`read` 在有候选没结论时报错 | `review/*.md`、`S/layer/review.json` |
| 8 输出 | `assemble.py` | 写 `layers.json` 和成立的等价定理文件 | submission 目录 |

## 4. OR 上的数字

- 90,731 个声明，70,030 个能从种子到达，被 3 篇以上 work 用到的只有 659 个，8 篇以上 143 个。
- 概念候选 59,731 个，3 篇以上 work 用到的 1,019 个（按层 661 / 217 / 67 / 38 / 36）。
- 主题 105 个（dynamic-programming 86 篇，probability 64，linear-programming 58，markov-chain 27）。
- 挑了 300 个定义和 80 个定理。300 个定义落在 231 个文件里，其中 189 个文件只因为一个定义入选。
- 231 个文件共 2,804 个声明：入选的 300 个，跟着文件进来的 2,504 个。跟着进来的里面，被 3 篇以上用到的 176 个，恰好 2 篇的 181 个，最多 1 篇的 2,147 个。
- 300 个入选定义中 129 个是"采用的这一份自己被用到不足 3 篇"，重要性来自别的文件里的副本。
- 209 个入选概念在别处有副本，共 1,518 条等价待检查。

## 5. 已经走过的弯路，不要再走

1. **只收逐字相同的副本。** 结果 85 个定义里第 0 层 78 个，第 1 层 6 个，第 2 层 1 个，用户指出比例明显不对。原因：上层概念每个文件写法都不同（平稳分布 51 个文件 46 种写法），逐字比对合不起来。所以才有阶段 3 的概念合并。
2. **按文件算"被多少 work 用到"。** 一个文件被 import，里面所有声明都算被用到，数字虚高。现在按声明算（`ref.py`）。
3. **把入选定义抄到新的 Core 命名空间里。** 用户否决："为啥要提取"。现在不写任何新定义。
4. **只采用单个声明。** 用户否决：没错误就复用整个文件。
5. **选文件时只看"包含多少入选概念"。** 会选中一个 557 个声明的杂货文件。现在乘上"文件里被 3 篇以上用到的声明占比"。
6. **拿用户点名的 Markov Chain 当试点。** 用户要求重要概念必须由数据（PageRank、tag）自己找出来。

## 6. 已知问题

按重要程度排：

1. **Core 内部有重复。** 例：随机矩阵采用了 `BlackwellDiscreteDP.NearOne.IsMarkovMatrix`，而同样进了 Core 的 `Def_mm_basic` 里有自己的 `IsStochastic`。`MarkovMixing.IsDist` 和 `AGT.IsLottery` 同理。原因是 `build.py` 的贪心按文件得分先后分配。应该改成：一个概念如果在已进 Core 的文件里有副本，就用那一份。
2. **Core 没有真正分层。** 层数只是按文本引用算出来的（现在 257 / 35 / 8）。每个文件引用的是它自己的下层定义，不是 Core 里那一份。
3. **写法不同的等价自动证不了。** 例：不可约有"存在 t 使 P^t(x,y) > 0"和"沿正概率边可达"两种写法，8 条只成立 1 条，需要手写引理。流程不会写引理。
4. **不同数学对象没有合并。** 有限状态、可数状态（`HasSum`）、一般状态空间（kernel、measure）的 Markov 链是三套定义。27 篇 markov-chain 的 work 有 15 篇没用到任何入选概念。
5. **入选项里有垃圾，逐个审时要删。** 已看到的：12 个按名字合并的 `Standing` 假设包；名字不相关的通用小工具（`mass`、`SumOver`、`xSum`）；项目参数（`c`、`p`、`alpha`、`beta`、`Theta`、`sigma`）；名叫 `frobNorm` 但内容是平方和；`eucNorm` 概念里混进了 `l1`；Mathlib 已有的（`stdSimplex`、行随机矩阵）。
6. **定理没有去重。** 只挑了被 3 篇以上 work 共用的定理文件，没检查不同文件里陈述相同的定理。
7. **231 个文件里 102 个没编译过。** 用户说不强求，但没编译过就不能说"没错误"。
8. 上一版手写的引理没有带进新流程。

## 7. Lean 环境

Lean 4.33.1，Mathlib rev `0df444a360eaa60ab8c11dca51a86af692955474`。工程 `P` 不在仓库里，需要重建：

- `lean-toolchain` 写 `leanprover/lean4:v4.33.1`。
- `lakefile.toml` 里 require 上面那个 rev 的 mathlib，声明四个 `lean_lib`：`ORCore`、`Definitions`、`Theorems`、`Solutions`。
- `lake exe cache get` 取 Mathlib 缓存。
- 把 `envs/0df444a/Definitions/*.lean` 逐个软链接到 `P/Definitions/`。
- `emit.py` 会建 `P/Bridges/`。

注意：

- 机器重启后第一次调用 `lean` 要 2 分钟左右，别设太短的超时。
- `lake build` 每分钟 27 到 45 个模块。`.lake` 目录约 34G。
- 等价证明里每个 tactic 后面有 `trace "TAG_<概念>_<序号>_p<第几个 tactic>"`，`verdict.py` 靠日志里单独成行的 TAG 判断是哪个 tactic 成功的。

## 8. 放到 1M 全库前要改的

- `ref.py`、`shape.py` 里写死了 `ROOT = Path('envs/0df444a')`，`rank.py` 写死了 `ENV = '0df444a'` 并依赖 `benchmark/or_bench.py` 读图。换库要改这几处。
- `tags.json` 的格式：`{"tags": {item id: [tag, ...]}}`，以 `p2o-` 开头的是管理用 tag，流程里已忽略。全库要有同样格式的文件。
- 主题门槛（8 篇 work）、入选门槛（3 篇 work）、项目上限（8%）都是按 OR 的规模定的，全库要重新看分布再定。
- 阶段 1 到 5 是纯文本处理，量大了也只是线性变慢。Lean 只需要编译入选概念的副本所在文件，不需要编译全库。

## 9. 建议的下一步

1. 修第 6 节的问题 1（Core 内部重复），改动只在 `build.py` 选副本那一段。
2. 在 OR 上跑完阶段 6 的全部 1,518 条，看通过率，以及按名字合并错了多少。
3. 逐个审 300 个定义和 80 个定理，写 `review.txt`，跑 `final`，替换本目录下旧版的产物。
4. 再处理分层和手写引理。
