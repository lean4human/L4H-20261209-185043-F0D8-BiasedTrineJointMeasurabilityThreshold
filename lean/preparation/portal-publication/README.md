# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Exact triplewise joint-measurability threshold for common-bias trine qubit measurements

## Original statement

    On $\mathbb C^2$, let the three binary measurements have effects $E_k(x)$ for $k\in\{1,2,3\}$ and $x\in\{-1,+1\}$.
    $$
    E_k(x)=\frac12\bigl((1+xb)I+\eta x\,\mathbf n_k\cdot\boldsymbol{\sigma}\bigr),
    \qquad
    \mathbf n_k=\cos\!\left(\frac{2k\pi}{3}\right)\mathbf e_x+
                \sin\!\left(\frac{2k\pi}{3}\right)\mathbf e_z .
    $$
    Here $I$ is the identity, $\mathbf e_x,\mathbf e_z$ are Cartesian unit vectors, and $\boldsymbol{\sigma}=(\sigma_x,\sigma_y,\sigma_z)$ is the triple of Pauli matrices.
    Joint measurability of the three measurements means there exist positive semidefinite matrices $G_s\in M_2(\mathbb C)$ indexed by $S=\{-1,+1\}^3$ with
    $$
    \sum_{s\in S}G_s=I,\qquad \sum_{s\in S:\,s_k=x}G_s=E_k(x)
    \quad(k\in\{1,2,3\},\ x\in\{-1,+1\}).
    $$
    Define the proposed threshold by
    $$
    T(b)=
    \begin{cases}
    1+b, & -1\le b<-\tfrac13,\\
    \tfrac23, & -\tfrac13\le b\le\tfrac13,\\
    1-b, & \tfrac13<b\le 1 .
    \end{cases}
    $$
    For every $b,\eta\in\mathbb R$ with $-1\le b\le1$, $0\le\eta\le1$ and $|b|\le1-\eta$, are the three measurements jointly measurable if and only if $\eta\le T(b)$?

## Source or original work

    Shiv Akshar Yadavalli, Nikola Andrejic and Ravi Kunjwal, Qualitative equivalence between incompatibility and Bell nonlocality, Phys. Rev. A 110, L060201 (2024), DOI 10.1103/PhysRevA.110.L060201. arXiv:2008.10100v3 (20 November 2024). arXiv:2008.10100v3, Supplemental Material §III, Example 1, p. 11, Eqs. (35), (37) and (38). The domain is in the paragraph preceding Eq. (33a), p. 10. See Definitions 1 and 2, p. 2, for the parent POVM.

## Definitions and assumptions

    The three measurements share the same real bias $b$ and purity $\eta$. Their admissible domain is $-1\le b\le1$, $0\le\eta\le1$ and $|b|\le1-\eta$. The settings are the three specified coplanar Bloch directions.
