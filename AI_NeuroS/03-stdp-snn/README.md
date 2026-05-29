     1|# 03 · STDP / 脉冲神经网络
     2|
     3|**核心理念**: STDP（Spike-Timing-Dependent Plasticity）是生物神经科学已经验证的突触可塑性规则："**同步放电的神经元连接增强，但精确的出时间差决定增强还是减弱**"。如果突触前脉冲早于突触后脉冲（因果顺序），连接增强（LTP）；反之减弱（LTD）。STDP 是**完全不需要反向传播**的学习规则。
     4|
     5|**为什么重要**: 当前 LLM 训练依赖 BP，BP 的串行梯度传播在模型规模、能耗、硬件效率上越来越接近物理极限。STDP 是全硬件友好（脉冲=0/1）、全并行、全局部，适合神经形态芯片。20x 以上的能效比潜力。
     6|
     7|---
     8|
     9|## 已有相关研究
    10|
    11|### 仓库
    12|
    13|| 仓库                                 | ⭐  | 核心点                                         | 状态        |
    14|| ------------------------------------ | --- | ---------------------------------------------- | ----------- |
    15|| ./Brain-Cog/                         | 625 | 中科院类脑认知智能引擎，多尺度脉冲神经网络平台 | ✅ 已 clone |
    16|| ./SNN/                               | 32  | 脉冲神经元模型、突触、SNN 实现合集             | ✅ 已 clone |
    17|| ./spiking-neural-networks/           | 25  | 整合-发放模型 + 电导突触实现                   | ✅ 已 clone |
    18|
    19|### 核心论文
    20|
    21|- **A spike-timing dependent plasticity (STDP) rule**: Bi & Poo, 1998 — 经典实验验证
    22|- **Competitive Hebbian learning through spike-timing-dependent plasticity**: Song et al. 2000
    23|- **Spiking neuron models**: Gerstner & Kistler, 2002 — 经典教材
    24|- **The power of STDP in temporal sequence learning**: Masquelier et al. 2008
    25|- **Supervised learning in spiking neural networks with STDP**: Ponulak & Kasinski, 2011
    26|- **Neuromorphic computing with spiking neural networks**: Schuman et al. 2017 — 综述
    27|- **Brain-inspired computing with spiking neural networks**: Roy et al. 2019
    28|- **Spiking neural networks and ANN-SNN conversion**: Hu et al. 2021
    29|
    30|---
    31|
    32|## 基于现有基础的落地可能（从大到小）
    33|
    34|| #   | 方案                               | 难度 | 原因                                                                                              |
    35|| --- | ---------------------------------- | ---- | ------------------------------------------------------------------------------------------------- |
    36|| 1   | ANN→SNN 转换实验                   | 低   | 训练一个 ANN（如 Qwen3-1.7B 的 MLP 部分），用权重 + 阈值转换为 SNN 推理。验证能精度损失和能效提升 |
    37|| 2   | STDP 用于序列模式识别              | 低   | 在简单时序任务上实现 STDP 学习（如 MNIST 时序版本），验证 STDP 的学习能力                         |
    38|| 3   | 脉冲 Transformer (SpikFormer) 适配 | 高   | 将 Transformer 的自注意力替换为脉冲版注意力机制。参考 BrainCog 中的相关工作                       |
    39|| 4   | 混合 SNN-ANN 模型                  | 中高 | 前几层用 SNN（高效特征提取），后几层用 ANN（精确分类/生成）。结合两长                             |
    40|| 5   | 完全脉冲语言模型                   | 很高 | 用纯 SNN 结构训练语言模型。当前还属于前沿探索，几乎没有成功的案例                                 |
    41|
    42|---
    43|
    44|## 交叉连接
    45|
    46|- [00-sleep-consolidation](./00-sleep-consolidation.md): STDP 是睡眠巩固的候选微观实现机制——重放过程通过 STDP 调整权重
    47|- [02-local-learning](./02-local-learning.md): STDP 是最自然的局部学习规则——每个突触只看局部脉冲时序
    48|- [04-convRNN](./04-convRNN.md): 循环网络中的 STDP 最自然——时序依赖本身就是 RNN 的核心
    49|- [05-predictive-coding](./05-predictive-coding.md): 预测编码中的误差信号可编码为脉冲频率，STDP 可调整预测权重
    50|