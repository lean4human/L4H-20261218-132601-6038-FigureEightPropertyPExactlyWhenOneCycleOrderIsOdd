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

## Source attribution

Authors: Pavankumar Raickwade

Location: Problem 4.9, PDF page 12. Definition 1.1, PDF page 2. Section 4.2 and Figure 13, PDF page 11.

Pavankumar Raickwade posed Problem 4.9. Trureturing supplied a Lean proof of the full parity classification.

Previous manuscript commit: `02495e0328956facaf35af58d0c1e6273cf56d70`

## 中文题名

八字形图的性质 P

## 中文题面

任取 $p,q\in\mathbb{N}$，满足 $p,q\ge 3$。八字形图 $\infty(p,q)$ 具有性质（P），当且仅当两个圈的阶数至少有一个为奇数，即 $\bigl(p\equiv 1\pmod{2}\bigr)\lor\bigl(q\equiv 1\pmod{2}\bigr)$。

## 中文假设

取两个互不相交的圈 $C_p$ 和 $C_q$，各取一个顶点并将它们识别为同一个顶点，得到八字形图 $\infty(p,q)$。记其顶点集为 $V$，边集为 $E$。

具有性质（P）是指存在实对称矩阵 $A\in\mathbb{R}^{V\times V}$，满足 $\det A\ne 0$，并且对任意两个不同的顶点 $i,j\in V$，都有 $A_{ij}\ne 0\iff\{i,j\}\in E$。这个支撑条件不限制 $A$ 的对角元。对任意顶点 $i\in V$，记 $A(i)$ 为删去第 $i$ 行和同一列得到的主子矩阵。同一个矩阵须在每个顶点处满足 $\det A(i)=0$。

## 中文来源说明

Pavankumar Raickwade，《保持性质 P 的图运算》，arXiv 2612.24884v1，2026 年。原题为 PDF 第 12 页的问题 4.9，性质见 PDF 第 2 页的定义 1.1，图的构造见 PDF 第 11 页第 4.2 节的图 13。
