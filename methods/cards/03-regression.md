# 相关与回归分析

方法编号：`03-regression`。方法族：基础统计。

整理深度：线性与二项Logistic模型有入门教程；计数等其他广义模型分支待补。本卡为方法梳理与后续skill设计依据，未实现或验证执行器。

## 适用问题与分析单位

估计学习指标之间的关联，比较控制其他已定义变量后的条件关系。

分析单位：独立学生或小组；重复测量应另建层级模型。

## 最小数据契约

- unit_id
- outcome与predictors；纯相关分析只需明确待比较的变量对
- 变量量尺与取值
- 必要的group_id

字段名是语义约定，可映射用户实际列名；字段齐全不等于满足样本、测量和识别条件。

## 应向用户追问

- 想解释关联还是预测未见学生？
- 结果变量是什么分布？
- 协变量和交互项有什么理论依据？

通用的抽样结构、缺失和交付需求见[共同分析规范](../共同分析规范.md)。按已知信息跳过已回答问题，每轮优先追问影响方法选择的1—3项。

## 建议分析流程

1. 明确结果、解释变量与建模层次。
2. 按结果分布选择线性、二项或计数模型，先拟合可解释基线。
3. 检查非线性、共线性、残差、影响点和完全分离等问题。
4. 报告系数、区间和可解释的预测差异，记录敏感性分析。

## 质量评价与敏感性

- 检查模型假设及估计收敛。
- 不以逐步筛选或最小p值代替问题定义。
- 相同数据上反复试模型要区分探索与验证。
- Pearson描述线性关联，Spearman描述秩的单调关联；先看散点及量尺，再确定关联目标，不能把近零Pearson理解为不存在任何关系。
- 线性回归诊断针对条件均值和误差结构，不要求每个预测变量正态。Logistic模型应明确哪个类别编码为1，系数在log-odds尺度；解释概率差需给出协变量条件。

## 交付内容

- 模型说明
- 系数／边际预测图
- 诊断及敏感性报告

同时保留样本口径、参数、随机种子（如适用）、软件版本和局限；共同报告要求见[规范](../共同分析规范.md)。

## 解释边界与转接

回归系数和相关系数本身不识别因果；控制碰撞变量或干预后变量可能引入偏差。

- 泛化表现→04-prediction
- 潜变量关系→21-sem
- 因果效应→25-causal

## 实现线索与来源

- R: lm、glm；复杂分布需核对实现

已核对的位置：B05 §4“Correlation”、§5“Linear regression”（模型假设及残差诊断）、§6“Logistic regression”（二元响应、logit与glm示例）；B07 §3.7数值成绩预测。初稿低估了B05对Logistic回归的覆盖，现已更正。计数、稳健标准误及复杂链接函数仍需专门来源和实现核对。

- [B05] Learning analytics methods and tutorials - 5  Introductory Statistics with R for Educational Researchers：[原始来源](https://lamethods.org/book1/chapters/ch05-basic-stats/ch5-stats.html)
- [B07] Learning analytics methods and tutorials - 7  Predictive Modelling in Learning Analytics: A Machine Learning Approach in R：[原始来源](https://lamethods.org/book1/chapters/ch07-prediction/ch7-pred.html)
- [CAUSAL] Hernán & Robins，Causal Inference: What If，2025-01-02 在线修订版：[原始来源](https://miguelhernan.org/whatifbook)

方法定义与实现线索取自以上材料；追问顺序、数据契约、推荐流程和交付结构是本项目的设计综合，并非原书逐字规范。软件名称只表示候选实现，不代表已安装或运行通过。
