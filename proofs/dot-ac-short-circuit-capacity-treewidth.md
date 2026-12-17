# Short-circuit and treewidth tests for exact collision dictionaries

These are sufficient structural tests. They do not prove that the
required structure is available in unrestricted AC.

## Support capacity for simultaneously balanced blocks

Let S be the true finite label set in a torsion-free abelian group.
Give each label an auxiliary code with at most K nonzero vector
blocks, such that every true order-m collision balances each block
separately. Let S_J be the labels with support pattern J and e_J
their optimized energy. Then
  e_m(S)^(−1/m) ≥ 2^(−(m+2)K) ∑_J e_J^(−1/m).

Choose an optimal law μ_J in each pattern. Choose a real linear
functional per block that is nonzero at every nonzero value.
Flip their signs independently and retain only labels positive in
all active blocks. Their retained μ_J mass q_J has expectation
2^(−|J|), so some orientation gives
  ∑ q_J² e_J^(−1/m) ≥ 4^(−K) ∑ e_J^(−1/m).
Omit zero-mass classes. The energy e'_J of μ_J conditioned on
retention is at most e_J/q_J^(2m).
In a collision of retained labels, the union of active blocks on
each side agrees, by positivity. For any ordered list of m
patterns there are at most 2^(m²K) opposite lists with the same
union: the union has at most mK elements. With mixing weights π_J
put w_J=π_J(e'_J)^(1/(2m)). Fourier Hölder bounds collision probability
conditioned on any 2m-slot pattern list by the product of its
2m values of (e'_J)^(1/(2m)). The symmetric same-union graph of
pattern lists has degree at most 2^(m²K); use 2ab≤a²+b² on weights
∏w_J per list. The total is at most 2^(m²K)(∑ w_J²)^m.
Choose π_J proportional to (e'_J)^(−1/m) to obtain the capacity
bound. This proof includes overlapping patterns.

For exact anchor-word charts of width R, join into one block every
connected component of the hypergraph of minimal numerical zero
submultisets of signed anchor occurrences of length ≤2mR.
The block value is the evaluated partial word in that component.
Every true collision balances all blocks because its expanded
zero-word partitions into minimal zero blocks. Hence the theorem
applies with K=R, independently of component sizes.

Multiple exact dictionaries need not be treated as independent.
Stack the codes of d of them on a common retained label family.
Then K=dR, every collision balances all blocks, and one joint
pattern lies in the intersection of the corresponding numerical
component spans. Under failure there are
≤2^((m+2)dR) N^(2ρ) joint patterns, paying the exponent 2ρ only
once. In Shifts, the
[rank-bounded center-walk estimate](dot-ac-unrestricted-growing-moment-savings.md#shifts)
shows, for fixed η>0, that the physical mass of patterns with
intersection rank at most c_(B,η) log N is ≤b N^(2ρ+η), whenever
d=o(log N) and R is fixed. Indeed choose fixed l with B/l<η/4
in that estimate, and then c_(B,η) so small that the exponential
rank term costs less than N^(η/4). Count the resulting
≤b N^(3η/4) physical edges per low-rank pattern and use
2^((m+2)dR)≤N^(η/4). Iterating the disjoint matching-dictionary
construction loses O_m(bdN^(2ρ)) physical edges, so still gives a
dense common domain. Disjoint dictionaries may nonetheless span
the same substantial numerical subspace.

## Low treewidth permits large sparse exact models

Make a graph on anchors, joining indices that occur together in a
short circuit. Suppose it has a chordal completion of width w;
equivalently for this argument there is a perfect elimination
order of that completion with at most w later neighbors at each
index. Sample anchors with probability 1/(2(w+1)), independently.
A word is good if all its support is selected and no external
later neighbor of any support index is selected. This has
probability ≫_R (w+1)^(−R), since there are ≤Rw prohibited neighbors.
One selection keeps this fraction of physical mass (or of a fixed
one-word-per-slope transversal).

In the free rational space on selected anchors, quotient by the
span of the short circuits supported there. Every true m-collision
of good labels lifts by decomposing its expanded zero word; all
formal equalities also descend by numerical evaluation. Row-reduce
in the perfect elimination order. Each original row's support is
a clique; elimination at an index combines rows inside the
clique of its later neighbors. Thus each pivot rewrites as a
combination of later selected neighbors. For a good word this
never leaves its original support, by goodness applied to every
index there. The exact free-basis representation of each retained
label therefore has ≤R nonzero coordinates. Distinct actual labels
remain distinct, and the formal and actual order-m energies on
this retained set coincide.

Apply the support-capacity bound with the independent free
coordinates as blocks. Under failure there are at most
O_(m,R)(N^(2ρ)) retained support patterns. In Shifts each pattern
has numerical pair rank ≤R, so contains ≤b N^ε physical edges
at any fixed ε>0 and sufficiently large N by the center-walk
bound. Since good edges number ≫_R bN²/(w+1)^R, this contradicts
failure whenever w≤N^γ and Rγ<2−2ρ. In particular any
subpolynomial treewidth wins regardless of the fixed chart width.

For Slopes run retention on one labeled point per direction.
One pattern then gives ≥N^(1−Rγ−2ρ−o(1)) distinct slopes of
multiplicative rank ≤R. Return to their original rich fibers.
A fixed number of pivot primes separates the slopes, and the
[additive difference tree test](dot-ac-weighted-trees-one-sided-obstruction.md)
wins at every fixed moment when the number of slopes has exponent
>4ρ. Hence Rγ<1−6ρ suffices in this case. No restriction on maximum
degree is needed in either branch. True failure has not been
shown to force low treewidth or small joint pattern spans.

## Separate maximum-degree test and a genuine dense obstruction

If the short-circuit graph has maximum degree Δ, site percolation
with p=1/(2(1+Δ)) gives an alternative to low treewidth. A word's
support is all selected with probability ≥p^R. Conditional on it,
the expected total size of the selected components touching that
support is ≤R∑_(j≥0)(pΔ)^j≤2R: trace a simple path from its last
vertex in the conditioned support. With conditional probability
≥1/2 the union size is ≤4R. Fix a selection retaining ≥p^R/2 of
the mass on those good words. Every true collision of good words
balances separately in each selected connected component, since
its short minimal circuit blocks lie there. Each support pattern
of a good word uses at most 4R total anchor indices. Apply the
same capacity/walk or slope-pivot bounds with 4R as constant
rank. Thus the preceding exponent thresholds also apply with
Δ instead of w. This criterion even allows bounded-degree
expanders, for which treewidth may be large.

Conversely, an arbitrary maximal actual dictionary may have high
degree and high treewidth even on a dense rational Shifts row
satisfying AC. Here is a variant of the
[diagonal palette fixture](dot-ac-shifts-dictionaries-local-witness-obstruction.md).
Use a sufficiently large fixed m>3/ρ, s≈N^(3/m), m prime columns,
and s ordinary primes in each column. The core labels are diagonal
reciprocals of the products of one ordinary prime per column.
For a palette use m positive families with one free symbol in its
own column and fixed special primes in the others, and m−1
negative anchors partitioning all its special factors. Thus
each core label has its exact signed palette word.

Within each free alphabet, for each ordinary pair x_i,x_j add
two composite symbols whose valuation vectors are
x_i+w_ij and x_j+2w_ij in additive notation, using a distinct
fresh private prime for every unordered pair (the ordinary
x_i are the single-prime vectors). The two new symbols still
cannot enter an all-distinct signed cancellation: at their common
private prime the coefficients 1 and 2 cannot cancel with
coefficients −1,0,1. After removing all such choices the ordinary
and special free prime coordinates first force every positive
family coefficient to zero, then the negative anchors have disjoint
supports. Thus the palette is still weak-B_m. Its genuine short
circuit
  2(x_i+w_ij)−2x_i−(x_j+2w_ij)+x_j=0
within the relevant positive family induces a clique on the
s ordinary choices. The fixed-family special factors cancel
by the same coefficients. This relation is minimal by
independence of x_i,x_j,w_ij.

Use T=s colors for successive disjoint palettes, each with its
own special primes. In its free column allow the common ordinary
and composite symbols and all special prime symbols of later
colors in that column, never its own. Each successive palette is
maximal on the remaining labels: target every later label or core
label by one positive anchor with its free symbol in each column,
minus all current negative anchors. Its size O_m(s²) is less than
N^(2ρ). All core signed charts select exactly one ordinary
family member per column and the same negative anchors. Hence
their component support is constant on the entire core in every
palette, as the ordinary choices in each family lie in one clique
and have noncancelling private ordinary prime coordinates. The
corresponding joint pattern span contains all numerical core
labels and their differences, so its rank is ≥m(s−1), despite
polynomially many disjoint palettes.

Physically realize the core with the integer-center construction
in the linked fixture at b=N⁴ (reserve half the centers; the
ordinary products have size N^(3+o(1))). For each noncore label
u assign a fresh raw pair x→x+1 and two dedicated factors
x/u,(x+1)/u, choosing raw endpoints distinct greedily.
There are O_m(s³) such labels, negligible against b. Retain one
physical edge per label and fill the row with core edges. The
core law has order-t energy at most (t!)^m s^(−mt) for any
fixed t by independent prime columns, so this is not AC failure.
It only disproves trying to infer low width or small common
pattern spans for arbitrary small maximal actual palettes.
