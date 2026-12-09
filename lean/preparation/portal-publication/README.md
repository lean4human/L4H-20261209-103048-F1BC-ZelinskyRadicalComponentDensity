# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zelinsky’s question on the asymptotic count of integers with bounded radical components

## Original statement

    For an integer $n\ge 2$, write its prime factorization as $n=\prod_{i=1}^k p_i^{a_i}$ and its radical as $R=\operatorname{rad}(n)=\prod_{i=1}^k p_i$. Let $B$ be the set of such $n$ for which
    $$
    p_i^{a_i+1}<2R\qquad\text{for every }i=1,\ldots,k.
    $$
    For $x\ge 1$ put $B(x)=|\{n\in B:n\le x\}|$. Zelinsky asked for an asymptotic formula for $B(x)$. Is its leading term $(1-\log 2)x$, that is,
    $$
    \lim_{x\to\infty}\frac{B(x)}{x}=1-\log 2\;?
    $$

## Source or original work

    Joshua Zelinsky, Must a Primitive Non-Deficient Number Always Have a Small Component?, arXiv:2005.12115v5 (3 July 2026), DOI 10.48550/arXiv.2005.12115. §3, printed p. 9, paragraph defining B and asking “It seems natural to ask for an asymptotic for B(x).”

## Definitions and assumptions

    The primes $p_i$ are distinct and the $a_i$ are positive integers. The endpoint $n=x$ is included when it is an integer. The logarithm is natural. Including $1$ by the empty-factorization convention would change the count by one for $x\ge 1$.
