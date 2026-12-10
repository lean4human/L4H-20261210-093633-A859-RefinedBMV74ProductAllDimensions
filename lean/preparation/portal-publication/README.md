# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The refined Bessis–Moussa–Villani spectral-power lower bound at (7,4) in all finite dimensions

## Original statement

    Let $d$ be a positive integer and let $A,B\in M_d(\mathbb{C})$ be positive semidefinite. Let $\mathcal{W}_{7,4}$ be the set of all $\binom{11}{4}=330$ ordered words with seven letters $A$ and four letters $B$. Write $w(A,B)$ for the product in the order specified by $w$. Taking $A^{7/4}$ by spectral calculus, does the following inequality hold for every such pair?
    
    $$
    \operatorname{Re}\operatorname{Tr}\!\left((A^{7/4}B)^4\right)
    \;\le\; \frac{1}{330}\sum_{w\in\mathcal{W}_{7,4}}
             \operatorname{Re}\operatorname{Tr}\bigl(w(A,B)\bigr).
    $$
    
    Here $\operatorname{Tr}$ is the ordinary matrix trace. The trace on the left is real by taking adjoints and using cyclicity. Reversing all the words pairs conjugate traces on the right. The Lean target multiplies the inequality by $330$.

## Source or original work

    Daniel Hägele, arXiv:2611.00129v1, PDF p. 2, §1, display (Eₙ,ₘ) at (n,m) = (7,4) and Theorem 2. PDF p. 3, Lemma 2 relates this bound to the exponential lower bound in equation (1).

## Definitions and assumptions

    The two complex square matrices have the same finite dimension and may be singular. The Lean statement also includes $d=0$, where both traces are zero.
