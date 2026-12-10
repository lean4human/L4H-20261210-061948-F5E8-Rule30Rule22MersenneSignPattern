# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The Rule 30 and Rule 22 Mersenne sign pattern (Chan-López–Martín-Ruiz)

## Original statement

    Evolve Rule 30 and Rule 22 on the integer lattice $\mathbb{Z}$ from a single active cell at the origin. For $i\in\{30,22\}$, let $\eta_m^{(i)}(r)$ be the state at site $r$ after $m$ steps, and use the full-row support $S_m^{(i)}=\{r\in\mathbb{Z}:\eta_m^{(i)}(r)=1\}$. Define the signed difference
    $$\epsilon(m)=|S_m^{(30)}|-|S_m^{(22)}|.$$
    Is $\epsilon(m)$ nonpositive exactly at the positive Mersenne times? That is, does
    $$\forall m\in\mathbb{Z}_{\ge 1},\qquad \epsilon(m)\le 0\ \Longleftrightarrow\ \exists k\in\mathbb{Z}_{\ge 1}\ \text{such that }m=2^k-1$$
    hold?

## Source or original work

    E. Chan-López and A. Martín-Ruiz, Symmetric Nonlinear Cellular Automata as Algebraic References for Rule 30, arXiv:2604.00165v3 (6 September 2026). §9, p. 15, “Is the sign pattern of Remark 3 exact for all k?” The nonpositivity pattern is stated in Remark 3, §7, p. 11. DOI 10.48550/arXiv.2604.00165.

## Definitions and assumptions

    For $i\in\{30,22\}$, $\eta_0^{(i)}(0)=1$ and $\eta_0^{(i)}(r)=0$ for every $r\ne 0$. The update is synchronous: the new state at $r$ is $g_i$ applied to the previous states at $r-1$, $r$, and $r+1$, in that order. With $a,b,c\in\{0,1\}$, the rules are
    $$g_{30}(a,b,c)=a\oplus b\oplus c\oplus bc,\qquad g_{22}(a,b,c)=a\oplus b\oplus c\oplus abc,$$
    where $\oplus$ is addition in $\mathbb{F}_2$. Both rules send an all-zero neighborhood to zero, so each support is contained in $[-m,m]\cap\mathbb{Z}$.
