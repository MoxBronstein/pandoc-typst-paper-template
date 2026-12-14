---
title: "示例研究记录：Pandoc + Typst 自动排版模板"
subtitle: "个人维护 · 公开研究记录（非正式发表，未经同行评议）"
author:
  - "Moxb (MoxBronstein)"
repo: "https://github.com/MoxBronstein/euclidean-tensor-spectrum-quantum-networks"
date: "2026-12-14"
version: "v2.2"
lang: "zh"
abstract: |
  这是一份用于验证 Pandoc + Typst 模板的最小示例文档，展示了 YAML 头部元数据、自动编号章节、定理与证明环境、行间公式以及紧凑三线表。
---

::: {.disclosure title="声明"}
AI 使用披露：本研究记录由 AI 协作生成并经人工核验，仅作为公开技术报告与可复现研究记录发布。
:::

# 引言

在无公共源量子网络 $G=(V,E)$ 中，独立源约束使可实现集合成为非凸半代数集。

# 核心定理示例

::: {.theorem title="基本几何障碍定理"}
若目标态 $|\Psi\rangle$ 可由网络态 $\bigotimes_{e\in E}|\psi_e\rangle$ 经渐近催化 SLOCC 制备，则对任意欧氏嵌入 $x: V \to \mathbb{R}^D$，必有：

$$H(|\Psi\rangle; x) \le \sum_{e=(u,v)\in E} \|x_u - x_v\|_2 \log_2 r_e.$$
:::

::: {.proof}
由 Strassen 谱点乘性 $F_S(\Psi^{\otimes m}\otimes C) = F_S(\Psi)^m F_S(C)$，两边取对数并除以 $m \to \infty$，催化剂贡献趋于 $0$，即得上界。
:::

::: {.remark title="使用提示"}
所有章节号、定理号及证明结束符均由 Typst 模板自动生成，请勿在 Markdown 中手写编号。
:::

# 基准对比表

| 目标态 | 局域维数 | See-Saw $\mu^2$ | SDP 上界 | 最小单边容量 | 判定结论 |
| :--- | :---: | :---: | :---: | :---: | :--- |
| $|GHZ_2\rangle$ | $2$ | $0.500$ | $0.683$ | $0.500$ ebit | 单拷贝禁区；纯态渐近需 $0.5$ ebit/边 |
| $|W_3\rangle$ | $2$ | $0.667$ | $0.760$ | $[0.459, 0.500]$ | 单拷贝禁区；border-SLOCC 可达 |
| $|RC_6\rangle$ | $4$ | $1.000$ | $1.000$ | $1.000$ ebit | 位于独立网 $\Delta_I$ 内，可制备 |
