# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Trigonometric and bilateral binomial formulas for the CHS norm power of a path (Bouthat–Chávez–Sheng, Remark 4.3)

## Original statement

    Let $P_n$ be the path graph on $n$ vertices, and let $\lambda(P_n)$ be the list of eigenvalues of its adjacency matrix, counted with multiplicity. Write $h_d$ for the complete homogeneous symmetric polynomial of degree $d$. By equations (4.1)–(4.3), $h_d(\lambda(P_n))=\|P_n\|_{X,d}^d$ for the standard exponential distribution $X$. Do both equalities in Remark 4.3 hold for every $n\ge 1$ and every even $d\ge 2$?
    
    $$
    h_d(\lambda(P_n)) = \frac{2^{n+d}}{n+1}\sum_{k=1}^{n}(-1)^{k+1}
        \cos^{n-1+d}\!\left(\frac{\pi k}{n+1}\right)
        \sin^2\!\left(\frac{\pi k}{n+1}\right)
    $$
    
    $$
    h_d(\lambda(P_n)) = \sum_{j\in\mathbb Z}
        \left[\binom{n+d-1}{(n+1)j+d/2}
              -\binom{n+d-1}{(n+1)j+d/2-1}\right].
    $$

## Source or original work

    Ludovick Bouthat, Ángel Chávez, and Sam Sheng. A general framework for inequalities on simple graphs. arXiv:2606.17356v1, 15 June 2026. §4.1, Remark 4.3, printed and PDF p. 18, the first display after “appears to hold for all n ≥ 1 and all even d ≥ 2”: the first line is the trigonometric sum and the second line is the sum over all integers. The identification with h_d is in equations (4.1)–(4.3), p. 17.

## Definitions and assumptions

    $n$ and $d$ are integers with $n\ge 1$, $d\ge 2$, and $d$ even. For $a\ge 0$ integral, use $\binom{a}{b}=0$ when the integer $b$ is outside $[0,a]$. Consequently only finitely many terms of the sum over all $j\in\mathbb Z$ are nonzero.
