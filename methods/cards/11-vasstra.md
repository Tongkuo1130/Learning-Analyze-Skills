# VaSSTra：变量—状态—序列—轨迹

方法编号：`11-vasstra`。方法族：时序与过程。

整理深度：章节级整理。本卡为方法梳理与后续skill设计依据，未实现或验证执行器。

## 适用问题与分析单位

把多个学习指标概括为状态，再描述同一对象跨阶段的状态轨迹和轨迹类型。

分析单位：学生×时间点的多变量测量，后形成每名学生的状态序列。

## 最小数据契约

- unit_id
- time
- 多个可比指标
- 各时点测量口径

字段名是语义约定，可映射用户实际列名；字段齐全不等于满足样本、测量和识别条件。

## 应向用户追问

- 各阶段指标含义和量尺是否可比？
- 状态是理论定义还是模型估计？
- 跨时点估计的状态能否对应同一含义？

通用的抽样结构、缺失和交付需求见[共同分析规范](../共同分析规范.md)。按已知信息跳过已回答问题，每轮优先追问影响方法选择的1—3项。

## 建议分析流程

1. 核查跨时间测量可比性和面板覆盖。
2. 使用合适的潜在类别／剖面方法概括多变量状态。
3. 建立按时间排序的状态序列并作图。
4. 用序列距离与聚类提取轨迹，再关联外部变量；保留两阶段分类的不确定性说明。

### 状态与轨迹不能混为一类

第一层状态描述某学生在某个时间段的多变量特征，允许同一学生跨期改变；第二层轨迹归属描述整条状态序列的模式。教程将学生×课程记录合并后用LPA估计共同状态，再把每名学生的状态按课程排序。若各期分别估计状态，必须另外建立标签与含义的对应，不能仅按类别编号连接。

教程§4.3按课程标准化指标，得到相对于每门课学生分布的剖面；这会弱化课程间总体水平差异。需要追问用户关注相对位置还是绝对变化，不能将这种标准化无条件用于所有纵向分析。状态提取也可用合适的其他聚类方法，不限于LPA。

## 质量评价与敏感性

- 分别评价状态模型和序列聚类，不能只检验最后一层。
- 检查跨时点状态含义、缺失和不等长轨迹。
- 改变状态数和距离方案时复核结论。
- LCS、Ward链接、三状态与三轨迹均为教程案例选择；需评价距离与链接的兼容性及所用准则，而非照抄固定组合。
- 单次插补和硬状态赋值不会自动传播缺失与分类不确定性；若要正式推断，应另外制定误差传播与按学生保留完整轨迹的重抽样方案。

## 交付内容

- 变量至状态的映射
- 状态与轨迹图
- 两阶段模型质量报告

同时保留样本口径、参数、随机种子（如适用）、软件版本和局限；共同报告要求见[规范](../共同分析规范.md)。

## 解释边界与转接

这是组合流程，不是新的单一估计算法；阶段间误差会传递，也不能据此否定其他多变量纵向模型。

- 直接估计状态转移→09-markov
- 估计连续增长→24-longitudinal-multilevel

## 实现线索与来源

- R: mclust／相应状态模型、TraMineR、WeightedCluster

- [B11] Learning analytics methods and tutorials - 11  Modeling the Dynamics of Longitudinal Processes in Education. A tutorial with R for The VaSSTra Method：[原始来源](https://lamethods.org/book1/chapters/ch11-vasstra/ch11-vasstra.html)
- [B09] Learning analytics methods and tutorials - 9  An Introduction and R Tutorial to Model-based Clustering in Education via Latent Profile Analysis：[原始来源](https://lamethods.org/book1/chapters/ch09-model-based-clustering/ch9-model.html)
- [B10] Learning analytics methods and tutorials - 10  Sequence Analysis in Education: Principles, Technique, and Tutorial with R：[原始来源](https://lamethods.org/book1/chapters/ch10-sequence-analysis/ch10-seq.html)

核对定位：B11 §2（三阶段定义）、§3（状态及轨迹算法的不同组合）、§4.3（课程内标准化、合并指标与LPA）、§4.4—4.5（状态序列和轨迹聚类）、§5（适用扩展）。原教程未提供通用误差传播执行器，本卡将其保留为实现前待补条件；也不沿用“所有其他纵向方法只能处理单变量”的泛化表述。

方法定义与实现线索取自以上材料；追问顺序、数据契约、推荐流程和交付结构是本项目的设计综合，并非原书逐字规范。软件名称只表示候选实现，不代表已安装或运行通过。
