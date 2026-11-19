# 关联规则与频繁项集 · 阅读笔记

## 方法与实操要点

- 先定义事务边界，例如以一次练习会话为一条事务。每个事件类型记为出现或未出现，同一事务内重复点击只记作该项存在。若研究问题涉及时序或重复次数，需保留其他表示。
- 规则 `A → B` 的支持度是同时含 A、B 的事务比例，置信度为含 A 的事务中同时含 B 的比例，提升度为置信度除以 B 的总体出现比例。例如 100 个事务中 20 个含 A、40 个含 B、12 个同时包含两者，则支持度 0.12、置信度 0.60、提升度 1.50。
- 设定最小支持度、置信度、规则长度与两侧可出现的项。检查重复或冗余规则、稀有联合事件和同一学生多事务。箭头表示条件共现，研究时序需另外使用有序日志。

## 原文定位

- 事务表示、频繁项集与 apriori 的使用入口。[arules 作者仓库 README](https://github.com/mhahsler/arules)
- [Hahsler、Grün 与 Hornik（2005）§1、§2.2–2.3、§3 和 §4.2](https://doi.org/10.18637/jss.v014.i15)
- [作者的 Support、Confidence、Coverage、Lift 和 Improvement 定义](https://mhahsler.github.io/arules/docs/measures)

### 延伸阅读

- [Handbook of Educational Data Mining；仅预览及目录，不代表已读对应整章](https://doi.org/10.1201/b10274)

[对应方法卡](../../methods/cards/28-association.md) · [运行验证](../validation/open-data.md)
