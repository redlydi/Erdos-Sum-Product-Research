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
