# 全局与局部可解释 AI

方法编号：`30-xai`。方法族：模型解释。

整理深度：章节级整理。本卡为方法梳理与后续skill设计依据，未实现或验证执行器。

## 适用问题与分析单位

解释已通过基本评价的预测模型整体依赖哪些信息，以及特定个体的预测如何形成。

分析单位：一个已确定预测模型及其目标样本／个体。

## 最小数据契约

- model及拟合后的预处理流程
- 预测调用方式、正类与输出尺度
- feature_schema
- 训练背景分布
- 独立评估数据
- 待解释个体按需要

字段名是语义约定，可映射用户实际列名；字段齐全不等于满足样本、测量和识别条件。

## 应向用户追问

- 解释整体模型还是某个学生？
- 背景人群和参考预测是什么？
- 特征相关、派生和可行动性怎样？

通用的抽样结构、缺失和交付需求见[共同分析规范](../共同分析规范.md)。按已知信息跳过已回答问题，每轮优先追问影响方法选择的1—3项。

## 建议分析流程

1. 先确认模型预测质量与数据口径。
2. 全局使用适当置换重要性、PDP／ALE等；局部按问题选择SHAP、LIME等。
3. 保留背景样本、特征依赖假设和解释尺度。
4. 检查解释对样本、相关特征和模型变化的稳定性，用教育语言回查。

## 质量评价与敏感性

- 不在模型明显失效的区域提供确定解释。
- 相关特征会分摊重要性，PDP可产生罕见特征组合。
- 局部解释需检查近邻适用性，不能以解释图代替模型验证。
- 置换重要性取决于损失函数、评价人群与重复次数；重要性图不是变量显著性检验。要保存模型输出是分数、概率还是log-odds，以及解释值所处尺度。
- Break Down可能受变量加入顺序与交互影响；SHAP虽平均不同顺序的边际贡献，也不免除背景分布和特征依赖选择。LIME需核对扰动样本是否合理及局部拟合质量。

## 交付内容

- 整体依赖与局部解释图
- 背景与方法配置
- 稳定性及适用范围

同时保留样本口径、参数、随机种子（如适用）、软件版本和局限；共同报告要求见[规范](../共同分析规范.md)。

## 解释边界与转接

SHAP等分解预测，不证明变量的因果效应或改变变量会带来同等收益。LLM可以表述解释，但不能代造解释数值。

- 没有可靠模型先→04-prediction
- 想找干预靶点先审→25-causal

## 实现线索与来源

- 教程R: DALEX等；解释器按模型及特征依赖核对

已核对的位置：C06 §3.1（model_performance、model_parts及自定义损失）、§3.2分类解释；C07 §2、§4.2—4.4（Break Down、SHAP、LIME）；C11 §4.4—4.6及§5（把XAI结果交给LLM表述与输出不稳定）。C06中“permutation significance”不应自动译作统计显著，C07对SHAP的简化描述也不意味着其在相关特征下拥有唯一的因果解释。

- [C06] Advanced learning analytics methods - 6  Explainable Artificial Intelligence in Education: A Tutorial for Identifying the Variables that Matter：[原始来源](https://lamethods.org/book2/chapters/ch06-xai-global/ch06-xai-global.html)
- [C07] Advanced learning analytics methods - 7  Individualized Explainable Artificial Intelligence: A Tutorial For Identifying Local and individual Predictions：[原始来源](https://lamethods.org/book2/chapters/ch07-xai-local/ch07-xai-local.html)
- [C11] Advanced learning analytics methods - 11  LLMs for Explainable Artificial Intelligence: Automating Natural Language Explanations of Predictive Analytics Models：[原始来源](https://lamethods.org/book2/chapters/ch11-llmsxai/ch11-llmsxai.html)

方法定义与实现线索取自以上材料；追问顺序、数据契约、推荐流程和交付结构是本项目的设计综合，并非原书逐字规范。软件名称只表示候选实现，不代表已安装或运行通过。
