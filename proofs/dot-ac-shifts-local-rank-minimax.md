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

## Stronger expected-mass minimax, allowing a local list of stars

The preceding 2/3 exponent is not optimal for this argument.
Use payoff a(A,H)=max_z μ_A(z+H), the actual mass rather than
a badness indicator. Further allow each physical center to
be initially split into ≤N^σ pieces, possibly different on
the two sides, and require the o(log N) pair rank only at
both endpoint pieces of each selected physical edge. Assume
the selected edge set still has ≥c bN² edges. Whenever fixed
t,σ obey σ+2t<2 there is one iid law with
  E_m ≤ N^(−t·2m).
Thus two-sided local affine covers of exponent σ<2−2ρ suffice
for (AC), without any relation between the different spaces.

Indeed if no mixture of candidates has E_A a(A,H)≤p=N^(−t)
for every rank≤dr space H, minimax gives a distribution of H
with E_H a(A,H)>p for each candidate. There are finitely many
payoff profiles, since candidate supports are finite and
their weights are uniform. Draw K=ceil(C N^t log N) independent
spaces. For each of the initial O(bN^σ) pieces, at every step
remove its heaviest coset of the just drawn space from its
remaining edges, assigning that as a piece of this color.
Stop when at most a tenth remains. Before stopping, the
expected removal is at least p times the remainder. For the
process measuring remainder as zero after stopping, the
expected mass shrinks by a factor at most 1−p at every step.
With C large enough depending on B,σ, Markov and a union
bound show that all pieces stop. This leaves at least four
fifths of selected edges after taking the union of deletions
on both sides.

There are now V=O(bN^σ K) virtual vertices and K colors.
As before a component of a color pair has label rank at most
2dr=o(log N) and thus v^(1+1/l)N^(o(1)) edges. Summing with
each virtual vertex charged at most K times gives
  E ≤ K V^(1+1/l) N^(o(1))
    ≤ b N^(σ+2t+(B+σ+t)/l+o(1)).
Fix l large, a contradiction. Hence the required mixture
of candidates exists. Condition on previously chosen
candidates at each convolution step as above; the conditional
expectation of the next sup-atom multiplier is now at most p
directly. Iteration gives p^d with no extra threshold loss.
There is no need to bound the rank of the union of all stars,
and the proof does not extract these local covers from
an arbitrary failure.

## Unconditional localization to a bounded number of actual stars

The same argument has an inverse without assuming any local rank.
On an original row (no initial split), only test subspaces H that
are sums of the directions of at most d=2m complete physical
stars. Those are sufficient at the convolution step: each
candidate is a subset of a physical star. If the true threshold
fails, take any fixed t>ρ. The resulting iid mixture of energy
≤N^(−td) is impossible. Hence the alternative peeling into
K=O_B(N^t log N) pieces per center succeeds as above. Sum the
numbers of vertices of all color-pair components; the sum is
at most 2bK². Since a fixed fraction of edges is retained,
one actual component has edge-to-vertex ratio
N^(2−2t−o(1)) or larger. Prune small degrees and merge copies of
the same physical center on each side if desired; the physical
distinctness of endpoints and all label equations are unchanged.

Every retained normalized label of that high-minimum-degree
subgraph lies in one actual coset of H_i+H_j for the component's
two colors. This is a space generated by differences of the
normalized labels in at most 2d=4m complete original stars.
For ρ<t<1 its rank must be at least c_(B,m,t) log N, since
otherwise the fixed-length S-unit walk bound with l large
and c small contradicts the minimum degree. No raw height or
common prime assumption enters this inverse. The outstanding
problem is to learn more about these few genuine stars:
each can contain a polynomial-rank valuation space, so the
number 4m of anchoring centers alone does not bound its rank
or the energy of the component. This conclusion is more
specific than extracting a coset of a generic abstract
approximate group.

## Finite exact-word localization, not just an affine span

Fix d=2m and ρ<t<1. Under failure, for any fixed ε>0 there is
a real physical subgraph of minimum degree N^(2−2t−ε−o(1))
whose normalized label differences from one fixed label are
bounded-length words in within-list differences of at most
2(d−1) actual center-star lists, each containing
O_(B,m,t)(N^t log N) real edges. Word length is bounded solely
in terms of B,m,t,ε. In particular these are finite sets of
multiplicative words in the two coordinates simultaneously,
not an arbitrary high-rank affine space.

Write p=N^(−t), q=ceil(C_(B,m,t) p^(−1) log N). Now candidates
are empirical laws on q edges sampled with replacement from
one star. Tests T are negatives of signed Minkowski sums of
j≤d−1 candidate supports (include {0} and both orientations).
All |T|≤q^(d−1). For candidate A use payoff
a(A,T)=max_z μ_A(z+T). If some mixture has expected payoff ≤p
for every T, choose candidates iid before sampling edges.
Conditioning on previously chosen candidates makes the actual
partial-sum support a subset of a tested signed Minkowski sum.
The conditional next sup-atom multiplier is at most the payoff
against its reflected support cap, regardless of earlier actual
edge choices. Averaging the multipliers sequentially gives
E_m≤p^d, contradicting failure.

