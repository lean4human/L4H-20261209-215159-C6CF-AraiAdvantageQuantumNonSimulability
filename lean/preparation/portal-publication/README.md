# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Arai’s question on finite-copy quantum simulation of advantage-quantum measurements

## Original statement

    Let $H=H_A\otimes H_B$ for finite-dimensional complex Hilbert spaces of positive dimensions. A binary dual-operator-valued measurement (DOVM) $M=\{M_1,M_2\}$ on $H$ is a pair of Hermitian block-positive effects with $M_1+M_2=I_H$. Block positivity means that the quadratic form is nonnegative on every product vector $a\otimes b$.
    
    The measurement is advantage quantum (AQ) if at least one outcome $i$ satisfies
    $$
    \lambda_{\min}(M_i)<0,\qquad
    1+\lambda_{\min}(M_i)<\lambda_{\max}(M_i)<1.
    $$
    The thesis defines $D(M)$ as the set of positive semidefinite operators $\rho$ with $\operatorname{Tr}(\rho M_i)\ge 0$ for both outcomes. Write $D_1(M)=\{\rho\in D(M):\operatorname{Tr}\rho=1\}$ for its density matrices.
    
    Is every AQ DOVM impossible to simulate on finitely many copies? The formal target asserts that for every AQ DOVM and every $n\in\mathbb N$, there is no binary POVM $N=\{N_1,N_2\}$ on $H^{\otimes n}$ satisfying
    $$
    \operatorname{Tr}(\rho^{\otimes n}N_i)=\operatorname{Tr}(\rho M_i)
    \qquad\text{for all }\rho\in D_1(M)\text{ and }i\in\{1,2\}.
    $$
    A POVM has positive semidefinite effects summing to $I_{H^{\otimes n}}$. The same $N$ must work for all domain states. This target also rules out simulation on $D(M)$ as in Definition 3.2.10, since agreement on $D(M)$ implies agreement on $D_1(M)$.

## Source or original work

    Hayato Arai, The Diversity of Entanglement Structures with Self-Duality and Non-Orthogonal State Discrimination in General Probabilistic Theories, doctoral dissertation, arXiv:2302.12361v1 (23 February 2023). §5.2, “Open Problems”, Theme B, printed p. 76 (PDF p. 81), the paragraph ending “This is an open problem.”

## Definitions and assumptions

    Both local dimensions are positive. The AQ inequalities concern the smallest and largest eigenvalues of a single effect. The equality uses exact probabilities for both outcomes. Lean takes the real part of each trace pairing, which is real for these Hermitian factors, and includes $n=0$ as the empty tensor product.
