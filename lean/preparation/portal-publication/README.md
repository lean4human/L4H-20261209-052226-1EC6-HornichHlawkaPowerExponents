# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Exponents of the Hornich–Hlawka inequality in inner product spaces

## Original statement

    Determine all real exponents $\alpha \in (1,2)$ for which the following inequality holds in every real or complex inner product space $E$ and for every triple $x,y,z \in E$.
    
    $$
    \lVert x\rVert^\alpha+\lVert y\rVert^\alpha+\lVert z\rVert^\alpha+\lVert x+y+z\rVert^\alpha
    \ge \lVert x+y\rVert^\alpha+\lVert y+z\rVert^\alpha+\lVert z+x\rVert^\alpha.
    $$
    
    The Lean target states that the set of such exponents is empty.

## Source or original work

    Problem 5 of Marinescu and Niculescu’s A Survey of the Hornich–Hlawka Inequality, arXiv:2407.03278v1, §6, p. 11. It asks for the exponents in the open interval $(1,2)$ for which the inequality of Theorem 9 continues to hold.

## Definitions and assumptions

    The exponent $\alpha$ is real and satisfies $1<\alpha<2$. The norm on $E$ is induced by its real or complex inner product. The vectors $x,y,z\in E$ are arbitrary.
