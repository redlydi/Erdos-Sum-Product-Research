# Fixed punctured lines give uniform weighted multiplicative moments on every genuine Möbius graph

**Conditional only on the stated rational-point truncated Vojta input, not on Qiu Estimates I or II or the finished integer theorem.** For every fixed p=2m and epsilon>0, uniformly for an arbitrary rational Möbius relation between two nonzero rational multiplicative coordinates that is not y=c x or y=c/x (and is not constant), every finite set T of distinct real-positive points on it has
\[
           \Big\|\sum_{z\in T}a_z\chi_z\Big\|_{p}
                \le C_{m,\epsilon}|T|^\epsilon\|a\|_2.              \tag{1}
\]
Arbitrarily high map coefficients are allowed. The same holds for any fixed choice of coordinate signs. In particular this proves all arbitrarily large fixed moments of the original Shifts test for one center, by a genuinely different local arithmetic route. It gives a concrete sufficient criterion for the full optimized Slopes problem. Neither the general arbitrary-center Shifts case nor the unrestricted Slopes case is asserted from this note alone.

## Local geometric input and grid

Use the rational-point case of [the truncated height inequality, Theorem A](https://github.com/openai/math/tree/d8a83e95f2784780115951f4e26343f0de305676/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026) only on X=(P¹)^K, D the union of 0,1,infinity on its factors. Rational data only. The reduced divisor is SNC; K_X+D is O(1,...,1). With this big line bundle and tolerance 1/2, outside one fixed proper closed exceptional locus and with a fixed constant,
\[
 \tfrac12\sum_{i\le K} h(a_i)\ \le\
       \sum_{p:\exists i,\ a_i\bmod p\in\{0,1,\infty\}}\log p + C_K .
\]
This follows using the standard proper model; finitely many excluded primes and normalization of the height cost bounded terms. No varying map coefficients occur in this Vojta invocation.

For a finite set A of distinct rational numbers not 0,1 let W(A) be that union of contact primes over the whole A. With bar h denoting the uniform mean height on A, for |A| sufficiently large in terms of K,
\[
                 (K/4)\bar h(A) \le \sum_{p\in W(A)}\log p+O_K(1).
                                                                    \tag{2}
\]
Indeed on the affine chart choose a fixed nonzero bounded-degree polynomial vanishing on the exceptional locus. For any one coordinate, all but finitely many fixed rational specializations leave a nonzero polynomial in the others (take a nonzero coefficient polynomial). Those finitely many excluded rational values have bounded height. Conditional on any other value at that position, the probability of the exceptional locus under independent uniform remaining coordinates is O_K(1/|A|), by polynomial root counting on the grid, even when coordinates repeat. Thus the expectation of the sum of the heights on nonexceptional tuples is at least (1-O_K(1/|A|))K bar h(A)-O_K(1). This conditional avoidance handles an arbitrarily high outlier in A, rather than multiplying a global avoidance probability by an unrelated average. The mean height tends to infinity uniformly with |A| by elementary rational height counting.

## A rare valuation on the normalized joint graph

Multiplicative coordinate scaling or inversion does not change the norm estimate. In the case where the two boundary pairs (zeros and poles of the two Möbius coordinate functions on the common parameter line) consist of precisely three points, inversions can make the common boundary point their shared pole. The two coordinates are then affinely related with nonzero constant and slope; rational scalings reduce to u=1-t. The exceptional two-boundary case is exactly a constant or monomial case as excluded.

If the four boundary points are distinct, use the first coordinate as parameter and scale it so the zero of the second is 1. Scale the second coordinate to remove its leading scalar. Thus we can write
\[
             u=(t-1)/(t-\lambda),\qquad \lambda\in\mathbb Q
                              \setminus\{0,1\}.
\]
Null or infinite coordinates are not part of the graph; t,u are never 1 on this normalized open set. Rational scalings can make coordinates signed; valuations, multiplicative equalities and unit phases still apply, or split into boundedly many orthants. In both parametrizations each coordinate is injective on the set.

For any finite subset S of the normalized graph let A_0 be the set of primes p at which some member (t,u) has v_p(t) or v_p(u) nonzero. Suppose every prime of A_0 occurs on at least alpha |S| points, for a fixed 0<alpha<1. Then
\[
       \sum_{p\in A_0}\log p
          \le (2/\alpha)\,{\bf E}_S[h(t)+h(u)].
\]
Use that a reduced rational's numerator and denominator have total logarithm at most 2h, and interchange finite sums. In the affine case W(T) for the t-values is contained in A_0 because 1-t=u; h(u)<=h(t)+O(1). Formula (2) contradicts absence of a rare prime once K is sufficiently large in terms of alpha and |S| is large.

In the genuine four-point case let Bad be primes at which lambda or lambda-1 is not a unit. Its total log weight is O(1+h(lambda)). Away from Bad, if t,u are both units, then t-1 is a unit: if it were nonunit then t-lambda would be a unit and u would not. Moreover u-1=(lambda-1)/(t-lambda) must be a unit too (a nonunit denominator here would also make u nonunit). Thus W(T) and W(U) for the two separate parameter sets are contained in A_0 union Bad. Uniformly at EACH point, lambda=t-(t-1)/u, whence h(lambda)<=2h(t)+h(u)+O(1). Apply (2) separately to the t- and u-values and add; this gives
\[
  (K/4)\,{\bf E}_S[h(t)+h(u)]
       \le (4/\alpha+O(1)){\bf E}_S[h(t)+h(u)]+O_K(1).
\]
Choose K first. Thus for every subset S of size above a uniform C_alpha, some prime p has a NONEMPTY exceptional portion of relative size <alpha, where (v_p(t),v_p(u)) is not (0,0). Neither the height of lambda nor any finite exceptional threshold depends on the original map in the resulting conclusion.

## Fourier splitting and applications

Recursively split each nonterminal set at such a prime. In the group of the normalized coordinates the ordinary branch is exactly a subgroup restriction (or a coset after undoing scaling); on the dual it is conditional expectation over the subgroup annihilator, after removing a common character. Squared L^p smoothness gives norm² <= norm²(ordinary)+(p-1)norm²(rare); the derivative term vanishes by conditional mean zero. See the [proved conditional-mean bound](dot-round-21-slopes-sparse-prediction.md). Every path to a leaf has at most log|T|/log(1/alpha) rare steps, because each such step shrinks its current true subset by a factor <alpha. Both children are smaller while splitting. The trees may use arbitrary adaptive primes, with no bound on total number of ordinary steps. At leaves of size <=C_alpha use Cauchy. Summing the disjoint squared coefficient masses yields (1) by choosing alpha with log(p-1)/(2 log(1/alpha))<epsilon.

For one fixed nonzero Shifts row and b=1, normalized pairs satisfy a translated nontrivial affine relation. Its H=N² distinct points therefore have collision energy <=H^(-m+o_m(1)) for the uniform law on this row. The additive shift coordinate is fixed; this is a valid law for the full original configuration, comfortably below N^(-2rho m). More generally if one physical row contains a fixed center pair with N^(c+o(1)) distinct edges for c>2rho, the same argument applies. Some pair has at least N²/b edges, so in particular this handles all b<=N^(2-2rho-delta), fixed delta>0. More uniform center-height clauses must be justified separately.

For Slopes let S be the true label set. Suppose a nonmonomial Möbius graph has N^(c+o(1)) distinct positive pairs, each admitting x and y as known nonzero translates of signed words in the elements of the original slope set, of total length at most L (L fixed); common word signs and slot counts can be fixed on a constant-fraction subset. Choose one true physical record per occurrence. On S^L, group equality of m-word products implies equality of the two numerical products of the associated x and y outputs for the selected representative tuples, since the maps to each leg are fixed multiplicative word maps. Hence the optimized energy on S^L is at most the graph's uniform energy. The [exact optimized tensor product formula](dot-ac-one-row-equivalence.md) then gives
\[
                      e_m(S)\le N^{-(c/L)m+o_m(1)} .
\]
In particular c>2rho L suffices for the unrestricted optimized threshold on that input; any affine overlap |R intersect (aR+b)|>=N^(4rho+delta) with ab nonzero supplies L=2. Conversely a putative all-law failure permits at most N^(2rho L+o_m(1)) such points on ANY one calibrated nonmonomial graph for the corresponding powers. This quantitative obstruction has no coefficient-height condition and charges the entire length. It is not shown that arbitrary physical Slopes input forces an overlap beating it.

**Scope and provenance.** Only the narrow product-of-punctured-lines truncated inequality and elementary group/height estimates are used above; neither a bound on popular translations/dilations nor a uniform fixed-difference count for arbitrary center covers is treated as an input. General higher-arity unit hyperplanes involve positive-dimensional exceptional loci; grid avoidance alone there is not the fixed-line argument above.