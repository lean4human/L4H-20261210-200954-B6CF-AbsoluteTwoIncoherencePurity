# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is the purity bound for absolute 2-incoherence necessary in dimensions four and higher?

## Original statement

    For every natural number $n\ge 4$ and every absolutely $2$-incoherent density matrix $\rho\in\mathbb{C}^{n\times n}$, does the purity bound $\operatorname{Tr}(\rho^2)\le 1/(n-1)$ hold? The purity $\operatorname{Tr}(\rho^2)$ is the sum of the squares of the eigenvalues of $\rho$, counted with multiplicity.

## Source or original work

    Nathaniel Johnston, Shirin Moein, Rajesh Pereira and Sarah Plosker, Absolutely k-incoherent quantum states and spectral inequalities for factor width of a matrix, Phys. Rev. A 106, 052417 (2022), DOI 10.1103/PhysRevA.106.052417. arXiv:2205.05110v2. §5, third bullet, first two sentences, printed and PDF p. 17. The purity inequality is Theorem 7 in §4.1, p. 14.

## Definitions and assumptions

    A density matrix $\rho$ is positive semidefinite and has trace one. It is absolutely $2$-incoherent if for every unitary matrix $U\in\mathbb{C}^{n\times n}$ there exist a finite number $m$ and vectors $v_1,\ldots,v_m\in\mathbb{C}^n$, each with at most two nonzero coordinates in the standard basis, such that $U\rho U^*=\sum_{j=1}^m v_jv_j^*$. Here $A^*$ denotes the conjugate transpose of $A$. The number and the vectors may depend on $U$.
