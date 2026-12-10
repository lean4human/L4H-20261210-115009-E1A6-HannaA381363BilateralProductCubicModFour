# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hanna’s modulo four conjecture for the cubic bilateral product (OEIS A381363)

## Original statement

    Let $A(x)=\sum_{n\ge 0}a(n)x^n\in\mathbb{Z}[[x]]$ be the normalized generating series with $a(0)=1$ specified by
    
    $$
    \frac{1}{2}=\sum_{j\in\mathbb{Z}} x^j A(x)^j\bigl(A(x)^j+x\bigr)^{3j-1}\bigl(x^j+A(x)\bigr)^{3j-1}.
    $$
    
    Prove that $a(n)\equiv 2\pmod{4}$ for every integer $n>0$.

## Source or original work

    Paul D. Hanna, The On-Line Encyclopedia of Integer Sequences, A381363, COMMENTS, sole conjecture (“Conjecture: for n > 0, a(n) == 2 (mod 4).”). NAME and FORMULA (1) give the bilateral equation. OFFSET and EXAMPLE give the index and a(0) = 1. The AUTHOR line credits Paul D. Hanna and is dated February 21, 2025.

## Definitions and assumptions

    The bilateral sum is interpreted coefficientwise in $\mathbb{Q}((x))$, with integer exponents. For a degree $N\ge 0$, its coefficient of $x^N$ is computed by summing over $-K\le j\le K$ for any integer $K\ge N$.
