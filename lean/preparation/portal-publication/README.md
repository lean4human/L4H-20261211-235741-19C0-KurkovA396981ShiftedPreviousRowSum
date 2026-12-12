# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Kurkov’s conjecture on shifted sums of the previous row of OEIS A396981

## Original statement

    Prove that for every integer $n\ge 1$ and every integer $k\ge 0$,
    
    $$A(n,k)=\sum_{j=1}^{k} A(n-1,j+f(j)).$$
    
    For $k=0$ the sum is empty and has value zero.

## Source or original work

    Mikhail Kurkov, OEIS entry A396981, Conjecture Two in the formula section.

## Definitions and assumptions

    Write $\mathbb{N}=\{0,1,2,\ldots\}$. For each positive integer $q$, let $f(q)$ be the term of OEIS A002024 at index $q$. It is the unique positive integer $s$ such that
    
    $$s(s-1)<2q\le s(s+1).$$
    
    Let $A:\mathbb{N}\times\mathbb{N}\to\mathbb{N}$ be the array defined by $A(0,q)=1$ for every $q\ge 0$, $A(n,0)=0$ for every $n\ge 1$, and the recurrence
    
    $$A(n,q)=A(n,q-f(q))+(n+f(q)-1)A(n-1,q)$$
    
    for every $n\ge 1$ and $q\ge 1$.
