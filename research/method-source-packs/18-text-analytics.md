# 文本、内容与话语分析 · 阅读笔记

## 方法与实操要点

- 先确定分析单元是评论、话轮、句子还是文档。保留原文和清洗版本，记录分词、停用词、词形处理。中文语料需核对分词及领域词，人工抽查。
- 词频描述出现多少次，文档频率描述多少份文档含该词。TF-IDF 提高较少跨文档出现的词的相对权重，要说明词频归一化和 IDF 约定。
- LDA 从文档词项矩阵估计主题分布，主题命名需看代表词和原文。情感词典与语境存在差异，报告样例和人工复核，避免把极性直接解释为情绪构念。

## 分析示例

若「作业」在某条评论里出现三次，词频增三，文档频率只增一。做 TF-IDF 或主题模型时保留评论原文与文档 ID，按结果选几条代表性评论检查关键词在原语境中的意思。

## 书目和章节

- §3.1–3.5 分词、TF-IDF、LDA、摘要与情感。Advanced learning analytics methods - 9  The Use of Natural Language Processing in Learning Analytics
- 人工编码与监督分类的接口。Advanced learning analytics methods - 10  Using BERT-like Language Models for Automated Discourse Coding: A Primer and Tutorial
