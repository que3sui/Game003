# 03 · STDP / 脉冲神经网络

**核心理念**: STDP（Spike-Timing-Dependent Plasticity）是生物神经科学已经验证的突触可塑性规则："**同步放电的神经元连接增强，但精确的出时间差决定增强还是减弱**"。如果突触前脉冲早于突触后脉冲（因果顺序），连接增强（LTP）；反之减弱（LTD）。STDP 是**完全不需要反向传播**的学习规则。

**为什么重要**: 当前 AI 的核心痛点是能耗和依赖大规模标注数据。SNN 的脉冲通信本质上是稀疏、事件驱动的，能耗比 ANN 低 100-1000 倍。STDP 提供的无监督学习能力可以在完全无标注的情况下提取时序特征。

**大脑机制**: 突触前/突触后脉冲时序差 → 突触权重调整 | 频率依赖与 BCM 理论的结合 | 抑制性突触的可塑性 | 神经调质（多巴胺、乙酰胆碱）对 STDP 曲线的调节

---

## 已有相关研究

### 仓库

| 仓库 | ⭐ | 核心点 | 状态 |
|------|-----|-------|------|
| BrainCog-X/Brain-Cog (https://github.com/BrainCog-X/Brain-Cog) | 625 | 类脑与认知智能引擎（中国科学院自动化所）：包含多种 SNN 模型和 STDP 实现 | 📥 需 clone (bash setup.sh) |
| Jumaruba/SNN (https://github.com/Jumaruba/SNN) | 32 | 脉冲神经网络工具包：多种 SNN 模型和 STDP 训练算法 | 📥 需 clone (bash setup.sh) |
| NikhilMukraj/spiking-neural-networks (https://github.com/NikhilMukraj/spiking-neural-networks) | 25 | SNN 经典论文实现：LIF 模型、STDP、ANN-SNN 转换 | 📥 需 clone (bash setup.sh) |

### 核心论文（待下载/笔记）

- **A unified framework for SNN (Braindecode)**: 将SNN与深度学习框架结合的经典工具
- **Spiking Transformer**: 将自注意力机制在脉冲域实现
- **ANN-SNN conversion**: 将预训练ANN转换为SNN推理的经典方法
- **STDP-based unsupervised feature learning**: STDP在无监督卷积特征提取上的应用

---

## 基于现有基础的落地可能（从大到小）

| # | 方案 | 难度 | 原因 |
|---|------|------|------|
| 1 | ANN→SNN 转换实验 | 低 | 训练一个 ANN（如 Qwen3-1.7B 的 MLP 部分），用权重 + 阈值转换为 SNN 推理。验证能精度损失和能效提升 |
| 2 | STDP 用于序列模式识别 | 低 | 在简单时序任务上实现 STDP 学习（如 MNIST 时序版本），验证 STDP 的学习能力 |
| 3 | 混合 SNN-ANN 模型 | 中高 | 前几层用 SNN（高效特征提取），后几层用 ANN（精确分类/生成）。结合两长 |
| 4 | 脉冲 Transformer (SpikFormer) 适配 | 高 | 将 Transformer 的自注意力替换为脉冲版注意力机制。参考 BrainCog 中的相关工作 |
| 5 | 完全脉冲语言模型 | 很高 | 用纯 SNN 结构训练语言模型。当前还属于前沿探索，几乎没有成功的大规模案例 |

---

## 交叉连接

- [00-睡眠记忆巩固](./00-sleep-consolidation.md): STDP 是睡眠巩固的候选微观实现机制——重放过程通过 STDP 调整权重
- [02-局部学习](./02-local-learning.md): STDP 是最自然的局部学习规则——每个突触只看局部脉冲时序
- [04-ConvRNN](./04-convRNN.md): 循环网络中的 STDP 最自然——时序依赖的可塑性天然适配循环处理