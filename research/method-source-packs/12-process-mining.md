# 教育过程挖掘 · 阅读笔记

## 方法与实操要点

- 先定义案例 ID、活动和时间戳，如以学生与任务组成案例。若日志有活动实例或开始、结束字段，一并保存。仅有点击时间时，报告相邻时间差或案例首末跨度。
- 直接跟随图按案例排序后数相邻活动。每个案例有 n 条有效事件时，通常产生 n−1 条相邻边，断点和过滤规则会改变计数。明示并列时间与重复的处理。
- 流程发现需要从日志学习流程模型，符合性检查需要明确参照模型。项目跑通的是直接跟随图与描述性性能统计。

## 原文定位

- §2 事件日志与流程概念，§4 映射，§5–6 描述性边界。[Learning analytics methods and tutorials - 14  The Why, the How and the When of Educational Process Mining in R](https://lamethods.org/book1/chapters/ch14-process-mining/ch14-process.html)

[对应方法卡](../../methods/cards/12-process-mining.md) · [运行验证](../validation/open-data.md)
