# 纵向、增长与多层模型 · 阅读笔记

## 方法与实操要点

- 每行代表一个独立单位在某次测量的结果，保留时点、个体与上层分组。随机截距允许不同个体有不同基线，随机斜率允许变化速度不同。先确认时间零点与分组嵌套或交叉方式。
- 比较固定效应结构时通常按相同分析样本以 ML 重拟合。最终参数估计可按模型目标选择 REML。分别检查残差、收敛和随机效应奇异边界。
- 项目用 Sleepstudy 核对连续结果随机截距与斜率案例。小样本推断、时间相关残差、非线性增长或二元结果需另选适合的模型。

## 原文定位

- §1.1、§2.1–2.2 模型结构，§3.4 REML，§4 与 §5.2 优化诊断和比较。[Bates et al. 2015，lme4 方法论文官方页面](https://doi.org/10.18637/jss.v067.i01)

### 延伸阅读

- [Learning analytics methods and tutorials - 11  Modeling the Dynamics of Longitudinal Processes in Education. A tutorial with R for The VaSSTra Method](https://lamethods.org/book1/chapters/ch11-vasstra/ch11-vasstra.html)

[对应方法卡](../../methods/cards/24-longitudinal-multilevel.md) · [运行验证](../validation/open-data.md)
