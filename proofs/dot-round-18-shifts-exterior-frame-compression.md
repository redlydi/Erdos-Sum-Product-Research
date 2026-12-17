# Round XVIII: physical exterior-frame compression in the all-shift lift

**PROVEN necessary conditions, not unrestricted Shifts AC.** Two-sided, integrated counts of actual configurations survive low-rank quotienting. With no initial erasure a sharp noncollinear three-leg pin gives a stronger modal-incidence versus rigid-framework alternative, including genuinely cyclic patterns. No complete sum-product theorem is used.

## Setup and notation

Use the positive-sign selection and the split physical graph from [XVII](dot-round-17-shifts-three-star-quotient-rigidity.md): reflect all selected edges if necessary; there are at most N positive shifts, M≥bN³/2 edges, V_L,V_R≤2b split pieces, and all raw endpoints are distinct. A state lives in the group of an additive and two positive multiplicative coordinates, possibly initially quotiented by K. Take the reoptimized full-label law, its common noise R (square-mass mixture of its adjacent convolution powers at the fixed tested order m), and any further cycle quotient. A named vertex with state w has weight R(w); block membership is its projected state minus its potential. Write G for the slice with both endpoints in the same block q and at weight at least t, and write ∫ for the sum over q of the Lebesgue integral over t>0. These finite simple step functions cause no measurability issues. With τ=E_m^{1/m}/4≥N^{-2ρ}/4 under all-law failure,
```
 ∫ e(G) ≥ Mτ,      ∫ n_s(G)=V_s,      ∫ n_s(G)^2 ≤ 2 V_s D_s.
```
Here D_s is the further-quotient ambiguity of that shore for the law after the stated initial erasure, as in XVII; ∫n_s^{4/3}≤2V_sD_s^{1/3}. Isolated vertices may be counted. Write a=N³τ, which under failure grows much faster than N. Constants in lower bounds on certificate counts may depend on the fixed pattern, not N,b,m or heights (a subdivision length itself may depend on B,m). The physical coloring by original edge ID is proper at both ends: from one state and an edge one gets a unique opposite state.

A *certificate* is an ordered list of exterior lifted vertices in a fixed G, not just their physical names. Require an embedded indicated center graph together with one external edge per listed leaf, all with distinct physical IDs and all embedded lifted vertices distinct. The list records only the leaves, with the slots assigned to their prescribed centers. Their existence, counted once per ordered list per slice, is the observable. Results below speak of ∫(number of certificates)/b; they neither count independent draws nor identify tuples occurring at different levels. In fact for each fixed connected physical edge-labelled embedding its total integrated number of lifts is at most one: a first state specifies the lift, and integrating the min of the weights and summing over first states costs at most ΣR=1. Projected physical vertices of an embedding may repeat.

## Mixed quotient: joint tree certificates, no modal hypothesis

