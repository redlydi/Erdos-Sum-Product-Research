# Small parameter determinants in rational multiplicative coordinates

These are rational-specific estimates without numerator/denominator
height bounds on the coefficients or on the parameters themselves.

Let N grow and L≥2 satisfy log L=o(log N log log N).
Use distinct primitive integer projective pairs (u_i,v_i) with
0<|u_i v_j−u_j v_i|≤L for i≠j.

## Fixed-form complexity cannot fill a low-rank coset

Fix a number of primitive integral homogeneous forms f_j and fix
an upper bound k on their degrees; their coefficients may vary
arbitrarily. Exclude input zeros. Fix nonzero scalar c and integer
exponents e_j, with no bound on these exponents. Among values
  c∏_j f_j(u,v)^(e_j)
that lie in a fixed multiplicative coset of rank O(log N), the
number of distinct positive rational values is N^(o(1)).
The bound is uniform over the forms, coset and parameter heights
with the stated fixed complexity.

Choose O(log N) pivot prime coordinates P whose valuation
projection is injective on the direction group of that coset.
There are N^(o(1)) positive P-smooth integers ≤L^C for any fixed C:
the pivots p≤sqrt(log N) give exp(O(sqrt(log N) log(log L+2)))
possible exponent vectors. For the other pivots the sum of the
exponents is o(log N) by the logarithmic size bound; their
number of nonnegative patterns in O(log N) coordinates is
exp(o(log N)) by the stars-and-bars count.

