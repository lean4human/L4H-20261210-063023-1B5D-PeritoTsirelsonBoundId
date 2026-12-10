# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Perito et al.’s Tsirelson bound conjecture for the d-outcome Bell functional

## Original statement

    For the Bell operator in Eq. (11), write
    
    $$
    S_d=\sum_{x=0}^1\sum_{y=0}^{d-1}\omega^{xy} A_x\otimes B_y,\qquad I_d=\tfrac12(S_d+S_d^\dagger).
    $$
    
    Prove that for every integer $d\ge 2$ and every finite-dimensional projective strategy,
    
    $$
    \operatorname{tr}(\rho I_d)=\operatorname{Re}\operatorname{tr}(\rho S_d)
    \le \frac{2}{\sin(\pi/(2d))}.
    $$
    
    Show that the specified clock and shift strategy, with Bob's operators from Eq. (15) and the maximally entangled state, satisfies the measurement and density state conditions and attains equality for every $d$.

## Source or original work

    Ignacio Perito, Raffaele D’Avino, Michał Jung, Piotr Mironowicz, Antonio Acín, and Remigiusz Augusiak, Bell inequalities tailored to optimal global randomness certification, arXiv:2606.21362v3 (21 July 2026). DOI 10.48550/arXiv.2606.21362. § III.B, Conjecture 1, p. 4.

## Definitions and assumptions

    Let $d\ge 2$ be an integer and $\omega=\exp(2\pi i/d)$. Alice has settings $x\in\{0,1\}$ and Bob has settings $y\in\{0,\ldots,d-1\}$. Their local spaces $\mathbb C^n$ and $\mathbb C^m$ have arbitrary finite dimensions. Each local observable is unitary and satisfies $A_x^d=I$ or $B_y^d=I$, respectively. The shared state $\rho$ is positive semidefinite with trace one on $\mathbb C^n\otimes\mathbb C^m$.
    
    For the specified strategy on $\mathbb C^d\otimes\mathbb C^d$, write $Z|k\rangle=\omega^k|k\rangle$ and $X|k\rangle=|k+1\bmod d\rangle$. Set $A_0=Z$, $A_1=X$, and $\rho=|\psi_d\rangle\langle\psi_d|$ for $|\psi_d\rangle=d^{-1/2}\sum_{k=0}^{d-1}|k,k\rangle$. Bob's observables are
    
    $$
    B_y=\sum_{k=0}^{d-1}\lambda_{y,k}X^{k+1}Z^k,\qquad
    \lambda_{y,k}=
    \frac{(-1)^k\omega^{k(k+1)/2}\omega^{-y(1+k)}}{d\sin\!\bigl(\frac{\pi}{d}(k+\frac12)\bigr)}.
    $$
