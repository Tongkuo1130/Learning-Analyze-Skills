# 学习分析方法卡目录

已按方法形成35 份离线阅读笔记与35张方法卡，并完成分工阅读和针对性核对。编号用于索引，不代表使用频率、成熟度或开发优先级。

每卡包含问题、分析单位、数据契约、用户追问、流程、质量评价、交付、解释边界及具体来源。部分分支仅完成框架整理，详见覆盖说明。已封装的入口及执行验证进度见 [skill 索引](../skills/README.md)。

- [共同分析规范](共同分析规范.md)
- [问题与数据路由](问题与数据路由.md)
- [方法到skill的拆分清单](方法到skill的拆分清单.md)
- [来源、分工与覆盖说明](来源与覆盖说明.md)
- [按方法查阅离线笔记](../research/method-source-packs/README.md)
- [机器可读登记表](registry.json)
- [原始资料库](../research/materials/README.md)

| 编号 | 方法 | 方法族 | 整理深度 |
|---|---|---|---|
| 01 | [描述统计与探索性分析](cards/01-eda.md) | 基础统计 | 章节级整理 |
| 02 | [组间差异与配对比较](cards/02-group-comparison.md) | 基础统计 | 入门章节整理，复杂设计需专题细化 |
| 03 | [相关与回归分析](cards/03-regression.md) | 基础统计 | 线性与二项Logistic模型有入门教程；计数等其他广义模型分支待补 |
| 04 | [预测建模与早期预警](cards/04-prediction.md) | 预测与分群 | 章节级整理 |
| 05 | [距离与相异度聚类](cards/05-clustering.md) | 预测与分群 | 章节级整理 |
| 06 | [模型聚类与潜在剖面分析 LPA](cards/06-lpa.md) | 预测与分群 | 章节级整理 |
| 07 | [整体序列分析](cards/07-sequence.md) | 时序与过程 | 章节级整理 |
| 08 | [频繁序列模式挖掘](cards/08-sequential-patterns.md) | 时序与过程 | 已补官方帮助；差异序列检验尚需专题文献 |
| 09 | [Markov、隐 Markov 与混合模型](cards/09-markov.md) | 时序与过程 | 章节级整理 |
| 10 | [多通道序列分析](cards/10-multichannel.md) | 时序与过程 | 章节级整理 |
| 11 | [VaSSTra：变量—状态—序列—轨迹](cards/11-vasstra.md) | 时序与过程 | 章节级整理 |
| 12 | [教育过程挖掘](cards/12-process-mining.md) | 时序与过程 | 章节级整理 |
| 13 | [社会网络分析 SNA](cards/13-sna.md) | 网络分析 | 章节级整理 |
| 14 | [网络社区发现](cards/14-community.md) | 网络分析 | 章节级整理 |
| 15 | [时间网络分析 Temporal Networks](cards/15-temporal-network.md) | 网络分析 | 章节级整理 |
| 16 | [认知网络分析 ENA](cards/16-ena.md) | 网络与话语 | 章节级整理 |
| 17 | [有序网络分析 ONA](cards/17-ona.md) | 网络与话语 | 章节级整理 |
| 18 | [文本、内容与话语分析](cards/18-text-analytics.md) | 文本分析 | 章节级整理 |
| 19 | [BERT／LLM 辅助话语编码](cards/19-automated-coding.md) | 文本分析 | 章节级整理 |
| 20 | [探索性与验证性因子分析 EFA／CFA](cards/20-factor-analysis.md) | 测量与模型 | 章节级整理 |
| 21 | [结构方程模型 SEM](cards/21-sem.md) | 测量与模型 | 章节级整理 |
| 22 | [心理网络与探索图分析 EGA](cards/22-psychological-network.md) | 网络与测量 | 章节级整理 |
| 23 | [知识追踪 KT](cards/23-knowledge-tracing.md) | 测量与学习者建模 | 专题综述整理，尚需确定首个BKT实现和独立验证案例 |
| 24 | [纵向、增长与多层模型](cards/24-longitudinal-multilevel.md) | 测量与动态模型 | 已定向读取Bates等2015原始方法论文的高斯线性混合模型结构、ML／REML、优化及诊断部分；复杂纵向分支需扩展 |
| 25 | [干预效果与因果推断](cards/25-causal.md) | 研究设计与效果评估 | 通用因果框架有原书；DID/RDD/IV等仅保留分支，不宣称完成专门整理 |
| 26 | [项目反应理论 IRT](cards/26-irt.md) | 测量与学习者建模 | 已核对 Chalmers 2012 原始论文中的模型、估计、LSAT7 示例与计分，并对照作者函数文档 |
| 27 | [认知诊断模型 CDM](cards/27-cognitive-diagnosis.md) | 测量与学习者建模 | 已核对 Ma 与 de la Torre 2020 原始论文中的二元属性框架、EM 校准、拟合、Q 矩阵与诊断示例 |
| 28 | [关联规则与频繁项集](cards/28-association.md) | 模式发现 | 已定向读取 arules 原始方法论文与作者指标文档，覆盖事务表示、挖掘约束、规则指标及冗余处理 |
| 29 | [教育资源推荐](cards/29-recommendation.md) | 推荐与决策 | 章节级整理 |
| 30 | [全局与局部可解释 AI](cards/30-xai.md) | 模型解释 | 章节级整理 |
| 31 | [转移网络分析 TNA／FTNA](cards/31-tna.md) | 时序与网络 | 教程＋原始论文＋官方仓库核对，尚未运行复现 |
| 32 | [递归量化分析 RQA／CRQA](cards/32-rqa.md) | 复现与复杂动态 | 章节级整理 |
| 33 | [多维递归量化分析 MdRQA](cards/33-mdrqa.md) | 复现与复杂动态 | 原始方法＋R教程＋crqa论文＋作者仓库；本地用户稿件未作为权威依据 |
| 34 | [个体内动态网络 VAR／uSEM](cards/34-idiographic.md) | 个体动态模型 | 章节级整理 |
| 35 | [长记忆分析与 Whittle 估计](cards/35-long-memory.md) | 个体动态模型 | 进阶章节整理，需补专门模型及模拟验证后再实现 |

审阅记录： [统计与预测](reviews/statistics_prediction.md) · [时序与过程](reviews/temporal_process.md) · [网络与文本](reviews/networks_text.md) · [主协调者](reviews/coordinator.md)。
