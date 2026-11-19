# 认知网络分析 ENA · 阅读笔记

## 方法与实操要点

- 输入为按顺序编码的话语行。先区分累计分析单位与会话边界，再规定向前看的窗口和多码行如何处理。一个人的连接向量可汇总自多个会话，窗口应留在会话内。
- 每对代码在上下文中共同出现时累计为无向连接。常用连接向量含 K(K−1)/2 个不重复代码对。对单位向量做适当归一化，再使用共同投影或预定旋转比较分布。
- 报告窗口、编码可靠性、投影解释方差与回溯原文的证据。组间差异检验按实际独立单位处理，避免把同一人的每一行当独立样本。

## 原文定位

- §3.3–3.4 窗口、归一化和投影，§3.6–3.7 比较与诊断，§5.1 投影。[Learning analytics methods and tutorials - 18  Epistemic Network Analysis and Ordered Network Analysis in Learning Analytics](https://lamethods.org/book1/chapters/ch18-ena-ona/ch18-ena.html)

[对应方法卡](../../methods/cards/16-ena.md) · [运行验证](../validation/open-data.md)
