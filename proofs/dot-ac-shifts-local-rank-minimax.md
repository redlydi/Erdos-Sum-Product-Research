# Low rank in individual Shifts stars, with no common rank assumption

Let a rational Shifts row have bN² physical edges, b≤N^B.
Suppose a fixed positive fraction of these edges has the property
that at **each** center on either side, the incident chosen
normalized pair vectors lie in an affine space of rank r=o(log N).
The spaces and their translates may all be different. For each
fixed m and each ε>0 there is one iid law on actual edges with
  E_m ≤ N^(−(2/3−ε)·2m)
for sufficiently large N. In particular this gives the original
linear AC threshold in this class for arbitrary fixed B.
It does not derive the local rank assumption from failure.

Write d=2m and choose fixed positive β,γ with β+2γ<2.
A candidate is a uniform law on any subset of a star of
size at least one tenth of the degree of that star in the
chosen graph. Take p=N^(−β). A candidate is bad for a linear
space H of rank ≤dr if one of its H-cosets carries candidate
mass ≥N^(−γ). Claim there exists a probability mixture on the
candidates for which the probability of badness against each H
is at most p.

If not, finite minimax gives a distribution of H for which
every candidate is bad with probability >p. Finiteness is
legitimate by taking representatives of the finitely many
badness profiles on the finite set of candidates. Draw
K=ceil(N^(β+γ)(log(2N))²) independent such H. For each physical
center star run through this common list. While ≥one tenth
of its edges remain, take a heavy coset of the current H
if one exists, assign its edges as a piece, and remove them
from the local remainder. Conditional on the past, every
eligible step succeeds with probability ≥p. O(N^γ) successful
steps suffice to leave fewer than a tenth of the edges,
since each removes at least N^(−γ) of the remainder.
Counting steps after termination automatically as successes,
binomial domination and Chernoff show that all ≤2b stars
terminate with positive probability. The union bound is over
vertices, not the large set of candidates.

Split each vertex into its O(N^γ) pieces and discard residual
edges at either end; at least four fifths of the chosen edges
remain. Color a virtual vertex by the index of its space.
Within a fixed pair of colors every graph component's
normalized labels lie in one translate of H_i+H_j, because
cosets of adjacent vertices share the actual edge label.
Their pair-rank is ≤2dr=o(log N). The
[rank-bounded good-walk count](dot-ac-unrestricted-growing-moment-savings.md#shifts)
applies to a graph with split centers as well: within each
vertex the departing values are still distinct, and the
counts require only the number of named center vertices.
A component with v vertices has at most
v^(1+1/l) N^(o(1)) edges at any fixed walk length l.
The total virtual vertex count V is O(bN^γ), and each
virtual vertex is charged to at most K opposite colors.
Hence all remaining edges number at most
K V^(1+1/l) N^(o(1)) ≤ b N^(β+2γ+(B+γ)/l+o(1)).
Fix l large enough to contradict the retained density.
This proves the claim without requiring that the ambient
union of stellar valuation groups be of small rank.

For each of d independent slots, choose a candidate from this
mixture and draw one edge from it, with signs fixed by the two
halves. This is one iid law on the actual physical edges.
To bound its collision atom, condition on the chosen candidates.
The partial sum at each step lies in one coset of the sum of
previous affine directions, a space H of rank ≤dr. The next
convolution multiplies its sup atom by at most the largest
mass of one H-coset under the next candidate, since for
any target only that coset can contribute. Negation does
not change that bound. The multiplier is at most N^(−γ)
unless the next candidate is bad against H, which has
probability at most p conditional on the previous choices.
Averaging sequentially yields E_m≤(p+N^(−γ))^d.
Choose β=γ arbitrarily close below 2/3 and absorb fixed
constants by the desired ε.
