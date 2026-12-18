# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Property P for Figure-Eight Graphs

## Original statement

    For every pair of cycle orders $p,q\in\mathbb{N}$ with $p,q\ge 3$, the figure-eight graph $\infty(p,q)$ has property (P) if and only if at least one of the two cycle orders is odd, that is, $\bigl(p\equiv 1\pmod{2}\bigr)\lor\bigl(q\equiv 1\pmod{2}\bigr)$.

## Source or original work

    Pavankumar Raickwade, Graph Operations Preserving Property (P), arXiv 2612.24884v1, 2026. Problem 4.9 on PDF page 12, Definition 1.1 on PDF page 2, and Figure 13 in Section 4.2 on PDF page 11.

## Definitions and assumptions

    Start with disjoint cycles $C_p$ and $C_q$ and identify one vertex of each to form the figure-eight graph $\infty(p,q)$. Write $V$ for its vertex set and $E$ for its edge set.
    
    Property (P) means there exists a real symmetric matrix $A\in\mathbb{R}^{V\times V}$ with $\det A\ne 0$. For every pair of distinct vertices $i,j\in V$, the same matrix satisfies $A_{ij}\ne 0\iff\{i,j\}\in E$. The support condition leaves the diagonal of $A$ unrestricted. For each vertex $i\in V$, let $A(i)$ be the principal submatrix obtained by deleting row and column $i$. The same matrix must satisfy $\det A(i)=0$ at every vertex.
