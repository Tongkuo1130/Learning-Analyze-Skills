# 有序网络分析 ONA · 阅读笔记

## 方法与实操要点

- ONA 给编码之间的连接赋予方向。先定义当前响应和前文依据的关系，再在小序列上检查箭头到底代表响应指向依据，还是从先前编码指向后续编码。
- 归档教程可保留 K² 个有向位置。核对同码自连、多码同一行、会话边界以及窗口累积实现。分析结果保留方向和计数定义，便于重跑时比较。
- 项目用 `ona` 0.1.4 与 `tma` 验证了 48 个分析单位、36 个有序连接。验证时所用的旧窗口接口有弃用提示，换接口要复核窗口和方向。

## 原文定位

- §4.1 包依赖，§4.3–4.4 上下文与有向连接，§4.6–4.7 评价，§5.2 投影。[Learning analytics methods and tutorials - 18  Epistemic Network Analysis and Ordered Network Analysis in Learning Analytics](https://lamethods.org/book1/chapters/ch18-ena-ona/ch18-ena.html)
- [ONA 作者文档](https://qe-libs.org/cran/pkg/ona/)

[对应方法卡](../../methods/cards/17-ona.md) · [运行验证](../validation/open-data.md)
