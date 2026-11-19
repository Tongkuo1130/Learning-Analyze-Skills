# 学习分析方法首轮运行验证

2026-11-12 的首轮验证覆盖 9 个方法。2026-11-13 的[公开数据验证](open-data.md)运行了其余 38 个方法，并补跑 TNA、FTNA 及递归分析的 R 包。四个路由情境已完成独立前测，覆盖同期改革、指定转移计数、多维联合复现和知识点掌握诊断。

| 方法入口 | 实际执行 | 数值验证 |
|---|---|---|
| [TNA](../../skills/la-tna/SKILL.md) | 运行 2,000 条协作调节序列，得到 9 个状态、25,533 次有效相邻转移 | 教程展示的 27 个条件概率和 9 个初始概率均在展示精度内吻合 |
| [FTNA](../../skills/la-ftna/SKILL.md) | 用相同序列计算原始转移计数 | 教程展示的 27 个计数逐项精确吻合，9 个初始概率在展示精度内吻合 |
| [RQA](../../skills/la-rqa/SKILL.md) | 计算 111 周胜任预期序列的自复现 | 手算样例 RR 20%、DET 100%、LAM 0%，程序一致 |
| [CRQA](../../skills/la-crqa/SKILL.md) | 计算同一学生的胜任预期与潜在收益序列的交叉复现 | 手算移位样例 RR 25%，矩阵的正偏移对角线恰好匹配三次 |
| [MdRQA](../../skills/la-mdrqa/SKILL.md) | 计算 111 周三个指标的联合复现并比较三个半径 | 联合状态及延迟嵌入通过手算样例。实测复现矩阵 12,321 格通过第二种距离计算逐格校验 |
| [长记忆与 Whittle 估计](../../skills/la-long-memory/SKILL.md) | 按第 21 章对 111 周动机分数拟合、触及边界后差分再估计 | 网格最大值回到边界 α=1.000000，原章 R 优化结果为 1.000066，差值在教程优化容差 0.0001 内 |
| [描述探索](../../skills/la-eda/SKILL.md)、[相关分析](../../skills/la-correlation/SKILL.md)、[线性回归](../../skills/la-linear-regression/SKILL.md) | 对课程日志和成绩示例的 285 行计算描述量、Pearson 相关与简单 OLS | NumPy 或 pandas 的成绩均值、相关系数和回归系数与 Python 标准库交叉核验通过 |

## 口径与结果

- **TNA 与 FTNA**。每行是一条原始序列，每列是一个有序状态位置。计入自环，任一端缺失时跳过该对，按行隔离序列。以 `adapt → consensus` 为例，FTNA 为 243 次，TNA 的条件概率为 0.477407，源状态有效出边 509 次。生成了完整的两个 9×9 矩阵。核对范围为两章印出的各三行和全部初始概率。中心性、缩放、重抽样和组间检验本轮未跑。来源为[第 15 章 TNA](https://lamethods.org/book2/chapters/ch15-tna/ch15-tna.html)、[第 16 章 FTNA](https://lamethods.org/book2/chapters/ch16-ftna/ch16-ftna.html)及[归档 tna 数据](https://github.com/sonsoleslp/tna/blob/a7638bfa90ddf85e752199a3a01f1598d8f62311/data/group_regulation.rda)。
- **RQA、CRQA 与 MdRQA**。使用同一学生 111 个等间隔周次。各变量按自身样本均值和标准差标准化，比较相对水平，采用欧氏距离及 ≤ 半径，实测样例不增加延迟副本。自复现排除主对角线，交叉复现保留同时比较。对角和垂直最小线长均为 2。半径为 0.75 时，三种分析的 RR 分别为 47.98%、55.47%、13.27%。MdRQA 的 RR 随半径从 0.50 调至 1.00 由 4.46% 增至 17.26%。这是参数敏感性示范，分析单位只有一人。归档的 `ORIGAMI_data.xlsx` 存的是已汇总的指标，本轮实测使用含原始周次的 `Motivation.xlsx`。来源见[动机数据的原章说明](../method-source-packs/35-long-memory.md)。
- **Whittle**。按原章定义动机分数及频域目标函数，复现其差分分支，并用间距为 0.0001 的网格估计。两阶段都触及搜索边界，现有结果适合核对算法，长记忆推断仍需与短记忆、趋势和结构变化等模型比较。见[第 21 章](https://lamethods.org/book2/chapters/ch21-mle/ch21-mle.html)。
- **基础统计**。以 `lms.csv` 的 285 行为示例，成绩均值为 68.6222，活跃天数和成绩的 Pearson r 为 0.4186，简单 OLS 斜率为 0.8930。验证范围为核心统计量和系数。表中缺少可用于确认独立单位的标识，本轮仅报告示例计算。

## 运行与范围

已用 Python 3.12.14、NumPy 2.3.5、pandas 3.0.1 运行。读取工作簿还需要 openpyxl。用以下命令重跑，脚本会核对基准并输出 JSON。

```powershell
python -X utf8 research/validation/run-pilot.py
```

首轮采用独立 Python 计算核对核心结果。后续已经用 R `tna` 和 `crqa` 交叉核验对应结果，见[公开数据验证](open-data.md)。MdRQA 原作者旧实现和论文数值仍待复现。各入口可从项目内按路径读取，Codex 的自动发现尚未验证。

[验证程序](run-pilot.py) · [本次输出](pilot-results.json)
