# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Seidel-integral C-graphs (Manna–Mandal–Tura, Open Problem 14.1)

## Original statement

    Give a necessary and sufficient characterization of the $\mathcal C$-graphs whose Seidel eigenvalues are all integers. The Lean target gives the following arithmetic classification in terms of the creation sizes.
    
    Write the size list as $(a_1,\ldots,a_m,t)$, where $t$ is the last size and $m$ may be zero. Set $B=2\sum_{i=1}^{m}a_i$. Compute $p_i,r_i\in\mathbb Z[x]$ with $p_0=1$ and $r_0=0$. For $1\le i\le m$, set $d_i=(-1)^{m+1-i}$ and $b_i=x-d_i(a_i-1)$, and use
    $$
    \begin{aligned}
    p_i &= b_i p_{i-1}-a_i r_{i-1},\\
    r_i &= a_i p_{i-1}+(b_i-2d_i a_i)r_{i-1}.
    \end{aligned}
    $$
    Prove that $C(a_1,\ldots,a_m,t)$ is Seidel-integral if and only if some $k_1,\ldots,k_m\in[-B,B]\cap\mathbb Z$, with repetitions allowed, satisfy
    $$
    \prod_{j=1}^{m}(x-k_j)\ \mid\ (x+1)p_m-t(p_m+r_m)
    \qquad\text{in }\mathbb Z[x].
    $$
    For each fixed prefix the candidate divisors form a finite list that depends only on the prefix. For each divisor, the coefficient equations for the two remainders of $(x+1)p_m$ and $p_m+r_m$ specify the allowed positive values of $t$, so the criterion describes all integral completions of the prefix.

## Source or original work

    Pallabi Manna, Santanu Mandal and Fernando C. Tura, The Spectral Theory of Cographs: A Survey, Organized by Graph Matrix, arXiv:2611.06981v1 (4 November 2026). §14, Open Problem 14.1, printed p. 22, final sentence specialized to the Seidel matrix of C-graphs. §2 gives the matrix convention and Definition 2.3 gives the graph construction, printed pp. 4–5. The polynomial criterion is the form of the requested characterization specified by this Lean target.

## Definitions and assumptions

    All sizes are positive integers. For a list of length one, $C(a_1)=\overline{K_{a_1}}$ is edgeless. For each later block,
    $$
    C(a_1,\ldots,a_i)=\overline{C(a_1,\ldots,a_{i-1})\sqcup K_{a_i}},
    $$
    where $K_{a_i}$ is the complete graph of order $a_i$, $\sqcup$ is disjoint union and the bar denotes graph complement. The scope includes either parity of the list length and the one-block case. The latter has an empty prefix, with sum $0$ and product $1$. For $G=C(a_1,\ldots,a_m,t)$, put $S(G)=J-I-2A(G)$, where $J$ has all entries $1$, $I$ is the identity and $A(G)$ is the adjacency matrix. Seidel integrality means every real eigenvalue of this symmetric matrix is an integer.
