# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Which finite directed graphs realize every upper-half-plane spectral angle?

## Original statement

    For a finite directed graph $G$, let $\mathcal A(G)$ be its family of compatible real matrices, and write $\sigma_{\mathbb C}(A)$ for the complex spectrum of $A$. Define
    $$
    \Theta(G)=\{\theta\in(0,\pi):\exists A\in\mathcal A(G),\ e^{\mathrm{i}\theta}\in\sigma_{\mathbb C}(A)\}.
    $$
    Give an explicit graph-theoretic criterion for $\Theta(G)=(0,\pi)$. Supply a finite decision procedure on the Boolean adjacency data of $G$, with rows indexed by source and columns by destination. Prove that it returns true if and only if every angle in $(0,\pi)$ is attainable.

## Source or original work

    Jonas Michel, Fearghal O’Donncha and Biswajit Basu, Spectral-Angle Realizability in Topology-Constrained Matrix Families, arXiv:2612.12926v1 (8 December 2026). The full-realizability subquestion is stated in §1, paragraph 3, and §2.1, following Definition 2.1.

## Definitions and assumptions

    The graph may have loops and may be disconnected. An arc $j\to i$ permits the real entry $A_{ij}$ to take any value, including zero. If $j\to i$ is absent, $A_{ij}=0$. This convention applies to diagonal entries as well. Permitted weights may have either sign and arbitrary magnitude.
    
    The angle $\theta$ ranges over the open interval $(0,\pi)$ in radians, and the realizing matrix may depend on $\theta$. Positive rescaling of a compatible matrix allows any one realized angle to be given any prescribed radius $r>0$. The definition uses $r=1$.
