---
title: "Example Research Note: Pandoc + Typst Automated Typesetting Template"
subtitle: "Self-maintained · Public research record (informal report, not peer-reviewed)"
author:
  - "Moxb (MoxBronstein)"
repo: "https://github.com/MoxBronstein/pandoc-typst-paper-template"
date: "2026-12-14"
version: "v2.2"
lang: "en"
abstract: |
  This is a minimal example document for validating the Pandoc + Typst template. It demonstrates YAML frontmatter metadata, auto-numbered sections, theorem and proof environments, display equations, and a compact three-line table.
---

::: {.disclosure title="Disclosure"}
AI-use disclosure: This research note was generated with AI assistance and human-verified, released solely as a public technical report and reproducible research record.
:::

# Introduction

In a public-source quantum network $G=(V,E)$, the independent-source constraint makes the achievable set a non-convex semialgebraic set.

# Core theorem example

::: {.theorem title="Fundamental geometric obstruction theorem"}
If the target state $|\Psi\rangle$ can be prepared from the network state $\bigotimes_{e\in E}|\psi_e\rangle$ via asymptotic catalytic SLOCC, then for every Euclidean embedding $x: V \to \mathbb{R}^D$:

$$H(|\Psi\rangle; x) \le \sum_{e=(u,v)\in E} \|x_u - x_v\|_2 \log_2 r_e.$$
:::

::: {.proof}
By multiplicativity of the Strassen spectral point $F_S(\Psi^{\otimes m}\otimes C) = F_S(\Psi)^m F_S(C)$, taking logarithms and dividing by $m \to \infty$, the catalyst contribution vanishes, yielding the bound.
:::

::: {.remark title="Usage note"}
All section numbers, theorem numbers, and proof-ending symbols are generated automatically by the Typst template. Do not hand-write numbering in Markdown.
:::

# Benchmark comparison

| Target state | Local dim | See-Saw $\mu^2$ | SDP bound | Min. one-way capacity | Verdict |
| :--- | :---: | :---: | :---: | :---: | :--- |
| $|GHZ_2\rangle$ | $2$ | $0.500$ | $0.683$ | $0.500$ ebit | Single-copy forbidden; pure-state asymptotic needs $0.5$ ebit/edge |
| $|W_3\rangle$ | $2$ | $0.667$ | $0.760$ | $[0.459, 0.500]$ | Single-copy forbidden; border-SLOCC achievable |
| $|RC_6\rangle$ | $4$ | $1.000$ | $1.000$ | $1.000$ ebit | Inside independent net $\Delta_I$; preparable |
