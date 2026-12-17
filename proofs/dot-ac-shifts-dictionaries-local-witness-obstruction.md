# Several exact Shifts dictionaries need not yield locally rare raw witnesses

A counterexample to an intermediate inference, not to (AC). Fix a large
moment m with η=3/m<2ρ, let s=floor(n^η), K=ceil(n⁴), and work in one
row with K allowed centers. Constants may depend on m. The exponent 4
of the center budget is the same at arbitrarily large fixed m.

## Normalized labels with many maximal palettes

Use m disjoint prime alphabets, one per column. Each has s ordinary
symbols and O_m(s) additional distinct symbols specified below. Use
odd primes of size n^(η+o(1)); existence follows from the elementary
size bound for the first primes, or the prime number theorem. A
denominator d is a product of one symbol per column; its label is
(1/d,1/d). Include all s^m core labels using ordinary symbols only.

For each color ℓ=1,…,s, place a special b_(ℓ,i,j) in column j for each
i≠j. Palette ℓ has m families of positive anchors. In family i choose
column i freely from the ordinary symbols and all special symbols of
colors >ℓ in column i, and set each other column j to b_(ℓ,i,j).
Also include m−1 negative anchors, placing the m−1 symbols b_(ℓ,i,j)
for i≠j bijectively down these negative rows in each column j.
All anchors are distinct and every palette has O_m(s) of them.
Within one palette every positive anchor has a private prime (its
free-column symbol); the m−1 remaining anchors cannot by themselves
make an all-distinct 2m-term relation. Thus each palette is weak-B_m
in the sense of the [dictionary lemma](dot-ac-exact-short-word-dictionaries.md).

Each palette introduces a color present on every one of its anchors
and absent from all later palettes and the core. Thus these are
disjoint. Given any target among the core or later palettes select
one positive anchor per free column containing the target symbol.
Divide the product of those m anchor denominators by the product of
all m−1 negative anchor denominators: fixed symbols cancel columnwise
and the result is the target denominator. Taking reciprocals gives the
same identity among normalized labels. In particular palette ℓ is
maximal among remaining labels after deleting previous palettes,
because adding any other label gives an all-distinct collision with
it. Each is a matching in normalized left and right coordinates.

## Physical realization

Every denominator is odd and ≤n^(3+o(1)). Use K covering factors H+i,
1≤i≤K, and shift 1. For each denominator take the possible edges
(H+i)/d → (H+i+d)/d with i even and i+d≤K, assigned centers H+i and
H+i+d. Within one denominator endpoints are disjoint by parity.
Across different denominators, exclude finitely many H making any
two raw endpoints coincide; all such equations have a nonzero
coefficient of H. A positive integer outside the exceptional set
works. The core offers more than K n² edges for large n, and there
are only O_m(n³) labels in all. Retain one edge per label first and
fill to K n² with core edges. The row is admissible. A uniform law on
the s^m core labels has low energy at each fixed moment: each product
specifies the multiset in every column, so an ℓ-fold product has at
most (ℓ!)^m orderings. This gives E_ℓ≤(ℓ!)^m/(s^m)^ℓ.

## Obstruction for centered characteristic-zero witnesses

Let a centered homomorphic witness on raw pairs mean an additive
functional on their two valuation vectors minus any constant,
taking values in a characteristic-zero vector space. On the finite
valuation span one may reduce a vector-valued witness to a rational
scalar with the same zero set on the row, by avoiding finitely many
hyperplanes in the span of its values. It therefore suffices to
consider scalar witnesses, with rational coefficients if their
target is allowed arbitrary characteristic zero. Each such witness
on edge (i,j,d) has form
   A_i − B_j + γ·v(d),
where the vertex constants account for centers and the baseline,
and v(d) is a vector of raw denominator valuations of dimension
r=O_m(s), accounting for all denominator primes.

Take ANY subgraph of physical edges and a family of such witnesses
each active (nonzero) on at most q edges incident to any one vertex,
where q≤n^(2−2ρ). Choose at most r of them whose γ vectors span the
coefficient vectors of the family. Their combined supports use at
most rKq edges. Subtract the corresponding linear combination from
each remaining witness. The resulting vertex-potential witnesses
have form A_i−B_j and support degree at most (r+1)q per vertex
because each is supported in the union of the original witness and
the basis supports.

For a graph on v vertices, the union of supports of any family of
vertex-potential differences of support degree ≤Q has at most
v Q log₂(2v) edges. To see this, recursively partition each current
part by the values of any potential that separates some remaining
edge within that part. Charge every crossing edge to its endpoint
in the smaller of the two relevant classes, which has size at most
half the parent. A vertex is charged on at most Q edges per such
step and at most log₂(2v) steps. No edge in the union can remain at
termination. This also applies to a multigraph by charging edges
with multiplicity.

With v≤2K, adding back the basis supports gives at most
rKq+2K(r+1)q log₂(4K)=o(Kn²) edges in the union. Hence no such witness
family covers a positive fraction of the full row. Despite its many
disjoint exact palettes, it cannot supply the locally rare raw
homomorphisms to the [trace certificate](dot-ac-shifts-local-witness-trace.md).
This does not rule out completely general relations. The unprojected low-energy
law above shows the construction is not a counterexample to Shifts.

## Integral cycle lattice: arbitrary codomains, including torsion

In fact the same obstruction holds for arbitrary homomorphisms on the
raw multiplicative pair, into different abelian groups for different
witnesses. On each selected center multigraph G let H(G)⊂Z^r be the
lattice generated by alternating sums of denominator exponent vectors
around cycles. Cycle vectors of simple cycles, including two-edge
parallel cycles, generate it and have norm ≤C=mv, with v≤2K vertices.
The raw alternating pair product on such a cycle of vector z is
(∏p^(−z_p), ∏p^(−z_p)): both sides' center factors cancel. The
centering constant cancels as well. A raw witness therefore induces a
homomorphism on H(G) by mapping this pair, even if the original
homomorphism is only defined on the group generated by raw edge pairs.

Take a finite subfamily with the same activity union and delete the
active edges of each witness in turn. Its cycle homomorphism
annihilates H(G_new). If an active removed edge still has its endpoints
connected in G_new, close it by a surviving path. The resulting old
cycle has nonzero image (only that edge is active), so H(G_new) is
strictly smaller than H(G_old). This argument does not compare the
codomains of any two witnesses.

The lattices are nested. At equal rank a strict drop multiplies
covolume by at least 2. On loss of d dimensions extend a basis of the
new lattice by d old cycle generators of norm ≤C. Hadamard, or
orthogonal projection of these generators, gives
covol(H_old)≤C^d covol(H_new). Every integer lattice has covolume ≥1,
and a cycle lattice of rank a has covolume ≤C^a, by selecting a
linearly independent subset of the bounded generators. Multiplying
these inequalities along the chain, there are at most r log₂ C
equal-rank strict drops and at most r rank-decrease steps. Each such
step deletes at most Kq edges. At all other steps every deleted edge
crosses newly separated components. Charge it to its endpoint in
the smaller of its two new components. Each vertex receives ≤q
charges in a step and the component containing it halves whenever
it is charged. These steps remove at most vq log₂ v edges in total.

It follows that the full union has at most
Kqr(1+log₂(mv))+vq log₂ v=o(Kn²) edges at the same parameter q.
The obstruction now includes heterogeneous torsion or prime-power
witnesses, as well as characteristic zero. It still does not rule
out a nonlinear relation employing the actual incidence graph.
