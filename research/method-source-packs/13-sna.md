# 社会网络分析 SNA · 阅读笔记

## 方法与实操要点

- 先定义节点集合和边的含义。回复边可有方向，讨论共现边可无向。明确重复互动是否汇总为权重、是否计自环、是否保留孤立参与者。
- 有向简单图且排除自环时，密度是边数除以 n(n−1)。度数计边条数，强度累计权重。介数若使用权重作为路径长度，应明确怎样把互动强度转成距离。
- 报告节点、边和可能的互动范围。比较班级时统一边的定义、观察窗口与名册纳入。公开论坛案例同时核对了 445 个节点和 1,936 条有向边。

## 原文定位

- §2.3 构边，§3.1、§3.3–3.4 密度、简化和中心性。[Learning analytics methods and tutorials - 15  Social Network Analysis: A primer, a guide and a tutorial in R](https://lamethods.org/book1/chapters/ch15-sna/ch15-sna.html)
- [igraph 权重与介数](https://r.igraph.org/reference/betweenness.html)
- [igraph 密度](https://r.igraph.org/reference/edge_density.html)

[对应方法卡](../../methods/cards/13-sna.md) · [运行验证](../validation/open-data.md)
