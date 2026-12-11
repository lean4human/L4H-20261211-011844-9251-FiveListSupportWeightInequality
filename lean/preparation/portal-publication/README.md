# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The support-weight inequality for at most five lists

## Original statement

    For an integer $r$ with $1\le r\le 5$, write $[r]=\{1,\ldots,r\}$ and let $\mathcal S_r=\{S\subseteq [r]\mid 1\le |S|\le 3\}$. A cover is a subcollection of $\mathcal S_r$ whose union is $[r]$.
    
    Let $P_r$ consist of the vectors $x=(x_S)_{S\in\mathcal S_r}$ of nonnegative real numbers with unit row sums
    $$
    \sum_{\substack{S\in\mathcal S_r\\ i\in S}}x_S=1\qquad(i\in[r]),
    $$
    such that every cover $\mathcal C$ with $x_S>0$ for all $S\in\mathcal C$ has $|\mathcal C|\ge r-2$.
    
    Let $\mathcal M_{[r]}$ be the collection of inclusion-minimal covers, meaning that no proper subcollection is a cover. Define
    $$
    \Psi_{[r]}(x)=\sum_{\mathcal C\in\mathcal M_{[r]}}\prod_{S\in\mathcal C} x_S.
    $$
    
    Does $\Psi_{[r]}(x)\ge p^2$ hold for every integer $1\le r\le 5$ and every $x\in P_r$, where $p=1-e^{-1}$? In the paper this asks whether $\Omega_S\ge p^2$, with $\Omega_S=\min_{1\le r\le 5}\min_{x\in P_r}\Psi_{[r]}(x)$.

## Source or original work

    Julian Allagan, Benkam Bobga Jr., Kevin Pereyra, Fidele F. Ngwane, and Shanzhen Gao. Beyond the First Two Choice-Number Thresholds of Complete Bipartite Graphs. arXiv 2612.00371v1, 2026. Section 8, paragraph following Conjecture 8.3, page 36. Definitions in Section 7.1 on pages 29 and 30.

## Definitions and assumptions

    Zero weights are allowed. An inclusion-minimal cover containing a zero-weight support contributes zero to the sum. The cover-size condition holds automatically for $r\le 2$.
