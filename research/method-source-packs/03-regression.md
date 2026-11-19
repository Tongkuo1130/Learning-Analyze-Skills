# 相关与回归分析 · 阅读笔记

## 方法与实操要点

- 相关分析先画散点图。Pearson 对应线性关联，Spearman 用秩刻画单调关联。报告分析单位、样本量以及异常值和缺失如何影响结果。
- 线性回归解释连续结果的条件均值差异，检查残差形状、方差、影响点与重复观测。二项 Logistic 回归在 logit 尺度拟合，系数取指数得到条件优势比。若研究问题关心概率差，计算并报告预测概率对比。
- 检查二元结果的稀疏格、分离和收敛。先按设计明确协变量与时间顺序，模型系数的因果含义另需识别依据。

## 分析示例

研究每周学习时长与期末成绩的关系时，先将日志汇总为每位学生一行，记录时长单位并检查离群。若问题是两变量线性关联，报 Pearson r。若问题是控制入学成绩后每增加一小时对应多少期末分，报线性回归系数及区间。若结果是及格与否，把及格编码为 1，并给出代表性协变量条件下的预测概率。

将整理好的数据记作 `d`，其中 `hours` 为每周学习小时，`baseline` 为入学成绩，`score` 为期末成绩，`passed` 为按课程规则编码的 0/1 结果。以下三种计算对应不同问题。

~~~r
cor.test(d$hours, d$score, method = "pearson")

fit_score <- lm(score ~ hours + baseline, data = d)
confint(fit_score, "hours")
plot(fit_score, which = c(1, 4))

fit_pass <- glm(passed ~ hours + baseline, family = binomial(), data = d)
new_students <- data.frame(hours = c(2, 3), baseline = c(70, 70))
predict(fit_pass, newdata = new_students, type = "response")
~~~

用代码前核对独立分析单位、各模型有效样本量，以及示例协变量值是否在数据支持范围内。若优势比为 2，在参考概率为 0.20 时对应新概率约 0.33。在参考概率为 0.60 时对应约 0.75。报告概率差时，注明所用的参考条件。

## 书目和章节

- §4 相关，§5 线性回归，§6 Logistic 回归。Learning analytics methods and tutorials - 5  Introductory Statistics with R for Educational Researchers
- §3.7 数值成绩预测。Learning analytics methods and tutorials - 7  Predictive Modelling in Learning Analytics: A Machine Learning Approach in R

### 延伸阅读

- Hernán & Robins，Causal Inference: What If，2025-01-02 在线修订版
