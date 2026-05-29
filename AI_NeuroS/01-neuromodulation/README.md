     1|# 01 · 神经调制架构
     2|
     3|**核心理念**: 大脑中存在多种神经调制系统（多巴胺、血清素、去甲肾上腺素、乙酰胆碱、组胺等），它们不是传输"信息"，而是调节神经网络的**状态**——注意力、学习率、动机、警觉度。当前 LLM 被"恒定的精确性"假设统治，缺少这种状态门控。
     4|
     5|**为什么重要**: DPO/RLHF 试图从外部对齐微调，而神经调制是从架构层面让模型自身具备"状态切换"能力——在不同的认知状态下产生不同的推理行为。
     6|
     7|---
     8|
     9|## 已有相关研究
    10|
    11|### 仓库
    12|
    13|| 仓库                                        | ⭐  | 核心点                                                                           | 状态        |
    14|| ------------------------------------------- | --- | -------------------------------------------------------------------------------- | ----------- |
    15|| ./Neuromodulatory-Control-Networks/   | 25  | 受脊椎动物脑神经调制系统启发的 LLM 架构修改，直接在 Transformer 中模拟多巴胺门控 | ✅ 已 clone |
    16|| ./predictive-forward-forward/               | 65  | Predictive forward-forward 用于训练神经生物学可塑的循环网络（改变信用分配机制）  | ✅ 已 clone |
    17|
    18|### 核心论文
    19|
    20|- **Dopamine, Reward Prediction Error, and Beyond**: Schultz, 2017 — 多巴胺的经典模型
    21|- **Neuromodulation and the State-Dependent Brain**: Marder, 2012 — 调制状态改变神经网络行为
    22|- **Acetylcholine and attention**: Sarter et al. — 乙酰胆碱=注意力切换
    23|- **Noradrenaline and arousal**: Aston-Jones & Cohen 2005 — 去甲肾上腺素=警觉度
    24|- **State-Dependent Modulation of Neural Circuits**: Bargmann & Marder, 2013
    25|- **Neuromodulatory Control of Neural Network Dynamics**: Krichmar, 2018
    26|
    27|---
    28|
    29|## 基于现有基础的落地可能（从大到小）
    30|
    31|| #   | 方案                                             | 难度 | 原因                                                                                                                                    |
    32|| --- | ------------------------------------------------ | ---- | --------------------------------------------------------------------------------------------------------------------------------------- |
    33|| 1   | Token 级"注意力度"调制（类似乙酰胆碱）           | 低   | 在 attention layer 加一个可学习的门控系数，控制注意力权重分布的"锐度"或"扩散度"。不需要改模型结构，只需在注意力分数上加调制参数         |
    34|| 2   | 分阶段推理：高数学模式 / 低创造模式 / 高探索模式 | 低   | 固定 prompt 层面的状态切换：不同任务使用不同的 system prompt 以及不同的 temperature/ top_p。最直接的实现                                |
    35|| 3   | Transformer 中植入"多巴胺能 TD 误差"门控         | 中   | 在 RLHF 微调阶段加入基于 TD 误差的动态学习率门控——信息量大的样本获得更大的梯度更新幅度。参考神经科学中多巴胺作为 RPE 的机制             |
    36|| 4   | 模型内嵌一个"调制器"小网络                       | 中高 | 用一个额外的小网络（类似 Adapter 的参数量）读取中间层状态，输出调制信号（attention gain / FFN scale）施加到主网络的各层。可以端到端训练 |
    37|| 5   | 完整的 Neuromodulatory Control Networks 复现     | 高   | 直接 clone NCNs 仓库，在 Qwen3-1.7B 上做实验验证调制模块是否提升推理质量                                                                |
    38|
    39|---
    40|
    41|## 交叉连接
    42|
    43|- [00-sleep-consolidation](./00-sleep-consolidation.md): 神经调制影响睡眠期记忆的"权重"分配——高 salience 的记忆在重放中获得更多的调制资源
    44|- [02-local-learning](./02-local-learning.md): 调制信号可以控制局部学习的学习率和方向（多巴胺的"该学什么"作用）
    45|- [04-convRNN](./04-convRNN.md): 视觉注意力的调制机制（上丘脑、丘脑网状核）在 RNN 中的模拟
    46|