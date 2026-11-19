# 项目反应理论 IRT · 阅读笔记

## 方法与实操要点

- 行对应作答者，列对应题目。保留原始题型、得分规则和缺失，核查反应类别和量尺维度。二元 2PL 用区分度和难度刻画答对概率随潜在能力的变化。
- 检验局部独立、收敛、异常题参和整体现象。能力和题参依赖模型标定。报告计分方法与信息在哪些能力水平较充分。
- LSAT7 的五项载荷与 Chalmers 原论文接近。新版 `mirt` 的对数似然与旧例不一致。复现历史结果需核对参数化、版本及积分设置。

## 原文定位

- mirt 函数的 Arguments 与 Details，包括题型与估计器。[mirt 作者官方函数文档；Chalmers 2012 方法论文 DOI 10.18637/jss.v048.i06](https://philchalmers.github.io/mirt/reference/mirt.html)
- [Chalmers（2012）§2–3、§4.1 和附录 A，原理、LSAT7 与计分](https://doi.org/10.18637/jss.v048.i06)

[对应方法卡](../../methods/cards/26-irt.md) · [运行验证](../validation/open-data.md)
