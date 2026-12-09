# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Han–Pedon Conjecture E(2) on unbounded shifted Hankel determinants of q-metallic numbers

## Original statement

    For every integer $n\ge 1$, let $\Phi_n(q)=\sum_{i\ge 0}f_iq^i$ be the $n$-th $q$-metallic series. For nonnegative integers $\ell$ and $j$, define
    
    $$
    \Delta_j^{(\ell)}=\det\bigl(f_{\ell+a+b}\bigr)_{0\le a,b<j},\qquad \Delta_0^{(\ell)}=1.
    $$
    
    Prove that for every shift $\ell\ge n+3$ the sequence $(\Delta_j^{(\ell)})_{j\ge 0}$ is unbounded in absolute value. That is,
    
    $$
    \forall M\in\mathbb{Z}_{\ge 0}\quad \exists j\in\mathbb{Z}_{\ge 0}\quad \left|\Delta_j^{(\ell)}\right|>M.
    $$

## Source or original work

    Guo-Niu Han and Emmanuel Pedon pose this conjecture in arXiv:2502.05993v2, §1, p. 9. The printed superscript in E(2) is n+2. The quantifier ℓ≥n+3 and the notation of equations (1.1)–(1.2) identify the intended superscript ℓ.

## Definitions and assumptions

    For each integer $n\ge 1$, the series belongs to $\mathbb{Z}[[q]]$, has $f_0=1$, and satisfies
    
    $$
    q\Phi_n(q)^2+\bigl((1+q^n)(1-q)-q[n]_q\bigr)\Phi_n(q)=1.
    $$
    
    Here $[n]_q=\sum_{i=0}^{n-1}q^i$. The Lean statement includes existence of a normalized series for every $n\ge 1$ and asserts unboundedness for every normalized solution.
