# 多通道序列分析 · 阅读笔记

## 方法与实操要点

- 先按学生和规定时点同步各通道，分别记录状态字典和缺失。若某通道整段缺测，保留这一事实，按方法决定如何处理。
- 多通道距离可结合各通道的替换代价和权重。对量纲、状态数及权重做敏感性检查，避免一个通道因编码粒度过细主导结果。
- 多通道 HMM 用共同隐状态解释多个观测通道，核对给定状态后通道之间仍有多大依赖。比较初值与拟合，记录每通道发射分布。

## 原文定位

- §13.2.1–13.2.3 数据结构、代价及模型，§13.2.4 协变量，§13.5 比较。[Learning analytics methods and tutorials - 13  Multi-channel sequence analysis in educational research: An introduction and tutorial with R](https://lamethods.org/book1/chapters/ch13-multichannel/ch13-multi.html)

[对应方法卡](../../methods/cards/10-multichannel.md) · [运行验证](../validation/open-data.md)
