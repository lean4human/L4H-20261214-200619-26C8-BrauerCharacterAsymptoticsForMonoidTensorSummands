# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Brauer character asymptotics for indecomposable summands in tensor powers of monoid representations

## Original statement

    Let $G=M^\times$ and $\rho\colon M\to\operatorname{End}_k(V)$ be the given action. For $n\ge 0$, let $b(n)$ count the indecomposable $kM$-direct summands of $V^{\otimes n}$ in a Krull–Schmidt decomposition, with multiplicity, for the diagonal action.
    
    Let $g_1,\ldots,g_N$ represent the $p$-regular conjugacy classes of $G$. When $p=0$, use all conjugacy classes. When $p>0$, use the classes of elements whose orders are prime to $p$. Define
    $$S_t=\sum_{[U]\in\operatorname{Irr}_k(G)}\varphi_U(g_t^{-1}),$$
    where $\operatorname{Irr}_k(G)$ consists of the isomorphism classes of simple $kG$-modules and $\varphi_U$ is the complex-valued Brauer character. Write $Z_V(G)$ for the set of units acting by scalars on $V$. For a $p$-regular $g\in Z_V(G)$, let $\omega_V(g)$ be the complex root of unity lifting the scalar of $\rho(g)$, using the same multiplicative identification of roots of unity as for the Brauer characters.
    
    Is the following an asymptotic equivalent of $b(n)$?
    $$a(n)=\frac{(\dim_k V)^n}{|G|}\sum_{\substack{1\le t\le N\\g_t\in Z_V(G)}} S_t\,\omega_V(g_t)^n.$$
    Here asymptotic equivalence means that $a(n)$ is eventually nonzero and $b(n)/a(n)\to 1$ as $n\to\infty$. This is the asymptotic formula for the restriction of $V$ to $G$.

## Source or original work

    David He and Daniel Tubbenhauer, Growth problems for representations of finite monoids (2025), first version, page two, Conjecture One B dot One, part a.

## Definitions and assumptions

    Let $M$ be a finite monoid, $k$ a splitting field for $M$ of characteristic $p\ge 0$, and $V$ a nonzero finite-dimensional unital $kM$-module. Assume that $\rho(m)=\mathrm{id}_V$ implies $m=1$.
