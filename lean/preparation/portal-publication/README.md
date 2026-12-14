# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Benfield and Lippard’s Question 4.34 on Pisano Zero Counts

## Original statement

    Let $F_{K,0}=0$, $F_{K,1}=1$, and $F_{K,n+2}=K F_{K,n+1}+F_{K,n}$. At a positive modulus $d$, $\pi_K(d)$ is the least positive return time of the residue pair $(0,1)$, $\alpha_K(d)$ is the least positive index at which the term is zero modulo $d$, and $\omega_K(d)$ counts zero terms at indices $0\le n<\pi_K(d)$.
    
    Question 4.34 asks, for even $K$ and $4\mid m$, when $4\mid\pi_K(m)$ and $2\mid\alpha_K(m)$ give $\omega_K(m)=2$, what other zero counts occur under these conditions, and when $\omega_K(m)=1$ gives $4\nmid\pi_K(m)$.
    
    Write $m=2^e u$ with $u$ odd and set $c=e+1-v_2(\gcd(2^e,|K|))$, where $v_2$ is the exponent of $2$ in a positive integer. Establish that $2\mid\alpha_K(m)$ and that the exact classification is
    $$
    \omega_K(m)=
    \begin{cases}
    2 & \text{if } \max\{c,v_2(\alpha_K(u))\}<v_2(\pi_K(u)),\\
    1 & \text{otherwise}.
    \end{cases}
    $$
    Also establish that $\omega_K(m)=1$ and $4\nmid\pi_K(m)$ hold together exactly when $2^e\mid K$ and $4\nmid\pi_K(u)$.

## Source or original work

    Brennan Benfield and Oliver Lippard, Connecting Zeros in Pisano Periods to Prime Factors of K-Fibonacci Numbers, arXiv:2407.20048v2 (30 January 2025). Section 4.2, printed page 14, Question 4.34.

## Definitions and assumptions

    $K$ ranges over all even integers. The modulus $m$ ranges over positive multiples of $4$, equivalently $m=2^e u$ with $e\ge 2$ and $u$ a positive odd integer. The odd part $u=1$ is included. At modulus $1$ the residue pair returns after one step and the rank is $1$.
