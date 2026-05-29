# ConvRNN · 落地可能性排名

| # | 方案 | 难度 | 原因 |
|---|------|------|------|
| 1 | ConvLSTM 用于视频帧预测 | 低 | 经典 ConvLSTM 复现，在 moving MNIST 或 KTH 上验证循环卷积优于前馈 |
| 2 | ConvRNN 用于时序视觉分类（小样本） | 低 | 在少量图像上训练，利用 RNN 的时序复用能力增强特征，对比 ViT 在小样本下的性能 |
| 3 | 视频理解：ConvRNN 时序特征提取 | 中 | 用预训练的 ConvRNN 做视频帧序列的特征提取 + 分类 |
| 4 | 图像去噪/增强中的 ConvRNN 循环迭代 | 中 | 用 ConvRNN 对同一图片做多次"观察"，逐步改善输出（类似生物视觉的精细处理） |
| 5 | ConvRNN 作为 ViT 的低能耗替代 | 高 | 在中等规模数据集（CIFAR-100, Tiny ImageNet）上对比 ConvRNN vs ViT 的精度/能耗 |