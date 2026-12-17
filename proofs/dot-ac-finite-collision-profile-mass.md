# Finite collision-profile mass suffices in the complete graph

This strengthens the quantitative downstream test in the complete
graph, not the current arithmetic bounds. No full (AC) is proved.

For fixed 0<δ<1 put λ=δ/16, D=ceil(4/δ)+1 and B=ceil(8/δ).
Define G_B(m) as the liminf as N→∞ of the infimum, over all admissible
Slopes and Shifts inputs for N,B, of −log_N e_m / m, where e_m optimizes
over iid label laws. If there are arbitrarily large integer sum-product
counterexamples at exponent 2−δ (both sets have at most n^(2−δ)
values), then
  sum_{t≥0} G_B(2^t) ≤ 896D/λ.
In particular a finite partial sum above this threshold suffices to
exclude such counterexamples at that δ. This does not show the threshold
is achieved by any available arithmetic estimate.

## Two complete-graph entropy profiles

Take uniform independent edges (U_i,V_i) in A², with n=|A| and
L=log₂ n. For either operation ∘ write S_i=U_i∘V_i and
b_i^∘=H(U_1∘···∘U_i | S_1,…,S_i), with b_0=0. Let β_i be the sum of the
two b_i divided by L and d_i=β_i−β_{i−1}. The increment of each b_i is
I(U_i;U_1∘···∘U_i | S_1,…,S_i). This follows by conditioning on the last
independent summand (or factor) and using invertibility. It is
nonnegative and nonincreasing: by exchangeability use U_1 as the
distinguished operand in each increment, and condition on all outputs.
Adding one further independent noisy operand is a channel on the
aggregate; data processing gives the inequality after averaging over
outputs. Thus i d_i≤β_i.

For each operation let h_t be the entropy of an iid aggregate with
2^t summands. The paired half-aggregate argument in
[the cube smoothing proof](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/979b66e2/proofs/astra-cube-graph.md)
gives b_{2^t}≤2h_t−h_{t+1}, so telescoping and h_0=L give
∑_t β_{2^t}/2^t≤4.

## Small entropy gives small noise sets at every cheap prefix

Fix i. For a history of i−1 complete edges, the reference law Q is that
of the previous aggregate W, conditioned on its list R of previous
outputs, separately for both operations. Do not condition Q on the
full edge history. The mean sum of its conditional entropies is
β_{i−1}L. The mean sum of the divergences from τ_U Q to
Law(U∘W | R,S_i) is d_i L, by the conditional mutual information
identity; the current edge is independent of the history and its
conditional aggregate light/noise law given the edge is τ_U Q.
Choose one history satisfying both constraints with a factor 4 by
Markov (zero expectations cause no problem). Keep at least half the
uniform edges for which the sum of the two divergences is ≤8d_i L.

For each chosen Q, discard atoms with Q(z)<2^(−8H(Q)); they have mass at
most 1/8 by Markov (if H(Q)=0 retain its single atom).
Choose M=ceil(2^(8H(Q))) and assign multiplicity floor(M Q(z)) only
to retained atoms. That multiplicity is at least M Q(z)/2 and the
total is at most M, so the exact lift gives overlap at least half of
the truncated translated overlap. On each retained edge the truncated
translated noise has mass at least 7/8. Further restrict it to atoms
whose original mass under τ_U Q is at most n^γ times their output
reference mass. The discarded mass is at most
(8d_i L+1)/(γL)≤1/4+o(1) for γ=32(d_i+η) with η>0 fixed.
This follows from the positive-part divergence inequality in the
original smoothing proof. The remaining submeasures thus have mass
at least 1/2 for large n, and are dominated by both references at
the original factor n^γ. Nonneighbors in the lifted overlap graph
now have truncated reference overlap ≤2n^(−3γ); the usual
Cauchy–Schwarz independent-set proof still gives O(n^γ) groups per
output. If γ<λ, this is at most n^λ for large n. The two-factor lifts
in the grouping proof have sizes ≤4 n^(64β_{i−1}), and return exponents
are unchanged from the usual smoothing proof. At least half the
original edges were kept, sufficient for its bin and walk argument.

## Collision envelope and quantifiers

Use the original finite bins, walk and witness pruning from
[the affine collision reduction](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/979b66e2/proofs/affine-collision-test.md#reduction)
at N=floor(n^(3λ)). With γ<λ they use no arithmetic estimates: a bad A
produces one of the two configurations with a simultaneous return set
of cardinality ≤(4 n^(64β_{i−1}))^D and overlap ≥n^(−6Dγ).
The finite trace lemma bounds e_m below by
n^(−12Dγm−64Dβ_{i−1})/4^D for every m.
Using N≥n^(2λ) gives the coefficients 192D/λ on m(d_i+η) and
32D/λ on β_{i−1} in an upper bound on −log_N e_m.

Along a sequence of putative bad A, diagonal-extract limits of every
fixed β_i (each is bounded in terms of i); use the same symbols for
the limits. The monotonicity and entropy budget persist. When
d_i<λ/64 take η fixed sufficiently small and then send η→0. Substituting
m=i yields G_B(i)≤224Dβ_i/(λ i). Here the global liminf cannot exceed
the one along the configurations produced by the selected subsequence;
each moment has its own allowed sequence of such configurations.
If d_i≥λ/64, the same stated bound follows trivially from G_B(i)≤3
(Slopes has N³ labels, so E_i≥N^(−3i) by multiset support)
and β_i≥i d_i. Summing over i=2^t proves the finite mass criterion.

If this test held for every fixed δ∈(0,1), take δ=ε for 0<ε<1;
a constant loss covers the finitely many smaller cardinalities by
|A+A|≥|A|. For ε≥1 that last bound suffices by itself. Full (AC)
would also imply the mass test by a uniform positive lower bound on
G_B(m) at all fixed moments (moment-root monotonicity).
