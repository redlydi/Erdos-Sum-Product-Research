# Unbounded fixed-moment savings for both unrestricted rational configurations

There is a universal c>0 and, for each fixed B, a c_B>0 such that
for every sufficiently large fixed m, then all sufficiently large N,
the original unrestricted configurations admit a single iid law with

- Slopes: E_m ≤ N^(−c log m/log log m);
- Shifts: E_m ≤ N^(−1−c_B log m), for the uniform law on all physical edges.

These savings grow without bound in the fixed moment, but are
sublinear in m. The bounds proved here neither give (AC), whose
saving is 2ρm, nor produce enough mass for the dyadic sufficient
test for Erdős–Szemerédi.

## Joint flattening yields a logarithmic-rank coset

Work in any finitely generated free abelian label group, written
additively. For a law μ put θ=μ*tilde(μ), ν_i=θ^{*2^i}.
With J=floor(log₂ m)−1≥1, ||ν_J||₂²=E_(2^(J+1))(μ)≥E_m(μ),
by Fourier monotonicity of the unrooted moments of |μ̂|≤1.
If E_m(μ)≥N^(−t), telescoping from ||ν_0||₂≤1 shows some i<J
has ||ν_i*ν_i||₂≥||ν_i||₂/K, K=N^(t/(2J)).
The standard [L² flattening lemma](https://terrytao.wordpress.com/2012/01/13/254b-notes-4-the-bourgain-gamburd-expansion-machine/)
for symmetric probabilities (apply it with 2K to obtain strict non-flattening if equality occurs) gives a translate of a K^O(1)-approximate
group H carrying ν_i mass ≫K^(−O(1)). Since ν_i is μ convolved
with another probability, some translate of H already carries this
much μ mass.

Write K'≪K^O(1) for the doubling bound on H. By the
[weak integer PFR theorem](https://arxiv.org/html/2311.05762#S1.Thmtheorem1.3),
H has a subset Z of size at least (K')^(−110)|H| and affine rank
O(log(2K')). Take a maximal family of pairwise disjoint h+Z,
h∈H. Its size is at most |H+Z|/|Z|≤(K')^111 and the translates
h+Z−Z cover H. Thus for absolute constants one coset of an
integer subgroup of rank O(log(2K)) carries μ mass ≫K^(−O(1)).
One may take the intersection of the rational direction span with
the integer lattice, so no saturation hypothesis is needed.
All constants in this bridge are independent of ambient dimension.

## Shifts

Use the law from uniform physical edges in a single row. The
abelian labels are the two simultaneous prime valuation vectors of
the normalized endpoints. A coset of rank r of this pair group
puts both normalized coordinates in one scalar multiplicative
group of rank at most 2r+2, by using both projections and the two
coset representatives; the shift coordinate is constant here.

For a subgraph of M' physical edges with this property, the
min-degree walk argument in the
[center-elimination note](dot-ac-shifts-short-additive-relation-ratios.md)
gives for all fixed l the bound
  M' ≪_l b [2^l + b^(1/l) exp(C_l(r+1)/l)].
Indeed prune to min degree comparable to M'/b. From a vertex all
but O(2^l) possible next edges maintain no vanishing subset of the
expanded affine terms: each old subset specifies one departing
value and thus one physical edge. For each fixed endpoint the
expansion (after dividing by the ending center) is a nondegenerate
l+1-term equation in the above scalar group, in the sense of
[Evertse–Schlickewei–Schmidt](https://annals.math.princeton.edu/2002/155-3/p04).
It has at most exp(C_l(r+1)) term vectors for fixed l.
Each vector determines the walk by taking successive ratios to
recover its departing normalized values, as in the linked note.
Comparing with the good-walk count proves the claimed bound.

Now if E_m≥N^(−t), the flattening inverse selects M'≫bN² K^(−O(1))
physical edges with r=O(log(2K)), even if labels repeat. Fix
l>2B and take t=ε_B J for sufficiently small absolute-in-N and
m ε_B>0, depending on l and the bridge constants. Then M'≥bN^(3/2)
for large N, while b^(1/l)<N^(1/2) and the exponential term in the
display is ≪_l N^(1/2). This contradicts the walk bound. Absorbing
the log base into c_B proves the row estimate. For the uniform law on all physical edges in the
original configuration, first condition on the complete tuple of
2m row indices. Subject to additive shift balance, Fourier Hölder
bounds conditional multiplicative balance by the geometric mean
of the row order-m energies in those slots. The shift balance alone
has probability ≤1/N because the last shift is determined; every row
has the same number of physical edges. This supplies the additional
factor N^(−1) without changing the law across moments.

## Slopes

Start with uniform slopes and examine only their multiplicative
energy at m. If at most N^(−t), adjoining any one actual point per
slope works for joint labels as well. Otherwise flattening applied
to the slope valuations finds M≫N K^(−O(1)) distinct slopes in a
coset of rank r=O(log(2K)). Choose at most r pivot primes whose
valuations distinguish those slopes (coordinate projection
injective on the rational span of the subgroup).

Take two actual points on every retained slope and form their
additive difference (x_r,y_r) with y_r=r x_r, x_r≠0; clear
denominators globally. Query both coordinates' valuations at the
pivot primes in a fixed order. The pair of answers gives the slope
valuation at each prime, so the final leaves are single slopes.

At an order h moment, a split of a Fourier sum of integer
frequencies by one prime valuation in one coordinate costs a
factor at most 2h−1 in its squared L^(2h) norm. For completeness
the conditional expectations on a torus that average translation
by the p^a equally spaced increments in the tested coordinate
retain exactly the frequencies divisible by p^a in that
coordinate. These form a decreasing filtration, so its consecutive
differences, read in reverse finite order, are martingale
differences. The inequality for p=2h follows from the smoothness
of the squared L^p norm: along u+tv its second derivative is
≤2(p−1)||v||_p² by Hölder (for complex values use the real
directional derivative; approximate at zero if necessary).
The first derivative vanishes against a martingale difference.
Iterate this inequality and include the coarsest surviving block.
This proves the claimed sum-of-squares bound at every split.

After depth at most 2r the uniform difference law thus has energy
at most [(2h−1)^(2r)/M]^h.
Lift its draws to the chosen ordered actual point pairs.
Equality for those pair labels in their product group implies
equality of their additive differences. By the exact optimized
[tensor product formula](dot-ac-one-row-equivalence.md), the
original point-label optimum at h is at most the square root
of the last bound. A law attaining that optimum at h has no
larger energy at m≥h. Put t=ε J/log(2J) and h=ceil(4t), with ε
sufficiently small absolute. Since K=N^(t/(2J)), we have
log_N M≥1−O(t/J)−o(1) and 2r log_N(2h−1)≤O((t/J) log(2h))+o(1).
The difference of these is ≥1/2 for all sufficiently large fixed
m and then large N. Therefore the original law has E_m≤N^(−h/4)≤N^(−t).
This proves the Slopes assertion at every sufficiently large fixed m.

The all-center estimate for Shifts does not require bounded
rational height, truncated Vojta, or bounded b. Its c_B can be
very small. More importantly the two guaranteed saving profiles
remain too small to imply the linear threshold or a divergent
sum of normalized dyadic savings; proofs of substantially faster
growth are still needed.

## Where arithmetic is needed to improve the rate

The Shifts logarithmic proof works unchanged over positive real inputs:
any finitely generated subgroup of positive reals is free abelian,
and the S-unit theorem applies in characteristic zero. The order
log m is best possible for this real extension, for some fixed B.
Indeed the [embedded number-field Shifts construction](dot-ac-real-shifts-and-primes.md)
satisfies all center and endpoint conditions and gives every law
energy at least N^(−1−log₂(5mY₀+1)−o(1)) along unbounded N, for fixed m
and fixed Y₀. Thus no improvement to superlogarithmic guaranteed
savings can follow from an argument uniform over positive real
inputs. The witnesses have growing algebraic degree and do not give
a rational counterexample. In contrast the Slopes pivot-prime step
above already uses rational arithmetic.
