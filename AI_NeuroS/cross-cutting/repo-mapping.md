# 仓库交叉引用 & 共享 repo 映射

> 由于 Windows 不支持跨目录 symlink，共享仓库在每个研究方向中单独 clone（--depth 1 浅克隆，无冗余问题）。

## 仓库 → 研究方向映射

| 仓库                                                | ⭐  | 所属方向                  | 本地路径                                            |
| --------------------------------------------------- | --- | ------------------------- | --------------------------------------------------- |
| ./00-sleep-consolidation/repos/anda-brain/           | 59  | 00 睡眠记忆巩固           | ./00-sleep-consolidation/repos/anda-brain/           |
| ./00-sleep-consolidation/repos/brain-mem/            | 36  | 00 睡眠记忆巩固           | ./00-sleep-consolidation/repos/brain-mem/            |
| ./00-sleep-consolidation/repos/claude-engram/        | 32  | 00 睡眠记忆巩固           | ./00-sleep-consolidation/repos/claude-engram/        |
| ./01-neuromodulation/repos/Neuromodulatory-Control-Networks/ | 25  | 01 神经调制架构           | ./01-neuromodulation/repos/Neuromodulatory-Control-Networks/ |
| ./02-local-learning/repos/predictive-forward-forward/ | 65  | 02 局部学习 / 05 预测编码 | ./02-local-learning/repos/predictive-forward-forward/ |
| ./02-local-learning/repos/ContinualPTNCN/            | 12  | 02 局部学习 / 05 预测编码 | ./02-local-learning/repos/ContinualPTNCN/            |
| ./03-stdp-snn/repos/Brain-Cog/                       | 625 | 03 STDP/SNN               | ./03-stdp-snn/repos/Brain-Cog/                       |
| ./03-stdp-snn/repos/SNN/                             | 32  | 03 STDP/SNN               | ./03-stdp-snn/repos/SNN/                             |
| ./03-stdp-snn/repos/spiking-neural-networks/         | 25  | 03 STDP/SNN               | ./03-stdp-snn/repos/spiking-neural-networks/         |
| ./04-convRNN/repos/convrnns/                         | 38  | 04 ConvRNN                | ./04-convRNN/repos/convrnns/                         |
| ./05-predictive-coding/repos/predictive-forward-forward/ | 65  | 05 预测编码               | ./05-predictive-coding/repos/predictive-forward-forward/ |
| ./05-predictive-coding/repos/ContinualPTNCN/         | 12  | 05 预测编码               | ./05-predictive-coding/repos/ContinualPTNCN/         |

## 待探索但尚未 clone 的仓库（未来论文跟进）

暂无更多。后续发现新仓库按此模式添加。
