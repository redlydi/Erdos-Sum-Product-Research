# Round X: Uniform finite-size area and short-word palette capture

**PROVEN downstream reduction, not a proof of the required arithmetic hypothesis.** This strengthens the prior [finite collision-profile mass theorem](dot-ac-finite-collision-profile-mass.md), which passed through individual fixed-moment liminfs. Let δ∈(0,1), λ=δ/16, D=ceil(4/δ)+1, B=ceil(8/δ). For each size M and m≥1 set g_(bnd,M)(m)=inf_C[−log₂(min_ν E_m(ν))/(m log₂ M)] over the two original configuration types.

If A is any finite sufficiently large simultaneous counterexample of size n, put L=log₂n,N=floor(n^(3λ)). For 2/3<a≤1 put q_N(m)=max_(ceil(N^a)≤M≤N) (log₂M/log₂N) g_(B,M)(m). More generally use any a∈(0,1] and integer bnd with 3λ a bnd>1 (such as ceil(B/a)). Then
`
 ∑_(t≥0) (q_N(2^t)−3073D/(λL))_+ ≤896D/λ,
 limsup_bad ∑_(t≥0) q_N(2^t) ≤896D/λ+36876D.
`
The second assertion considers any sequence of arbitrarily large bad n. A liminf over N of the *whole finite-size profile sum* strictly exceeding the latter constant excludes bad sequences; the witness moment and the good cardinality inside each window can vary with N. This is not a sum of individual fixed-moment liminfs. Mass escaping to growing moments is included. No available universal arithmetic estimate is shown to meet the criterion.

Using the iid entropy profiles in the prior note, β_i=(b_i^++b_i^×)/L and d_i=β_i−β_(i−1) obey 0≤i d_i≤β_i and ∑_t β_(2^t)/2^t≤4 on each finite A, with no limit passage. For i with d_i<λ/64 set γ=32(d_i+16/L), so γ<3λ/4 and γL≥512 for large L. The previous noise proof works uniformly in i: choose a history of i−1 independent pairs with conditional entropy sum ≤4β_(i−1)L and average current divergence sum ≤4d_i L. Keep at least half the edges with divergence sum ≤8d_i L. Retain the noise atoms of mass ≥2^(−8H(Q)), discarding ≤1/8; integer multiplicities floor(ceil(2^(8H(Q)))Q(x)) there are ≥half the unrounded weights. Exact set lift gives at least half the truncated overlap. Because the complete current pair is independent of past, the original translated noise is exactly its conditional law at each kept edge. Atoms with likelihood ratio >n^γ against the output reference carry mass ≤(8d_i L+1)/(γL)≤1/4. Intersection leaves mass ≥5/8; the Cauchy–Schwarz grouping with these submeasures has off-diagonal term ≤2q² n^(−γ), diagonal term ≤q n^γ. Since n^γ≥2^512, its independent sets have size ≤8n^γ≤n^λ with uniform slack. The two-move auxiliary sets have size ≤4n^(64β_(i−1)). The construction includes H=0. At least n²/2 edges survive.

All finite pruning and walk cutoffs depend only on δ and the group bound n^λ, not i,m or auxiliary set size. The original Slopes/Shifts construction retains the same N, B, k=D−1. It yields return probabilities p≥n^(−6Dγ) on set W of cardinality ≤(4n^(64β_(i−1)))^D. The finite trace lemma applies at every m, even growing. Thin this very configuration to any M∈[N^a,N] by retaining M rows and M² actual pairs per slope or bM² per shifted row with their assigned centers. Since b≤n≤M^bnd for large n, all subconfigurations are admissible, even with bnd=B if a>2/3. Their laws are laws on the full witness. Taking m=i and log₂N≥2λL therefore gives
`
 q_N(i)≤(192D/λ)(d_i+16/L)+(32D/λ)β_(i−1)/i+D/(λLi)
      ≤ (224D/λ)β_i/i+3073D/(λL).
`
For expensive i, d_i≥λ/64, instead q_N≤3 because Slopes has M³ labels and permutation/diagonal mass gives E_i≥M^(−3i), while (224D/λ)β_i/i≥3.5D. Sum centered positive parts to get the first bound.

For uncentered sum put T=ceil(4 log₂N). Every Slopes m-fold aggregate is described by one of ≤(m+1)^(M³) label-count vectors. Thus q_N(2^t)≤N³(t+1)/(2^t log₂N) and Σ_(t≥T) q_N=O(N^−1). The first T terms cost at most T·3073D/(λL)=36876D+o(1), since log₂N≤3λL. All cardinalities are finite even when i or m grows. This is a finite combinatorial implication, not a practical computation.

## A full actual pruning configuration with subexponential pivots and word length

Set L₀=log₂N, T=ceil sqrt(L₀). Since the entropy budget is ≤4, some t∈[T,2T) has β_i/i≤4/T, i=2^t; hence d_i≤4/T is cheap. One actual witness from this SAME prefix satisfies p≥n^(−O_δ(1/T)), |W|≤n^(O_δ(i/T)) and so −log_N e_i/i≤O_δ(1/T). Let P be any B_i palette (equal i-term group words only by permutation) within that witness. Its uniform law gives e_i≤i!/|P|^i, whence log₂|P|≤log₂i+O_δ(L₀/T)=O_δ(sqrt L₀). In particular affine-independent labels form such palettes, so the entire actual physical witness has affine rank at most 2^(O_δ(sqrt(log N))). This is not the minimum rank across arbitrary configs, which can be constant (e.g. power slopes).

Take a maximal B_i palette. Any outside label when added creates a nontrivial equality of i-term words, whose new-label multiplicities must be unequal (otherwise cancel and pad by an old label, contradicting B_i). Thus for an old pivot p₀, every outside x satisfies k(x−p₀)=∑_(p∈P) n_p(p−p₀) with 1≤|k|≤i and ∑|n_p|≤2i, in additive notation for the mixed label group. The resulting bounded word lengths and pivot count are both 2^(O_δ(sqrt(log N))) at the SAME growing moment i. This is a subexponential compression of the full actual configuration, not merely a star or surrogate. No small ordinary rational height or sufficiently tiny rank to apply existing unconditional number-theoretic estimates is inferred.
