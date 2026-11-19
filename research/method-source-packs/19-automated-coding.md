# BERT／LLM 辅助话语编码 · 阅读笔记

## 方法与实操要点

- 先固定话语单位和人工代码本，区分单标签与多标签。把同一小组或会话留在同一划分中，保留可独立核对的人工测试标签。
- 监督嵌入路线可用预训练模型生成向量，再训练分类器。记录模型版本、截断长度、分组切分和随机种子。比较逐类精确率、召回率、F1 与多数类基线。
- 项目在 DeliData 留出 125 个小组，宏平均 F1 为 0.691，`Disagree` 的召回率为 0.115。用于网络或序列分析前，比较人工编码和模型编码推得的下游结果。生成式编码需要单独评估。

## 分析示例

将讨论按小组分到训练集和验证集。先用人工已标注的训练话轮建模，再在独立小组报告各标签的漏判。若误把反驳标成提问会影响 ONA 的箭头解释，抽查相关话轮并对比人工编码和自动编码所得的连接。

## 书目和章节

- §3.2–3.6 流程、切分与模型，§3.8–3.9 独立评价与下游影响。Advanced learning analytics methods - 10  Using BERT-like Language Models for Automated Discourse Coding: A Primer and Tutorial

### 延伸阅读

- Advanced learning analytics methods - 9  The Use of Natural Language Processing in Learning Analytics
