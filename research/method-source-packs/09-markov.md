# Markov、隐 Markov 与混合模型 · 阅读笔记

## 方法与实操要点

- 观测 Markov 直接估计状态之间的条件转移。隐 Markov 用初始、转移和发射概率表示潜在状态，观测结果由潜在状态的发射分布连接。
- 混合模型让不同序列来自不同潜在类型。混合观测 Markov 有多套观测状态转移矩阵，混合隐 Markov 允许各类型具有自己的隐状态过程。
- 按对象切分序列，检查时间尺度、零计数、转移与发射概率归一化。隐模型和混合模型比较多初值收敛、状态可解释性及分类不确定性。项目曾复现 200 条模拟角色序列的 12 项公布概率。

## 分析示例

用学生每周的可观察活动类别估计 Markov 转移。若要研究不可直接观察的参与状态，保留同样的观测序列，用 HMM 估计发射分布，并检查同一隐状态是否在多次拟合中有相近解释。跨学生边界时重置序列。

## 书目和章节

- §2.1–2.6 模型族与估计，§4 实操。Learning analytics methods and tutorials - 12  A Modern Approach to Transition Analysis and Process Mining with Markov Models in Education
- §13.2.4 协变量与类型归属。Learning analytics methods and tutorials - 13  Multi-channel sequence analysis in educational research: An introduction and tutorial with R
