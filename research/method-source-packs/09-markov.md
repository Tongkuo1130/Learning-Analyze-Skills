# Markov、隐 Markov 与混合模型 · 阅读笔记

## 方法与实操要点

- 观测 Markov 直接估计状态之间的条件转移。隐 Markov 用初始、转移和发射概率表示潜在状态，观测结果由潜在状态的发射分布连接。
- 混合模型让不同序列来自不同潜在类型。混合观测 Markov 有多套观测状态转移矩阵，混合隐 Markov 允许各类型具有自己的隐状态过程。
- 按对象切分序列，检查时间尺度、零计数、转移与发射概率归一化。隐模型和混合模型比较多初值收敛、状态可解释性及分类不确定性。项目曾复现 200 条模拟角色序列的 12 项公布概率。

## 原文定位

- §2.1–2.6 模型族与估计，§4 实操。[Learning analytics methods and tutorials - 12  A Modern Approach to Transition Analysis and Process Mining with Markov Models in Education](https://lamethods.org/book1/chapters/ch12-markov/ch12-markov.html)
- §13.2.4 协变量与类型归属。[Learning analytics methods and tutorials - 13  Multi-channel sequence analysis in educational research: An introduction and tutorial with R](https://lamethods.org/book1/chapters/ch13-multichannel/ch13-multi.html)

[对应方法卡](../../methods/cards/09-markov.md) · [运行验证](../validation/open-data.md)
