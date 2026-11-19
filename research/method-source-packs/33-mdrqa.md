# 多维递归量化分析 MdRQA · 阅读笔记

## 方法与实操要点

- 将同一系统在每个时点的多个同步测量组成一个向量，再比较时点向量之间的相似程度。每列的缩放影响欧氏距离，需在同一研究口径下固定。
- 原作者代码的 N×D 输入在加入 m 阶延迟嵌入后，列数为 D×m，有效行数为 N−(m−1)×delay。旧实现的 `norm` 重标度距离矩阵，与逐列标准化是两道不同操作。
- 比较前明确主对角线、阈值、距离及最短线长。项目与现代 `crqa` 核对了 RR、DET 和平均对角线长度，旧脚本及原论文案例仍待复现。

## 原文定位

- 方法部分，联合状态与嵌入。[Wallot, Roepstorff & Mønster 2016，MdRQA 原始方法](https://doi.org/10.3389/fpsyg.2016.01835)
- Multidimensional Recurrence Quantification Analysis 和 A Note on Comparing Samples。[Wallot & Leonardi 2018，CRQA、DCRP、MdRQA 教程](https://doi.org/10.3389/fpsyg.2018.02232)
- §2、表 1。[Coco et al. 2021，crqa 单维与多维方法](https://doi.org/10.32614/RJ-2021-062)

### 延伸阅读

- [Wallot/MdRQA 作者仓库的归档提交](https://github.com/Wallot/MdRQA/tree/eedca902067e2180c527af480399a716145944a5)

[对应方法卡](../../methods/cards/33-mdrqa.md) · [运行验证](../validation/open-data.md)
