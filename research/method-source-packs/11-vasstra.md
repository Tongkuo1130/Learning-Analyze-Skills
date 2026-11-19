# VaSSTra：变量—状态—序列—轨迹 · 阅读笔记

## 方法与实操要点

- 先定义每个学生在各阶段的指标向量和共同尺度，再用合适的聚类或概率模型把向量映射为状态。记录状态可比性和后验归属。
- 依真实课程或阶段顺序把状态排成序列，再按轨迹相似程度归纳不同类型。保留从原始指标到状态、再到轨迹类型的对应表。
- 检验阶段内缩放、分群模型、状态数和序列距离会怎样影响最终轨迹。若某阶段指标定义变化，先确认状态是否还能跨阶段解释。

## 分析示例

先用每周访问、讨论和提交指标归类出周状态，再把各周状态按学生拼成序列。保留学生与周对应的状态和归属概率，最后用轨迹相异度聚类，并检查替换周状态模型后结果是否稳定。

## 书目和章节

- §2–3 三阶段框架，§4.3–4.5 教程案例。Learning analytics methods and tutorials - 11  Modeling the Dynamics of Longitudinal Processes in Education. A tutorial with R for The VaSSTra Method
- §3.1 序列表示与比较。Learning analytics methods and tutorials - 10  Sequence Analysis in Education: Principles, Technique, and Tutorial with R

### 延伸阅读

- Learning analytics methods and tutorials - 9  An Introduction and R Tutorial to Model-based Clustering in Education via Latent Profile Analysis
