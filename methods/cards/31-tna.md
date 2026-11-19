# 转移网络分析 TNA／FTNA

方法编号：`31-tna`。方法族：时序与网络。

整理深度：教程＋原始论文＋官方仓库核对，尚未运行复现。本卡为方法梳理与后续skill设计依据，未实现或验证执行器。

## 适用问题与分析单位

以事件／状态为节点，研究转移关系、结构差异和不确定性；可拓展频次网络与混合转移群体。

分析单位：完整学习序列及独立学生／小组，网络节点不是学生。

## 最小数据契约

- sequence_id
- state
- order/time
- group及独立unit_id按需要
- 状态字典

字段名是语义约定，可映射用户实际列名；字段齐全不等于满足样本、测量和识别条件。

## 应向用户追问

- 需要条件转移概率，还是观察频次／强度？
- 相邻、跳转、重复状态和会话边界怎样定义？
- 分组是既有条件还是拟合的潜在转移类型？

通用的抽样结构、缺失和交付需求见[共同分析规范](../共同分析规范.md)。按已知信息跳过已回答问题，每轮优先追问影响方法选择的1—3项。

## 建议分析流程

1. 核查状态和序列，禁止跨对象／会话生成假转移。
2. 按目标建立概率TNA或频次FTNA，明确分母、暴露量和自环。
3. 计算适用的边、中心性与模式，使用一致布局比较。
4. 按独立单位做bootstrap／置换并核可交换性；需要混合Markov聚类时另做模型选择与分类评价。

## 质量评价与敏感性

- 概率、频次和不同归一化不可混称。
- 边显著性、中心性稳定性与组间差异是不同问题。
- 稀疏状态、序列长度和样本不均影响比较；检验单位不能退化为独立边或日志行。

## 交付内容

- 状态及序列契约
- 转移矩阵与网络图
- 不确定性／组间检验
- 版本与参数、可选类型结果

同时保留样本口径、参数、随机种子（如适用）、软件版本和局限；共同报告要求见[规范](../共同分析规范.md)。

## 解释边界与转接

有向转移不等于因果。FTNA避免概率模型约束，但观察频次仍受暴露量影响。聚类TNA不等于网络社区发现。

- 社会行动者的时间关系→15-temporal-network
- 流程符合性→12-process-mining
- 全路径→07-sequence

## 实现线索与来源

- R: tna；本次仓库DESCRIPTION为1.3.1，提交见来源索引

- [C15] Advanced learning analytics methods - 15  Mapping Relational Dynamics with Transition Network Analysis: A Primer and Tutorial：[原始来源](https://lamethods.org/book2/chapters/ch15-tna/ch15-tna.html)
- [C16] Advanced learning analytics methods - 16  Capturing The Breadth and Dynamics of the Temporal Processes with Frequency Transition Network Analysis: A Primer and Tutorial：[原始来源](https://lamethods.org/book2/chapters/ch16-ftna/ch16-ftna.html)
- [C17] Advanced learning analytics methods - 17  Mining Patterns and Clusters with Transition Network Analysis: A Heterogeneity Approach：[原始来源](https://lamethods.org/book2/chapters/ch17-tna-clusters/ch17-tna-clusters.html)
- [TNA] Tikka et al. 2025，tna 软件包方法论文：[原始来源](https://doi.org/10.1177/01466216251348840)
- [TNA-REPO] tna 原作者仓库快照；具体提交见 COMMIT.txt：[原始来源](https://github.com/sonsoleslp/tna)

方法定义与实现线索取自以上材料；追问顺序、数据契约、推荐流程和交付结构是本项目的设计综合，并非原书逐字规范。软件名称只表示候选实现，不代表已安装或运行通过。

## 来源核对记录

- **C15 §4—5**介绍概率转移网络；**C16 §2—5**区分频次FTNA及其归一化；**C17 §3**是混合Markov等转移异质性路线，不是对网络节点做社区发现。
- 本次官方快照提交为 `a7638bfa90ddf85e752199a3a01f1598d8f62311`，`DESCRIPTION` 为 **1.3.1**。`R/bootstrap.R` 中 `bootstrap.tna()` 默认 `method="stability"`，按相对于原始边权的乘法一致性范围计算；`method="threshold"`使用指定阈值。二者不能笼统解释为同一个“边是否非零”的检验。默认值是版本事实，不是本项目推荐参数。
- 同文件按输入序列行重抽样。如果一名学生贡献多会话、或会话嵌套小组，这个默认重抽样单位未必匹配独立单位，必须另设计聚类／分层方案。
- `R/permutation.R` 与 `man/permutation_test.Rd` 是组间置换实现的后续核对入口。需要先说明可交换单位和比较统计量，再决定是否可用默认函数。
- 执行前应固定概率分母、初始／终止状态、自环、频次暴露量、稀疏状态处理以及剪枝是展示还是模型变更；不能只保存最终网络PNG。
