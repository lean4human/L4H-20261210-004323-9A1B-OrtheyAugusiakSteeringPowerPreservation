# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Orthey–Augusiak Conjecture 1 on power preservation for d-dimensional steering substitutions

## Original statement

    For every prime $d$, every admissible phase array $\phi$ and every family of $d$ projective $d$-outcome measurements on $\mathbb C^d$ with Fourier observables $B_y$, does the steering substitution satisfy
    $$
    \widetilde B_k^{(n)}=(\widetilde B_k^{(1)})^n
    $$
    for every $k=0,\ldots,d-1$ and every $n=1,\ldots,d-1$?

## Source or original work

    Alexandre C. Orthey Jr. and Remigiusz Augusiak, Certifying classes of d-outcome measurements with quantum steering, New Journal of Physics 27, 064501 (2025), DOI 10.1088/1367-2630/adda73. Fixed text arXiv:2410.20477v2 (18 May 2026). arXiv:2410.20477v2, Appendix E “Robust self-testing”, printed and PDF p. 20, Conjecture 1 immediately after Eq. (E1).

## Definitions and assumptions

    Let $\omega=\exp(2\pi\mathrm i/d)$ and let $\oplus$ denote addition modulo $d$. The entries $\phi_{j,y}$ are real, with $j,y\in\{0,\ldots,d-1\}$. For $y,k\in\{0,\ldots,d-1\}$ and $1\le n\le d-1$, define
    
    $$
    \gamma_{yk}^{(n)}
    =\frac1d\,\omega^{kn(n-1)/2}
    \sum_{l=0}^{d-1}
      \exp\!\left(-\mathrm i\sum_{m=1}^n\phi_{l\oplus m,y}\right)\omega^{knl}.
    $$
    
    Admissibility requires zero phase sums for each measurement setting and orthonormal coefficient rows at each power.
    
    $$
    \sum_{j=0}^{d-1}\phi_{j,y}=0,\qquad
    \sum_{k=0}^{d-1}\overline{\gamma_{y'k}^{(n)}}\,\gamma_{yk}^{(n)}
    =\delta_{yy'}.
    $$
    
    The first equality holds for every $y$. The second holds for every $n=1,\ldots,d-1$ and all $y,y'$, with Kronecker delta $\delta_{yy'}$.
    
    Each $B_y$ is a unitary $d\times d$ complex matrix with $B_y^d=I_d$. The $n$th Fourier component of a projective measurement is $B_y^n$. Define the steering substitution by
    
    $$
    \widetilde B_k^{(n)}=\sum_{y=0}^{d-1}\gamma_{yk}^{(n)}B_y^n,\qquad
    \widetilde B_k=\widetilde B_k^{(1)}.
    $$
