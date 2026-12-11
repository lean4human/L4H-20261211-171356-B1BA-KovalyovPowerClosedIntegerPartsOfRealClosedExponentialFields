# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kovalyov’s question on power-closed integer parts of real closed exponential fields

## Original statement

    Does every real closed exponential field $(F,\exp)$ satisfying $\forall t\in F,\ \exp(t)\ge 1+t$ have an $x^y$-integer part? In other words, does there exist a discretely ordered unital subring $M\subseteq F$ such that every $r\in F$ has some $m\in M$ with $m\le r<m+1$, and such that $a^b\in M^+$ for all $a,b\in M^+$?

## Source or original work

    Konstantin Kovalyov, arXiv preprint, first version, December 2026, Section Five, Question Five dot Five.

## Definitions and assumptions

    The field $F$ is real closed with its field order. The map $\exp\colon F\to F$ satisfies $\exp(t)>0$ for every $t\in F$, satisfies $\exp(s+t)=\exp(s)\exp(t)$ for every $s,t\in F$, is strictly increasing, and maps onto $\{u\in F:u>0\}$. Its inverse on this positive set is $\log$.
    
    The order on $M$ is inherited from $F$. Discreteness means that each $m\in M$ satisfies $m\le 0$ or $1\le m$. Write $M^+=\{m\in M:0\le m\}$. The total power operation on $F$ is
    $$
    a^b=\begin{cases}
    \exp(b\log a) & \text{if } a>0,\\
    1 & \text{if } a=b=0,\\
    0 & \text{otherwise}.
    \end{cases}
    $$
