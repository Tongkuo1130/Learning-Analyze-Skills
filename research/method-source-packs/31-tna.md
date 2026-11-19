# 转移网络分析 TNA／FTNA · 阅读笔记

## 方法与实操要点

- 按序列 ID 和有效顺序数相邻状态对。FTNA 边权为原始转移次数，TNA 边权按对应起始状态的出边次数归一。若从 A 一共出发 10 次、其中 4 次到 B，FTNA 为 4，TNA 为 0.40。
- 先约定跨会话、连续同态、自环、缺失以及起始状态分布的处理。组间比较频次时还需检查暴露机会，转移概率必须保存其分母。
- `tna` 1.3.1 的 bootstrap 默认按序列行抽样，稳定性选项与阈值选项含义不同。若同一学生有多个会话，依据实际独立单位重抽样。项目用两张完整矩阵交叉核验了 TNA 和 FTNA。

## 原文定位

- §4–5 概率与建模。[Advanced learning analytics methods - 15  Mapping Relational Dynamics with Transition Network Analysis: A Primer and Tutorial](https://lamethods.org/book2/chapters/ch15-tna/ch15-tna.html)
- §2–5 频次和归一化。[Advanced learning analytics methods - 16  Capturing The Breadth and Dynamics of the Temporal Processes with Frequency Transition Network Analysis: A Primer and Tutorial](https://lamethods.org/book2/chapters/ch16-ftna/ch16-ftna.html)
- §3 转移异质性。[Advanced learning analytics methods - 17  Mining Patterns and Clusters with Transition Network Analysis: A Heterogeneity Approach](https://lamethods.org/book2/chapters/ch17-tna-clusters/ch17-tna-clusters.html)
- 软件版本 1.3.1 的源码与函数文档。[tna 作者仓库的归档提交](https://github.com/sonsoleslp/tna/tree/a7638bfa90ddf85e752199a3a01f1598d8f62311)

### 延伸阅读

- [Tikka et al. 2025，tna 软件包方法论文](https://doi.org/10.1177/01466216251348840)

[对应方法卡](../../methods/cards/31-tna.md) · [运行验证](../validation/open-data.md)
