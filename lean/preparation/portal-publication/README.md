# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sharp lower bound for availability in entanglement buffering

## Original statement

    Let $g$ be the probability of generating at least one link in a multiplexed attempt, and form the binomially weighted coefficients as follows.
    
    $$
    g=1-(1-p_g)^n,\qquad
    w_k=\binom{n}{k}p_g^k(1-p_g)^{n-k},\qquad
    \bar u=\sum_{k=1}^n w_k u_k
    \quad (u\in\{a,b,c,d\}).
    $$
    
    Define the normalized coefficients using the denominators from Theorem 1.
    
    $$
    \begin{aligned}
    t&=q(1-p_c), & P&=p_c+qg(1-p_c),\\
    X&=e^\Gamma-(1-q+q(1-p_g)^n)(1-p_c),\\
    \tilde a&=t\bar a/X, & \tilde b&=t\bar b/P,\\
    \tilde c&=t\bar c/X, & \tilde d&=t\bar d/P.
    \end{aligned}
    $$
    
    Use the following closed formula for availability, with the hardware parameters and fresh-link fidelity fixed in the comparison.
    
    $$
    T_{\mathrm{gen}}=\frac1g,\qquad
    T_{\mathrm{occ}}=
    \frac{1-\tilde a+\tilde c(F_{\mathrm{new}}-1/4)}
         {\bigl((1-\tilde a)(1-\tilde d)-\tilde b\tilde c\bigr)P},
    \qquad
    A((a,b,c,d),q)=\frac{T_{\mathrm{occ}}}{T_{\mathrm{gen}}+T_{\mathrm{occ}}}.
    $$
    
    Does the policy that always attempts purification when possible and always fails attain the minimum availability over all admissible coefficient families and all $q\in[0,1]$? Equivalently, prove or disprove the following universal inequality.
    
    $$
    A((0,0,0,0),1)\le A((a,b,c,d),q).
    $$
    
    The benchmark uses $q=1$ and four zero coefficient families. The admissibility inequalities force $a_k=b_k=0$ when $c_k=d_k=0$ for every $k$, so the benchmark itself belongs to the comparison class.

## Source or original work

    Iñesta, Davies, Kar, and Wehner pose the conjecture in § III.A on p. 7 of arXiv:2502.20240v1. The comparison uses their closed availability formula on p. 5 and the coefficient bounds in Appendix C on p. 32.

## Definitions and assumptions

    Consider the discrete-time two-node buffer with one long-lived storage memory and $n\ge 1$ short-lived generation memories per node. Take $p_g,p_c\in(0,1]$, where $p_g$ is the link generation probability for each short-lived memory and $p_c$ is the probability of a consumption request in a time step. Let $\Gamma\ge 0$ be the depolarizing decay parameter, $F_{\mathrm{new}}\in(1/4,1]$ the fidelity of a fresh link, and $q\in[0,1]$ the probability of attempting purification when a buffered link and at least one fresh link are available.
    
    For each number $k\in\{1,\ldots,n\}$ of fresh links, take real coefficients $a_k,b_k,c_k,d_k$. Call these families admissible when, for every such $k$ and every input fidelity $f\in[1/4,1]$, they satisfy
    $$
    \begin{aligned}
    s_k(f)&=c_k(f-1/4)+d_k, & 0&\le s_k(f)\le 1,\\
    h_k(f)&=a_k(f-1/4)+b_k, & 0&\le h_k(f)\le \tfrac34 s_k(f).
    \end{aligned}
    $$
    Here $s_k(f)$ is the success probability, and $h_k(f)$ is the success probability times the output fidelity above $1/4$ on a branch with positive success probability.
