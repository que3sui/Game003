#!/bin/bash
# setup.sh — 一键浅克隆所有参考文献仓库到 AI_NeuroS 根目录
# 用法: bash setup.sh

set -e

echo "=== 克隆仓库到 AI_NeuroS 根目录 ==="

clone_or_skip() {
  local dir="$1" url="$2" desc="$3"
  if [ -d "$dir" ]; then
    echo "  ✓ $dir ($desc) — 已存在，跳过"
  else
    echo "  ... 克隆 $dir ($desc)"
    git clone --depth 1 "$url" "$dir" 2>&1 | tail -1
    echo "  ✓ $dir 完成"
  fi
}

# 00-睡眠记忆巩固
clone_or_skip "anda-brain" "https://github.com/ldclabs/anda-brain.git" "基于 KIP+AndaDB 的 Agent 记忆系统"
clone_or_skip "brain-mem" "https://github.com/iCanDoAllThingszz/brain-mem.git" "Neo4j 海马体缓冲记忆"
clone_or_skip "claude-engram" "https://github.com/mlapeter/claude-engram.git" "Claude.ai 的类脑持久记忆"

# 01-神经调制
clone_or_skip "Neuromodulatory-Control-Networks" "https://github.com/Mmorgan-ML/Neuromodulatory-Control-Networks.git" "神经调制控制网络"

# 02-局部学习
clone_or_skip "predictive-forward-forward" "https://github.com/ago109/predictive-forward-forward.git" "预测前馈网络 (FF+PC)"
clone_or_skip "ContinualPTNCN" "https://github.com/AnkurMali/ContinualPTNCN.git" "持续学习预测目标网络"

# 03-STDP/SNN
clone_or_skip "Brain-Cog" "https://github.com/BrainCog-X/Brain-Cog.git" "类脑与认知智能引擎"
clone_or_skip "SNN" "https://github.com/Jumaruba/SNN.git" "脉冲神经网络工具包"
clone_or_skip "spiking-neural-networks" "https://github.com/NikhilMukraj/spiking-neural-networks.git" "SNN 经典论文实现"

# 04-ConvRNN
clone_or_skip "convrnns" "https://github.com/neuroailab/convrnns.git" "神经AI实验室的ConvRNN"

echo "=== 全部完成 ==="
echo "共 $(ls -d */ 2>/dev/null | wc -l) 个仓库"
echo "请查看 docs/cross-cutting/repo-mapping.md 获取详细引用信息"