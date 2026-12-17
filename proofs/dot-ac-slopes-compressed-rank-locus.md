# Small determinants and high codimension in the Slopes failure locus

This strengthens the exceptional-set description for multiplicative
Boolean cubes. It does not exclude all rational points in that set.

Assume true fixed-m failure and write R=ceil(binomial(2m,2)N^(2ρ)).
On any retained slope family take the
[transversal dictionary](dot-ac-exact-short-word-dictionaries.md).
There are k≤R anchors and every point ℓ on each nonanchor slope has a
word w_ℓ∈{−1,0,1}^k on the actual anchors, with ∑w_ℓ=1 and
||w_ℓ||₁≤2m−1. For a retained anchor itself use its unit vector as
appropriate. Use only 2k unknowns X,Y, the additive coordinates of
the anchors.

Fix a multiplicative basis of the group of actual slopes, writing
each slope R_r as a monomial on that formal torus. This notation is
also valid on any specified parametrized torus when the dictionary
slope equalities and actual mixed-collision slope equalities are
formal identities. For each nonanchor line pick one reference word;
the incidence rows for d=w_ℓ−w_reference are
  d·Y−R_r d·X =0.
For each actual mixed collision on the nonanchor labels, with signed
multiplicities v_ℓ, one may also add constant rows
  (∑v_ℓ w_ℓ)·X=0 and (∑v_ℓ w_ℓ)·Y=0.
The chosen actual coordinates satisfy every row. The rank obstruction
below already holds for the incidence rows by themselves.

## Generic ranks cannot support many directions

On the function field of the torus use an additive monomial valuation
trivial on Q that separates the finitely many distinct slope monomials
(for example a lexicographic Laurent order). In a Q-vector space of
dimension at most k there are at most k distinct valuations of its
nonzero elements: choosing one element per distinct value gives
Q-linear independence by taking the smallest-valued term of a
putative dependence.

For a fixed generic kernel vector, across all noncollapsed lines the
nonzero x-differences lie in the Q-span of its k anchor abscissae, and
the y-differences in the corresponding span of its k ordinates.
Every realized slope valuation is a difference of two of those
values, hence there are at most k² noncollapsed directions. The same
bound holds for the entire formal kernel: choose one pair whose
x-difference is not identically zero for each putative direction
and avoid their finitely many proper hyperplanes simultaneously.

If the actual matrix had the generic rank, all actual within-line
distinctions would give augmented rank increase by one also
generically, contradicting the preceding bound as soon as the
number of nonanchor slopes exceeds k². Thus true failure on a family
of ≥N^β slopes with β>4ρ forces rank loss in a 2k-column system.
In the basis of the actual anchor slopes one can express each
nonanchor R_r using a word of length ≤2m−1. A nonzero generic minor
vanishing at the numerical slopes is then an additive relation of
distinct Laurent characters, with exponent ℓ¹ radius ≤(4m−2)k
and coefficient ℓ¹ mass ≤C_m^(2k) by the determinant expansion.
The determinant is not a new unproved inequality; it is a
necessary algebraic identity obtained from failure.

## Boolean cube locus

Suppose N=2^d and formal slopes are the 2^d Boolean monomials in
Z_1,…,Z_d. For a fixed m, exclude all nonidentity product-difference
polynomials on two m-lists of formal slopes (and slope coincidences).
This ensures that actual product equalities, including dictionary
representations, are formal. There are also only
exp(O_m(R log(2N))) nonzero minors that can arise in compressed
systems with k≤R: the set of possible row types for fixed k and
named anchor slopes is N k^(O_m(1)), since the signed words have
fixed length and coefficients. Choosing at most 2k rows/columns,
and if needed the anchor slopes, gives the bound. On a Boolean
cube their degrees are O_m(R log(2N)). The product of these
polynomials is nonzero and cuts out a failure locus in the stated
large-family case.

Now fix β>4ρ with β≤1, and for each subset I of ceil(βd) coordinate
bits restrict to that subcube (set the other exponents to zero).
There are M=2^|I|≥N^β slopes, with the original N² points per slope
and the original threshold N^(−2ρm). Under full failure every
subcube fails. The preceding argument therefore supplies a
nonzero polynomial H_I in just its coordinate variables, vanishing
at all parameter tuples giving a failing full cube, by multiplying
the finite set of allowed exclusions for that subcube. On every
irreducible component of the common zero set of these H_I, every
ceil(βd) coordinates are algebraically dependent. Since the d
coordinates generate its function field, its dimension is at most
ceil(βd)−1. This bound is on the algebraic locus containing all bad
parameters, not on the rank loss at an individual point. Special
low-dimensional rational loci still need to be treated separately.

## Stronger version using only planar additive energy

For this locus theorem no multiplicative collision equality is needed
at all, and two distinct points per line suffice. If the optimized
energy of the planar additive label law is ≥N^(−2ρm), take the
unconstrained dictionary on the planar point set (anchors use their
unit vectors). On each actual line choose one distinct pair of
points. Its difference is (d_r·X,d_r·Y), with the constant integer
vector d_r the difference of two words. In particular
∑ d_r=0, ||d_r||₁≤4m−2 for m≥2, and d_r·X≠0 at the actual point.
Use only these one-per-line incidence rows, and no collision rows.
At generic rank agreement the augmented rows continue to ensure
d_r·X≠0 for a common kernel vector. Now the two scalar value spaces
are each of dimension at most k−1 because differences of words
annihilate the all-ones vector (and an upper bound k is enough).
Hence at most k² formal slope directions survive. This is impossible
whenever the retained family has >R² slopes. Enumerating possible
minors needs only the list of formal directions and the bounded sparse
vectors d_r, still exp(O_m(R log N)) tests on the Boolean cube, without
tests for spurious slope product equalities. The same subcube argument
bounds the algebraic locus of failure of **pure additive** energy
by 4ρd+O_m(1), for two or more points per direction. The mixed law
inherits any successful pure additive estimate, but not conversely.
