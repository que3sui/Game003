     1|# 02 · 局部学习规则
     2|
     3|**核心理念**: 生物大脑的突触可塑性不依赖"反向传播错误信号穿过整个网络"（BP 在生物学上是不可能的）。局部学习探索的是：**每个神经元/突触仅依靠局部可用信息（突触前活动、突触后活动、局部误差信号）来完成学习**。这对 AI 至关重要——BP 的串行性、梯度消失、高能耗在放大到万亿参数模型时已成瓶颈。
     4|
     5|**类比**: BP 像集中式指挥——所有决策依赖中央指令下传；局部学习像市场机制——每个主体根据局部信息做决策，全局秩序涌现。
     6|
     7|---
     8|
     9|## 已有相关研究
    10|
    11|### 仓库
    12|
    13|| 仓库                              | ⭐  | 核心点                                                             | 状态        |
    14|| --------------------------------- | --- | ------------------------------------------------------------------ | ----------- |
    15|| ./predictive-forward-forward/       | 65  | 预测性前向-前向算法，神经生物学可塑的循环网络信用分配，不依赖 BPTT | ✅ 已 clone |
    16|| ./ContinualPTNCN/                  | 12  | 局部递归预测编码网络，纯局部学习，无需 BPTT，可在线学习            | ✅ 已 clone |
    17|
    18|### 核心论文
    19|
    20|- **Forward-Forward Algorithm**: Hinton, 2022 — 用"正相+负相"对比替代反向传播
    21|- **Predictive Forward-Forward**: Ororbia & Mali, 2023 — 前向-前向的预测编码扩展
    22|- **Target Propagation**: Lee et al. 2015 — 用目标传播替代误差反向传播
    23|- **Difference Target Propagation**: Lee et al. 2015 — 更生物真实的扩展
    24|- **Credit Assignment Through Neural Dynamics**: Scellier & Bengio, 2017 — 平衡传播
    25|- **Biologically plausible deep learning**: Lillicrap et al. 2020 — 综述
    26|- **A framework for machine learning based on local learning rules**: Miconi, 2017
    27|- **Local learning rules for deep neural networks**: Frenkel et al. 2021
    28|
    29|---
    30|
    31|## 基于现有基础的落地可能（从大到小）
    32|
    33|| #   | 方案                                  | 难度 | 原因                                                                                    |
    34|| --- | ------------------------------------- | ---- | --------------------------------------------------------------------------------------- |
    35|| 1   | Forward-Forward 在小型 MLP 上复现验证 | 低   | Hinton 的原实验在 MNIST，用 FF 达到 1.25% 错误率。在小模型上复现体验 FF 的训练行为      |
    36|| 2   | FF 的 Transformer 适配层              | 中   | 在 Transformer 的部分层（如 FFN 层）使用局部学习，其余层保持 BP。混合训练               |
    37|| 3   | 预测编码网络用于自监督学习            | 中   | 在 ConvNet 或简单时序模型上实现 PCN，验证预测编码能否从视频帧预测中获得语义特征         |
    38|| 4   | 局部学习 + 蒸馏 (OPSD 经验迁移)       | 中高 | 用局部学习规则来训练 student model，用 BP-trained teacher 提供"正相示例"                |
    39|| 5   | 完全局部学习的语言模型                | 很高 | 扔掉反向传播，用 FF 或 PCN 训练一个语言模型。这是终极目标，但当前还没有成功的大规模案例 |
    40|
    41|---
    42|
    43|## 交叉连接
    44|
    45|- [00-sleep-consolidation](./00-sleep-consolidation.md): 局部学习天然适合离线巩固——不需要在巩固时重建完整的计算图
    46|- [03-stdp-snn](./03-stdp-snn.md): STDP 是生物学验证的局部学习规则，FF/PCN 与 STDP 有深层联系
    47|- [05-predictive-coding](./05-predictive-coding.md): 预测编码本质上就是局部学习——误差信号只在相邻层级间传输
    48|