# 相关与回归分析 · 阅读笔记

## 方法与实操要点

- 相关分析先画散点图。Pearson 对应线性关联，Spearman 用秩刻画单调关联。报告分析单位、样本量以及异常值和缺失如何影响结果。
- 线性回归解释连续结果的条件均值差异，检查残差形状、方差、影响点与重复观测。二项 Logistic 回归在 logit 尺度拟合，系数取指数得到条件优势比。若研究问题关心概率差，计算并报告预测概率对比。
- 检查二元结果的稀疏格、分离和收敛。先按设计明确协变量与时间顺序，模型系数的因果含义另需识别依据。

## 原文定位

- §4 相关，§5 线性回归，§6 Logistic 回归。[Learning analytics methods and tutorials - 5  Introductory Statistics with R for Educational Researchers](https://lamethods.org/book1/chapters/ch05-basic-stats/ch5-stats.html)
- §3.7 数值成绩预测。[Learning analytics methods and tutorials - 7  Predictive Modelling in Learning Analytics: A Machine Learning Approach in R](https://lamethods.org/book1/chapters/ch07-prediction/ch7-pred.html)

### 延伸阅读

- [Hernán & Robins，Causal Inference: What If，2025-01-02 在线修订版](https://miguelhernan.org/whatifbook)

[对应方法卡](../../methods/cards/03-regression.md) · [运行验证](../validation/open-data.md)
