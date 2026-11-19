# 认知诊断模型 CDM · 阅读笔记

## 方法与实操要点

- 输入为作答矩阵及题目×属性的 Q 矩阵。检查题号是否逐项对应，属性是否有足够题目覆盖，Q 矩阵内容依据是否可解释。
- DINA 将满足题目要求的全部属性与其余模式区分开，估计猜测和失误。DINO 或 G-DINA 的反应结构不同，选模型时结合任务性质与拟合证据。
- 报告属性后验与分类不确定性，同时检查题目级拟合及 Q 矩阵调整的内容依据。项目核对了高阶 DINA 的第一题概率，按论文精度为 0.04 与 0.90。

## 原文定位

- GDINA 作者教程与函数文档。[GDINA 作者官方页面；Ma & de la Torre 2020 方法论文 DOI 10.18637/jss.v093.i14](https://wenchao-ma.github.io/GDINA/index.html)
- [Ma 与 de la Torre（2020）§2–4 模型及估计，§5–6 作答案例与复现比较](https://doi.org/10.18637/jss.v093.i14)

[对应方法卡](../../methods/cards/27-cognitive-diagnosis.md) · [运行验证](../validation/open-data.md)
