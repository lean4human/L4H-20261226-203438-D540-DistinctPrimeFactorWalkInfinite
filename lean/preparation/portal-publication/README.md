# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Can repeated addition of the next integer with the same number of distinct prime factors avoid every prime power?

## Original statement

    Is there a composite integer $n>1$ such that, for every integer $i\ge 0$,
    $$\omega(T^i(n))\ge 2\,?$$

## Source or original work

    Living Hell posed this question on MathOverflow on May 3, 2017. Wojowu clarified the equal count requirement. Dugongue later recorded the iteration in Open Math Agents.

## Definitions and assumptions

    For any integer $n>1$, let $\omega(n)$ count its distinct prime divisors. Start at an integer greater than one. Stop on reaching a prime power, including a prime. Otherwise add the least larger integer with the same count. In symbols, put
    $$b(n)=\min\{m\in\mathbb N:m>n,\ \omega(m)=\omega(n)\},\qquad T(n)=n+b(n).$$
    At each step recompute the count from the current integer. Write $T^0(n)=n$ and $T^{i+1}(n)=T(T^i(n))$.
