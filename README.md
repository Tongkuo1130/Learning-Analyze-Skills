# Learning Analyze Skills

学习分析方法套件

项目包含 35 张已审阅的方法卡和 47 个独立分析 skill。方法尚未确定时，可用[学习分析方法路由](skills/la-method-router/SKILL.md)，根据研究问题、研究设计和数据条件选择方法。

## 方法总览

| 类别 | 方法与 skill 入口 | 可以回答的问题 |
| --- | --- | --- |
| 统计与回归 | [描述统计与探索](skills/la-eda/SKILL.md) | 数据如何分布，有哪些缺失、异常或分组差异？ |
| 统计与回归 | [独立组比较](skills/la-independent-group-comparison/SKILL.md) | 不同学生组成的组之间，均值、比例或分布差多少？ |
| 统计与回归 | [配对比较](skills/la-paired-comparison/SKILL.md) | 同一学生前后测，或匹配观测之间，变化多大？ |
| 统计与回归 | [相关分析](skills/la-correlation/SKILL.md) | 两个学习指标之间的线性或单调关联有多强？ |
| 统计与回归 | [线性回归](skills/la-linear-regression/SKILL.md) | 在给定协变量下，连续结果如何随解释变量变化？ |
| 统计与回归 | [二项 Logistic 回归](skills/la-binary-logistic-regression/SKILL.md) | 及格、流失等二元结果与哪些因素相关？ |
| 预测、分群与推荐 | [预测建模与早期预警](skills/la-prediction/SKILL.md) | 能否用预测时点可取得的信息预判成绩或流失？ |
| 预测、分群与推荐 | [距离与相异度聚类](skills/la-clustering/SKILL.md) | 按学习行为或特征的相似程度，可以分出哪些组？ |
| 预测、分群与推荐 | [潜在剖面分析（LPA）](skills/la-lpa/SKILL.md) | 能否从多项连续指标识别具有不同特征的潜在类别？ |
| 预测、分群与推荐 | [频繁项集与关联规则](skills/la-association-rules/SKILL.md) | 哪些学习行为或特征经常共同出现？ |
| 预测、分群与推荐 | [教育资源推荐](skills/la-educational-recommendation/SKILL.md) | 如何为学生排序可达的学习资源或题目？ |
| 预测、分群与推荐 | [全局与局部模型解释](skills/la-xai/SKILL.md) | 模型整体依赖哪些变量，某个学生的预测由哪些因素贡献？ |
| 序列、过程与转移 | [整体序列分析](skills/la-sequence-analysis/SKILL.md) | 学习者的完整行为轨迹有哪些典型形态？ |
| 序列、过程与转移 | [频繁序列模式](skills/la-sequential-patterns/SKILL.md) | 哪些有先后顺序的行为片段反复出现？ |
| 序列、过程与转移 | [观测 Markov](skills/la-observed-markov/SKILL.md) | 已观测的状态如何转移，下一状态的概率是多少？ |
| 序列、过程与转移 | [隐 Markov（HMM）](skills/la-hidden-markov/SKILL.md) | 观测序列背后的潜在状态如何随时间切换？ |
| 序列、过程与转移 | [混合观测 Markov](skills/la-mixture-markov/SKILL.md) | 不同潜在人群是否遵循不同的可观测状态转移规律？ |
| 序列、过程与转移 | [混合隐 Markov](skills/la-mixture-hidden-markov/SKILL.md) | 不同潜在人群是否具有不同的潜在状态和演化规律？ |
| 序列、过程与转移 | [多通道序列距离](skills/la-multichannel-sequence-distance/SKILL.md) | 同时考虑行为、成绩等通道，哪些完整轨迹彼此相似？ |
| 序列、过程与转移 | [多通道隐 Markov](skills/la-multichannel-hidden-markov/SKILL.md) | 多个同步观测通道能否由共同的潜在状态解释？ |
| 序列、过程与转移 | [VaSSTra](skills/la-vasstra/SKILL.md) | 怎样把随时间变化的多项指标转成状态，并归纳典型轨迹？ |
| 序列、过程与转移 | [教育过程挖掘](skills/la-process-mining/SKILL.md) | 事件日志中的实际流程有哪些路径、重复和耗时环节？ |
| 序列、过程与转移 | [概率转移网络（TNA）](skills/la-tna/SKILL.md) | 哪些转移概率和关键节点构成学习过程的网络结构？ |
| 序列、过程与转移 | [频次转移网络（FTNA）](skills/la-ftna/SKILL.md) | 观察期内各类状态转移发生了多少次？ |
| 网络、文本与话语 | [社会网络分析（SNA）](skills/la-sna/SKILL.md) | 谁与谁互动，网络结构如何，哪些成员处于关键位置？ |
| 网络、文本与话语 | [网络社区发现](skills/la-community-detection/SKILL.md) | 互动网络里有哪些连接更紧密的群组？ |
| 网络、文本与话语 | [时间网络分析](skills/la-temporal-network/SKILL.md) | 成员之间的关系与网络结构如何随时间变化？ |
| 网络、文本与话语 | [认知网络分析（ENA）](skills/la-ena/SKILL.md) | 编码后的观念或实践在讨论上下文中如何共同出现？ |
| 网络、文本与话语 | [有序网络分析（ONA）](skills/la-ona/SKILL.md) | 讨论中的编码概念按什么方向和顺序连接？ |
| 网络、文本与话语 | [文本、内容与话语分析](skills/la-text-analytics/SKILL.md) | 开放式反馈、讨论或访谈文本中有哪些常见内容和主题？ |
| 网络、文本与话语 | [辅助话语编码](skills/la-automated-coding/SKILL.md) | 如何用人工标注参照训练并评估话语分类？ |
| 测量与学习者建模 | [探索性因子分析（EFA）](skills/la-efa/SKILL.md) | 多个问卷条目可能反映哪些潜在维度？ |
| 测量与学习者建模 | [验证性因子分析（CFA）](skills/la-cfa/SKILL.md) | 数据是否支持预先指定的量表结构？ |
| 测量与学习者建模 | [结构方程模型（SEM）](skills/la-sem/SKILL.md) | 测量模型及潜在构念之间的预设路径与数据如何拟合？ |
| 测量与学习者建模 | [心理网络估计](skills/la-psychological-network/SKILL.md) | 心理或教育测量条目之间有哪些条件关联？ |
| 测量与学习者建模 | [探索图分析（EGA）](skills/la-ega/SKILL.md) | 条目网络的社区结构提示哪些测量维度？ |
| 测量与学习者建模 | [项目反应理论（IRT）](skills/la-irt/SKILL.md) | 题目如何区分能力，学生能力估计有多精确？ |
| 测量与学习者建模 | [认知诊断模型（CDM）](skills/la-cognitive-diagnosis/SKILL.md) | 已有题目与属性映射时，学生可能掌握哪些具体属性？ |
| 测量与学习者建模 | [贝叶斯知识追踪（BKT）](skills/la-knowledge-tracing/SKILL.md) | 同一知识点的掌握概率如何随作答更新？ |
| 纵向与干预评估 | [高斯线性混合模型](skills/la-linear-mixed-model/SKILL.md) | 重复测量或嵌套数据中，平均变化和个体差异有多大？ |
| 纵向与干预评估 | [干预效果与因果推断](skills/la-causal-inference/SKILL.md) | 研究设计能否支持估计干预效果，应如何估计？ |
| 复现与个体动态 | [单序列递归量化分析（RQA）](skills/la-rqa/SKILL.md) | 一条序列何时回到相似状态，这些复现是否成段出现？ |
| 复现与个体动态 | [交叉递归量化分析（CRQA）](skills/la-crqa/SKILL.md) | 两条序列的相似状态何时出现，是否呈现时间偏移？ |
| 复现与个体动态 | [多维递归量化分析（MdRQA）](skills/la-mdrqa/SKILL.md) | 同一系统的多个指标是否一起回到相似的联合状态？ |
| 复现与个体动态 | [个体内 VAR／graphicalVAR](skills/la-graphical-var/SKILL.md) | 同一个人的指标之间有哪些滞后关系和同期条件关联？ |
| 复现与个体动态 | [统一结构方程模型（uSEM）](skills/la-usem/SKILL.md) | 个体时序中，哪些同期和滞后路径与指定模型相符？ |
| 复现与个体动态 | [长记忆分析与 Whittle 估计](skills/la-long-memory/SKILL.md) | 时间序列的相关性是否在相隔很远的时点仍然持续？ |

## 项目资料

- [方法卡目录](methods/README.md)：逐个查看适用问题、数据、追问、步骤、评价与解释边界。
- [问题与数据路由](methods/问题与数据路由.md)：根据分析目标和数据条件选择候选方法。
- [共同分析规范](methods/共同分析规范.md)：用户交互、数据预检、参数和报告的共用要求。
- [方法阅读笔记](research/method-source-packs/README.md)收录 35 份离线笔记，每份包含方法要点、分析示例与书目章节。
- [来源、分工与覆盖](methods/来源与覆盖说明.md)：阅读深度、版本差异、待补执行分支和审阅记录。
- [原始资料与示例数据](research/materials/README.md)：提供资料来源与验证数据获取入口。
- [方法登记表](methods/registry.json)：35 张已审阅方法卡的结构化索引。
- [方法到skill的拆分清单](methods/方法到skill的拆分清单.md)：将合并阅读的相关方法分别封装，落实“每个独立方法一个skill”。

[验证状态](skills/README.md#验证状态)分别记录入口封装、实际执行与数值复现。47 个方法各有至少一个完成运行的案例，详见[首轮运行验证](research/validation/README.md)与[公开数据验证](research/validation/open-data.md)。
