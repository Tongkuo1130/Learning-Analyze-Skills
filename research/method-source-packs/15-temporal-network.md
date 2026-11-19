# 时间网络分析 Temporal Networks · 阅读笔记

## 方法与实操要点

- 保留每条边的发生时间或起止区间，并注明时区与时间精度。讨论起止的最早和最晚事件，与指定发帖至最后回复的定义可能得到不同边区间。
- 快照分析按固定窗口构图，比较前明确参与名册是否随时间变化。事件路径分析要遵守边的先后顺序，聚合网络中的路径未必在实际时间上可达。
- 报告窗口宽度、窗口边界及活动持续时间假设。可用不同窗口复核结果。项目案例采用明确的七天窗口检查有向边随时间变化。

## 原文定位

- §2.1–2.2 边的时间表示与可达性，§4、§4.2.1–4.2.2 区间与动态指标。[Learning analytics methods and tutorials - 17  Temporal network analysis: Introduction, methods and analysis with R](https://lamethods.org/book1/chapters/ch17-temporal-networks/ch17-tna.html)

[对应方法卡](../../methods/cards/15-temporal-network.md) · [运行验证](../validation/open-data.md)
