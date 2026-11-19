# 描述统计与探索性分析 · 阅读笔记

## 方法与实操要点

- 先选分析单位。学生表每人一行，事件表每次点击一行。把事件聚合为学生指标后再接成绩，核对连接前后的学生数、事件数和未匹配项。
- 同时报告观测数与独立人数。用频数和比例描述类别，注明分母。用中位数、四分位距和分布图描述明显偏斜的数值，按需要同时给均值和标准差。
- 区分真实零、漏记和未参与。按组和时段列缺失比例，核对极端值的业务含义。不能因为活跃者点击多就把点击数当成参与质量。

## 分析示例

拿学生名册和点击日志做两张表。先用学生键把日志汇总到每人一行，再按一对一连接回名册。保留没有事件记录的学生，并核对是确实无点击还是日志缺失。输出每组有效人数、缺失数和点击量的中位数。

## 书目和章节

- §3 分组汇总，§9 连接，§10 缺失。Learning analytics methods and tutorials - 4  An R Approach to Data Cleaning and Wrangling for Education Research
- §2.1–2.4 描述统计。Learning analytics methods and tutorials - 5  Introductory Statistics with R for Educational Researchers
- §6.1–6.7 数据图形。Learning analytics methods and tutorials - 6  Visualizing and Reporting Educational Data with R
