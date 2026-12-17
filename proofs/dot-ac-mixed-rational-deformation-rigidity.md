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

## Robust cuts using only a few true collisions

Under the uniform slope marginal on M named directions (any
conditional point law), a moving family as above preserves at most
  m![(6D−1)N^(2ρ)/M]^m
of the true collision mass under an all-law failure. Indeed color
marked directions in ≤4D−1 independent colors, and isolate the
≤2D unmarked ones. On each color a joint collision which also
preserves the deformed product has necessarily balanced slope
counts. Apply Fourier Minkowski to the lifted group containing the
true label and g(r) over the function field. With unconditional
weight 1/M per slope, the order-2m norm of a color of n directions
is at most (m!)^(1/(2m)) sqrt(n)/M. Summing and applying
Cauchy–Schwarz bounds the unconditional preserved collision mass by
m![(6D−1)/M]^m. Divide by the true energy ≥N^(−2ρm).
The same proof for nonuniform slope weights replaces 1/M by their
squared sum.

For each exact degree e≤D, the preserved equality of one actual
collision is bihomogeneous of bidegree (m,m) on P^e×P^e and hence
a degree-m cut in its Segre embedding. At any stage after j such
cuts, the number of irreducible components is ≤binom(2e,e)m^j
by the degree form of Bézout, also counting components that a
new cut retains entirely. Choose one moving curve in each
positive-dimensional component. A new independent true collision,
conditionally sampled under failure, keeps such a component only
if it also keeps the chosen curve. The previous bound and a
union bound show that 2D independent true collisions cut every
positive-dimensional component with probability 1−o(1), provided
m is fixed, M≥N^(2ρ+ε), and D=o(log N). Each successful new cut
drops the dimension of every remaining positive-dimensional
component by at least one. This is measured in the full
coefficient space up to scalar, not a local tangent test.

## Separated two-coordinate Shifts deformations

For a Shifts input suppose a moving family g_t(U)k_t(V) of
nonzero rational functions of degrees ≤D preserves all actual
mixed collisions, and at least one column map moves modulo
scalars. In each valuation on the function field of the family,
at most 2D named left values and 2D named right values differ
from their respective baseline valuations. Each normalized value
on one side occurs on at most b physical edges globally
(distinct raw endpoints and at most b factors). Thus at most
4Db edges differ from baseline for the product at a given place.
The same private-marker packing gives, under failure, at most
(8Db−1)(m!)^(1/m)N^(2ρ) physical edges differing at any place.
On the rest, the deformed products are all proportional, by
their divisors. Two regular specializations therefore place
these residual pairs (u,v) on one curve A(u)D_0(v)=κ, with
degrees ≤2D in each coordinate and at least one nonconstant
factor.

Each original (h,c_L,c_R) cell lies on its positive-slope
affine line v=(c_L u+h)/c_R. Unless the line is a component of
the curve, it contributes at most 4D physical edges by the
degree bound and distinct raw endpoints. There is at most one
positive-slope line component: two such lines would make
D_0 invariant under a nonidentity real affine change of
positive slope; that change has infinite order, impossible
for automorphisms of a finite rational function field extension.
If a factor is constant there are no such line components.
A single component v=a u+s with s≠0 meets at most b distinct
h, since h=s c_R. Hence every such deformation yields AC if
  bN²(N−b)_+ > 4Db²N+(8Db−1)(m!)^(1/m)N^(2ρ).
This covers b=1, D=o(N), but not arbitrary b. For example
with b=N take c_i=h_i and every row normalized on v=u+1.
The varying quotient (u−t)/(v−1−t) is then identically 1,
even on rows with excellent energy obtained by distinct
private-prime u. The high budget allows genuine compensation
between the columns.
