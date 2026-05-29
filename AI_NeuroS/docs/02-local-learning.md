# 02 · 局部学习规则

**核心理念**: 生物大脑的突触可塑性不依赖"反向传播错误信号穿过整个网络"（BP 在生物学上是不可能的）。局部学习探索的是：**每个神经元/突触仅依靠局部可用信息（突触前活动、突触后活动、局部误差信号）来完成学习**。这对 AI 至关重要——BP 的串行性、梯度消失、高能耗在放大到万亿参数模型时已成瓶颈。

**类比**: BP 像集中式指挥——所有决策依赖中央指挥部（loss 计算的起点）来分配指导。局部学习像分布式自治系统——每个"城市"（神经元节点）根据周边状态自行决定如何调整。

**大脑机制**: 突触可塑性（STDP、BCM 规则） | 局部树突计算（以树突为单位的局部处理） | 神经调制（多巴胺等信号作为全局调节，而非全局梯度）

---

## 已有相关研究

### 仓库

| 仓库 | ⭐ | 核心点 | 状态 |
|------|-----|-------|------|
| ago109/predictive-forward-forward (https://github.com/ago109/predictive-forward-forward) | 65 | 预测前馈网络：结合 Forward-Forward 和 Predictive Coding 的局部学习框架 | 📥 需 clone (bash setup.sh) |
| AnkurMali/ContinualPTNCN (https://github.com/AnkurMali/ContinualPTNCN) | 12 | 持续学习预测目标网络：局部学习实现持续学习 | 📥 需 clone (bash setup.sh) |

### 核心论文（待下载/笔记）

- **The Forward-Forward Algorithm**: Hinton, G. (2022) — 用正相和负相的前向传播代替反向传播
- **Predictive Coding Networks**: Ororbia & Kifer (2022) — 基于预测编码的局部学习框架
- **Direct Feedback Alignment**: Nøkland (2016) — 用随机反馈权重代替精确的BP梯度传递
- **Equilibrium Propagation**: Scellier & Bengio (2017) — 基于能量函数的局部学习规则

---

## 基于现有基础的落地可能（从大到小）

| # | 方案 | 难度 | 原因 |
|---|------|------|------|
| 1 | Forward-Forward 在小型 MLP 上复现验证 | 低 | Hinton 的原实验在 MNIST，用 FF 达到 1.25% 错误率。在小模型上复现体验 FF 的训练行为 |
| 2 | FF 的 Transformer 适配层 | 中 | 在 Transformer 的部分层（如 FFN 层）使用局部学习，其余层保持 BP。混合训练 |
| 3 | 预测编码网络用于自监督学习 | 中 | 在 ConvNet 或简单时序模型上实现 PCN，验证预测编码能否从视频帧预测中获得语义特征 |
| 4 | 局部学习 + 蒸馏（OPSD 经验迁移） | 中高 | 用局部学习规则来训练 student model，用 BP-trained teacher 提供"正相示例" |
| 5 | 完全局部学习的语言模型 | 很高 | 扔掉反向传播，用 FF 或 PCN 训练一个语言模型。这是终极目标，但当前还没有成功的大规模案例 |

---

## 交叉连接

- [00-睡眠记忆巩固](./00-sleep-consolidation.md): 局部学习天然适合离线巩固——不需要在巩固时重建完整的计算图
- [03-STDP/SNN](./03-stdp-snn.md): STDP 是生物学验证的局部学习规则，FF/PCN 与 STDP 有深层联系
- [05-预测编码](./05-predictive-coding.md): 预测编码本质上就是局部学习——误差在局部神经元间传播，不依赖全局 BP