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

## Source attribution

Authors: David He, Daniel Tubbenhauer

Location: First version, page two, Conjecture One B dot One, part a. Revised version, page two, Conjecture One, first item.

David He and Daniel Tubbenhauer posed the monoid formula and proved the case with an injective extension of a projective indecomposable unit-group module. David He gave the group formula. He and Tubbenhauer derived the monoid formula from the existence of a unit-induced direct summand in a subsequent preprint. The Trureturing declaration establishes the direct-summand existence statement over algebraically closed fields.

Previous manuscript commit: `795e9e41be67a1a126f839912f8fffe9a372e4a9`

## 中文题面

记 $G=M^\times$，给定作用为 $\rho\colon M\to\operatorname{End}_k(V)$。对 $n\ge 0$，令 $b(n)$ 为 $V^{\otimes n}$ 在对角作用下作为 $kM$-模的 Krull–Schmidt 分解中不可分解直和项的个数，按重数计。

令 $g_1,\ldots,g_N$ 代表 $G$ 的全部 $p$-正则共轭类。$p=0$ 时取全部共轭类。$p>0$ 时取元素阶与 $p$ 互素的共轭类。定义
$$S_t=\sum_{[U]\in\operatorname{Irr}_k(G)}\varphi_U(g_t^{-1}),$$
其中 $\operatorname{Irr}_k(G)$ 是单 $kG$-模的同构类集合，$\varphi_U$ 是取复数值的 Brauer 特征标。记 $Z_V(G)$ 为单位群 $G$ 中在 $V$ 上作标量作用的元素的集合。对 $p$-正则的 $g\in Z_V(G)$，令 $\omega_V(g)$ 为 $\rho(g)$ 的标量在复数中的单位根提升，提升采用与 Brauer 特征标相同的单位根乘法对应。

以下序列是否与 $b(n)$ 渐近等价？
$$a(n)=\frac{(\dim_k V)^n}{|G|}\sum_{\substack{1\le t\le N\\g_t\in Z_V(G)}} S_t\,\omega_V(g_t)^n.$$
这里渐近等价指 $a(n)$ 最终非零，且 $n\to\infty$ 时 $b(n)/a(n)\to 1$。该式也是 $V$ 限制到 $G$ 后的渐近公式。
