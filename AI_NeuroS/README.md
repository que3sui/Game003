# 探索者 · Explorer

**神经科学 ⟷ AI 交叉前沿研究项目**

> 基础学科启发 AI（神经科学→新架构）
> AI 赋能基础学科（AI→神经科学模拟与理解）

## 核心研究方向（共6个）

| 编号 | 方向 | 来源灵感 | AI 赋能潜力 |
|------|------|---------|-----------|
| 00 | 睡眠记忆巩固 | 海马体→新皮层记忆重放 | Agent 长期记忆免于 CW |
| 01 | 神经调制架构 | 多巴胺/血清素/去甲肾上腺素 → 状态门控 | LLM 推理状态切换 |
| 02 | 局部学习规则 | 生物突触可塑性（无反向传播） | 低能耗在线学习 |
| 03 | STDP 脉冲可塑性 | 脉冲时序依赖可塑性 | 无梯度学习 + SNN |
| 04 | ConvRNN | 视觉皮层循环处理 | 低能耗视觉模型 |
| 05 | 预测编码 | 皮层层级预测处理 | 自监督学习新范式 |

## 目录结构

```
AI_NeuroS/
├── README.md                 ← 你在这里
├── LOG.md                    ← 贯穿全局的逻辑链条（每次会话后维护）
├── 00-sleep-consolidation.md ← 方向文档
├── 01-neuromodulation.md
├── 02-local-learning.md
├── 03-stdp-snn.md
├── 04-convRNN.md
├── 05-predictive-coding.md
├── feasibility-00-sleep-consolidation.md  ← 各方向落地可能性
├── feasibility-01-neuromodulation.md
├── feasibility-02-local-learning.md
├── feasibility-03-stdp-snn.md
├── feasibility-04-convRNN.md
├── feasibility-05-predictive-coding.md
├── mapping.md               ← 方向交叉映射
├── repo-mapping.md           ← 仓库交叉引用
├── 00-sleep-consolidation/   ← 仓库目录
├── 01-neuromodulation/
├── 02-local-learning/
├── 03-stdp-snn/
├── 04-convRNN/
└── 05-predictive-coding/
```

## 工作流

1. 先读 `Ai_NeuroS/` 下的 `.md` 方向文档理解前沿
2. 读 `feasibility-*.md` 判断落地优先级
3. 在仓库目录中查看论文开源实现
4. 完成后更新 `LOG.md` 记录跨方向洞见