     1|# 05 · 预测编码（Predictive Coding）
     2|
     3|**核心理念**: 大脑不是一个"被动接收信息 → 提取特征"的设备。Rao & Ballard 1999 提出的预测编码理论认为：**皮层各层级持续维护一个世界模型，不断生成对下一层输入的自顶向下的预测**，而"感知"学习信号就是**预测误差**——实际输入与预测之间的差异。只有预测误差向上传递。
     4|
     5|**为什么重要**: 这为自监督学习提供了全新的视角。当前的 ML 用交叉熵/对比损失做监督，而预测编码直接给了一个优雅的"无监督训练"框架：
     6|
     7|- 每个层学习预测下一层的活动
     8|- 学习信号（预测误差）只在相邻层间传递 → 天然局部学习
     9|- 推理 = 最小化全局预测误差（自由能原理）
    10|
    11|**自由能原理（Friston, 2010）**: 一切智能系统都在最小化其内部模型对世界的预测误差——既是感知的基础，也是行动的基础（通过行动改变输入使其符合预测）。
    12|
    13|---
    14|
    15|## 已有相关研究
    16|
    17|### 仓库
    18|
    19|| 仓库                              | ⭐  | 核心点                                          | 状态        |
    20|| --------------------------------- | --- | ----------------------------------------------- | ----------- |
    21|| ./ContinualPTNCN/                  | 12  | 局部递归预测编码网络，无需 BPTT，纯局部在线学习 | ✅ 已 clone |
    22|| ./predictive-forward-forward/     | 65  | 预测性前向-前向算法，与预测编码深层相关         | ✅ 已 clone |
    23|
    24|### 核心论文
    25|
    26|- **Predictive coding in the visual cortex**: Rao & Ballard, 1999 — 开创性论文
    27|- **A theory of cortical responses**: Friston, 2005 — 自由能原理应用于脑
    28|- **The free-energy principle**: Friston, 2010 — 自由能原理的完整陈述
    29|- **Predictive coding**: A review and commentary: Spratling, 2017
    30|- **Predictive coding: a theoretical and experimental review**: Walsh et al. 2020
    31|- **Can predictive coding explain learning in deep networks?**: Whittington & Bogacz, 2017
    32|- **Predictive coding can (almost) replace backprop**: Millidge et al. 2020
    33|- **Predictive coding as a model of cognition**: Clark, 2013 — 有名的哲学阐述
    34|- **Active inference**: Friston et al. 2017 — 行动+感知的统一框架
    35|
    36|---
    37|
    38|## 基于现有基础的落地可能（从大到小）
    39|
    40|| #   | 方案                                   | 难度 | 原因                                                                                                                              |
    41|| --- | -------------------------------------- | ---- | --------------------------------------------------------------------------------------------------------------------------------- |
    42|| 1   | 预测编码网络在 MNIST/简单图像上复现    | 低   | 用 PyTorch 实现 Rao & Ballard 的基本架构——层级 + 预测 + 误差传递，验证模型能学到特征                                              |
    43|| 2   | PC 作为自监督特征提取器                | 中   | 在无标注数据上训练预测编码网络，提取的特征用线性 probe 评估。对比 SimCLR / MAE                                                    |
    44|| 3   | PC 用于视频帧预测（时序预测编码）      | 中   | 在视频序列上实现层级预测——每一帧的预测误差作为"意外程度"信号                                                                      |
    45|| 4   | PC + LLM：用预测编码作为模型的对齐损失 | 高   | 用"预测精度"作为模型对某段文本"理解程度"的度量——模型预测准确的地方≈模型"理解"。这可能是可解释性的新工具                           |
    46|| 5   | Active Inference Agent                 | 很高 | 实现 Friston 的主动推断：agent 通过行动最小化预测误差。这在 RL 中可解释为"好奇驱动的探索"——agent 主动选择预测误差最大的行动来学习 |
    47|
    48|---
    49|
    50|## 交叉连接
    51|
    52|- [00-sleep-consolidation](./00-sleep-consolidation.md): 睡眠 = 离线预测误差最小化的过程。白天积累的预测误差在睡眠中被"消化"
    53|- [01-neuromodulation](./01-neuromodulation.md): 预测误差的精度（confidence）可能受到神经调制系统的影响（如乙酰胆碱调节预测误差权重）
    54|- [02-local-learning](./02-local-learning.md): 预测编码=天然局部学习——误差只在相邻层级间传播
    55|- [03-stdp-snn](./03-stdp-snn.md): 预测编码中的误差信号若用脉冲编码，SCDP 可能实现 STDP 类似的可塑性
    56|- [04-convRNN](./04-convRNN.md): 层级预测编码天然需要循环处理——ConvRNN 是实现层级视觉预测系统的最佳架构
    57|