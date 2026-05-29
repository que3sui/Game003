# 04 · ConvRNN（卷积循环神经网络）

**核心理念**: 生物视觉皮层不是"前馈一张图片 → 逐层提取特征"这么简单。大脑 V1 到 IT 层有大量的**反馈连接和水平连接**，视觉处理是循环（recurrent）的——同一区域的神经活动会在时间上反复处理同一个输入信息。ConvRNN 是将 CNN 的卷积结构 + RNN 的时间循环结合，比纯前馈 CNN 更接近生物视觉且更强。

**为什么重要**: ViT 需要大量数据预训练才能达到好的效果；ConvRNN 通过时间循环在推理时实现"深度"处理，参数量更少、对小数据集更友好。在某些视觉任务上，参数量仅为 ViT 的 1/10 时仍能匹敌性能。

**大脑机制**: V1 层 → 水平连接（同一层的相邻神经元互相影响） | 反馈连接（高层到低层的"期望"影响感知） | 时间集成（多帧整合提供更丰富的特征信息）

---

## 已有相关研究

### 仓库

| 仓库 | ⭐ | 核心点 | 状态 |
|------|-----|-------|------|
| neuroailab/convrnns (https://github.com/neuroailab/convrnns) | 38 | 神经AI实验室的 ConvRNN 实现：循环卷积网络在视觉任务上的应用 | 📥 需 clone (bash setup.sh) |

### 核心论文（待下载/笔记）

- **Deep recurrent convolutional neural network for video analysis**: 将ConvLSTM用于视频理解
- **Recurrent convolutional neural network for visual recognition**: ConvRNN用于图像分类
- **LoopNet: Exploring convolutional recurrent networks**: 探索ConvRNN在循环迭代中的深度效果
- **Feedback Networks**: 用反馈连接增强视觉特征提取

---

## 基于现有基础的落地可能（从大到小）

| # | 方案 | 难度 | 原因 |
|---|------|------|------|
| 1 | ConvLSTM 用于视频帧预测 | 低 | 经典 ConvLSTM 复现，在 moving MNIST 或 KTH 上验证循环卷积优于前馈 |
| 2 | ConvRNN 用于时序视觉分类（小样本） | 低 | 在少量图像上训练，利用 RNN 的时序复用能力增强特征，对比 ViT 在小样本下的性能 |
| 3 | 视频理解：ConvRNN 时序特征提取 | 中 | 用预训练的 ConvRNN 做视频帧序列的特征提取 + 分类 |
| 4 | 图像去噪/增强中的 ConvRNN 循环迭代 | 中 | 用 ConvRNN 对同一图片做多次"观察"，逐步改善输出（类似生物视觉的精细处理） |
| 5 | ConvRNN 作为 ViT 的低能耗替代 | 高 | 在中等规模数据集（CIFAR-100, Tiny ImageNet）上对比 ConvRNN vs ViT 的精度/能耗 |

---

## 交叉连接

- [01-神经调制架构](./01-neuromodulation.md): ConvRNN 的循环激活动态与注意力调制机制的交互可以借鉴调制网络设计
- [03-STDP/SNN](./03-stdp-snn.md): 循环结构中的时序处理与 SNN 的脉冲时序有天然联系
- [05-预测编码](./05-predictive-coding.md): ConvRNN 每步的误差传递本质上就是一种预测编码——当前步预测下一步