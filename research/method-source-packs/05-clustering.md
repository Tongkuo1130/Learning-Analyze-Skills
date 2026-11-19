# 距离与相异度聚类 · 阅读笔记

## 方法与实操要点

- 将每位学习者表示成可解释的特征向量。连续指标先决定缩放方式。若混合类别与连续变量，说明每种变量如何进入距离，以及不同量纲的影响。
- k-means 依赖欧氏距离和中心代表，k-medoids 以样本对象作为代表，可使用适配的相异度。层次聚类还需记录链接方法和切树规则。
- 比较候选簇数的簇规模、轮廓系数和重抽样稳定性。若轮廓评价使用了另一种距离，两个距离都记录。用外部指标描述簇时说明探索性质。

## 原文定位

- §3.1–3.3 距离与算法，§4.2.4 跨方法比较。[Learning analytics methods and tutorials - 8  Dissimilarity-based Cluster Analysis of Educational Data: A Comparative Tutorial using R](https://lamethods.org/book1/chapters/ch08-clustering/ch8-clus.html)

[对应方法卡](../../methods/cards/05-clustering.md) · [运行验证](../validation/open-data.md)
