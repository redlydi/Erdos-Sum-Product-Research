# Locally bounded signed row sums force simultaneous physical frames

> **Recovery status (2026-12-18):** Completed author manuscript from Round XX, preserved after the agent-preview limit interrupted the round. The claims below are the author's proof claims; independent review of the full manuscript is still pending. Do not treat this note as a certified proof of AC or ES.


**PROVEN inverse, not an unrestricted Slopes proof.** Write H=N², ρ=1/300000 and m fixed, with all-law failure meaning E_m≥N^(-2ρm) on every iid law on the actual physical labels. Below every translated sum is a sum of actual points, not a row-direction reconstruction. This complements [Dot2's greedy carrier](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/3b88faba3afd60ddc423fe52c34232943f6fff6/proofs/dot2-slopes-greedy-carrier-transfer.md): it exchanges a single short source list with prescribed multiplicative target for many row-disjoint universal palettes which work for the SAME point frames in every exterior row. A particular list inside a palette may depend on the frame; no common numerical product is asserted.

Fix 0≤η<λ<2 with β=λ−η>ρ. Use D=ceil(N^λ) points on a chosen row and integer Q=max(1,floor(N^η)). Put k=floor(2ρm/β)+1 (so 1≤k≤2m). Say a family of selected D-point subsets on different rows is admissible if for every 1≤d≤k distinct rows in it and every choice of d signs, the signed Cartesian sum of their selected sets has maximum representation multiplicity ≤Q^d. This definition concerns one point per distinct row, not differences within a row. Checking all signs is important when Q>1.

### 1. Uniform cap from the actual iid physical law

If there are T selected rows, sample one uniformly and then one of its D physical points uniformly. Fix a signed 2m-row-index word with d distinct row names. Choose min(d,k) distinct names and retain one actual draw on each; freeze all other draws. The conditional additive balance asks for one prescribed signed Cartesian sum, hence has probability at most (Q/D)^min(d,k). The product equation may only decrease this bound; even when a row occurs with both signs, we freeze coordinates, not row names sampled anew. There are ≤C_m T^d words of any given d. In particular
```
 E_m ≤ C_m Σ_{1≤d≤k} T^(d−2m) (Q/D)^d + (Q/D)^k, 
```
where the last term accounts for the whole mass with d>k (it can be omitted if k=2m). For T≥N^ρ every summand with d≤k is ≤N^(-2ρm−d(β−ρ)) because d≤2m. The last term is o(N^(-2ρm)) by βk>2ρm. Therefore T<N^ρ for all sufficiently large N. If the bound forbids even an unconditionally admissible family then that parameter choice is an outright contradiction to failure; subsequent inverse assertions can be read under failure. No estimate on moments of an artificial non-iid law was used.

### 2. Maximal palettes force large translated blocks

Choose a maximal admissible family P allowing **all possible D-subsets** of unchosen rows (fix the chosen sets when extending). It has <N^ρ rows. For an exterior row and any D-subset U of its H actual points, adding U violates admissibility. A violating list must use U and u≤k−1 old distinct source rows, with some signs and a target t whose representation count is >Q^(u+1). The u-source signed representation count is ≤Q^u for any fixed point of U (the empty sum has multiplicity one). Hence >Q different points of U lie in a **single translate of a single signed Cartesian sum of those u fixed source row sets**. Reversing all source signs, if needed, absorbs the sign of U. In particular differences of two points of that block are actual oriented sums of secants from these same u rows, allowing zero differences. The common translate per entire block is stronger than such a pairwise statement.

Repeat greedily on the as-yet unchosen rows, for J=floor(N^(1−ρ)/2) palettes. Maximality is on the population remaining at the start of each palette. Their sources are row-disjoint and at least N/2 rows remain outside the combined sources. The preceding assertion holds in **each** palette on **every** one of those rows and **every** D-subset. The conclusion also holds if one stops after fewer palettes.

### 3. One and the same large physical frame on polynomially many palettes

Call an h-subset of a fixed exterior row certified by P if it lies in one translate of one signed sum of <k source rows from P. For 2≤h≤Q+1 take
```
 θ_h = binom(Q+1,h)/binom(D,h).
```
For any X of at least D actual points on the row, the fraction of all its h-subsets certified by a particular palette is ≥θ_h: a uniformly sampled D-subset of X contains at least binom(Q+1,h) certified h-subsets. Double-counting proves the claim without any independence between palettes or within a frame. Thus in every such X there is an h-frame with certification on at least ceil(Jθ_h) distinct palettes. In fact at least a θ_h/2 fraction of h-subsets in X have ≥Jθ_h/2 certificates, by averaging their counts bounded by J. Repeatedly remove one h-frame at threshold ceil(Jθ_h); the leftover is <D, so these pairwise point-disjoint frames cover all but <D points of EACH exterior row. For fixed h, η>0 and βh<1−ρ, each selected frame recurs on ≫N^(1−ρ−βh) disjoint palettes. Example: β=2ρ and any fixed integer h<(1−ρ)/(2ρ), choosing η>0 and λ=η+β<2. The threshold k and the length h need not be equal.

When Q=1 the graph of certified actual secants on each row has independence number <D, independently for every palette. On any 2D-subset, Turán (or the greedy independence lower bound) gives density at least 1/(2D) in each graph. Thus the graph of edges certified by ≥J/(2D) palettes has independence number <2D, and has a matching leaving <2D points unmatched. This sharper Q=1 pair threshold is significant when λ<1−ρ. A maximal independent set of this last graph also gives <2D actual centers: every outside row point has a multiply certified difference from one of those centers. This uses only equality of actual differences, not rational height approximations.

**Boundary.** The law of these frames is not the fixed saturated edge-and-certificate law of [XIX](dot-round-19-slopes-quadratic-physical-incidence.md). No low competing jet on that law is proved. A common frame has separately chosen translates, source lists, signs, and physical representations on the various palettes. In particular none of the argument produces a single signed source product shared between those lists, an arithmetic restriction on the directions compatible with all frames, or a full independent proof.
