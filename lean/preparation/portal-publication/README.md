# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s empirical recurrence for OEIS A233126 (five-column six-colour square strips)

## Original statement

    Let $a(n)$ count the normalized six-colour arrays described in the assumptions. Prove that for every integer $n\ge 7$,
    $$\begin{aligned}
    a(n)={}&544a(n-1)-82944a(n-2)\\
    &+5144576a(n-3)-146800640a(n-4)\\
    &+1879048192a(n-5)-8589934592a(n-6).
    \end{aligned}$$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233126 (entry dated 4 December 2013). A233126, NAME; OFFSET 1,1; FORMULA, the line beginning “Empirical: a(n) = 544*a(n-1)”; AUTHOR, R. H. Hardin, Dec 04 2013.

## Definitions and assumptions

    For each positive integer $n$, let $a(n)$ be the number of $n\times 5$ arrays with entries in $\{0,1,2,3,4,5\}$ satisfying all of the following.
    
    - The top-left cell is $0$.
    - If cells sharing a horizontal or vertical side have entries $x,y$, then $x\ne y$ and $x+y\ne 5$.
    - In row-major order (left to right within each row, from the top row down), every occurrence of $2$, $3$ or $4$ has an earlier occurrence of $1$, and every occurrence of $3$ has an earlier occurrence of $2$.
    
    Colours may be absent, and diagonally adjacent cells are unrestricted. The source starts at $n=1$.
