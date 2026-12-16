# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Escape faster than a positive power of the maximum modulus

## Original statement

    A path to infinity is a continuous map $\gamma:\mathbb{R}\to\mathbb{C}$ with $|\gamma(t)|\to+\infty$ as $t\to+\infty$. Only its restriction to $[0,\infty)$ is relevant.
    
    For $r\ge 0$, write $M_f(r)=\max_{|z|=r}|f(z)|$. Does every such $f$ admit an exponent $\varepsilon>0$ and a path $\gamma$ to infinity such that
    
    $$
    \lim_{t\to+\infty}\frac{|f(\gamma(t))|}{M_f(|\gamma(t)|)^{\varepsilon}}=+\infty?
    $$
    
    The exponent may depend on $f$ and is constant along the path.

## Source or original work

    Paul Erdős, Some unsolved problems, A Magyar Tudományos Akadémia Matematikai Kutató Intézetének Közleményei 6 (1961), 221–254. Printed p. 249, Section IV, item 6, the question beginning “Does there exist a path along of which”, positive-power example.

## Definitions and assumptions

    Let $f:\mathbb{C}\to\mathbb{C}$ be complex differentiable everywhere and suppose that it is not a polynomial function.

## Source attribution

Authors: Paul Erdős

Location: Paul Erdős, Some unsolved problems (1961), printed p. 249, Section IV, item 6, positive-power example in the sentence after the length question.

Hayman’s Theorem 2 gives the negative answer for every positive exponent on every escaping path, as explained by the growth bounds in Hayman and Lingham, Problem 2.6, and the revised note by Yuta Oriike. The unsigned note shared by Przemek Chojecki gives another derivation through Langley’s formulation of a result by Barth, Brannan and Hayman. Sven Hardy Benson provides an AI-assisted Lean counterexample.

Previous manuscript commit: `6e79242b1ce6f0f62c732f21e65f31ae8f10bb97`

## 中文题名

沿逃逸路径增长快于最大模的正幂

## 中文题面

趋于无穷远的路径是连续映射 $\gamma:\mathbb{R}\to\mathbb{C}$，满足 $t\to+\infty$ 时 $|\gamma(t)|\to+\infty$。只用到它在 $[0,\infty)$ 上的限制。

对 $r\ge 0$，记 $M_f(r)=\max_{|z|=r}|f(z)|$。对每个这样的 $f$，是否存在指数 $\varepsilon>0$ 和一条趋于无穷远的路径 $\gamma$，使

$$
\lim_{t\to+\infty}\frac{|f(\gamma(t))|}{M_f(|\gamma(t)|)^{\varepsilon}}=+\infty?
$$

指数可以依赖于 $f$，沿路径保持不变。

## 中文假设

设 $f:\mathbb{C}\to\mathbb{C}$ 处处复可微，并且不是多项式函数。

## 中文来源说明

Paul Erdős，《Some unsolved problems》，匈牙利科学院数学研究所通讯 6（1961），221–254。印刷第 249 页，第 IV 节第 6 项，以 “Does there exist a path along of which” 开头的问句中的正幂例子。
