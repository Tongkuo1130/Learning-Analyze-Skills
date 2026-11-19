# 预测建模与早期预警

方法编号：`04-prediction`。方法族：预测与分群。

整理深度：章节级整理。本卡为方法梳理与后续skill设计依据，未实现或验证执行器。

## 适用问题与分析单位

预测成绩、通过、退课或其他明确的未来结果，为指定决策时点提供风险估计。

分析单位：预测对象，如学生×课程；验证单元须匹配实际部署对象。

## 最小数据契约

- unit_id
- outcome_label
- feature_values
- feature_available_time
- prediction_time
- 必要的course_id/cohort

字段名是语义约定，可映射用户实际列名；字段齐全不等于满足样本、测量和识别条件。

## 应向用户追问

- 要在何时预测什么结果？
- 模型将用于新学生、新课程还是下一届？
- 漏报与误报的代价、干预容量分别是什么？

通用的抽样结构、缺失和交付需求见[共同分析规范](../共同分析规范.md)。按已知信息跳过已回答问题，每轮优先追问影响方法选择的1—3项。

## 建议分析流程

1. 冻结目标、预测窗口和可用特征，排查标签泄漏。
2. 按学生、课程或时间划分训练与独立评估数据。
3. 把缺失处理、标准化、选特征和调参限制在训练折内，与简单基线比较。
4. 分类评估区分度和校准，回归评估误差；用验证数据定阈值，再报告独立评估。

## 质量评价与敏感性

- 验证目标为新学生时，同一学生的多行记录应整体划分，防止泄漏；目标为已见学生的未来表现时，可采用学生内的前向时间留出，但必须明确这是不同的泛化任务。
- 分类看PR-AUC、ROC-AUC、召回与校准等适用指标；不只报准确率。
- 报告跨课程／时间表现、群体误差和不确定性，按条件决定是否可外推。
- 明确风险类别／正类及标签形成方式。按样本中位数分“高低成绩”与按课程通过线定义“不通过”是不同任务，不能沿用教材标签后声称预测挂科。

## 交付内容

- 数据切分与特征清单
- 基线和候选模型比较
- 风险概率及阈值依据
- 部署适用范围

同时保留样本口径、参数、随机种子（如适用）、软件版本和局限；共同报告要求见[规范](../共同分析规范.md)。

## 解释边界与转接

预测好不说明干预有效；特征重要性不等于可改变的原因。AutoML和正则化是本流程内候选工具，不单独构成研究问题。

- 解释模型→30-xai
- 知识随练习变化→23-knowledge-tracing
- 干预效果→25-causal

## 实现线索与来源

- 教程R: caret、randomForest等；实际包版本与切分实现另核

已核对的位置：B07 §3.4—3.7（按周累计特征、随机森林分类、训练内10折调参及测试评价）；C04 §3.2—3.4、§3.6（分层80/20示例和分类评价）；C22 §4.1（个人模型）。10折、80/20及预测至第5周均为教程设置，不是套件默认。分组／时间验证、校准及训练内完整预处理是本项目补充的评价设计，需要后续在实现中验证。

- [B07] Learning analytics methods and tutorials - 7  Predictive Modelling in Learning Analytics: A Machine Learning Approach in R：[原始来源](https://lamethods.org/book1/chapters/ch07-prediction/ch7-pred.html)
- [C03] Advanced learning analytics methods - 3  Artificial Intelligence: Using Machine Learning to Predict Students’ Performance：[原始来源](https://lamethods.org/book2/chapters/ch03-prediction/ch03-prediction.html)
- [C04] Advanced learning analytics methods - 4  Artificial Intelligence: Using Machine Learning to Classify Students and Predict Low Achievers：[原始来源](https://lamethods.org/book2/chapters/ch04-classification/ch04-classification.html)
- [C05] Advanced learning analytics methods - 5  Comparative Analysis of Regularization Methods for Predicting Student Certification：[原始来源](https://lamethods.org/book2/chapters/ch05-regularization/ch05-regularization.html)
- [C22] Advanced learning analytics methods - 22  Automating Individualized Machine Learning and AI Prediction using AutoML: The Case of Idiographic Predictions：[原始来源](https://lamethods.org/book2/chapters/ch22-automl/ch22-automl.html)

方法定义与实现线索取自以上材料；追问顺序、数据契约、推荐流程和交付结构是本项目的设计综合，并非原书逐字规范。软件名称只表示候选实现，不代表已安装或运行通过。
