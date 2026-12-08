# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Banakh–Ravsky Problem 9 on real dilations of decomposable sets at the half-cardinality threshold

## Original statement

    Let $D\subseteq\mathbb{R}$ be a finite decomposable set and let $n\in\mathbb{N}$ satisfy $z(D)=\frac{|D|}{2}=n\ge 2$. Does there always exist $r\in\mathbb{R}$ such that
    
    $$
    D=D_n\cdot r=\{xr:x\in D_n\}.
    $$
    
    Here $D_n$ is the set from Example 3, with integer elements viewed in $\mathbb{R}$.
    
    $$
    D_n=\{2^k:0\le k<n\}\cup\{2^k-2^n+1:0\le k<n\}.
    $$

## Source or original work

    Taras Banakh and Alex Ravsky, Zero-sum subsets of decomposable sets in Abelian groups, arXiv:1903.03577v3, 2 May 2019. DOI 10.48550/arXiv.1903.03577. §1, Problem 9, p. 2. Example 3, pp. 1–2, defines D_n.

## Definitions and assumptions

    A set $D$ is decomposable if $D\ne\varnothing$ and $D\subseteq D+D=\{x+y:x,y\in D\}$. The two summands may coincide. The number $z(D)$ is the minimum of $|T|$ over all $\varnothing\ne T\subseteq D$ with $\sum_{x\in T}x=0$, with $z(D)=|D|+1$ if there is no such $T$.
