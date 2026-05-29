# 00 · 睡眠记忆巩固

**核心理念**: 生物大脑在睡眠中通过海马体→新皮层的重放来巩固记忆。当前 AI Agent 的长期记忆机制（RAG、KV cache）没有"离线整理"阶段——Agent 拥有的知识越多，检索信噪比越低、上下文膨胀越严重。

**大脑机制**: 非快速眼动睡眠(NREM) → 慢波振荡 → 海马体重放 → 突触权重调整 → 记忆从临时存储(海马)转移到长期存储(新皮层) → 突触下调(减少噪声)

---

## 已有相关研究

### 仓库

| 仓库 | ⭐ | 核心点 | 状态 |
|------|-----|-------|------|
| ldclabs/anda-brain (https://github.com/ldclabs/anda-brain) | 59 | 基于 KIP+AndaDB 的睡眠记忆巩固，agent 记忆系统 | 📥 需 clone (bash setup.sh) |
| iCanDoAllThingszz/brain-mem (https://github.com/iCanDoAllThingszz/brain-mem) | 36 | 海马体缓冲、工作记忆、睡眠巩固 via Neo4j 图数据库 | 📥 需 clone (bash setup.sh) |
| mlapeter/claude-engram (https://github.com/mlapeter/claude-engram) | 32 | Claude.ai 的类脑持久记忆，含遗忘曲线、睡眠巩固，全在 chat 界面内运行 | 📥 需 clone (bash setup.sh) |

### 核心论文（待下载/笔记）

- **CLS (Complementary Learning Systems)**: McClelland et al. 1995 — 海马->新皮层双系统记忆理论的基础
- **Sleep and Memory Consolidation**: Rasch & Born, 2013 — 睡眠巩固的经典综述
- **The hippocampus and memory consolidation**: Squire et al. 2015
- **Awake reactivation vs sleep reactivation**: (offline replay for continual learning)
- **Sleep as a solution to catastrophic forgetting in neural networks**: Draelos et al.
- **Complementary learning systems for continual learning in neural networks**: NOHL 2020

---

## 基于现有基础的落地可能（从大到小）

| # | 方案 | 难度 | 原因 |
|---|------|------|------|
| 1 | Agent 日志 → 离线重放 → 关键记忆压缩 | 低 | 最简单的实现：把 agent 交互日志在空闲时自动 replay 到 prompt 中做"睡前回顾"，不需要改模型 |
| 2 | 遗忘曲线 + 记忆评分 → 自动清理低价值记忆 | 低 | 参考 claude-engram 的思路，每个记忆条目加上 salience score，随时间衰减，达到阈值后遗忘 |
| 3 | 记忆图数据库 + 睡眠期图压缩 | 中 | 用 Neo4j 存记忆图(brain-mem)，睡眠期间跑图剪枝、合并冗余节点、提升关系权重 |
| 4 | 海马缓冲 + 经验重放 → 类 DQN 但用于 Agent | 中 | 用临时 buffer 存短期经验，在空闲时做重放训练（不限于 RL，也包括交互经验） |
| 5 | 类睡眠就地重放 + 突触下调 → 免于灾难性遗忘 | 高 | 在模型参数层级做"睡眠"：先在 replay data 上重放加强，再做突触下调清除噪声。需要修改训练流程 |

---

## 交叉连接

- [01-神经调制架构](./01-neuromodulation.md): 多巴胺能调制影响睡眠期记忆的权重分配，高 salience 的记忆在睡眠中会更优先被巩固
- [03-STDP/SNN](./03-stdp-snn.md): STDP 是睡眠巩固的候选微观机制——时序重放 + 脉冲时序可塑性
- [05-预测编码](./05-predictive-coding.md): 睡眠可以视为离线预测误差最小化——白天遇到的模式在睡眠中被"学习到的模型"反复最小化预测误差