# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ball–Galvin–Hyry–Weingartner’s Question 4.6 on unimodal coefficient permutations

## Original statement

    Let $n\ge 1$ and let $\pi$ be a permutation of $[n]=\{1,\ldots,n\}$. For real parameters $r_1,\ldots,r_n$ write $a_k=[x^k]\prod_{i=1}^n(1+r_i x)$. Which unimodal permutations $\pi$ can be realized by nonnegative parameters with $a_{\pi(1)}\le\cdots\le a_{\pi(n)}$?
    
    Prove that every unimodal permutation has such a realization. Prove also that an arbitrary permutation $\pi$ admits this weak coefficient ordering with all $r_i>0$ if and only if $\pi$ is unimodal.

## Source or original work

    Taylor Ball, David Galvin, Catherine Hyry, and Kyle Weingartner, Independent set and matching permutations, Journal of Graph Theory, volume 99, issue 1, pages 40–57, 2022. Section Four, Question Four dot Six.

## Definitions and assumptions

    Set $p=\pi(n)$. As in Equation (4), $\pi$ is unimodal when $\pi^{-1}(i)<\pi^{-1}(j)$ for every $1\le i<j\le p$ and $\pi^{-1}(i)>\pi^{-1}(j)$ for every $p\le i<j\le n$. The weak ordering in Equation (1) allows ties and compares only $a_1,\ldots,a_n$. Coefficients above the actual degree are zero. For nonnegative parameters, the product has degree $n$ exactly when all parameters are positive, since $a_n=\prod_i r_i$.
