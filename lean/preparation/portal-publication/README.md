# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    An improved upper bound for the count of proper GA1 numbers

## Original statement

    For an integer $n>1$, let $\sigma(n)$ be the sum of its positive divisors and put $G(n)=\sigma(n)/(n\log\log n)$. A composite integer $N$ is GA1 if $G(N/p)\le G(N)$ for every prime divisor $p$ of $N$. It is proper if it has at least three prime factors counted with multiplicity. For real $x$, let $Q_1(x)$ be the number of proper GA1 integers $N\le x$.
    
    Caveney, Nicolas, and Sondow ask whether their upper bound $Q_1(x)\le \exp(c\log x/\log\log x)$ for some $c>0$ and all sufficiently large $x$ can be improved. The target here asks for the following quantitative improvement. Do there exist real numbers $a>0$, $C>0$, and $x_0$ such that for every real $x\ge x_0$,
    
    $$
    \log\bigl(1+Q_1(x)\bigr)
    \le C\,\frac{\log x}{\log\log x}\,
         \exp\!\left(-a(\log\log x)^{1/10}\right)?
    $$

## Source or original work

    Geoffrey Caveney, Jean-Louis Nicolas, and Jonathan Sondow, On SA, CA, and GA numbers, arXiv:1112.6010v2 (17 July 2012). §8, pp. 27–28. The request to improve the upper bound is in the last sentence of the first paragraph on p. 28.

## Definitions and assumptions

    All logarithms are natural. The threshold $x_0$ may be increased so that $\log\log x>0$ throughout the range of the bound. The estimate is unconditional.
