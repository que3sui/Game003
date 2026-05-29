     1|# 04 · ConvRNN（卷积循环神经网络）
     2|
     3|**核心理念**: 生物视觉皮层不是"前馈一张图片 → 逐层提取特征"这么简单。大脑 V1 到 IT 层有大量的**反馈连接和水平连接**，视觉处理是循环（recurrent）的——同一区域的神经活动会在时间上反复处理同一个输入信息。ConvRNN 是将 CNN 的卷积结构 + RNN 的时间循环结合，比纯前馈 CNN 更接近生物视觉且更强。
     4|
     5|**为什么被遗忘**: Transformer 在视觉领域（ViT）主宰后，ConvRNN 几乎被遗忘。但 ViT 有 O(n²) 的计算复杂度问题，而 ConvRNN 保持线性复杂度，结合空间卷积权重共享和信息循环，在**低数据量**和**计算资源有限**的场景可能有独特优势。
     6|
     7|---
     8|
     9|## 已有相关研究
    10|
    11|### 仓库
    12|
    13|| 仓库                | ⭐  | 核心点                                      | 状态        |
    14|| ------------------- | --- | ------------------------------------------- | ----------- |
    15|| ./convrnns/         | 38  | ImageNet 预训练的卷积循环神经网络系列模型库 | ✅ 已 clone |
    16|
    17|### 核心论文
    18|
    19|- **Convolutional LSTM Network: A machine learning approach for precipitation nowcasting**: Xingjian et al. 2015 — 开创性工作
    20|- **Recurrent convolutional neural network for object recognition**: Liang & Hu, 2015
    21|- **Visual attention and recurrent net**: Mnih et al. 2014 — 视觉注意力中的循环机制
    22|- **Feedback networks**: Zamir et al. 2017 — 视觉处理中的反馈连接
    23|- **Deep recurrent convolutional neural network**: For sequence modeling
    24|- **Recurrent neural network for action recognition**: Donahue et al. 2015
    25|- **ConvRNN for video prediction**: Ranzato et al. 2014
    26|
    27|---
    28|
    29|## 基于现有基础的落地可能（从大到小）
    30|
    31|| #   | 方案                               | 难度 | 原因                                                                          |
    32|| --- | ---------------------------------- | ---- | ----------------------------------------------------------------------------- |
    33|| 1   | ConvLSTM 用于视频帧预测            | 低   | 经典 ConvLSTM 复现，在 moving MNIST 或 KTH 上验证循环卷积优于前馈             |
    34|| 2   | ConvRNN 用于时序视觉分类（小样本） | 低   | 在少量图像上训练，利用 RNN 的时序复用能力增强特征，对比 ViT 在小样本下的性能  |
    35|| 3   | 视频理解：ConvRNN 时序特征提取     | 中   | 用预训练的 ConvRNN 做视频帧序列的特征提取 + 分类                              |
    36|| 4   | 图像去噪/增强中的 ConvRNN 循环迭代 | 中   | 用 ConvRNN 对同一图片做多次"观察"，逐步改善输出（类似生物视觉的精细处理）     |
    37|| 5   | ConvRNN 作为 ViT 的低能耗替代      | 高   | 在中等规模数据集（CIFAR-100, Tiny ImageNet）上对比 ConvRNN vs ViT 的精度/能耗 |
    38|
    39|---
    40|
    41|## 交叉连接
    42|
    43|- [01-neuromodulation](./01-neuromodulation.md): 视觉注意力调制可以通过 ConvRNN 的门控机制实现
    44|- [03-stdp-snn](./03-stdp-snn.md): ConvRNN 中的时序依赖 = STDP 的自然应用场景
    45|- [05-predictive-coding](./05-predictive-coding.md): 预测编码模型天然是循环的——ConvRNN 是实现层级视觉预测编码的候选架构
    46|