Otherwise finite minimax gives a distribution of T with
E_T a(A,T)>p for all empirical candidates. This implies a
comparable expected payoff on the uniform law λ of any
nonempty residual star. Indeed for any fixed T, at most
|R||T|=N^(O_(B,m,t)(1)) translates meet the physical residual
edge set R (choose an edge and a member of T). Sampling q
iid λ-edges, the probability of empirical mass exceeding
2λ(z+T)+p/8 on any such translate is at most p/8 for C
large, by the binomial tail bound and a union bound.
With the trivial bound one on the exceptional samples,
E_emp a(emp,T)≤2a(λ,T)+p/4. Average over T to get
E_T a(λ,T)≥3p/8. No uniformity over all residual sets at once
is needed for the empirical draw.

Draw K=O_(B,m,t)(p^(−1)log N) common independent T_i and peel
each star by removing its largest remaining translate of
T_i at step i. Stop when fewer than a tenth of its physical
edges remain. Until stopping the expected shrink is at least
a constant times p, so Markov and a union over ≤2b stars
ensure some list covers them all. Keep the edges covered at
both ends, preserving at least four fifths of the physical
mass. Split a center into its removed pieces and color by
test index. The sum of vertex counts over all color-pair
components is ≤2bK², so one component has edge-to-vertex
ratio N^(2−2t−o(1)); prune it to comparable minimum degree.

Within this graph take balls from one root vertex. Some
radius j≤ceil((B+2t+2)/ε) has growth factor ≤N^ε, since
there are at most 2bK vertices. The larger ball contains
all edges at the previous ball's vertices; counting at most
twice gives edge-to-vertex ratio at least its minimum
degree divided by 2N^ε. Prune again if needed. Fix an edge
at the original root. Every edge in the ball can be reached
from it through at most j+1 shared-vertex transitions, and
two edges at a shared virtual vertex differ by an element
of T_i−T_i or T_j−T_j for the component's two colors.
Each such difference is a word in within-list differences
from at most d−1 empirical star supports. This proves the
finite-word version, including the asserted physical degree.

The bounded-length representation is not by a fixed small
rank group: each list may contain N^t distinct labels of
unrestricted heights. Its availability alone gives no S-unit
upper count that closes the unrestricted problem.

## Multiple disjoint exact dictionaries force cross-dictionary divisors

The preceding proof works with any physical subgraph having
edge-to-vertex ratio at least N^β: the same minimax peeling
and bounded-radius restriction lose a factor at most
N^(2t+ε+o(1)) in that ratio. There is still a fixed polynomial
budget for the physical or split vertices. Thus it can be
iterated a fixed number of times.

After each localization delete every edge whose normalized
left or right value appears in the anchor lists just used.
Each such value occurs at most once per center on its own
side (raw endpoint distinctness). Since there are O_m(q)
values in those lists, the deletion removes at most O_m(q)
times the current vertex count edges. As long as the current
edge-to-vertex ratio exceeds N^(t+slack), this loses a
negligible fraction. Prune again if needed, and run localization
on this smaller graph. After k fixed rounds, for
2−k(2t+ε)>max(t,2ρ) with strict slack, one obtains a dense
actual subgraph localized in all k exact word boxes. The
anchor lists for different boxes have pairwise disjoint
left-value alphabets and pairwise disjoint right-value alphabets.

Fix a surviving left star and a reference edge in it. For
each other left value, its ratio to the reference has a
bounded-length representation in each box, using actual
within-list anchor quotients in that coordinate. Let L_j
be the fixed length bound for box j, allowing for subtracting
the two words. Under failure, only N^(2ρ+o(1)) of the
distinct ratios on this star can have rational height
≤K_0^(∏_j L_j), for any K_0≥2 with
log K_0=o(log N log log N). Otherwise prime-sign thinning
and the bounded-height fixed-order divisor bound yield a
uniform law attaining (AC) on these physical edges.
The star has polynomially larger degree by our choice of k.
For almost all its values one reduced numerator or denominator
of the ratio therefore exceeds K_0^(∏ L_j).

In the numerator case that integer divides the product of
the corresponding oriented reduced numerators of the
L_j factors in *each* box. For every prime, the minimum of
the k sums of factor valuations is no greater than the
sum, over all k-fold factor choices, of the minimum of
their chosen valuations. This follows iteratively from
min(a,sum b_i)≤sum min(a,b_i). Hence some k-fold selection
of anchor factors, one from each disjoint dictionary, has
a gcd >K_0; otherwise the large numerator would be at most
K_0^(∏ L_j). The denominator case is identical. This is a
cross-dictionary rational necessary condition using actual
physical lists, not merely a rank statement. A useful
bound on how many such shared divisors or factor choices
are possible in the unrestricted geometry remains open.
