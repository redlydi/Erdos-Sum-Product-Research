# An unweighted rectangular reformulation without losing the power of the rate

The [canonical spectral minimax](dot-ac-canonical-spectral-minimax.md) gives asymmetric probability measures at the rate \(N^{-\rho}\). Quantize them **in the joint mixed group**, rather than marginalizing to three scalar witnesses and multiplying their rates. This produces a single pair of ordinary sets retaining the exponent, with only polylogarithmic losses in overlap and in the geometric configuration.

## 1. Dyadic extraction

Let \(p,q\) be probability measures on polynomial-size supports \(A,B\) in the joint group of a configuration, each label having affinity at least \(N^{-\rho}\). Assume \(|A|,|B|\le N^{D_0}\) with \(D_0\) fixed. Discard masses below \(N^{-D_0-2\rho-4}\). Each tail mass is at most \(N^{-2\rho-4}\); by Cauchy–Schwarz removing both tails costs at most \(2N^{-\rho-2}\) in the affinity for any label. Partition each retained support into dyadic probability levels. There are \(L=O_{D_0,\rho}(\log N)\) levels per side, and on a level of size \(a\) each mass is at most \(2/a\). For each label \(s\) choose a pair of levels \((A_i,B_j)\) contributing at least \(N^{-\rho}/(2L^2)\) to its affinity. Then
\[
 |(A_i+s)\cap B_j|\ \ge\ \frac{N^{-\rho}}{4L^2}\sqrt{|A_i||B_j|}. \tag{1}
\]
Every pair counted on the left contributes at most \(2/\sqrt{|A_i||B_j|}\), proving the estimate. The two set sizes of an occupied pair are automatically within a factor \((4L^2 N^\rho)^2\) of each other, since overlap does not exceed the smaller size.

## 2. Keep the geometry while making the pair of levels common

Assign each raw label one eligible level pair, including repeated normalized labels if present. A common pair occurs at least a \(1/L^2\) fraction of all raw labels. There are \(N\) groups (slopes, or shifts), with exactly \(N^2\) points or \(bN^2\) raw pairs per group. It follows that at least \(N/(2L^2)\) groups retain at least \(N^2/(2L^2)\) points, or \(bN^2/(2L^2)\) raw pairs, respectively. Otherwise the total retained would be strictly below the pigeonholed fraction. Choose
\[
 N'=\lfloor N/(2L^2)\rfloor
\]
of those groups and truncate their retained points/pairs to exactly \(N'^2\) or \(bN'^2\) per group. Distinctness and the covers are inherited. For large \(N\), if the original \(b\le N^B\) then \(b\le (N')^{B+1}\) for any fixed \(B>0\). The common rectangle still satisfies (1) on every kept label, and its supports have sizes polynomial in \(N'\) with fixed exponent. The rate in (1) is at least \((N')^{-u}\) for any fixed \(u>\rho\) and sufficiently large \(N\).

## 3. Quantifier consequence

For \(u>0\), consider the statement excluding admissible configurations with two joint ordinary sets \(A,B\), each of size at most \(N^{D_1}\), satisfying
\[
 |(A+s)\cap B|\ge N^{-u}\sqrt{|A||B|}\qquad(s\in S),
\]
for every fixed \(B\)-exponent and size exponent \(D_1\) and all sufficiently large \(N\). For any \(u>\rho\) this exclusion would imply (AC) at \(\rho\). Indeed, at any fixed moment at which one had arbitrarily large failures, canonical minimax supplies affinity at least \(N^{-\rho}\) on polynomial-size joint supports. The dyadic extraction yields arbitrarily large admissible counterexamples to the exclusion after reparameterizing by \(N'\). This even rules out failures at every fixed moment.

Conversely, (AC) at \(\rho\) implies the exclusion at every \(u<\rho\) by using uniform measures on the two ordinary sets in the [rectangular forward bound](dot-ac-asymmetric-affinity.md). For fixed exponents choose a guaranteed good fixed moment exceeding \(D_1/(2(\rho-u))\), then take \(N\) large. This is a joint-set equivalence with strict exponent slack, not a transfer at the boundary or a joint statement about three separately chosen scalar sets.

It is not legitimate to infer small total expansion from (1): the overlap concerns a fraction of each translated set, not the entire translate. The formulation removes arbitrary weights from the open geometric obstruction, not the obstruction itself.