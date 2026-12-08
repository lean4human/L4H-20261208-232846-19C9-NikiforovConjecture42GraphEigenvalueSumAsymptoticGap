# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nikiforov’s Conjecture 4.2 on asymptotic gaps for sums of the largest graph eigenvalues

## Original statement

    For integers $n\ge k\ge 1$, let $\tau_k(n)$ be the maximum of $\sum_{i=1}^{k}\lambda_i(G)$ over all simple graphs $G$ on $n$ vertices, where $\lambda_1(G)\ge\cdots\ge\lambda_n(G)$ are the real adjacency eigenvalues. Prove that for every fixed integer $k\ge 2$, the limit $\tau_k=\lim_{n\to\infty}\tau_k(n)/n$ exists and there is an $\varepsilon_k>0$ such that $\tau_k<\frac{1+\sqrt{k}-\varepsilon_k}{2}$.

## Source or original work

    Vladimir Nikiforov. Extrema of graph eigenvalues. arXiv:1502.00359v1, posted 2 February 2015. Section 2, p. 3, defines the eigenvalue order. Section 4, p. 15, defines the maxima and their normalized limit and states Conjecture 4.2.

## Definitions and assumptions

    Graphs are finite, undirected, and loopless. Eigenvalues are counted with multiplicity and ordered by their real values. The maximum ranges over graphs on a labeled $n$-vertex set. The deficit parameter may depend on $k$. For the Lean sequence at the finitely many orders $n<k$, the sum uses all available eigenvalues.