Take any mixed subgroup K of rank r=o(log N) as in [XVII's realized count](dot-round-17-shifts-realized-triple-ambiguity.md); λ=max_z |Hshifts∩(z+proj_add K)|≤N. Each lifted dyad has at most λT physical edges; a fixed raw shape x/h occurs on at most N edges incident to a specified center; any three distinct lifted leaves participating through three different shapes admit at most Nλ²T choices of center AND ordered physical edges. Here T=exp(C(r+1)). These are precisely the proved mixed-quotient bounds, not statements about a further quotient where cycles are killed.

For every fixed tree on k≥2 ordered vertices, root it and order parents before children. Give the root three exterior leaves and every other center two, **2k+1** ordered leaves altogether. At each center the exterior legs, together with the edge to its parent if present, must have three distinct shapes. Then
```
 (1/b)∫ #certificates ≥ c_k [a³/(Nλ²T)]^k .
```
One may insist on both choices of the root shore separately (with possibly different constants). For r=o(log N) this is at least N^{(8−6ρ)k−o(1)}/λ^{2k} under failure.

Proof: prune vertices of degree below d=a/100 in every G until stable. Total integrated deleted edge count ≤d(V_L+V_R)≤.04ba, and ∫ e remaining ≫ba. Use any surviving oriented root edge (one chosen child of the root specified); successively grow the other k−2 internal edges in the multigraph, with Ω(d) choices per edge. Forbid already embedded vertex targets, previously used edge IDs, and, if desired, previously drawn shapes: the first two cost O_k(λT+1), the last O_k(N); all are o(d). Then attach the 2k+1 exterior leaves, at each step with Ω(d) choices and the same restrictions, disregarding any shape already among the particular center's new triple. It suffices to do this after finishing the internal tree; distinctness of all physical IDs has been enforced. The count divided by b before removing multiplicities is ≫_k a^{3k}. Reconstruct centers in the original order, using each time exactly three known lifted leaves (including the now-known parent if applicable). The mixed three-star bound allows at most Nλ²T possibilities including every edge assigned at that step. This counts every internal edge once; no additional parallel factor is missing. Divide by the k factors to prove the assertion.

## Exact lift: remove the shift-search factor on noncollinear stars

Now K=0 initially; the further quotient is still arbitrary and is used only to partition the actual lift. Given three lifted leaves on one shore sharing a center, both ratios A_i=x_i/x_1 and B_i=y_i/y_1 are determined from the known leaf states and their named gauges (i=2,3). On the one leg involving the shared named center its gauge cancels; on the other the known leaf factors enter. Likewise δ_i=h_i−h_1 is fixed by the exact additive state differences, with orientation determined by the shore. Consequently
```
      (B_i−1)y_1 − (A_i−1)x_1 = δ_i,  i=2,3.
```
The determinant is nonzero exactly when the three actual planar raw points (x_i,y_i) are noncollinear: the two rows are their scaled coordinate differences. In that case the raw endpoints are fixed, hence all three physical IDs and center name are fixed; the first leaf and edge fix the center state. This is a true common-center multiplicity bound of ONE, including for different states of the same named leaf. A lifted dyad is simple since the first leg and left gauge fix the raw first endpoint. No shape/shift ratios need be bounded.

Any affine line other than y=x+h_0 has at most N raw points from the entire input: it meets each occupied shift line at most once (including parallel disjoint cases). Thus in the neighbors of a vertex of degree D≫N where each shift has multiplicity ≤D/2, every line contains at most max(N,D/2) incident edges. With j=0,1,2 distinct preassigned incident edges, these can be completed in Ω(D^{3−j}) ordered ways to a noncollinear triple. For j=0,1 choose up to the second point freely, then avoid its line with the first; for j=2 only the last choice is needed. A bounded list of forbidden lifted vertices and physical IDs costs O(1) at each choice, by simplicity and proper coloring.

## Modal alternative and genuinely joint certificates

Mark one most frequent incident shift at each positive-degree vertex in its own slice (ties broken arbitrarily). An edge is modal on a shore if it has this marked shift there. Consider these sufficient, possibly overlapping conclusions:

* If a positive absolute fraction of ba incidence is modal on shore s, then
```
     (D_L D_R)^{1/2} ≳ a³/N,              D_s ≳ a².
```
* If a positive absolute fraction is modal on both ends of those same edges, the stronger bounds are (D_L D_R)^{1/2}≳a³ and min(D_L,D_R)≳a².
* If neither shore has at least ba/100 modal incidence, there are the exact-lift, jointly reconstructible tree and cycle certificates below. Thus, if the single-shore modal alternative fails for both, ALL the stated certificates are forced.

For the first two estimates restrict to the designated modal edges. For example on the left name p_{u,h} vertices of additive state u and modal shift h; on the right name l_v vertices of state v. The populated exact slices (u,h) use at most these counts and v=u+h. On each apply the single-shift weighted-geometric ST and C4-free bounds from [XV](dot-ac-round-15-coherent-voltage-subdivisions.md), which count edges on the actual named lifts, not just distinct geometric incidences. Since Σp≤n_L, Σl≤n_R, the ST nonlinear terms sum to at most
```
 (Σp)^{2/3}(Σ_{u,h} l_{u+h}²)^{1/3} ≤ N^{1/3}(n_L n_R)^{2/3}.
```
The linear terms cost n_L+Nn_R. The C4 term on each slice is at most l+p sqrt(l); its sum is ≤N n_R+n_L sqrt(n_R). Integrating by Cauchy–Schwarz and the quoted 4/3 and 2 moments proves both estimates since a≫N. With both ends modal, the right count is l_{u+h,h}; each such right vertex now occurs only once, so the powers of N disappear, including in the linear terms. Transpose for the other shore.

In the last alternative discard every vertex of original slice degree below d=a/100 and every vertex having maximum shift multiplicity >half its degree. Integrated edge loss is ≤4bd plus twice the total modal edge incidence of both shores, <.08ba; the original total is ≥ba/2. Keep track of the **original** ambient neighborhood of each surviving vertex: it supplies ample noncollinear triples. Next prune within the survivors to minimum degree ≥d, losing ≤4bd again over all slices. The remaining cores have integrated edge count ≫ba. Requiring nonconcentration within the pruned cores themselves would not be justified and is not needed.

For a fixed ordered center tree on k≥2 vertices use the same parent order as before. In the cores embed it in ≫∫ e(core) d^{k−2} ways (globally distinct IDs). At each center extend its zero or one previously pinned center neighbors to a noncollinear triple using its original ambient slice neighbors, excluding all already used vertices/IDs. The preceding extension bound gives ≫d^{2k+1} possibilities. Each ordered exterior list reconstructs all centers and physical edges uniquely, inductively by the exact pin. With the prescribed root shore in either orientation,
```
 (1/b)∫ #certificates on 2k+1 exterior leaves ≳_k a^{3k}.
```

**Cyclic version.** Fix 0<η<1, a fixed finite connected simple base J with an edge, and a sufficiently large fixed even length l=l(B,m,η) (or larger). Replace every edge of J by a path of l edges; write v,e for the resulting graph H's vertex and edge counts. It has an ordering with j_i≤2 earlier neighbors at each vertex: place original branch vertices first, then order the interiors of each path successively. Sum j_i=e. At vertex i attach 3−j_i ordered exterior leaves, so **3v−e** leaves suffice. Require the whole graph to have distinct physical IDs, and every triple formed by earlier neighbors and new leaves to be physically noncollinear. Then
```
 (1/b)∫ #certificates on 3v−e exterior leaves ≳_{H,η} a^{3v−η(e−1)}.
```
Allow either orientation of H's bipartition in this cyclic count. Each inner cycle simultaneously has vanishing additive-shift and both multiplicative leg holonomies, including after removal of gauges. Neither abstract flatness nor independent marginal triple counts would furnish the listed certificates.

Proof of core supersaturation: the untruncated support of R comes from adjacent fixed-length words in at most M physical labels; all slice sizes ≤N^C for C=C(B,m). Thin lifted core edges independently with probability p=d^{-1+η}. As long as the remaining edge count in a core on n vertices is ≥pd n/4, [Tomon, Theorem 2.12](https://arxiv.org/pdf/2201.12309) supplies a rainbow copy of H for the stated lengths: average degree ≥pd/2≥n^α for a sufficiently small fixed α>0, since a≳N^{3−2ρ} and n≤N^C. Any nonempty graph at that density is large enough as N grows (simple graph). The theorem supplies a rainbow equal-length clique subdivision of growing order in the proper physical coloring. Delete only the e lifted edges of that copy and repeat; the remaining graph stays properly colored. Expected number found is at least (p e(core)−pd n/4)/e≥p e(core)/(2e). Each original core embedding survives with probability p^e. Therefore it contained Ω_H(e(core)p^{1−e}) qualifying embeddings. Append exterior legs in the original ambient slice using ≥c_H d^{3v−e} choices as above: even two earlier prescribed neighbors are always distinct physical edges in a rainbow core, so at most one forbidden line arises. For a fixed exterior list induction fixes each center and every edge to an earlier neighbor at its step; all chosen edges have now been counted. A bounded automorphism or ordering factor does not affect the inequality. The integrated core mass then proves the display.

**Scope and open gap.** The noncollinear pin is an exact-lift result, not uniform in a rank-one erasure; see the [explicit fixtures](dot-round-18-shifts-frame-obstructions.md). The true mixed-quotient tree bound pays the necessary shift-search in its local lemma. No upper bound on the joint exterior-list ambiguity beats these lower bounds for every physical configuration at arbitrarily large tested moments; nor has modal concentration itself been ruled out. No unconditional solution of Shifts or of integer sum-product follows.
