# 描述统计与探索性分析

方法编号：`01-eda`。方法族：基础统计。

整理深度：章节级整理。本卡为方法梳理与后续skill设计依据，未实现或验证执行器。

## 适用问题与分析单位

了解成绩、参与和活动的分布，发现缺失、极端值和可疑记录；为后续建模确定数据口径。

分析单位：学生、学生×课程、学生×时间窗等明确的统计单位。

## 最小数据契约

- unit_id
- 变量值及类型
- 变量定义与分母
- 有重复记录时的time或session_id

字段名是语义约定，可映射用户实际列名；字段齐全不等于满足样本、测量和识别条件。

## 应向用户追问

- 每一行代表谁或什么？
- 要描述全体还是比较课程、班级或时间？
- 点击量、时长、分数分别怎样记录？

通用的抽样结构、缺失和交付需求见[共同分析规范](../共同分析规范.md)。按已知信息跳过已回答问题，每轮优先追问影响方法选择的1—3项。

## 建议分析流程

1. 建立字段字典，核对唯一键、重复和缺失来源。
2. 分开计算独立人数与日志条数，按合适单位聚合。
3. 按量尺报告频数、比例、分位数、均值及离散程度并作图。
4. 解释分布和数据问题，给出下一步方法候选。

## 质量评价与敏感性

- 明确比例和频率的分母。
- 区分未观测、未参与、技术丢失和真实零。
- 核对分组规模及离群点，不自动删掉极端学生。
- 连接成绩、学生和事件表前声明一对一／一对多关系，连接后核对独立人数、行数及未匹配记录，防止多对多连接放大活动计数。
- 缺失处理先描述模式与可能机制，再选择完整案例、加权、插补或模型方法；不能因教程示例中多重插补表现较好，就把它设为所有数据的默认方案。

## 交付内容

- 数据概况表
- 缺失和异常清单
- 分布图及分组描述
- 可供下一步分析的数据字典

同时保留样本口径、参数、随机种子（如适用）、软件版本和局限；共同报告要求见[规范](../共同分析规范.md)。

## 解释边界与转接

点击多或停留久不直接代表高投入或高质量；描述差异不自动构成统计证据或因果解释。

- 组间或前后差异→02-group-comparison
- 变量关联→03-regression
- 预测→04-prediction

## 实现线索与来源

- R: base、dplyr、ggplot2

已核对的位置：B04 §3“Grouping and summarizing data”、§9“Joining data”、§10“Missing data”；B05 §2.1—2.4；B06 §6.1—6.7。图形应匹配变量和比较目的，例如直方图检查分布、折线图需要有意义的顺序、散点图查看两变量关联。连接后的基数核对是本项目补充的执行检查。

- [B04] Learning analytics methods and tutorials - 4  An R Approach to Data Cleaning and Wrangling for Education Research：[原始来源](https://lamethods.org/book1/chapters/ch04-data-cleaning/ch4-datacleaning.html)
- [B05] Learning analytics methods and tutorials - 5  Introductory Statistics with R for Educational Researchers：[原始来源](https://lamethods.org/book1/chapters/ch05-basic-stats/ch5-stats.html)
- [B06] Learning analytics methods and tutorials - 6  Visualizing and Reporting Educational Data with R：[原始来源](https://lamethods.org/book1/chapters/ch06-data-visualization/ch6-viz.html)

方法定义与实现线索取自以上材料；追问顺序、数据契约、推荐流程和交付结构是本项目的设计综合，并非原书逐字规范。软件名称只表示候选实现，不代表已安装或运行通过。
