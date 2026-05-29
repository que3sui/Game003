# 仓库交叉引用 & 共享 repo 映射

> 所有仓库通过 `bash setup.sh` 一键浅克隆到 AI_NeuroS 根目录。
> 运行脚本后会自动克隆下方所有仓库到 `AI_NeuroS/<repo-name>/`。

## 仓库 → 研究方向映射

| 仓库 | ⭐ | 所属方向 | GitHub URL |
|------|-----|---------|-----------|
| anda-brain | 59 | 00 睡眠记忆巩固 | https://github.com/ldclabs/anda-brain.git |
| brain-mem | 36 | 00 睡眠记忆巩固 | https://github.com/iCanDoAllThingszz/brain-mem.git |
| claude-engram | 32 | 00 睡眠记忆巩固 | https://github.com/mlapeter/claude-engram.git |
| Neuromodulatory-Control-Networks | 25 | 01 神经调制架构 | https://github.com/Mmorgan-ML/Neuromodulatory-Control-Networks.git |
| predictive-forward-forward | 65 | 02 局部学习 / 05 预测编码 | https://github.com/ago109/predictive-forward-forward.git |
| ContinualPTNCN | 12 | 02 局部学习 / 05 预测编码 | https://github.com/AnkurMali/ContinualPTNCN.git |
| Brain-Cog | 625 | 03 STDP/SNN | https://github.com/BrainCog-X/Brain-Cog.git |
| SNN | 32 | 03 STDP/SNN | https://github.com/Jumaruba/SNN.git |
| spiking-neural-networks | 25 | 03 STDP/SNN | https://github.com/NikhilMukraj/spiking-neural-networks.git |
| convrnns | 38 | 04 ConvRNN | https://github.com/neuroailab/convrnns.git |

## 使用方法

```bash
cd E:/AlphaLab/Game/explorer/AI_NeuroS
bash setup.sh
```

脚本会自动跳过已存在的目录，支持重复运行。克隆完成后可直接查看各方向文档中的代码引用。