# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hooshmand’s Problem 2.14(a) on infinite maximal right subfactor algorithm runs

## Original statement

    Does there exist an infinite group $G$ and a subset $A\subseteq G$ such that every run of the right subfactor algorithm for $A$ is infinite and maximal?
    
    Write $D=A^{-1}A$. Choose $g_0\in G$ arbitrarily. After $g_0,\ldots,g_n$ have been chosen, stop if $\bigcup_{i=0}^{n}Dg_i=G$. Otherwise choose $g_{n+1}$ outside this union. A finite run ending at the first covering index $N\ge 0$ has $N+1$ choices. An infinite run has infinitely many distinct choices and every finite prefix leaves a point uncovered. It is maximal if $\bigcup_{n\ge 0}Dg_n=G$.

## Source or original work

    Mohammad Hadi Hooshmand, Subindices and subfactors of infinite groups and numbers, arXiv:2604.08724v1 (9 April 2026), doi:10.48550/arXiv.2604.08724.

## Definitions and assumptions

    $G$ is an arbitrary infinite group, and $A$ is any subset of $G$, including $\varnothing$. The run uses the right translates $Dg_i$.
