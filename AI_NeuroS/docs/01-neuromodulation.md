# 01 · 神经调制架构

**核心理念**: 大脑中存在多种神经调制系统（多巴胺、血清素、去甲肾上腺素、乙酰胆碱、组胺等），它们不是传输"信息"，而是调节神经网络的**状态**——注意力、学习率、动机、警觉度。当前 LLM 被"恒定的精确性"假设统治，缺少这种状态门控。

**为什么重要**: DPO/RLHF 试图从外部对齐微调，而神经调制是从架构层面让模型自身具备"状态切换"能力——在不同推理阶段自适应调整推理深度、注意力范围、生成风格。

**大脑机制**: 基底前脑 → 乙酰胆碱（注意机制） | 腹侧被盖区(VTA) → 多巴胺（奖励、动机、学习信号） | 中缝核 → 血清素（情绪、时间尺度） | 蓝斑 → 去甲肾上腺素（觉醒度、警觉性）

---

## 已有相关研究

### 仓库

| 仓库 | ⭐ | 核心点 | 状态 |
|------|-----|-------|------|
| Mmorgan-ML/Neuromodulatory-Control-Networks (https://github.com/Mmorgan-ML/Neuromodulatory-Control-Networks) | 25 | 神经调制控制网络：在Transformer中加入调制向量，控制推理过程中的注意力和FFN计算模式 | 📥 需 clone (bash setup.sh) |

### 核心论文（待下载/笔记）

- **Neuromodulatory Control Networks**: Ororbia, A. (2023) — 提出NCNs概念，将神经调制的"状态门控"引入Transformer
- **Basal forebrain cholinergic modulation**: (乙酰胆碱如何影响注意力和认知控制)
- **Dopamine and reward prediction error**: (RL中已经使用的概念，但神经科学上的精确实现与AI间的差距)
- **Locus coeruleus-norepinephrine system**: (去甲肾上腺素如何控制觉醒状态和任务切换)

---

## 基于现有基础的落地可能（从大到小）

| # | 方案 | 难度 | 原因 |
|---|------|------|------|
| 1 | Token 级注意力度调制（类似乙酰胆碱） | 低 | 在 attention layer 加一个可学习的门控系数，控制注意力权重分布的"锐度"或"扩散度"。不需要改模型结构，只需在注意力分数上加调制参数 |
| 2 | 分阶段推理：高数学模式 / 低创造模式 / 高探索模式 | 低 | 固定 prompt 层面的状态切换：不同任务使用不同的 system prompt 以及不同的 temperature/ top_p。最直接的实现 |
| 3 | Transformer 中植入"多巴胺能 TD 误差"门控 | 中 | 在 RLHF 微调阶段加入基于 TD 误差的动态学习率门控——信息量大的样本获得更大的梯度更新幅度。参考神经科学中多巴胺作为 RPE 的机制 |
| 4 | 模型内嵌一个"调制器"小网络 | 中高 | 用一个额外的小网络（类似 Adapter 的参数量）读取中间层状态，输出调制信号（attention gain / FFN scale）施加到主网络的各层。可以端到端训练 |
| 5 | 完整的 Neuromodulatory Control Networks 复现 | 高 | 直接 clone NCNs 仓库，在 Qwen3-1.7B 上做实验验证调制模块是否提升推理质量 |

---

## 交叉连接

- [00-睡眠记忆巩固](./00-sleep-consolidation.md): 多巴胺能调制影响睡眠期记忆的权重分配，高 salience 的记忆在睡眠中会更优先被巩固
- [02-局部学习](./02-local-learning.md): 调制信号可以控制局部学习的学习率和方向（多巴胺的"该学什么"作用）
- [04-ConvRNN](./04-convRNN.md): 视觉注意力的调制机制与注意力锐度的关系，能否借鉴