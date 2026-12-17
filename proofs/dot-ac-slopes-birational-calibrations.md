# Birational calibrations from true mixed Slopes collisions

This is a necessary mixed condition for failure, not a proof of
Slopes (AC). Fix m and use all actual joint collisions of two
m-lists in a retained slope family of size M≥N^(2ρ+ε), with any
fixed ε>0 and sufficiently large N. This is not a statement
about collisions in either marginal.

For each true collision let v_r be the signed difference of its
two slope counts and put
  F_v(T)=∏_r(T−r)^(v_r) ∈ Q(T).
Then F_v(0)=F_v(∞)=1 by the original multiplicative equality and
equal list size. If nonconstant, its degree is at most m. Let
K=Q(F_v for all true collisions in the retained configuration).

**Dichotomy.** Either some law on the actual retained labels has
E_m≤m!/(floor((M−2m)/m))^m (for M large enough), or K=Q(T).
In the latter case at most 1+floor(log₂ m) of the collision
functions already generate Q(T). In particular true failure at
the original threshold gives such a constant-size calibration
on at most 2m(1+floor(log₂ m)) actual slope symbols, uniform
over all heights.

If K=Q there is no nonconstant F_v, so every true collision
balances slope counts (distinct roots make F_v constant only
for v=0). Use uniform sampling on one actual point per slope.
Otherwise by Lüroth's theorem K=Q(φ(T)) for a rational function
φ, and let d=[Q(T):K]=deg φ≤m. If d≥2, write F_v=G_v∘φ.
For any named r with v_r≠0 the entire geometric φ-fiber of r
lies in the named slopes of nonzero coefficient: orders of
zeros or poles in pullback are multiplied by positive
ramification indices, and there is no other support, including
at infinity. Discard the at most 2d−2 ramified points of φ
that are named slopes; retain one unramified slope per fiber.
There remain at least (M−2m)/m slopes. In any actual collision
on the selected labels, a nonzero v_r would oblige another
geometric point in that d≥2 fiber also to have a nonzero
coefficient, contrary to the selection. Thus again every
collision balances slope counts, giving the stated probability
with uniform weights on one point per selected slope. This
beats the original threshold for large N under the condition
on M.

For K=Q(T), begin with one nonconstant function (index ≤m).
If the current field is proper, adjoin one of the specified
collision functions not yet in it. The finite index drops by
a factor of at least two at every such step by the tower law,
so at most the stated number generate Q(T).

## Projective interpretation

For an invertible projective slope change r↦c(r−a)/(r−b) whose
zero and pole do not coincide with the relevant slopes, an
old collision remains multiplicatively balanced if and only
if F_v(a)=F_v(b), with evaluation at infinity interpreted by
F_v(∞)=1 and with the constant factor cancelling. Thus if
failure holds, the constant-size generating system forces
(a,b) into a finite set of off-diagonal pairs: the map to the
tuple of F_v values is birational onto its image, with a
rational inverse on a dense open part. Away from the finite
exception, same values imply a=b. In particular a generic
projective change cannot preserve all these true products.
The unchanged pair (0,∞) is of course allowed.

One may remove any previously selected O_m(1) slope symbols
and repeat on the remaining large family as long as failure
is assumed. Thus disjoint birational calibrations exist. This
constraint is on the actual mixed collision patterns; it
does not combine here with the separate additive rank
constraints to exclude failure.

## Quantitative exception and limitation

Over an algebraic closure, after removing the diagonal factor,
the equality F_v(a)=F_v(b) is a divisor of bidegree
(deg(F_v)−1,deg(F_v)−1) on P¹×P¹. The residual divisors
of the generating functions have no common curve, by birationality;
the diagonal is not a common residual component by separability.
Choose the first nonconstant residual and a generic linear
combination of the others homogenized to bidegree (m−1,m−1),
using generic auxiliary factors to avoid the finitely many
components of the first residual. The intersection number bounds
the finite common locus by 2(m−1)². If a function has degree one
there is no off-diagonal exception at all.

