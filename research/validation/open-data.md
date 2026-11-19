# 公开数据运行验证

2026-11-13 补跑 38 个方法入口。结合[首轮验证](README.md)，47 个方法各有至少一个完成运行的案例。具体分支和诊断见 [37 项 R 结果](open-data-results.csv)及[话语编码结果](discourse-results.json)。运行通过指程序完成拟合或计算，且该案例预设的数值检查通过。方法扩展、研究设计和论文结论按各自证据判断。

## 有外部数值基准的案例

- **观测 Markov**。200 条公开模拟序列共 3,800 次转移。复算教材的 9 项转移概率和 3 项初始概率，全部吻合。隐 Markov、混合 Markov、混合隐 Markov 和多通道隐 Markov 另核对了起始值变化、拟合似然及适用的概率约束。[第 12 章](../method-source-packs/09-markov.md)
- **CFA 与线性混合模型**。Holzinger–Swineford 三因子 CFA 得到 χ²=85.3055、df=24，与官方案例吻合。Sleepstudy 的固定斜率为每天 10.4673 毫秒，与 lme4 教程及按被试单独回归的估计对上。[lavaan 教程](https://lavaan.ugent.be/tutorial/cfa.html) · [lme4 论文](https://doi.org/10.18637/jss.v067.i01)
- **IRT 与认知诊断**。LSAT7 的 2PL 正常拟合，5 项因子载荷均与旧论文相差小于 0.01。当前对数似然为 −2658.8051，旧论文为 −2657.038，精确复现仍待核查。分数减法数据的高阶 DINA 在第一题得到 0.0367 和 0.8963，按论文精度舍入为 0.04 和 0.90。[IRT 原论文](https://doi.org/10.18637/jss.v048.i06) · [CDM 原论文](https://doi.org/10.18637/jss.v093.i14)
- **TNA、FTNA 和递归分析补验**。用 `tna` 1.3.1 对照首轮 Python 结果，两张 9×9 矩阵逐格吻合。用 `crqa` 2.1.0 对照 RQA、CRQA 和 MdRQA 的复现率、DET 和平均对角线长度，三项均吻合。自复现排除主对角线时同时使用 `rr_denom="valid"`，否则复现率分母仍含主对角线。MdRQA 原作者旧脚本及其论文案例尚未复现。[R 对照程序](run-original-packages.R) · [R 对照结果](original-package-results.csv)

## 需要保留的使用边界

- **预测与解释**。UCI 葡萄牙语成绩案例以已知第一学期成绩预测期末及格。163 条留出记录的 Brier 分数为 0.0765，训练集及格率基线为 0.1473。这里用单科随机留出检验流程，跨学校或跨学期的泛化待验。[UCI Student Performance](https://archive.ics.uci.edu/dataset/320/student+performance)
- **因果推断**。Project STAR 计算学校内小班与普通班的完整结局差异，并用学校内加权手算核对固定效应估计。当前分析按已记录班型与可用结局计算，严格的按原始分配分析仍待补。[AER 数据说明](https://cran.r-project.org/package=AER)
- **推荐**。Moodle 日志按时间留出，99 人可评估。物品余弦模型的 Precision@5 为 0.2667，热门度基线为 0.2687。留出点击的候选覆盖率为 51.62%。[教材数据](https://github.com/lamethods/data)
- **知识追踪**。R `BKT` 包的公开模拟数据按学生划分，125 位留出学生、1,258 次作答的 RMSE 为 0.3703，固定正确率基线为 0.4523。真实练习日志上的泛化待测。[BKT 包与模拟数据](https://cran.r-project.org/package=BKT)
- **话语编码**。DeliData 共 500 组，留出 125 组、2,695 条话语。MiniLM 加随机森林的宏平均 F1 为 0.691，多数类基线为 0.116。少数类 Disagree 的召回率为 0.115，宜保留人工复核。详见[逐类结果](discourse-results.json)。[DeliData 语料](https://github.com/gkaradzhov/delitoolkit) · [嵌入模型](https://huggingface.co/Xenova/all-MiniLM-L12-v2)
- **网络与过程**。ONA 用作者仓库 `ona` 0.1.4 跑通 3,824 条编码、48 个单位、36 个有序连接维度。所用 `tma` 旧窗口接口发出了弃用提示。过程挖掘验证了直接跟随图和描述性性能，流程发现及符合性分支仍待测试。[ONA 作者文档](https://qe-libs.org/cran/pkg/ona/)

## 重跑

从项目根目录运行。R 使用 4.6.2。已验证的主要软件版本为 `seqHMM` 2.2.0、`TraMineR` 2.2-14、`lavaan` 0.7-3、`mirt` 1.48、`GDINA` 2.13.2、`lme4` 2.1-0、`rENA` 0.4.17、`ona` 0.1.4、`tma` 0.3.12、`graphicalVAR` 0.4.1、`pompom` 0.2.1。其他依赖可从运行脚本的命名空间调用定位。ONA 及其指定版本依赖来自 [QE 软件包仓库](https://qe-libs.org/cran/)。

- 解压 UCI Student Performance 下载文件内的 `student.zip`，将 `student-por.csv` 放在 `research/validation/.data/`。从原仓库获取 DeliData，将小组语料放在同目录的 `deli/delitoolkit-main/delitoolkit/delidata_corpus/`。
- 将嵌入模型的 `onnx/model_quantized.onnx` 和 `tokenizer.json` 放在 `.data/`。两文件的 SHA256 见话语编码结果。话语编码使用 Python 3.12、onnxruntime 1.31.1、tokenizers 0.23.3、scikit-learn 1.9.1 和 pandas 3.0.1。

```powershell
Rscript --vanilla research/validation/run-open-data.R
Rscript --vanilla research/validation/run-original-packages.R
python -X utf8 research/validation/run-discourse.py
```

[R 批量验证程序](run-open-data.R) · [话语编码程序](run-discourse.py)

### 获取教材示例

从以下作者仓库的固定版本获取所需文件。将原文件放在 `research/materials` 下，保持表头和文件名。脚本会递归查找文件。

- [lamethods/data](https://github.com/lamethods/data/tree/470d24136c91c4c1e4c310dcdc4c300a2c573090) 提供 `Events.xlsx`、`DLT1 Edgelist.csv`、`DLT1 Nodes.csv`、`SequenceEngagementAchievement.xlsx`、`LongitudinalEngagement.csv` 和 `12_longitudinalRoles/simulated_roles.csv`。每个文件只保存一份。
- [lamethods/data2](https://github.com/lamethods/data2/tree/09801a37c90670b14755d935359cefb928526ae2) 提供 `lms.csv`、`df.csv`、`Motivation.xlsx`。
- [tna 作者仓库](https://github.com/sonsoleslp/tna/blob/a7638bfa90ddf85e752199a3a01f1598d8f62311/data/group_regulation.rda) 提供 `group_regulation.rda`。
- 首轮 Python 脚本还读取第 15、16、21 章的 Markdown 文本快照，文件名分别为 `ch15-tna.md`、`ch16-ftna.md`、`ch21-mle.md`。发布版附有首轮验证结果，使用该结果可直接运行 R 交叉核对脚本。
