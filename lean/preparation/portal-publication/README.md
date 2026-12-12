# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Edge-deletion monotonicity of squared adjacency spectral deviation in signed graphs

## Original statement

    For a signed graph $\Sigma=(G,\sigma)$, let $\lambda_1\ge\cdots\ge\lambda_n$ be the real eigenvalues of its signed adjacency matrix and $\mu_1\ge\cdots\ge\mu_n$ those of the adjacency matrix of $G$, each listed in full with multiplicity. Set
    $$
    \beta_A(\Sigma)=\sum_{i=1}^{n}(\lambda_i-\mu_i)^2.
    $$
    The value $\beta_A(\Sigma-e)$ uses the two adjacency spectra after deletion, ordered the same way and still including all $n$ eigenvalues with multiplicity. Prove or disprove that every such $\Sigma$ and every edge $e$ satisfy
    $$
    \beta_A(\Sigma-e)\le\beta_A(\Sigma).
    $$
    
    Original post body, quoted verbatim with formatting adjusted. [shahulhameed](https://mathoverflow.net/users/70679/shahulhameed), [MathOverflow question 479815, revision 2](https://mathoverflow.net/revisions/479815/2), [CC BY-SA 4.0](https://creativecommons.org/licenses/by-sa/4.0/).
    
    > Prove (or disprove) the following. Let $\Sigma=(G,\sigma)$ be a given signed graph. If $\lambda_1\ge\lambda_2\ge\cdots\ge \lambda_n$ and  $\mu_1\ge\mu_2\ge\cdots \ge \mu_n$ are the eigenvalues of the adjacency matrices of $\Sigma$ and $G$, respectively, and if $\beta_A(\Sigma) =\sum_{i=1}^{n}(\lambda_i-\mu_i)^2$, then $\beta_A(\Sigma-e)\le \beta_A(\Sigma)$. Here $e$ may be either a positive edge or a negative edge. Note that the underlying graph of $\Sigma-e$ is $G-e$ for which the corresponding adjacency eigenvalues may be taken as $\lambda'_1\ge\lambda'_2\ge\cdots \ge \lambda'_{n}$ and  $\mu'_1\ge\mu'_2\ge\cdots \ge \mu'_{n}$, respectively.

## Source or original work

    shahulhameed, “Change in two spectral deviations due to edge deletion in a signed graph,” MathOverflow question 479815, revision two, 30 September 2024.

## Definitions and assumptions

    Let $G$ be any finite simple graph on $n$ vertices and assign each edge a sign $\sigma(e)\in\{-1,1\}$. Write $\Sigma=(G,\sigma)$. Its signed adjacency matrix has entry $\sigma(\{u,v\})$ on an edge $\{u,v\}$ and zero elsewhere. The adjacency matrix of $G$ has entry one on an edge and zero elsewhere. The edge $e$ may have either sign. In $\Sigma-e$, the underlying graph is $G-e$ on the same vertex set, with the signs inherited on all remaining edges.