This calibration is not conversely a test for full-label failure.
Take the Boolean cube of d rational prime generators (N=2^d)
and designate one point per direction, with abscissa and ordinate
both equal to the binary index. Every m-product equality among
these slopes balances all bits by prime independence and hence
also balances those two coordinates. The joint support of these
designated labels is at most (m+1)^d. For sufficiently large fixed
m every law on any large subset of this transversal has energy
above the original threshold by this support bound, and therefore
has birational calibrations using true mixed collisions. Nonetheless
on each of the same original lines add an actual representative
with m-Sidon abscissae, choosing a suitably separated power or
an unused number outside the finite earlier collision equations;
likewise avoid earlier ordinate coincidences. Fill to the required
richness. Uniform sampling on the new representatives gives
energy ≤m!N^(−m) on the full configuration. A calibration on a
chosen transversal does not control all the other points.

## Almost every pair of true collisions calibrates a large transversal

On any fixed one-point-per-direction transversal of M≥N^(2ρ+ε)
directions, use the uniform law and let I be its true energy.
Assume whole-configuration failure, so I≥τ=N^(−2ρm). Then two
independent ordered collisions conditioned on being true have
with probability 1−o(1) jointly distinct directions and
Q(F_v,F_w)=Q(T). The bounds are uniform over the chosen actual
points. More generally, if the M slopes are partitioned into
blocks of size ≤L with L N^(2ρ)/M=o(1), almost all such pairs
use 4m distinct blocks.

For a fixed nonconstant first collision function F of degree at
most m, Q(T)/Q(F) has at most 2^(m!) intermediate fields: use
a normal closure of a separable extension of degree ≤m and its
subgroup lattice. For each proper intermediate field K=Q(φ),
the divisor of any F_w∈K vanishes in
Div(P¹ over Qbar) modulo φ*Div(P¹ over Qbar). Color the named
unramified slopes with d=deg φ≤m colors, with at most one per
geometric fiber in each color. Isolate the at most 2d−2 named
ramified slopes. A collision in this quotient within any
unramified color is a permutation, since a nonzero coefficient
at an unramified point would force all other geometric points
of its fiber to contribute. For a color of n terms, the
L^(2m) norm of the Fourier sum with each weight 1/M is thus
≤(m!)^(1/(2m)) sqrt(n)/M. Triangle inequality and Cauchy–Schwarz
over colors bound the quotient energy by m!(3m)^m/M^m. A true
collision with F_w∈K is among these quotient collisions,
regardless of point coordinates. Union over fields and divide
by I to get o(1). The constant first F likewise accounts for
at most m!/M^m before conditioning.

For any two designated slots of one true collision, the event
that their block agrees has unconditioned mass ≤(L/M) I^(1−1/m)
by the local Fourier bound and the bound L/M on the sum of
squared block probabilities. For one slot of the second
collision and a fixed block of the first, the corresponding
bound is (L/M) I^(1−1/(2m)). These give the claimed rainbow
property by a union bound. Under failure one can take the
[disjoint determinant alphabets](dot-ac-slopes-disjoint-projective-minors.md)
as the blocks after discarding their small remainder.

For random independent points on the N² actual choices per
direction, a pair on disjoint 2m-element direction supports
imposes two independent planarity equations on each support:
the two rows with coefficients v_r and r v_r are independent
because those directions differ. The combined four equations
have probability ≤N^(−8) by pivot exposure. Averaging the
preceding collision-pair assertion over these points forces at
least (1−o(1))N^(8−4ρm) of the independent ordered direction
pairs to be purely multiplicatively balanced, disjoint and
birational. This necessary condition is satisfied by the
Boolean prime cube at all sufficiently large fixed m, using
its multiplicative support bound; it does not close the gap.

## Entropy of all short collision spans

In the same random transversal let X be the vector of selected
abscissae and W(X) the rational span of all count vectors of
its true mixed collisions. Under failure, the
[exact dictionary lemma](dot-ac-exact-short-word-dictionaries.md)
on the transversal implies codim W≤R=ceil(binomial(2m,2)N^(2ρ)):
the relations expressing nonanchors on anchors are independent
outside the anchor set. Let D_r be the diagonal matrix of
slopes and t the intercept vector. The event that a fixed
W occurs implies WX=0 and W D_r X=−Wt (use any row basis).
After revealing X outside an index set J and its nonpivot
entries inside, the independent remaining entries are fixed
uniquely by these equations. Thus the probability conditional
on any fixed outside revelation is at most
  (N²)^(−rank([W;W D_r] restricted to J)).
The rank is at least |J|−R. In particular H(W(X) given any
specified outside revelation)≥(|J|−R)log(N²) when |J|>R.
This is a simultaneous constraint across all actual
transversals, not a payment of τ for each additional equation.
An upper bound of comparable sharpness on the realizable
short-relation spans is still lacking.
