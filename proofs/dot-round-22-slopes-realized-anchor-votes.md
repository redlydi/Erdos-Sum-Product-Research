# A single realized source anchor votes for every hidden physical record

**Ordinary proof, unrestricted inverse only.** This strengthens the independent source-packet localization in [recursive paid packets](dot-round-22-slopes-recursive-paid-packets.md). The predicate tests the actual hidden *point*, not mere membership of its row direction in an existential menu. For each training packet there is one revealed source list, with its one genuine signed sum as the common center for **all** hidden positions. A fresh independent choice of alternatives in these same source rows has a quantified probability of producing a nonzero usable displacement. The source list has no anchored heredity assumption. This does not resolve full Slopes.

Let p=2m, H=N², ρ=1/300000; the original uniform physical energy is at least N^{-ρp}. Fix 0<b<2−5ρ, θ=N^{-b}, q=floor(ρp/b)≥1, L≥1 with h=p−Lq>0. Constants may depend on the fixed parameters. For fixed N all input clouds and the predicates below are known.

### Enough nearly uniform actual records for a point predicate

Write U for the original uniform law on n=NH records. Among all nonempty subsets of **records** V maximize ||hat{U restricted to V}||_p/(|V|/n)^{1/2}. As in the row version, |V|≥nN^{-2ρ}. Its normalized uniform law ν has Fourier norm d_0≥N^{-ρ}, and ||hat{ν restricted to D}||_p≤d_0(|D|/|V|)^{1/2} for every D⊂V. Discard entire rows with fewer than N^{2−5ρ} V-records: this removes fraction δ≤N^{-3ρ} of V. Let V' be what remains, μ its normalized uniform law, d=||hat μ||_p, E=d^p. Minkowski and the discarded mass bound give d≥(d_0−δ)/(1−δ)≥(1−o(1))N^{-ρ}. For D⊂V', using the pre-trim inequality and |V'|=(1−δ)|V| gives
```
 ||hat μ_D||_p ≤(1+o(1))d (|D|/|V'|)^{1/2}.
```
No equal-row sampling on V' is claimed. Its H_r retained physical points in row r satisfy N^{2−5ρ}≤H_r≤N². A μ-record samples r with probability H_r/|V'| and then a uniform actual point in it. All ensuing statements concern the signed μ-collision on this explicitly derived large physical restriction of the original counterconfiguration.

### The anchored predictor and its single common center

Expose L disjoint random groups G_j of q slots and their actual records. Before conditioning on collision these are independent training samples, with the original signs specified by the slot positions. For a nonempty sublist B⊂G_j let
```
 z_B = Σ_{i∈B} σ_i P_i,
 Z'_B = Σ_{i∈B} σ_i P'_i,
```
where P_i are the actually revealed planar points and P'_i are fresh independent uniform alternatives on their original retained rows (the latter are integrated out). The single center z_B and the law of Z'_B are computable from this reveal, not from any hidden record. Write C_r for the retained cloud of row r. Accept a candidate physical record P∈C_r in D_B if for at least one sign σ∈{−1,+1},
```
 Pr[ Z'_B−z_B ∈ σ(P−(C_r without P)) ] > (H_r θ−1) θ^{|B|}.      (1)
```
The sign can instead be tested at each target's actual position; the displayed common set accepts either. Removing P excludes the zero displacement, and H_r θ tends uniformly to infinity by b<2−5ρ.

With probability at least a constant c>0 under the true μ-collision and the random reveal, **one** choice B_j⊂G_j for every group has all the following consequences, with A=∩_j D_{B_j}:

* Every one of the h hidden **actual records** belongs to A. In (1) its own original sign works at every packet. In particular every admitted displacement connects the very same hidden record to a genuine different point of its own row, not just some unknown pair on its row. The anchors z_{B_j} do not vary with target.
* At the residual fixed by the revealed records (both signed planar coordinates and exact slope product) there are ≥c' E |V'|^h signed physical completions entirely in A. The norm and density satisfy
```
 ||hat μ_A||_p ≥ (c'E)^{1/h},
 |A|/|V'| ≥ c'' d^{2Lq/h} ≥ N^{-2ρ Lq/h−o(1)}.                  (2)
```
Thus the weighted predicate holds on one dense subset of records, not only on a large set of names with unrelated witnesses.

**Proof.** On the realized signed word call a nonempty slot set B light if its specific anchored probability Pr[Z'_B=z_B]≤θ^{|B|}. This test is imposed *only on B itself* with the actual signs. Given all rows and the point draws outside B, balance on this same word demands one particular residual on B. The unconditional probability of the joint collision and B being light is therefore ≤θ^{|B|}: if that residual atom is larger, no successful B filling is light; if smaller, their total probability is at most θ^{|B|}. The additional product condition can only lower this. Union over the bounded menu of subsets. Under true collision all light subsets have size ≤q with probability 1−o(1), since b(q+1)>ρp. Every singleton is light for large N because 1/H_r≤θ.

On this event choose a nonempty inclusion-maximal light B among the remaining slots. For every other remaining slot i, B∪{i} is not light, irrespective of any smaller subsets. The exact conditional-on-row identity at the realized target gives
```
 Σ_{Y∈C_{r_i}} Pr[Z'_B=z_B+σ_i(P_i−Y)] > H_{r_i} θ^{|B|+1}.
```
The Y=P_i summand is ≤θ^{|B|}; all the other displacements are distinct. Subtracting proves (1) for the actual P_i. In particular this is a *single* common signed list B and a single source anchor, not a possibly varying violating subset per target. No step requires that light sets form a hereditary system. Remove B and repeat L times. The chosen lists are disjoint, each has size at most q, and all final remaining records pass every chosen predicate. All these unknown lists are used to prove existence, not supplied gratis: a random partition into q-slot exposure packets has constant positive probability of containing each selected list in its assigned packet. The predictor enumerates at most 2^{Lq} computable choices. If desired enforce distinct row names among all slots with loss o(1): under conditional collision any pair of names agrees with probability at most d^{-2} max_r H_r/|V'|=o(1), by freezing the two records and Fourier Hölder on the remaining p−2 slots.

Conditional on the exposed records in the iid prior, the probability of collision with the h hidden slots in A is precisely its normalized number W of valid residual completions. A candidate with W<c'E contributes at most c' to true collision success probability; union over at most 2^{Lq} candidates and choose c' sufficiently small. Hence a successful high-W candidate occurs with positive probability. Since W≤||hat μ_A||_p^h by Fourier inversion, (2) follows. This argument selects candidates using only a bounded menu and does not presume access to their hidden witnesses.

**A check on what the voting estimate buys.** For a fixed successful B of size t, a nonzero sampled Z'_B−z_B determines at most one occurring slope. The weighted voting test therefore bounds the number of row names with ANY accepted physical point by 1/[(min_r H_r θ−1) θ^t]. For b=1 this has order at most N^{t−1+5ρ}. At arbitrary m one may still have t comparable to ρp, and this elementary cap then need not beat the N available directions. No multiplication of planar payments across the L computations of (1) is justified. Equation (2), and not formal multiplication of these voting probabilities, is the actual common residual estimate. No new Lean certification or external full-theorem input.
