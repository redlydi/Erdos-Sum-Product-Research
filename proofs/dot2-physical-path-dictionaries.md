# Dot-2: physical path dictionaries and unavoidable cycles

These results concern true simultaneous raw and normalized products
on a fixed rational Shifts row. They do not prove unrestricted AC.

## A dictionary with actual matching endpoints

Assume a row of M=bN² physical edges fails order-m AC for every iid
law, with m≥2 fixed. Within the bipartite graph of its assigned
centers, let F be any edge set with no closed alternating balanced
2m-word on pairwise distinct physical edges. Balance may be tested in
the two raw product coordinates or in the two normalized coordinates:
on a closed alternating walk the center factors cancel exactly.
Then
  |F| ≪_m b^(1+1/m) N^(2ρ) log^4(2M).
The same bound with b replaced by the larger number of its two
side-vertex counts applies to every subgraph of F.

Write K=|F|. Bin both vertex sides by their positive physical degrees
in F. Some dyadic cell has T≫K/log²(2K) physical edges on l,r vertices.
The maximum degree within the cell is at most
Δ≤2K/min(l,r), since each side originally lay in one degree bin.
Use uniform physical weights on that cell, and work over the compact
dual of the finitely generated normalized pair group. Put
d_e=χ(g_e) E_(L(e),R(e)) as a rectangular matrix, embedded in a
square matrix with the two vertex sides in distinct blocks.
The integrated trace of any alternating product of a list of 2m
distinct d_e's and their adjoints vanishes. It is zero unless the
indices form a closed alternating walk; if they do, Haar integration
kills its phase unless the normalized products balance, which is
forbidden for distinct physical edges in F. This is precisely
[the noncommutative p-orthogonality hypothesis of Pisier, Theorem 3.1](https://arxiv.org/abs/math/9907063).

The square function is diagonal: ∑(d_e*d_e+d_ed_e*) puts the
physical degrees on the two sides. With unnormalized trace, whose
normalization factor cancels in the inequality, Pisier gives
  ∫ Tr|∑d_e|^(2m) ≪_m ∑_v deg(v)^m ≤ (l+r)Δ^m.
In the scalar energy the uniform characteristic function is the
sum of all matrix entries divided by T, so Cauchy–Schwarz against
the all-ones boundary vectors and the Schatten bound yield
  E_m ≤ (lr)^m/T^(2m) · ∫Tr|∑d_e|^(2m)
      ≪_m b [b log^4(2K)/K]^m.
The lower bound of actual all-law failure proves the claim.
It applies to all subgraphs because failure is hereditary to
supported laws. In particular F has a degeneracy (hence an
orientation with a bound on outgoing physical edges per vertex)
of order b^(1/m) N^(2ρ) log^4(2M); the total degree at a star
need not be small.

Now take F maximal with this property in any retained row subgraph.
Adding any outside edge e creates a balanced closed 2m-word,
in which e occurs exactly once and all other edges are distinct
members of F. Removing e gives a genuine alternating
(2m−1)-edge trail between the **actual two centers of e**.
Its signed products reconstruct the complete raw pair of e and
also its normalized pair. In particular it uses neither abstract
nonphysical labels nor arbitrary unrelated endpoints. Iteratively
remove such maximal dictionaries and run the argument on remaining
edges; before half the original row is lost one obtains at least
N^(2−2ρ−B/m−o(1)) edge-disjoint dictionaries if the exponent is positive.
Each reconstructs its surviving outside edges along actual paths.
This is a necessary statement; no incompatible arithmetic property
of these many trails is shown here.

## Controlled exceptional varieties on an actual trace

A complementary upper count works when many genuine balanced
walks satisfy low-dimensional coordinate relations. Take a dyadic
cell with T edges and side sizes l,r, from a dense physical subgraph
of the row. Its degree bounds on the two sides are 2M/l and 2M/r,
each ≥N². Use the actual ordered coordinates x_1,…,x_(2m)
of its raw left endpoints along an alternating word: at any
current center a given x uniquely determines the outgoing edge,
also when traveling from the right because y=x+h. Suppose a
specified semialgebraic set of words has dimension at most
2m−t and bounded semialgebraic complexity. A chronological
cylindrical algebraic decomposition gives a bounded number
of cells in which at least t coordinate positions are sections,
determined by previous coordinates. Thus the number of such
closed words in the cell is at most
  O(b ((2M/l)(2M/r))^m N^(−2t)).
Here constants may depend on the fixed dimension and complexity;
a growing family of cells must pay its cardinality. The CAD
existence and section property are as in
[Arnon–Collins–McCallum](https://doi.org/10.1137/0213054).
For example t independent bounded-coefficient product relations
among positive raw coordinates can be eliminated directly in
logarithms, so no CAD is needed for that special case.

For comparison divide this upper count by T^(2m)/(lr)^m,
the conversion factor from normalized trace to an energy upper
bound. It is then O(b log^(4m)(2M) N^(−2t)) on a dense cell,
which is negligible compared with N^(−2ρm) when
2t>2ρm+B, for fixed m,t. Under failure the complete normalized
trace count is at least N^(−2ρm)T^(2m)/(lr)^m. Hence most of
that lower bound must come from genuine balanced words outside
any specified exceptional family obeying the count. One can
peel edges of low incident word count, losing at most half the
hard words, giving a residual word-degree core. What is missing
is an unconditional upper count on those hard words.

At the other extreme there are Zariski-dense positive rational
all-distinct balanced raw 2m-tuples of dimension exactly 2m−2
for every m≥3. Given the first m−1 x and y values, put
R=∏ y/∏ x and S=∏(1+y)/∏(1+x); solve for the last two values as
y_m=(S−1)/(R−S), x_m=R y_m. Positivity on a nonempty open
patch follows by extending the genuine (4,27,44)/(6,8,99)
example with equal dummy pairs and perturbing them. Distinctness
of all endpoints holds generically: any given two raw values
can be made free by solving a different final opposite pair,
and their being equal or differing by the shift is a proper
equation. The same choice of pivots outside any specified proper
balanced subword shows generic irreducibility of the balance.
Thus high codimension is not a property of each genuine
word taken in isolation. Counts must use additional
structure of the actual graph or of law-induced families.

## Almost all trace words can be required to use distinct edges

This is stronger than existence of a dictionary. On a dense
residual and chosen degree cell put U=∫Tr|∑d_e|^(2m) and
W=(∑_v deg(v)^m)^(1/(2m)). Let I be the all-physical-edge-distinct
contribution to U. Partition inversion of the slot equality
patterns and
[Pisier, Sublemma 3.2](https://arxiv.org/pdf/math/9907063)
give
  |U−I| ≤ ∑_(π≠0) |μ(0,π)|(C_m W)^(2m−r_1(π)) U^(r_1(π)/(2m)),
where r_1 is the number of singleton blocks and μ is the
partition-lattice Möbius function. The sublemma bounds
restricted sums even without assuming p-orthogonality; applying
inversion before setting the injective part to zero gives the
display. All non-discrete partitions have at most 2m−2
singletons. The ratio (U−I)/U is therefore
O_m((W/U^(1/(2m)))²) when the latter norm ratio is small.
Under true failure, the same cell bounds above give
  W²/U^(1/m) ≪_m N^(−2+2ρ+B/m+o(1)).
Thus at all sufficiently large fixed m, almost all counted
true trace words use distinct actual edges, in either
orientation. They need not be simple cycles in the graph
whose vertices are only the covering centers. This can
be combined with the exceptional-locus count and edge
peeling, because both deletions lose a negligible fraction
of the lower count.

## Dense positive example with genuine irreducible cycles at every edge

Take q=t², N=t³, b=1 and a full row of q³=N² physical triples
(i,j,k). Choose integer blocks A_i>B_j>C_k>0 and put
  x_(i,j,k)=(A_i−B_j)/(B_j−C_k),   y=x+1=(A_i−C_k)/(B_j−C_k).
Assign one fresh private prime to each named AB, AC or BC pair
by CRT: at its modulus make precisely its two endpoints
congruent and all other named integers pairwise separated
from them and each other. Use sufficiently many residues,
and choose positive lifts in the ordered blocks. The AB,
respectively AC, prime marker distinguishes raw left from
right values; AB and BC, respectively AC and BC, recover all
three indices, so all physical endpoints are distinct.
For uniform edges an x-product already specifies the AB and
BC multisets, leaving at most (m!)² ordered matchings (pair
within each B-index, then order). Thus true E_m≤(m!)²N^(−2m).

Nevertheless choose two distinct A indices a,a', s≥2 distinct
B indices b_j and s distinct C indices c_j cyclically.
On the plus side use triangles (a,b_j,c_j),(a',b_j,c_(j+1));
on the minus side use (a',b_j,c_j),(a,b_j,c_(j+1)).
The three pair multisets AB, BC, AC match, hence both raw
products balance exactly. The markers force a proper
balanced subword to be closed under all three partner
matchings: BC swaps rows, AB swaps the two cells at each B,
and AC links successive B indices. Their union is connected.
So the balance is irreducible despite the positive AC estimate.
Every physical edge belongs to Ω_s(q^(2s−1)) choices of such
4s words at fixed s, by choosing the other A and the remaining
B,C indices (constants absorb ordering). In the center+group
state lift the alternating word is a simple cycle, since
a return at the same side/state would give a proper balanced
subword. In the actual b=1 bipartite graph these are parallel
edge walks, not simple cycles. Scale copies by generic distinct
positive shifts for the full input, keeping one covering center.
This example works at unbounded fixed multiples of four and
does not rely on extrapolation from small order.

## Remove the logarithms by splitting matrix vertices

An independent check improves the dictionary bound to
C_m b^(1+1/m)N^(2ρ) without logarithms. For K≥b split each
side into pieces of degree at most Δ=ceil(K/b)≤2K/b,
partitioning its physical incident edges arbitrarily. There
are at most b+K/Δ≤2b active matrix vertices on either side.
Keep all original labels and factors: clones are only
matrix indices. A closed alternating trail in this split
graph is still one in the original graph. Thus the relevant
p-orthogonality is inherited. Now Σ deg^m≤2K Δ^(m−1) and
the geometric norm comparison has l r≤4b², T=K.
It gives E_m≤C_m b(b/K)^m for the uniform law on all F.
The case K<b is already below the bound. The same procedure
can be applied to a dense residual to make all logs from
degree binning unnecessary in the trace repeat bound.

## Physical colors and pairwise distinct normalized labels

More generally color each physical edge, with no more than q
edges of one color at any one star (both sides). Group the
matrix terms by color, d_c=∑_(e in color c) d_e. For each
character, applying Cauchy–Schwarz at each color and vertex
gives
  ∑_c (d_c*d_c+d_cd_c*) ⪯ q diag(deg_v)
on the two side blocks: for instance square the sum of at
most q entries of a test vector arriving in any such group.
Thus its square-function L^(2m) norm to power 2m is at
most q^m Σ deg^m. The injective-color trace is the count
of color-rainbow normalized-balanced closed walks, by expansion
into physical terms and Haar integration. The same partition
estimate therefore bounds the repeated-color fraction on a
dense failing residual by
O_m(q N^(−2+2ρ+B/m+o(1))). In particular one may color by
the actual normalized pair. That has q=1 because each star
has distinct values on its own side, even if the global
same-pair multiplicities are large. Hence almost all the
trace count under failure admits pairwise-distinct normalized
labels, not just distinct physical edges. Finitely many such
rainbow constraints may be enforced together by a union bound.

Taking F maximal with no true closed rainbow word, the
same proof gives size ≤C_m q b^(1+1/m)N^(2ρ); the color-group
p-orthogonality holds by its defining vanishing. In the
normalized-pair coloring the loss factor q is one. Every
outside edge is reconstructed by an actual opposite-endpoint
trail whose labels are all distinct, including the target.
These inverse consequences still leave open the arithmetic
control of the numerous actual trails.
