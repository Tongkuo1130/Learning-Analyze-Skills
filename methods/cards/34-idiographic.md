# 个体内动态网络 VAR／uSEM

方法编号：`34-idiographic`。方法族：个体动态模型。

整理深度：章节级整理。本卡为方法梳理与后续skill设计依据，未实现或验证执行器。

## 适用问题与分析单位

估计同一学习者内部变量的滞后关联及同期结构，研究个人动态而非直接套用群体平均关系。

分析单位：一个人的密集重复测量；多个人时分别估计或采用明确的层级／群体扩展。

## 最小数据契约

- person_id
- time
- 多个重复测量变量
- 采样间隔及缺失规则

字段名是语义约定，可映射用户实际列名；字段齐全不等于满足样本、测量和识别条件。

## 应向用户追问

- 每人有多少有效时点，测量间隔是否一致？
- 要解释个体内还是个体间关系？
- 理论需要哪些滞后，是否存在趋势或阶段变化？

通用的抽样结构、缺失和交付需求见[共同分析规范](../共同分析规范.md)。按已知信息跳过已回答问题，每轮优先追问影响方法选择的1—3项。

## 建议分析流程

1. 评估时间分辨率、平稳性、缺失与观测长度。
2. 选择VAR／graphicalVAR或uSEM及合理滞后阶数。
3. 估计同期与滞后结构，检验残差、稳定性和模型敏感性。
4. 把个人结果与群体结果分开，必要时用时间留出评价预测。

## 质量评价与敏感性

- 观测数相对于变量数和滞后参数应可支持估计，不套统一门槛。
- 不把不等间隔数据默认为等距。
- 检查平稳性、残差自相关与多模型选择不确定性。

## 交付内容

- 个体动态网络
- 滞后／同期参数
- 时间与诊断报告
- 个体适用范围

同时保留样本口径、参数、随机种子（如适用）、软件版本和局限；共同报告要求见[规范](../共同分析规范.md)。

## 解释边界与转接

滞后预测关系不自动表示因果；同期网络也不是方向明确的即时作用；不能从群体关联直接推断个人。

- 多学生平均增长→24-longitudinal-multilevel
- 联合状态复现→33-mdrqa
- 长程相关结构→35-long-memory

## 实现线索与来源

- 教程R: graphicalVAR、mlGraphicalVAR、pompom；多层及连续时间扩展需分别核对

- [C18] Advanced learning analytics methods - 18  Individualized Analytics: Within-Person and Idiographic Analysis：[原始来源](https://lamethods.org/book2/chapters/ch18-idio/ch18-idio.html)
- [C19] Advanced learning analytics methods - 19  The Three Levels of Analysis: Variable-centered, Person-centered and Person-specific Analysis in Education：[原始来源](https://lamethods.org/book2/chapters/ch19-three-levels/ch19-three-levels.html)
- [C20] Advanced learning analytics methods - 20  Idiographic Networks: A tutorial on Graphical Vector Autoregression and Unified Structural Equation Modeling：[原始来源](https://lamethods.org/book2/chapters/ch20-var/ch20-var.html)

方法定义与实现线索取自以上材料；追问顺序、数据契约、推荐流程和交付结构是本项目的设计综合，并非原书逐字规范。软件名称只表示候选实现，不代表已安装或运行通过。

## 来源核对记录

- **C20 §3.1—3.5**区分单人graphicalVAR、多层结果和uSEM；教程uSEM实现是 **pompom**。其多层示例还输出个体间、同期与滞后三类网络，不能混为一个网络的三种画法。
- 示例用 `seq_along()` 构造Day仅形成观测序号，不能据此证明真实采样等距。输入需保存实际时间戳并判断间隔与缺失。
- 教程中的个别“influence”“always”等叙述不作为本项目因果或确定性表述依据；模型给出的仍是依赖于假设的条件关联。拟合指标满足经验界值也不等于研究结论已可靠。
- 具体滞后、自回归边、同期残差结构和正则化规则应进入参数报告；是否允许阶段变化或连续时间扩展需另查方法依据。
