# 网络社区发现 · 阅读笔记

## 方法与实操要点

- 社区发现用于找同组内连接相对紧密的节点集合。先选与有向性、正负权重和图结构相容的算法。比较算法时说明是否转为无向图、怎么汇总权重及如何处理孤立节点。
- 模块度依赖零模型和分辨率。用不同分辨率、种子或合理的边权口径比较分区稳定性，回到实际互动核对社区意义。
- Louvain、Leiden 和 Infomap 的结构目标和输入要求会不同。报告版本和设置，区分社区划分与为节点分配已知类别。

## 分析示例

在回复网络上运行社区发现前，先确认算法是否支持有向边。若转为无向加权图，明示双向边如何合并。用不同分辨率检查原来的社群是否拆分，报告稳定的成员组合和游离节点。

## 书目和章节

- §1 模块度与社区概念，§3–4 算法及案例。Learning analytics methods and tutorials - 16  Community Detection in Learning Networks Using R
- igraph Louvain 文档
- igraph Leiden 文档

### 延伸阅读

- Learning analytics methods and tutorials - 15  Social Network Analysis: A primer, a guide and a tutorial in R