For a degree-j homogeneous form, the matrix of values of its
j+1 degree-j monomials at j+1 distinct projective pairs has
determinant of magnitude ∏_{i<i'}|u_i v_{i'}−u_{i'}v_i|.
This is the homogeneous Vandermonde identity, hence nonzero
and ≤L^(j(j+1)/2). If an integer divides the polynomial values
at all these inputs, adjugate multiplication and primitivity
of the coefficient vector show it divides that determinant.
Fix K=max(2,L^(k(k+1)/2)). For each pivot p, at most k parameters
can have p-order whose individual p-power exceeds K.
Remove these O(k|P|) exceptions. If a form at a remaining
parameter has total P-part greater than K, multiply its
nonempty individual p-powers until first crossing K. This
gives a P-smooth divisor in (K,K²], each such divisor occurring
on at most k parameters by the same determinant argument.
As their count is subpower, discard that many further
exceptions. Across the fixed number of forms all remaining
P-parts are at most K and have N^(o(1)) choices. Their tuple
determines the projected valuations of the rational value,
even with arbitrary exponents e_j. Injectivity on the coset
and the individually bounded number of discarded parameters
give the assertion.

In particular an arbitrarily shifted rational AP of at most L
steps has at most N^(o(1)) positive values in any one
multiplicative coset of rank O(log N): choose (u,v)=(i,1)
and a primitive degree-one polynomial after scalar factoring.
For a reverse translation graph with both vertex pools covered
by K_X,K_Y APs of a common rational step and ≤L steps, its
positive lengths lie in at most K_X K_Y APs of ≤2L steps.
A single such low-rank coset of length labels then supplies at
most K_X K_Y N^(o(1)) neighbors for each left vertex. In particular with t total vertices
there are at most t K_X K_Y N^(o(1)) edges, so when
K_X K_Y≤N^(3−ε) it cannot reach the reverse requirement 3tN³.

## One linear form gives full moments without a rank assumption

Suppose a multiplicative coordinate of actual labels contains
M distinct values c|a u_i+b v_i|^e, with gcd(a,b)=1 and nonzero
integer e (possibly growing). Let n_i=|a u_i+b v_i|>0.
For i≠j, a common divisor of n_i,n_j divides their projective
determinant by the two elementary linear combinations and
gcd(a,b)=1. Thus gcd(n_i,n_j)≤L.

In an equality of two m-products cancel matching indices on
the two sides. Each residual n_i divides the product of the
at most m opposite terms, each with a different index from i.
It is then at most the product of their pairwise gcds with
n_i, and hence at most L^m. Therefore the entries >L^m must
match by permutation. Given the first original list, the small
part of its product is ≤L^(m²), with ordered factorizations
at most exp(O_m(log(2L)/log log(3L)))=N^(o(1)) by the fixed-order
divisor bound. Choosing where large entries go costs just
O_m(1). Since taking a nonzero common power and scale preserves
product equalities, the uniform law on one real label per
coordinate value has joint E_m≤M^(−m)N^(o(1)).
In particular M≥N^(2ρ+ε) proves the AC threshold for every
fixed m in this class. No theorem here forces such charts in
the unrestricted configurations.

## Fixed-rank additive progressions with arbitrary steps

More generally let a rational generalized additive progression of
fixed dimension t have parameters 0≤i_j≤L, with no properness,
height bounds, or restrictions on its rational steps. Its positive
intersection with any multiplicative coset of rank O(log N) has
N^(o(1)) distinct values at the same log L=o(log N log log N) scale.

Induct on t, allowing absolute values of the underlying linear
forms. Choose one parameter vector v=(1,i_1,…,i_t) per distinct
value and rescale the form to a primitive integral vector c; the
positive integers are |c·v|. Use valuation pivot primes for the
scaled coset. Put K=(t+1)! max(1,L)^t. The vectors v with
D dividing c·v, for any D>K, cannot span dimension t+1: otherwise
an invertible square integer matrix of their rows has nonzero
determinant of magnitude ≤K, divisible by D by the adjugate and
primitivity. Their parameter vectors are therefore in an affine
subspace of dimension at most t−1.

There are only subpower many D needed to capture the values with
pivot-prime part above K. If an individual pivot power exceeds K,
take the first power of that prime above K (one option per prime).
Otherwise take a pivot-smooth divisor in (K,K²] by successive
multiplication until crossing. The previous smooth-count estimate
bounds the number of these D by N^(o(1)). Points with pivot part
at most K already have only N^(o(1)) distinct values by
injectivity on the coset. In each exceptional affine subspace
project to at most t−1 of the original parameter coordinates
that are injective on the affine span. The form becomes a rational
affine form in those still bounded coordinates, inside the same
multiplicative coset. Apply induction and sum over the subpower
number of D.

In the reverse graph application the left and right covers may
therefore use arbitrary independent steps, and more generally
fixed-dimensional rational additive progressions. A difference of
one progression from another has at most the sum of their
parameter dimensions and the same side-length bound. The same
count gives at most K_X K_Y N^(o(1)) distinct allowed lengths
from one low-rank coset. It still does not obtain these
progression covers in a general configuration.

## Small growth of additive rank at polynomial index volume

The same induction allows rank t=o(log log N/log log log N) if
the sides have product ∏max(1,L_j)≤N^C for fixed C, for a fixed
number of linear forms and arbitrary exponents. Each projected
exceptional subspace still uses a subset of the original
coordinates. Every determinant needed at every stage is bounded
by (t+1)!∏max(1,L_j)=N^(C+o(1)), by expanding the determinant.
For O(log N) pivot primes the count of smooth integers up to
N^(O(1)) is exp(O(log N·log log log N/log log N)): the
small-pivot part p≤sqrt(log N) is lower order, and the total
exponent for larger pivots is O(log N/log log N), counted in
O(log N) coordinates. Thus the product of the branching costs
over t eliminations remains N^(o(1)). Multiple forms cost a
fixed factor per depth in this logarithmic bound. This proves
subpower intersection with a low-rank multiplicative coset
even for these slowly growing, non-proper additive boxes.

In Slopes, if both actual coordinate sets lie in such boxes and
all slopes belong to a coset of multiplicative rank O(log N),
two distinct points per line express the slope as a ratio
of two linear forms on the additive difference parameters.
The product of the new side lengths increases by at most
3^t per box, so remains polynomial. The preceding generalization
counts only N^(o(1)) distinct slopes, contradicting N. This
rules out a specific rational additive-box/multiplicative-box
structure, not arbitrary rich affine fibers.

## Near-diagonal moments for many forms and arbitrary exponents

Let q_i be M distinct positive rational numbers, represented up to
a common scale by
  q_i=∏_(j=1)^s a_(j,i)^(e_j),   A_i=∏_(j=1)^s a_(j,i),
with positive integer a_(j,i), fixed s, and common signed integer
exponents e_j of unrestricted size. Suppose the gcd of every k+1
distinct A_i is at most K, with k fixed, K≥2 and
log K=o(log N log log N). There is one probability law with
order-m product energy M^(−m)N^(o_m(1)) at every fixed m.

Split by whether the product of active primes of q_i (the radical of
its nonzero valuations, regardless of sign) is greater than K^(2m).
If the high-radical case contains at least half the indices, for each
one choose a squarefree divisor d_i of its radical exceeding K^(2m)
with d_i≤K^(2m+1), or a single prime >K if no such bounded choice is
available. The bounded choice follows by multiplying active primes
≤K until first crossing, unless some prime itself exceeds K.
Draw an arc i→j (j≠i) if some divisor of d_i greater than K divides
A_j. Each such divisor meets at most k indices by the joint gcd
assumption, and there are N^(o_m(1)) possible divisors via the fixed
divisor bound (for a single large prime the count is constant).
Thus an independent subfamily of size M N^(−o(1)) exists by
bounded average degree on all induced subgraphs. In a product
collision cancel common indices. Every active prime of a residual
q_i must occur in another slot, and there are at most 2m−1 such
slots. Hence the selected divisor d_i shares a divisor >K with at
least one other A_j (immediate for a single prime); this is forbidden.
Only permutations collide on this subfamily.

Otherwise at least half the indices have at most
O_m(log(2K)/log log(3K))=o(log N) active primes. Randomly orient
each prime to allow only one nonzero sign to retain M N^(−o(1))
values. A first m-list then restricts every opposite member
to the group on its O_m(o(log N)) active primes, say S. Any such
S-prime group contains at most N^(o(1)) distinct q_i from the
original sequence. In fact if the S-part of A_i exceeds K, choose
one factor D=pD_0>K with p in S and D_0≤K S-smooth by crossing
the threshold one prime occurrence at a time. There are only
N^(o(1)) such D by the smooth-count argument above, and each
hits ≤k indices. On the other indices every S-part of a_(j,i)
is ≤K, giving a subpower number of tuples of S-parts; the tuple
determines q_i whenever q_i is itself an S-number, even for
arbitrarily large e_j. Hence the matched list has N^(o(1))
possibilities, proving the energy estimate.

For fixed-degree primitive homogeneous forms in a projective chart
of small pair determinants, their product is also primitive by
Gauss's lemma. Apply the homogeneous Vandermonde argument above
to that product: gcd of k+1 values is bounded by the appropriate
fixed power of L for k the total degree. This extends the one-linear-
form case to ratios and signed powers of several forms with
unbounded coefficients and exponent sizes. If these values occur
in a single multiplicative coordinate of actual labels, joint
energy is no larger; using one physical edge per selected value
supports the original iid statement. No such arithmetic chart
is forced for all real or rational configurations.

## Quantitative inverse for any multiplicative coordinate

For M distinct reduced positive rationals q_i=n_i/s_i, write
d_max for the greatest number of indices whose numerator or
denominator is divisible by one fixed integer d>K, with K≥2 and
log K=o(log N log log N). There is a law with order-m energy
  E_m ≤ (max(1,d_max)/M)^m N^(o_m(1)).
The assertion is uniform under an arbitrary common rational
gauge. It uses no rank or height assumptions.

If at least half the values have both n_i,s_i≤K^(2m), orient
primes by sign as before; the retained product count is
M^(−m)N^(o(1)) by the two integer divisor bounds. Otherwise
pass to ≥M/4 values large on the same side, say n_i>K^(2m).
For each choose a divisor D_i>K^(2m) up to K^(2m+1) by
successively multiplying factors ≤K, or take a single prime
>K if such factors do not suffice. Join i→j if n_j or s_j
contains some divisor >K of D_i (test just that prime in
the single-prime case). The outdegree is at most
d_max N^(o(1)) by the divisor bound. An independent set has
size ≥M/(max(1,d_max) N^(o(1))). In a product equality after
cancelling common labels, coprimality of n_i,s_i forces n_i
to divide the product of the other participating numerator or
denominator factors, at most 2m. Some one factor must contain a
divisor >K of D_i (or the chosen prime), impossible. Thus only
permutations collide there. This yields the estimate.

As a necessary consequence, under true Shifts failure any one
center star with M different raw left (or right) endpoint values
forces a common divisor d>K across ≥M N^(−2ρ−o(1)) gauge-reduced
numerators or denominators, even when the common scale is chosen
after inspecting the star. The scale relating the raw coordinate
to its normalized one is constant on the star. The same test
can be used on any large injective scalar multiplicative projection
of normalized pairs. Obtaining divisors compatible across
different stars is an additional unproved step.

## Simultaneous Shifts mesh refinement and a whole-line Slopes inverse

The shared-divisor necessary condition is hereditary. On each
physical Shifts center star choose as gauge its rational additive
gcd of the raw endpoints at that side, so its gauged values are
positive integers. Greedily remove a class with a shared divisor
>K, repeating the inverse on the remaining values until fewer
than N^(2ρ+ε) remain. With any fixed ε>0 and at sufficiently large
N, the number of nonsingleton removals is at most
N^(2ρ+o(1)) times the logarithm of the initial degree. In one
Shifts row this and the final remainder bound permit at most
N^(2ρ+ε+o(1)) new stars per initial star. Perform the refinement
separately on both endpoints of each actual edge, and discard
edges in either leftover. Repeat a fixed t times with
t(2ρ+ε)<2, taking gauges anew. The total discarded mass is
o(bN²), since at stage j there are at most
2b N^((j−1)(2ρ+ε+o(1))) stars and at most N^(2ρ+ε) discarded
edges per star. Each surviving star has mesh (rational gcd
of raw endpoints) enlarged by a factor >K at every stage.
For any surviving edge its left and right meshes g_L,g_R still
obey h∈gcd_Q(g_L,g_R) Z, by subtracting its two lattice values.
This is a simultaneous physical consequence of failure, but
large relatively prime meshes are not excluded by it.

For Slopes apply the same inverse to the actual slope values
(on one representative per direction). For every common
rational slope rescaling, under failure there is a cluster of
≥N^(1−2ρ−o(1)) slopes whose reduced numerators or denominators
all share one D>K. In any common integral parameter charts for
x and y, clear common scales so these rescaled slopes are
(c_Y·Δw)/(c_X·Δv), with primitive integer coefficient vectors.
For every line in that cluster, and **every** pair of actual
points on the line, D divides c_Y·Δw (or c_X·Δv for the
denominator case). Let Λ be generated by all the indicated
integer parameter differences from those whole fibers. The
corresponding primitive coefficient functional mod D kills Λ
and maps its ambient integer lattice onto Z/D. Thus Λ has
deficient rank or its highest Smith invariant is divisible by D.
This controls the exponent, not merely the determinant of the
difference lattice, and is valid at arbitrarily large chart
dimensions. No small uniform upper bound for these invariants
has been proved under true failure.
