# 教育资源推荐 · 阅读笔记

## 方法与实操要点

- 先定义目标是排序相关资源、满足先修约束还是改善学习。固定推荐时点、候选池与可达条件，记录哪些资源已经曝光、被点击、未曝光或未知。
- 按时间留出训练和评价，冻结每个用户的候选集和截断位置。用热门度等基线比较 Precision@K、Recall@K 或与目标匹配的评价，并报告覆盖率和冷启动。
- 留出点击代表观测行为，不能单独证明学习增益。项目 Moodle 案例中物品余弦排序略低于热门度基线，候选覆盖率为 51.62%。

## 原文定位

- 第 20 章，归档 PDF 第 235–240 页，重点第 236 页的评价阶段。[Handbook of Learning Analytics 2017；推荐系统第20章、随机实验第18章](https://www.solaresearch.org/publications/hla-17/)
- Recommender Evaluation 的评分和 Top-N 划分方式。[recommenderlab 作者仓库 README](https://github.com/mhahsler/recommenderlab)

[对应方法卡](../../methods/cards/29-recommendation.md) · [运行验证](../validation/open-data.md)
