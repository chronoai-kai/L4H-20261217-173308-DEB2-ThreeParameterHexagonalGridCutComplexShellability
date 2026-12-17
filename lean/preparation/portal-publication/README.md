# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Shellability of cut complexes of three-parameter hexagonal grids

## Original statement

    Is the $k$-cut complex $\Delta_k(H_{r\times s\times t})$ shellable for every choice of integers $r,s,t\ge 1$ and $k\ge 4$?

## Source or original work

    Himanshu Chandrakar, On Shellability of 3-Cut Complexes of Hexagonal Grid Graphs, arXiv:2512.21755v3, 2026. Section 5, printed page 17, paragraph immediately after Question 5.1. The grid definition is from Himanshu Chandrakar and Anurag Singh, Independence Complexes of Hexagonal Grid Graphs, arXiv:2512.21318v1, 2025. Section 2.2, printed pages 3–4, definition of the general region and labels for the one-layer specialization.

## Definitions and assumptions

    The graph $H_{r\times s\times t}$ consists of the vertices and edges of the cells in a hexagon-shaped region of the infinite hexagonal tiling. Its three pairs of opposite sides have lengths $r,s,t$, counted in cells.
    
    For a finite simple graph $G$ with vertex set $V$, the facets of $\Delta_k(G)$ are the complements $V\setminus T$ of $k$-element sets $T\subseteq V$ for which the induced subgraph $G[T]$ is disconnected. A shelling is an ordering $F_1,\ldots,F_N$ of the facets such that for each $i<j$ there are $\ell<j$ and $w\in F_j\setminus F_i$ with $F_\ell\cap F_j=F_j\setminus\{w\}$. If there are no such $k$-element sets, the void complex is shellable by convention.
