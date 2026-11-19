# 递归量化分析 RQA／CRQA · 阅读笔记

## 方法与实操要点

- RQA 比较一条序列各时点间的相似性，CRQA 比较两条序列的时点配对。连续值需明确缩放、距离和阈值，类别值可按状态相同定义复现。
- RR 是复现单元比例，DET 反映复现点落入达到最短长度的对角线的比例，LAM 对应垂直结构。交叉复现的偏移方向和是否排除主对角线应说明。
- 复现率必须注明分母。`crqa` 2.1.0 中排除主对角线后，若只以纳入比较的格子为分母，设 `rr_denom="valid"` 并核对 Theiler 窗。

## 原文定位

- §14.2 复现量化入门与类别案例。[Advanced learning analytics methods - 14  Detecting Nonlinear Patterns in Education Research: A tutorial on Recurrence Quantification Analysis](https://lamethods.org/book2/chapters/ch14-rqa/ch14-rqa.html)
- 方法及参数选择。[Wallot & Leonardi 2018，CRQA、DCRP、MdRQA 教程](https://doi.org/10.3389/fpsyg.2018.02232)
- §2、表 1、§3，指标定义与实现。[Coco et al. 2021，crqa 单维与多维方法](https://doi.org/10.32614/RJ-2021-062)

[对应方法卡](../../methods/cards/32-rqa.md) · [运行验证](../validation/open-data.md)
