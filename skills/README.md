# 学习分析方法 skill

从[方法路由](la-method-router/SKILL.md)按研究问题和设计选择方法。已经明确方法时，可直接读取下列入口。

## 方法入口

| 方法卡 | 独立 skill |
|---|---|
| [01](../methods/cards/01-eda.md) | [描述统计与探索](la-eda/SKILL.md) |
| [02](../methods/cards/02-group-comparison.md) | [独立组比较](la-independent-group-comparison/SKILL.md) · [配对比较](la-paired-comparison/SKILL.md) |
| [03](../methods/cards/03-regression.md) | [相关分析](la-correlation/SKILL.md) · [线性回归](la-linear-regression/SKILL.md) · [二项 Logistic 回归](la-binary-logistic-regression/SKILL.md) |
| [04](../methods/cards/04-prediction.md) | [预测建模与早期预警](la-prediction/SKILL.md) |
| [05](../methods/cards/05-clustering.md) | [距离与相异度聚类](la-clustering/SKILL.md) |
| [06](../methods/cards/06-lpa.md) | [潜在剖面分析](la-lpa/SKILL.md) |
| [07](../methods/cards/07-sequence.md) | [整体序列分析](la-sequence-analysis/SKILL.md) |
| [08](../methods/cards/08-sequential-patterns.md) | [频繁序列模式](la-sequential-patterns/SKILL.md) |
| [09](../methods/cards/09-markov.md) | [观测 Markov](la-observed-markov/SKILL.md) · [隐 Markov](la-hidden-markov/SKILL.md) · [混合观测 Markov](la-mixture-markov/SKILL.md) · [混合隐 Markov](la-mixture-hidden-markov/SKILL.md) |
| [10](../methods/cards/10-multichannel.md) | [多通道序列距离](la-multichannel-sequence-distance/SKILL.md) · [多通道隐 Markov](la-multichannel-hidden-markov/SKILL.md) |
| [11](../methods/cards/11-vasstra.md) | [VaSSTra](la-vasstra/SKILL.md) |
| [12](../methods/cards/12-process-mining.md) | [教育过程挖掘](la-process-mining/SKILL.md) |
| [13](../methods/cards/13-sna.md) | [社会网络分析](la-sna/SKILL.md) |
| [14](../methods/cards/14-community.md) | [网络社区发现](la-community-detection/SKILL.md) |
| [15](../methods/cards/15-temporal-network.md) | [时间网络分析](la-temporal-network/SKILL.md) |
| [16](../methods/cards/16-ena.md) | [认知网络分析 ENA](la-ena/SKILL.md) |
| [17](../methods/cards/17-ona.md) | [有序网络分析 ONA](la-ona/SKILL.md) |
| [18](../methods/cards/18-text-analytics.md) | [文本、内容与话语分析](la-text-analytics/SKILL.md) |
| [19](../methods/cards/19-automated-coding.md) | [辅助话语编码](la-automated-coding/SKILL.md) |
| [20](../methods/cards/20-factor-analysis.md) | [探索性因子分析 EFA](la-efa/SKILL.md) · [验证性因子分析 CFA](la-cfa/SKILL.md) |
| [21](../methods/cards/21-sem.md) | [结构方程模型 SEM](la-sem/SKILL.md) |
| [22](../methods/cards/22-psychological-network.md) | [心理网络估计](la-psychological-network/SKILL.md) · [探索图分析 EGA](la-ega/SKILL.md) |
| [23](../methods/cards/23-knowledge-tracing.md) | [贝叶斯知识追踪 BKT](la-knowledge-tracing/SKILL.md) |
| [24](../methods/cards/24-longitudinal-multilevel.md) | [高斯线性混合模型](la-linear-mixed-model/SKILL.md) |
| [25](../methods/cards/25-causal.md) | [干预效果与因果推断](la-causal-inference/SKILL.md) |
| [26](../methods/cards/26-irt.md) | [项目反应理论 IRT](la-irt/SKILL.md) |
| [27](../methods/cards/27-cognitive-diagnosis.md) | [认知诊断模型 CDM](la-cognitive-diagnosis/SKILL.md) |
| [28](../methods/cards/28-association.md) | [频繁项集与关联规则](la-association-rules/SKILL.md) |
| [29](../methods/cards/29-recommendation.md) | [教育资源推荐](la-educational-recommendation/SKILL.md) |
| [30](../methods/cards/30-xai.md) | [全局与局部模型解释](la-xai/SKILL.md) |
| [31](../methods/cards/31-tna.md) | [概率转移网络 TNA](la-tna/SKILL.md) · [频次转移网络 FTNA](la-ftna/SKILL.md) |
| [32](../methods/cards/32-rqa.md) | [单序列 RQA](la-rqa/SKILL.md) · [交叉 CRQA](la-crqa/SKILL.md) |
| [33](../methods/cards/33-mdrqa.md) | [多维递归量化 MdRQA](la-mdrqa/SKILL.md) |
| [34](../methods/cards/34-idiographic.md) | [个体内 VAR／graphicalVAR](la-graphical-var/SKILL.md) · [个体内 uSEM](la-usem/SKILL.md) |
| [35](../methods/cards/35-long-memory.md) | [长记忆与 Whittle 估计](la-long-memory/SKILL.md) |

## 验证状态

| 对象 | 文档封装 | 实际分析执行 | 数值复现 |
|---|---|---|---|
| 公共路由 | 已封装 | 不适用 | 不适用 |
| TNA、FTNA | 已封装 | 归档协作数据的转移矩阵已运行 | 两章展示值和初始概率已复现，两张完整矩阵与 R 包逐格吻合 |
| RQA、CRQA、MdRQA | 已封装 | 归档周度数据的基础复现指标已运行 | 手算基准和 `crqa` 交叉核验通过，MdRQA 原论文案例待复现 |
| 长记忆与 Whittle | 已封装 | 教程估计案例已运行 | 在原章优化容差内吻合 |
| 描述探索、相关、线性回归 | 已封装 | 示例的核心描述量和系数已运行 | 独立计算交叉核验通过 |
| 其余 38 个方法入口 | 已封装 | 各有一个公开数据或公开模拟案例完成运行 | 逐项记录教材复现、独立计算、模型诊断或性能对照 |

47 个方法都完成了至少一条计算分支。逐项结果、适用边界和重跑程序见[首轮运行验证](../research/validation/README.md)与[公开数据验证](../research/validation/open-data.md)。

文档封装通过官方格式校验和项目相对链接检查。公共路由用四个情境做过独立前测，覆盖同期改革前后比较、指定转移计数、多维联合复现与知识点掌握诊断。

各入口正文标明当前依据和边界。例如，过程挖掘覆盖直接跟随图和描述性性能，知识追踪聚焦标准 BKT。更广的模型分支见对应[方法卡](../methods/README.md)。
