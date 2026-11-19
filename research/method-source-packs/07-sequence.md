# 整体序列分析 · 阅读笔记

## 方法与实操要点

- 先定义序列对象、状态字典和时间轴。等长的周状态与只保留事件先后的点击序列回答不同问题。区分内部缺失、填充位和真实未活动状态。
- 完整轨迹距离取决于时间对齐和代价。Optimal Matching 用替换、插入和删除代价衡量差异。要保留同一周发生的差异时，可以比较按位置对齐的方案。
- 用序列图、代表轨迹和簇内差异解释结果。对状态合并、时间粒度和代价做敏感性检查。重抽样按学习者或其他独立单位。

## 原文定位

- §3.1.1–3.1.8 序列定义与距离，§4.3 和 §4.6 案例。[Learning analytics methods and tutorials - 10  Sequence Analysis in Education: Principles, Technique, and Tutorial with R](https://lamethods.org/book1/chapters/ch10-sequence-analysis/ch10-seq.html)

[对应方法卡](../../methods/cards/07-sequence.md) · [运行验证](../validation/open-data.md)
