# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Matveeva’s Global Boundedness Question for Second-Order Recurrences

## Original statement

    Let $a_1,a_2,b_0,b_1,b_2\in\mathbb{Q}$ satisfy $a_1a_2\ne0$ and $b_0\notin\{-2,-3,\ldots\}$. Let $(s_n)_{n\ge0}$ be any rational sequence satisfying
    $$
    (n+b_0)s_n+(a_1n+b_1)s_{n-1}+(a_2n+b_2)s_{n-2}=0
    \qquad(n\ge2).
    $$
    If $a_1a_2b_0+a_1b_2-2a_2b_1\ne0$, must the generating series $S(x)=\sum_{n\ge0}s_nx^n$ fail to be globally bounded?

## Source or original work

    Anastasia Matveeva, On the integrality of some P-recursive sequences, arXiv:2511.02121v1 (3 November 2025). §4.2, p. 12, Eq. (4.1) and the paragraph after the general generating-function formula. §7, p. 29, first paragraph, states the coefficient condition explicitly. Global boundedness is defined in §1, p. 4, Definitions 1.4–1.5.

## Definitions and assumptions

    The initial values $s_0,s_1$ may be any rational numbers. Global boundedness means that some nonzero integer $C$ satisfies $C^n s_n\in\mathbb{Z}$ for every $n\ge1$, and that some real $R>0$ makes the full complex series $\sum_{n=0}^{\infty}s_nz^n$ converge for every $z\in\mathbb{C}$ with $|z|<R$. The scaling condition starts at $n=1$.
    
    Since $a_1\ne0$, the displayed nonvanishing condition is equivalent to $b_2\ne(2a_2b_1-a_1a_2b_0)/a_1$, the condition in §7.
