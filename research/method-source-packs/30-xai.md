# 全局与局部可解释 AI · 阅读笔记

## 方法与实操要点

- 先确定要解释的已训练模型、评价样本与模型输出尺度。全局置换重要性比较打乱特征后损失的变化，高相关特征会影响解释，需要报告置换设计。
- PDP 与 ALE 描述模型对特征的平均响应，注意稀有特征组合和支持范围。局部方法应注明解释对象、参考值及对概率或 logit 的贡献。
- 核对局部解释能否还原指定输出或在附近有足够拟合。模型依赖特征不意味着改变该特征会改变教育结果。

## 分析示例

要解释一个预警模型，可先在同一留出数据上打乱一项特征，记录性能下降。解释某一学生时应固定模型输出与参考值。若模型输出 logit，先在此尺度核对各项贡献与模型输出，再转为概率说明。

## 书目和章节

- §3.1–3.2 全局重要性与分类解释。Advanced learning analytics methods - 6  Explainable Artificial Intelligence in Education: A Tutorial for Identifying the Variables that Matter
- §2、§4.2–4.4 局部解释。Advanced learning analytics methods - 7  Individualized Explainable Artificial Intelligence: A Tutorial For Identifying Local and individual Predictions
- §4.4–4.6、§5 解释生成与稳定性。Advanced learning analytics methods - 11  LLMs for Explainable Artificial Intelligence: Automating Natural Language Explanations of Predictive Analytics Models
