# 个体内动态网络 VAR／uSEM · 阅读笔记

## 方法与实操要点

- 从单个学习者的多变量时序出发，保存真实时间戳。用观测行号代替时间会遮蔽缺口和不等间隔。拟合前检查趋势、缺失、阶段变化及可用时点。
- graphicalVAR 将滞后条件预测关系与同期残差关联区分。uSEM 可结合滞后与同期路径，需要明确模型约束和识别。多层模型还区分个体内与个体间网络。
- 报告滞后阶数、同期边定义、正则化、收敛或稳定性与残差诊断。箭头取决于设定和数据结构；因果解释需要研究设计。

## 原文定位

- §3.1–3.5，个人、多层和 uSEM 案例。[Advanced learning analytics methods - 20  Idiographic Networks: A tutorial on Graphical Vector Autoregression and Unified Structural Equation Modeling](https://lamethods.org/book2/chapters/ch20-var/ch20-var.html)
- 变量中心、个体中心与个体内层次的选择。[Advanced learning analytics methods - 19  The Three Levels of Analysis: Variable-centered, Person-centered and Person-specific Analysis in Education](https://lamethods.org/book2/chapters/ch19-three-levels/ch19-three-levels.html)

### 延伸阅读

- [Advanced learning analytics methods - 18  Individualized Analytics: Within-Person and Idiographic Analysis](https://lamethods.org/book2/chapters/ch18-idio/ch18-idio.html)

[对应方法卡](../../methods/cards/34-idiographic.md) · [运行验证](../validation/open-data.md)
