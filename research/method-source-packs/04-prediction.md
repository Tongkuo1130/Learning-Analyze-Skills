# 预测建模与早期预警 · 阅读笔记

## 方法与实操要点

- 先冻结预测时点与可用字段。例如用第 5 周的记录预测期末结果时，只汇总当时可获取的事件。目标列、事后评分及未来记录留到评价阶段。
- 按预期泛化场景切分学生、课程或时间。只在训练部分做填补、缩放、特征选择和调参。用同一留出集比较简单基线和候选模型。
- 分类并报区分度与校准。类不平衡时关注 PR 曲线与目标阈值的漏判和误报。连续结果可报 MAE、RMSE 和常量基线。记录评价人群、可用时点与缺失比例。

## 原文定位

- §3.4–3.7 特征构造、训练内调参与留出评价。[Learning analytics methods and tutorials - 7  Predictive Modelling in Learning Analytics: A Machine Learning Approach in R](https://lamethods.org/book1/chapters/ch07-prediction/ch7-pred.html)
- §3.2–3.4、§3.6 分类预测案例。[Advanced learning analytics methods - 4  Artificial Intelligence: Using Machine Learning to Classify Students and Predict Low Achievers](https://lamethods.org/book2/chapters/ch04-classification/ch04-classification.html)

### 延伸阅读

- [Advanced learning analytics methods - 3  Artificial Intelligence: Using Machine Learning to Predict Students’ Performance](https://lamethods.org/book2/chapters/ch03-prediction/ch03-prediction.html)
- [Advanced learning analytics methods - 5  Comparative Analysis of Regularization Methods for Predicting Student Certification](https://lamethods.org/book2/chapters/ch05-regularization/ch05-regularization.html)
- [Advanced learning analytics methods - 22  Automating Individualized Machine Learning and AI Prediction using AutoML: The Case of Idiographic Predictions](https://lamethods.org/book2/chapters/ch22-automl/ch22-automl.html)

[对应方法卡](../../methods/cards/04-prediction.md) · [运行验证](../validation/open-data.md)
