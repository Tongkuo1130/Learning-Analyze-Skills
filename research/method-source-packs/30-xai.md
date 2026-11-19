# 全局与局部可解释 AI · 阅读笔记

## 方法与实操要点

- 先确定要解释的已训练模型、评价样本与模型输出尺度。全局置换重要性比较打乱特征后损失的变化，高相关特征会影响解释，需要报告置换设计。
- PDP 与 ALE 描述模型对特征的平均响应，注意稀有特征组合和支持范围。局部方法应注明解释对象、参考值及对概率或 logit 的贡献。
- 核对局部解释能否还原指定输出或在附近有足够拟合。模型依赖特征不意味着改变该特征会改变教育结果。

## 原文定位

- §3.1–3.2 全局重要性与分类解释。[Advanced learning analytics methods - 6  Explainable Artificial Intelligence in Education: A Tutorial for Identifying the Variables that Matter](https://lamethods.org/book2/chapters/ch06-xai-global/ch06-xai-global.html)
- §2、§4.2–4.4 局部解释。[Advanced learning analytics methods - 7  Individualized Explainable Artificial Intelligence: A Tutorial For Identifying Local and individual Predictions](https://lamethods.org/book2/chapters/ch07-xai-local/ch07-xai-local.html)
- §4.4–4.6、§5 解释生成与稳定性。[Advanced learning analytics methods - 11  LLMs for Explainable Artificial Intelligence: Automating Natural Language Explanations of Predictive Analytics Models](https://lamethods.org/book2/chapters/ch11-llmsxai/ch11-llmsxai.html)

[对应方法卡](../../methods/cards/30-xai.md) · [运行验证](../validation/open-data.md)
