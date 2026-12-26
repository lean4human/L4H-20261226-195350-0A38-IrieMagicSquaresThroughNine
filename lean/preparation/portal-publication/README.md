# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Irie’s four additive patterns in normal magic squares of orders three through nine

## Original statement

    For every integer $3\le n\le 9$ and every normal magic square of order $n$, the following holds.
    
    At least one line contains at least one of the following patterns.
    
    1. Two consecutive values $a,a+1$.
    2. Three values $a<b<c$ with $a+c=2b$.
    3. Three distinct values $a,b,c$ with $a+b=c$.
    4. Four pairwise distinct values $a,b,c,d$ with $a+b=c+d$.
    
    All values in the chosen pattern must belong to that one line.

## Source or original work

    Tatsunori Irie reports this computer check in the last sentence of MathOverflow question 519933. In a December 26, 2026 reply to Shahrooz Janbaz he gives counts for the row and column partitions.

## Definitions and assumptions

    A normal magic square of order $n$ is an $n\times n$ array using each integer from $1$ to $n^2$ exactly once. A line is a whole row, a whole column or either main diagonal. All $2n+2$ lines must have the same sum. The positions chosen on a line need not be adjacent.
