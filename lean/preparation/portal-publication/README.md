# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gudder’s characterization problem for informationally complete pairs of random variables

## Original statement

    Let $X=\{1,\ldots,n\}$ with $n\ge 2$ and let $f,g:X\to\mathbb R$. For a probability weight $\mu$ on $X$, define the distribution of $h\in\{f,g\}$ by
    $$
    \Phi_{h,\mu}(\Delta)=\sum_{\substack{x\in X\\h(x)\in\Delta}}\mu(x)
    \qquad(\Delta\subseteq\mathbb R).
    $$
    Call the pair informationally complete if, for all probability weights $\mu,\nu$ on $X$, the two equalities $\Phi_{f,\mu}=\Phi_{f,\nu}$ and $\Phi_{g,\mu}=\Phi_{g,\nu}$ imply $\mu=\nu$.
    
    Form the simple bipartite graph $\Gamma(f,g)$ on two tagged copies of $\mathbb R$. A left vertex $a$ and a right vertex $b$ are adjacent exactly when some $x\in X$ has $f(x)=a$ and $g(x)=b$.
    
    Prove the following characterization for the pairs in Gudder’s question. The pair $\{f,g\}$ is informationally complete if and only if the map $x\mapsto(f(x),g(x))$ is injective and $\Gamma(f,g)$ is acyclic. Joint injectivity is Gudder’s complementarity condition, equivalently every nonempty intersection of an $f$-fiber with a $g$-fiber is a singleton.

## Source or original work

    Stan Gudder, Finite-Dimensional Convex Effect Algebras, arXiv:1912.05110v1 (2019), DOI 10.48550/arXiv.1912.05110. §5, printed and PDF p. 16, final paragraph immediately after Example 5. Distributions and the size assumption are on p. 12, the pair definition on p. 13, and complementarity on p. 14.

## Definitions and assumptions

    The variables are arbitrary real-valued maps on the finite classical sample space. A probability weight $\mu:X\to\mathbb R$ satisfies $\mu(x)\ge 0$ for every $x\in X$ and $\sum_{x\in X}\mu(x)=1$. Distribution equality refers to all subsets of $\mathbb R$ for each variable separately.
