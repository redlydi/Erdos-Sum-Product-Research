# Rational-map deformation rigidity for true mixed collision patterns

The arithmetic geometry here concerns exactly the mixed equalities
on original labels; preservation of an additive or multiplicative
marginal alone is not enough. These are necessary tests, not AC.

## Slopes rigidity at bounded degree

Let R be the M named distinct positive slopes and fix an order m.
For every true mixed collision, let v_r be its difference of slope
counts, so ∑v_r=0. Consider rational functions g(T), of degree at
most D, which are nonzero and finite on R and satisfy
∏g(r)^(v_r)=1 for every such v. Work over an algebraically closed
field of characteristic zero containing Q. Regard g up to overall
scalar, represented by coprime polynomial coefficient vectors
([P],[Q]) in P^D × P^D. These equations define a locally closed
coefficient locus (on each exact degree stratum).

If this locus has positive dimension, restrict a varying family to a
curve and use its smooth projective model. Its generic g=P/Q has
coefficients in the function field of that curve. At any place p of
the curve, put λ_p=min_p(coeff P)−min_p(coeff Q). Reducing the two
normalized polynomials at p shows that ord_p g(r)≠λ_p for at most
2D slopes r. Call a slope marked if it is exceptional at some place.
The remaining unmarked slopes have all pairwise ratios g(r)/g(r')
constant, since the divisor of each such ratio is zero on the
projective curve. There are at most 2D unmarked slopes: otherwise,
dividing by one of those values and interpolating at 2D+1 slopes,
the whole function would agree with a single regular specialization.
That would make the family constant modulo scalar. Here agreement
of rational functions of degree ≤D at >2D points follows after
cross-multiplying.

For each marked slope choose one exceptional place. Draw an arc
from it to each other marked slope exceptional at its chosen place.
The maximum outdegree is 2D−1, so the underlying graph is
(4D−2)-degenerate by the same average degree bound in every
induced subgraph. An independent set has size at least
(M−2D)/(4D−1). On that set each slope has a private valuation
exception after subtracting the common λ_p. In any original true
collision among chosen labels, apply its private valuation to the
preserved product, and use ∑v=0; each v_r must vanish. With one
actual point per selected slope, uniform energy is therefore
≤m![(4D−1)/(M−2D)]^m.

Consequently under true failure the degree≤D coefficient locus
is finite up to scalar whenever
  M−2D>(4D−1)(m!)^(1/m) N^(2ρ).
This permits growing D and strengthens the
[projective calibration case](dot-ac-slopes-birational-calibrations.md).
It does not prove that rich lines have a nontrivial deformation.

## Why rich lines and infinitesimal motions are insufficient

Take rational slopes r_i=2^i and on line i place one point (i,i).
The genuine mixed order-2 relations between the labels at
i,i+1,i+2 force g(2^(i+1))/g(2^i) constant in i (pad by common
slots at greater m). For degree D<(N−1)/2 this makes
g(2T)/g(T) constant identically by interpolation. The divisor
of g must be invariant under T↦2T; only 0 and infinity can
occur, so g is a monomial times a scalar. Yet place an
additional point on every line with abscissae L A^i for integer
A>m; choose L to avoid conflicts and fill all fibers with
disjoint coordinates. Uniform sampling on these latter points
has energy ≤m!N^(−m) by uniqueness of base-A digits.
Thus excellent AC may coexist with a discrete entire coefficient
locus even at nearly linear degree.

Similarly truncated exponentials in an additive coordinate
preserve multiplicative equalities to any preassigned finite
jet order. This does not imply a genuine moving rational map:
a true long arithmetic progression of abscissae on a single
line forces a low-degree map preserving the associated mixed
equalities to satisfy g(T+1)/g(T)=constant identically, hence
to be constant, even if a separate transversal has low energy.
