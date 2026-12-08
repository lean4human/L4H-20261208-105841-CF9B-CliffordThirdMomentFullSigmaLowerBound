# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Zhu, Mao and Yi’s Conjecture 2 on the full Clifford third-moment aggregate

## Original statement

    Let $d$ be an odd prime, $n$ a positive integer and $|\Psi\rangle$ any unit vector in $(\mathbb{C}^d)^{\otimes n}$. Does the lower bound in Conjecture 2 hold for the sum over the entire collection $\Sigma(d)$?
    $$
      6\le \kappa(\Psi,\Sigma(d))
      :=\sum_{T\in\Sigma(d)}\operatorname{tr}\!\left[R(T)(|\Psi\rangle\langle\Psi|)^{\otimes 3}\right].
    $$

## Source or original work

    Huangjun Zhu, Chengsi Mao and Changhao Yi, Third moments of qudit Clifford orbits and 3-designs based on magic orbits, arXiv:2410.13575v1 (2024). §VII.1 (PDF §VII.A), Conjecture 2, Eq. (147), full Σ(d) aggregate lower bound, printed p. 30.

## Definitions and assumptions

    Here $\Sigma(d)$ comprises all three-dimensional linear subspaces $T$ of $\mathbb{F}_d^3\times\mathbb{F}_d^3$ that contain $(\mathbf{1},\mathbf{1})$ and satisfy $x\cdot x-y\cdot y=0$ for every $(x,y)\in T$, with $\mathbf{1}=(1,1,1)$ and the standard dot product over $\mathbb{F}_d$. In the computational basis indexed by $\mathbb{F}_d^3$, put $r(T)=\sum_{(x,y)\in T}|x\rangle\langle y|$ and $R(T)=r(T)^{\otimes n}$, grouping the factors into three copies of the $n$-qudit system. Lemma 20 proves that each trace in this sum is real. The six permutation graphs form $\mathscr{T}_{\mathrm{sym}}$ and each contributes $1$ by Proposition 4. Equation (141) therefore writes the full sum as $6+\kappa(\Psi,\mathscr{T}_{\mathrm{ns}})$, with $\mathscr{T}_{\mathrm{ns}}=\Sigma(d)\setminus\mathscr{T}_{\mathrm{sym}}$. The graphs of stochastic orthogonal transformations form $\mathscr{T}_{\mathrm{iso}}$. The full sum also includes the defect subspaces in $\Sigma(d)\setminus\mathscr{T}_{\mathrm{iso}}$.
