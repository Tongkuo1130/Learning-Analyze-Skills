# 网络社区发现

方法编号：`14-community`。方法族：网络分析。

整理深度：章节级整理。本卡为方法梳理与后续skill设计依据，未实现或验证执行器。

## 适用问题与分析单位

识别学习互动网络中连接较紧密的节点群体。按相似关系位置寻找角色属于块模型等另一分支，不能直接以密集社区算法代替。

分析单位：一个有明确边界的关系网络；输出是节点社区。

## 最小数据契约

- 节点名册
- 边表或邻接矩阵
- 方向／权重定义

字段名是语义约定，可映射用户实际列名；字段齐全不等于满足样本、测量和识别条件。

## 应向用户追问

- 想发现实际关系社区，还是按行为特征分人？
- 需要互斥社区还是重叠成员？
- 有向、负权或二模网络是否需要专门算法？

通用的抽样结构、缺失和交付需求见[共同分析规范](../共同分析规范.md)。按已知信息跳过已回答问题，每轮优先追问影响方法选择的1—3项。

## 建议分析流程

1. 先核对图的方向、权重、二模属性与自环，再选适用算法。教程以有向图上的 Infomap 为例；当前 igraph 的 Louvain、Leiden 接口要求无向图，不能静默丢弃方向。
2. 比较社区数、规模与目标函数，记录随机种子。
3. 改变分辨率、算法或边采样检查稳定性。
4. 结合外部课堂编组和实际交互解释，不以图布局直接划分社区。

## 质量评价与敏感性

- 模块度高并非社区真实存在的充分证据。
- 检查分辨率效应、小社区和孤立节点。
- 报告不同运行和网络扰动下的一致性，避免只挑最好看的一次。
- 模块度是某些算法的目标／描述量，不是所有社区算法共有的优化目标；例如 Infomap 关注随机游走编码长度，Leiden还须注明采用CPM还是modularity，不能仅按跨算法模块度排名认定最优。
- 教程删除孤立节点与自环是示例处理。分析时保留被删除节点清单与原因；是否允许单节点社区及是否保留自环，取决于研究对象和算法。

## 交付内容

- 社区成员表
- 社区图与规模
- 算法、分辨率和稳定性报告

同时保留样本口径、参数、随机种子（如适用）、软件版本和局限；共同报告要求见[规范](../共同分析规范.md)。

## 解释边界与转接

社区标签不自动代表协作有效、知识同质或学习共同体；不等同于特征空间聚类。

- 特征分群→05-clustering
- 时间演变→15-temporal-network

## 实现线索与来源

- R: igraph；算法能力随图类型核对

- 2026-11-07补充本地快照：[Louvain](https://r.igraph.org/reference/cluster_louvain.html)、[Leiden](https://r.igraph.org/reference/cluster_leiden.html)。原始HTML及下载校验值位于同一目录。

- [B16] Learning analytics methods and tutorials - 16  Community Detection in Learning Networks Using R：[原始来源](https://lamethods.org/book1/chapters/ch16-community/ch16-comm.html)
- [B15] Learning analytics methods and tutorials - 15  Social Network Analysis: A primer, a guide and a tutorial in R：[原始来源](https://lamethods.org/book1/chapters/ch15-sna/ch15-sna.html)

核对定位：B16 §1（密集社区与blockmodeling区别、模块度）、§3（算法目标）、§4（有向Infomap、权重、简化和孤立节点）。现行接口核对 [Louvain 的 graph／weights／resolution](https://r.igraph.org/reference/cluster_louvain.html)及 [Leiden 的 graph／objective_function](https://r.igraph.org/reference/cluster_leiden.html)，查阅日期 2026-11-06。教程中的模块度经验值不作为显著性阈值；重叠社区、负权图、二模网络与块模型尚未形成独立执行分支。

方法定义与实现线索取自以上材料；追问顺序、数据契约、推荐流程和交付结构是本项目的设计综合，并非原书逐字规范。软件名称只表示候选实现，不代表已安装或运行通过。
