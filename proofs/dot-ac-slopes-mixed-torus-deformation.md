# Mixed collision deformation on the multiplicative slope torus

These are fixed-m results for Slopes. They do not prove unrestricted (AC).
All preserved relations below are true mixed collisions, not merely
relations among slope products.

## Formal kernel and rank obstruction

Take any rational Slopes configuration, retain a specified family of
directions, and choose a multiplicative basis g=(g_1,…,g_d) of the
finitely generated group of its slopes. This subgroup of the free abelian
group of prime valuations is free. Write r=g^{a_r} with distinct integer
vectors a_r. Replace r by Laurent monomial Z^{a_r}. For each existing
joint order-m collision let v_ℓ be its signed multiplicity vector on
physical labels. Use unknown abscissae u_ℓ and line intercepts t_r. Stack
the two rows
∑ v_ℓ u_ℓ=0 and ∑ v_ℓ(Z^{a_r}u_ℓ+t_r)=0
into A(Z), using the slope r of the label ℓ in the second row. Every
original slope-product equality is a Laurent monomial identity by
multiplicative independence of g. Thus all original collisions survive
for every positive specialization Z=z and every feasible kernel vector.
New collisions may appear, which can only increase the energy for the
same law on indices.

If rank A(g) equals the rational-function rank of A(Z), one can realize
all original coordinate inequalities while making the slopes separated
in scale. Indeed, each original pairwise coordinate difference row b(Z)
has augmented rank rank A(g)+1 at g because the original configuration
is feasible and separates that pair. This implies augmented rank
rank A(Z)+1 generically. Moreover choose a real vector c for which all
a_r·c are distinct. For Z_j near exp(L c_j) with L sufficiently large
there is an open box in the positive orthant in which the distinct
slopes Z^{a_r} occupy distinct dyadic bins. Pick a rational z in this box
avoiding zeros of the finitely many nonzero minors needed to maintain
ranks; a nonzero polynomial has empty interior zero set. Each b(z)
excludes a proper hyperplane of the rational kernel and finitely many
such hyperplanes cannot cover it. The resulting valid configuration
satisfies the [separated-scale theorem](dot-ac-slopes-separated-projective-scales.md)
on any retained M≥N^β slopes when β>4ρ+ρ/(1−ρ/2).
Its good law pulls back by label indices to the original configuration.
Thus true fixed-m failure forces a strict rank jump from actual to
formal, on every retained slope family of that size.

## Stronger necessary collapse under true failure

Let D_r be the number of distinct u_ℓ linear functionals on the formal
kernel over Q(Z), for labels on slope r. Fix η>ρ and
β>4ρ+ρ/(1−ρ/η), with β≤1. Under true failure fewer than N^β directions
can have D_r≥N^η for large N. To prove this, take one label per distinct
functional on each putative direction. Preserve its within-fiber
inequalities by augmented rank, now at a generic z rather than at g:
distinctness as functionals means precisely that each chosen difference
row increases the formal rank by one. Specialize in the same scale box
and choose a feasible rational vector avoiding these finitely many
hyperplanes. This gives at least N^η points distinct within each fiber;
global distinctness between fibers is not needed in the proof of the
separated-scale theorem. Specifically the only original N² use in that
proof is that the point law's largest atom is ≤N^(−2), used at
λ<2. With N^η replace this by λ<η and choose λ>ρ sufficiently close to η.
On a positive line distinct abscissae already imply distinct ordinates.
Apply the theorem and pull the law back. For example η=2ρ and β=8ρ
force D_r<N^(2ρ) on all but fewer than N^(8ρ) directions. This is purely
a statement about the formal kernel; the actual fibers remain rich.

## Consequence for generic multiplicative cubes

Let N=2^d and propose slopes indexed by subsets S as ∏_(j∈S)Z_j.
For given N,m exclude the zero sets of every generically nonzero minor
of the universal finite matrix of all possible additive collision rows
and coordinate-difference rows, and of every nonzero m-product
difference polynomial of the proposed slope labels. Also exclude
repeated slopes. At any positive rational generator tuple outside that
finite union, for every configuration every original slope-product
equality is a formal identity and the mixed collision matrix has its
generic rank. The first argument applies (the basis condition can be
replaced by the just-verified formal identity condition). This proves
Slopes (AC) for arbitrary rich rational fibers in this generic class,
for the given fixed m and all sufficiently large N. In contrast
slope-only energy for every law on the cube is at least (m+1)^(−d) by
the size of the product support. This success therefore uses the mixed
constraints in an essential way.

The exceptional set is not shown to be empty or avoidable for a given
configuration. The necessary collapse on the formal torus has not
been ruled out, and Shifts are not addressed by this argument.
