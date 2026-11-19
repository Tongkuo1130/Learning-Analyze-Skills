# 频繁序列模式挖掘 · 阅读笔记

## 方法与实操要点

- 把每个学习者或会话放在独立序列里。定义模式是否允许跳过中间事件、最大间隔、总跨度和同时事件的处理，匹配不能跨越指定会话边界。
- 支持度是含至少一次匹配的有效序列数除以有效序列总数。例如两条序列共出现 `A→B` 五次，若两条各有匹配，支持度为 100%，匹配次数为五次。
- `cSPADE` 的间隔参数应按版本文档和时间编码核对。频繁模式可用于发现线索，正式组间差异还需单独的推断设计。

## 原文定位

- Arguments、Details、Warning 和 Examples。[arulesSequences 官方 cspade 帮助](https://search.r-project.org/CRAN/refmans/arulesSequences/html/cspade.html)

### 延伸阅读

- [Handbook of Educational Data Mining；仅预览及目录，不代表已读对应整章](https://doi.org/10.1201/b10274)

[对应方法卡](../../methods/cards/08-sequential-patterns.md) · [运行验证](../validation/open-data.md)
