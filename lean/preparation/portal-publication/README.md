# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s fourth-order recurrence for seven-column arrays (OEIS A233154)

## Original statement

    For each positive integer $n$, let $a(n)$ count the $n\times 7$ arrays with entries in $\{0,1,2\}$ in which every horizontally or antidiagonally adjacent pair has sum different from $2$. Does the following empirical recurrence from OEIS A233154 hold for every integer $n\ge 5$?
    
    $$a(n)=42a(n-1)-351a(n-2)+972a(n-3)-810a(n-4).$$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233154 (entry dated 5 December 2013). FORMULA, first line, with NAME and OFFSET.

## Definitions and assumptions

    The constrained pairs are $(i,j),(i,j+1)$ and $(i,j+1),(i+1,j)$ whenever both cells are in the array. These are the only constraints. Each labelled array is counted once, and the recurrence is interpreted over the integers. The OEIS offset is $1$, so $n=5$ is the first index with all four preceding terms defined.
