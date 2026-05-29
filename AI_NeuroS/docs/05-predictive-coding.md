# 05 · 预测编码（Predictive Coding）

**核心理念**: 大脑不是一个"被动接收信息 → 提取特征"的设备。Rao & Ballard 1999 提出的预测编码理论认为：**皮层各层级持续维护一个世界模型，不断生成对下一层输入的自顶向下的预测**，而"感知"学习信号就是**预测误差**——实际输入与预测之间的差异。只有预测误差向上传递。

**为什么重要**: 这为自监督学习提供了一个全新的范式：不需要标签，只需要来自下一层的预测与来自上一层的输入之间的差异即可学习。预测编码还是统一"感知"和"行动"的框架——Active Inference 通过最小化预测误差同时驱动学习和行为。

**大脑机制**: 皮层层级结构 → 自上而下的预测流 | 自下而上的误差流 | 精确编码（预测误差人小决定是否向上传递，类似于方差控制）

---

## 已有相关研究

### 仓库

| 仓库 | ⭐ | 核心点 | 状态 |
|------|-----|-------|------|
| ago109/predictive-forward-forward (https://github.com/ago109/predictive-forward-forward) | 65 | 预测前馈网络：结合 Forward-Forward 和 Predictive Coding 的局部学习框架 | 📥 需 clone (bash setup.sh) |
| AnkurMali/ContinualPTNCN (https://github.com/AnkurMali/ContinualPTNCN) | 12 | 持续学习预测目标网络：基于预测编码的持续学习实现 | 📥 需 clone (bash setup.sh) |

### 核心论文（待下载/笔记）

- **Predictive coding in the visual cortex**: Rao & Ballard (1999) — 预测编码的奠基性论文
- **Predictive coding networks**: Ororbia & Kifer (2022) — 现代PCN框架和深度学习扩展
- **A free energy principle for the brain**: Friston (2010) — 主动推断的理论基础
- **Backpropagation and the brain (The credit assignment problem)**: Whittington & Bogacz (2019) — 预测编码作为BP的生物学合理替代方案
- **Learning by the dendritic prediction of somatic spiking**: Urbanczik & Senn (2014) — 树突预测作为局部学习的基础

---

## 基于现有基础的落地可能（从大到小）

| # | 方案 | 难度 | 原因 |
|---|------|------|------|
| 1 | 预测编码网络在 MNIST/简单图像上复现 | 低 | 用 PyTorch 实现 Rao & Ballard 的基本架构——层级 + 预测 + 误差传递，验证模型能学到特征 |
| 2 | PC 作为自监督特征提取器 | 中 | 在无标注数据上训练预测编码网络，提取的特征用线性 probe 评估。对比 SimCLR / MAE |
| 3 | PC 用于视频帧预测（时序预测编码） | 中 | 在视频序列上实现层级预测——每一帧的预测误差作为"意外程度"信号 |
| 4 | PC + LLM：用预测编码作为模型的对齐损失 | 高 | 用"预测精度"作为模型对某段文本"理解程度"的度量——模型预测准确的地方≈模型"理解"。这可能是可解释性的新工具 |
| 5 | Active Inference Agent | 很高 | 实现 Friston 的主动推断：agent 通过行动最小化预测误差。这在 RL 中可解释为"好奇驱动的探索"——agent 主动选择预测误差最大的行动来学习 |

---

## 交叉连接

- [00-睡眠记忆巩固](./00-sleep-consolidation.md): 睡眠可以视为离线预测误差最小化——白天遇到的模式在睡眠中被"学习到的模型"反复最小化预测误差
- [02-局部学习](./02-local-learning.md): 预测编码本质上就是一种局部学习规则——误差在相邻层之间传递，不需要全局 BP
- [04-ConvRNN](./04-convRNN.md): 循环网络中的时序预测与预测编码的"当前步预测下一步"有直接对应关系