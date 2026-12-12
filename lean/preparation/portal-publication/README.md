# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    A weight-preserving bijection from marked odd partitions to restricted partition triples

## Original statement

    Construct an explicit bijection from dotted Young diagrams with odd row lengths to ordered triples $(\alpha,\beta,\gamma)$ of partitions satisfying the following conditions.
    
    - The parts of $\alpha$ are distinct.
    - Every part of $\beta$ is congruent to $2$ modulo $4$. Repetitions are allowed.
    - The parts of $\gamma$ are distinct and each is congruent to $3$ modulo $6$.
    
    The bijection must preserve weight. For every nonnegative integer $n$, the diagrams of size $n$ must correspond exactly to the triples with $|\alpha|+|\beta|+|\gamma|=n$. Give the map on the diagrams and its inverse on the triples.

## Source or original work

    Daniel Yaqubi and Madjid Mirzavaziri, Partitions with designated summands, their tuples, and congruences, arXiv version two, 28 November 2026. Section Five, page nineteen, paragraph immediately following Proposition Five dot Six. See also the closing paragraph of Section Six on page twenty.

## Definitions and assumptions

    All parts are positive integers. In the dotted diagram, each nonempty block of equal rows contains exactly one marked row. A block of $m$ equal rows has $m$ different possible mark positions. The weight $|\lambda|$ of a partition is the sum of its parts. The empty diagram and empty partitions are allowed.
