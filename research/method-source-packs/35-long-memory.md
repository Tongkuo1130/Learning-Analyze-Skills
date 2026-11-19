# 长记忆分析与 Whittle 估计 · 阅读笔记

## 方法与实操要点

- 先保存实际采样间隔并检查趋势、结构变化、缺测与季节性。长期依赖判断需要与短记忆、结构断点等替代模型比较。
- Whittle 以频域似然估计谱参数。归档教程使用 ARFIMA(0,d,0) 的理论谱与周期图并优化 α。换软件时核对参数化、频带、差分和反变换。
- 当估计触及参数边界时，查看优化与备选模型。项目复现了 111 周的教程计算及边界情况，结果适用于核对算法。

## 分析示例

若一条周度序列前半学期均值低、后半学期均值高，先检查制度变化或趋势，再判断低频能量是否支持长记忆。用短记忆和断点替代模型比较，保存估计频带及参数边界。

## 书目和章节

- §2 模型与频域估计，§3.2.3 原案例的拟合与边界处理。Advanced learning analytics methods - 21  Detecting Long-Memory Psychological Processes in Academic Settings Using Whittle’s Maximum Likelihood Estimator: An Application with R
