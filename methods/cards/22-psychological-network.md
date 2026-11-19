# 心理网络与探索图分析 EGA

方法编号：`22-psychological-network`。方法族：网络与测量。

整理深度：章节级整理。本卡为方法梳理与后续skill设计依据，未实现或验证执行器。

## 适用问题与分析单位

估计学习动机、情感或自我调节指标间的条件关联；EGA分支探索变量维度。

分析单位：横断面对象×变量；重复观测要先区分个体内与个体间层次。

## 最小数据契约

- unit_id
- 测量变量
- 变量类型
- group/time如适用

字段名是语义约定，可映射用户实际列名；字段齐全不等于满足样本、测量和识别条件。

## 应向用户追问

- 节点是条目还是构念分数？
- 目标是条件关联、维度发现还是个体动态？
- 连续、二元、等级或混合变量如何建模？

通用的抽样结构、缺失和交付需求见[共同分析规范](../共同分析规范.md)。按已知信息跳过已回答问题，每轮优先追问影响方法选择的1—3项。

## 建议分析流程

1. 检查冗余变量、量尺和层次，选择匹配的数据模型。
2. 估计条件关联网络并记录正则化／模型选择规则。
3. 用适当重抽样检查边与中心性；EGA评估维度和条目归属稳定性。
4. 将横断面、组间和个体内网络结论分别报告。

## 质量评价与敏感性

- 检查边区间、中心性稳定性和冗余节点影响。
- 图布局近不等于统计关联强。
- 组网比较须满足口径、样本结构与方法适用条件。

## 交付内容

- 网络及边表
- 不确定性和稳定性
- EGA维度结果如适用
- 层次与模型说明

同时保留样本口径、参数、随机种子（如适用）、软件版本和局限；共同报告要求见[规范](../共同分析规范.md)。

## 解释边界与转接

横断面边不代表时间影响或因果；中心性高不直接指定干预靶点；EGA与因子分析的模型假设不同。

- 反映式测量理论→20-factor-analysis
- 个人时间依赖→34-idiographic

## 实现线索与来源

- R: qgraph、bootnet、mgm；EGA: EGAnet

- [B19] Learning analytics methods and tutorials - 19  Psychological Networks: A Modern Approach to Analysis of Learning and Complex Learning Processes：[原始来源](https://lamethods.org/book1/chapters/ch19-psychological-networks/ch19-psych.html)
- [C13] Advanced learning analytics methods - 13  The Advanced Applications of Psychological Networks with Exploratory Graph Analysis：[原始来源](https://lamethods.org/book2/chapters/ch13-ega/ch13-ega.html)

方法定义与实现线索取自以上材料；追问顺序、数据契约、推荐流程和交付结构是本项目的设计综合，并非原书逐字规范。软件名称只表示候选实现，不代表已安装或运行通过。

## 来源核对记录

- **B19 §3 Tutorial with R**：估计网络、边不确定性、中心性稳定性与组网比较应分别评价，不能用一次网络图作全部证据。
- **C13 §3.1—3.3**包含EGA、降冗余UVA及动态扩展的不同目标。横断EGA的稳定维度不自动支持个人动态网络；UVA合并／删减变量也需保留内容覆盖依据。
- 后续实现先确定输入类型和网络模型，分别保存正则化、相关矩阵、缺失处理及选择准则；不要把每个高中心性节点直接写成“应优先干预”。
