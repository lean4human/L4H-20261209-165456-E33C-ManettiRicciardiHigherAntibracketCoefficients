# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Manetti–Ricciardi Conjecture 2.4 on the coefficients of higher antibrackets

## Original statement

    For each $n\ge 2$ and $1\le i\le n$, prove that the rational coefficients $c_i^n$ from Theorem 2.3 are given by the following formula. Write
    $$
    A(n,j)=\frac{n(n-1)-(j-1)(j-2)}{2},\qquad B(j)=\frac{(1-j)(j+2)}{2}.
    $$
    Then
    $$
    c_i^n=\frac{(-1)^n\prod_{j=2}^{i}A(n,j)}
    {\sum_{h=2}^{n}h\left(\prod_{j=2}^{h}A(n,j)\right)
    \left(\prod_{j=h}^{n-1}B(j)\right)}.
    $$
    Each empty product equals $1$. Also prove $(-1)^n c_i^n>0$ for every $n\ge i\ge 1$.

## Source or original work

    Marco Manetti and Giulia Ricciardi, Universal Lie Formulas for Higher Antibrackets, SIGMA 12 (2016), 053. arXiv:1509.09032v3, 6 June 2016. DOI 10.3842/SIGMA.2016.053. Section 2, Conjecture 2.4, printed and PDF page 5. The coefficients are defined in Theorem 2.3 on the same page.

## Definitions and assumptions

    For $n\ge 1$, Theorem 2.3 characterizes $c_1^n,\ldots,c_n^n\in\mathbb{Q}$ as the unique tuple satisfying the identity below for linear endomorphisms $f$ of commutative superalgebras $A$ over a field of characteristic zero.
    $$
    \Phi_f^{n+1}=\sum_{i=1}^{n}c_i^n(\rho_1^A)^{n-i}\rho_i^A(f).
    $$
    Here $\Phi_f^m$ is the $m$-th higher antibracket from (2.1) and $\rho_k^A=[\mu_k,-]$ is the Nijenhuis–Richardson adjoint action of the $(k+1)$-fold multiplication $\mu_k$.
    
    The Lean target uses the coefficient identity of Theorem 6.4 in $\operatorname{End}_{\mathbb{Q}}(\mathbb{Q}[x])$. For $1\le i\le m$, define the linear maps $\Phi^{m,i}$ by their values on the basis monomials $x^s$ and set
    $$
    \Phi^{m,i}(x^s)=
    \begin{cases}
    x^{m-i}/(m-i)!, & s=i,\\
    0, & s\ne i,
    \end{cases}
    \qquad
    \Phi^m=\sum_{i=1}^{m}(-1)^{m-i}\Phi^{m,i}.
    $$
    For $k\ge 1$ put $\partial=d/dx$ and let $M_p$ be multiplication by $p$.
    $$
    \rho_k(\Psi)=
    \left(\frac{M_{x^k}}{k!}-\frac{M_{x^{k+1}}\circ\partial}{(k+1)!}\right)\circ\Psi
    -\Psi\circ\frac{M_x\circ\partial^{k+1}}{(k+1)!}.
    $$
    Theorem 6.4 specifies the unique rational tuple by the identity below. Composition acts from right to left and $\rho_1^0$ is the identity.
    $$
    \Phi^{n+1}=\sum_{i=1}^{n}c_i^n\rho_1^{n-i}\bigl(\rho_i(\Phi^1)\bigr).
    $$
    These operators $\Phi^m$ vanish on $1$, and each $\rho_k$ preserves this condition on its argument. The identity therefore agrees with the one in the paper's subalgebra $\mathfrak a$ of endomorphisms vanishing on $1$. Lemma 6.3 transfers it to Theorem 2.3, whose uniqueness identifies the tuples.
