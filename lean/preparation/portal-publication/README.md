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
