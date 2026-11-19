# 模型聚类与潜在剖面分析 LPA · 阅读笔记

## 方法与实操要点

- LPA 用多个连续指标估计潜在剖面。先明确类内均值、方差和协方差的约束，再比较类数。需要记录缩放、初值和是否出现近零方差或很小的类别。
- 报告每类的指标剖面、样本量和后验归属。后验分散意味着分类不确定，比较远端结果时要考虑归类误差。
- `mclust` 使用 `2 log L − p log n` 形式的 BIC，按较大值选择。其他软件可能使用相反符号，比较前核对。结合稳定性与可解释性判断，避免只凭熵选模型。

## 分析示例

用三项连续动机得分估计潜在剖面。对不同类数和类内协方差约束比较拟合，再列每类的得分轮廓、人数和归属概率。两类后验概率为 0.51、0.49 的学生应标为归属不确定。

## 书目和章节

- §2.2 高斯混合，§3.1–3.3 模型比较与分类，§4.2–4.3 教程案例。Learning analytics methods and tutorials - 9  An Introduction and R Tutorial to Model-based Clustering in Education via Latent Profile Analysis

### 延伸阅读

- Advanced learning analytics methods - 19  The Three Levels of Analysis: Variable-centered, Person-centered and Person-specific Analysis in Education
