# Projective pin and jet constraints for the actual two-point conflict reservoir

**PROVEN.** This transfers the [Astra pin principle](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/605e7a0d0697427c77049e6c28ab3d9982fe3093/proofs/astra-round-15-projective-pins.md) to a non-iid law with endpoint-dependent anchor words. Do not apply an iid coset/field bound to that law. Instead both movable divisors are outside one *fixed* palette. We use the [two-point saturation theorem](dot-round-17-slopes-two-point-saturation.md) on R rows with H actual points each. Write Q also for the set of prefix slopes, q=|Q|≤s. Let E be a fixed-gain edge class with at least c_m (RH)²/s edges, ordered by direction index, and sample uniformly on E. Each ordered direction pair has probability at most P=H²/|E| ≪_m s/R². With a,c the common nonzero signed gains and b the certificate chosen separately on each edge put
```
 F_e(T) = ∏_{i∈Q}(T-r_i)^{b_i}/[(T-r)^a(T-u)^c].
```
Its degree is at most m by the cancellation of an m:m relation; F_e(0)=F_e(∞)=1 by the product and coefficient-sum relations. Each F_e is nonconstant. In fact e↦F_e is injective: the two divisor points outside Q recover the unordered row pair and hence its canonical order; the anchor exponents recover b, and two nonparallel affine lines recover both actual endpoints from b. Distinct edges need not use different b across different row pairs.

## Field test with two movable divisor points

For any proper subfield K=C(φ) of index d between 2 and 2m and any fixed nonzero rational f of degree ≤2m,
```
 Pr(F_e∈f K^×) ≪_m P [R + (q+1)²] =: ε_* ,
```
where below ε_* denotes the RHS with a sufficiently large fixed-moment constant. The R term can be omitted if d≠2 or a≠c. Constants-only cosets have probability at most 1/|E| by injectivity and the normalization.

Indeed collect in Z the **whole** fibers of φ through Q, the divisor support of f, and the branch values (for the latter take their full inverse image). More explicitly take φ^{-1}(φ(Q ∪ supp div f) ∪ branch(φ)); it has O_m(q+1) points by degree and Riemann--Hurwitz. At any endpoint outside Z the nonzero order of F_e/f forces its entire regular fiber to lie in the divisor support with the same order, if the function is pulled back. None of the companion points can then lie in Q or supp div f. The only other available point is the other endpoint. This requires d=2, both endpoints in that fiber, and a=c. The number of ordered direction pairs sharing such a fiber is at most R. Otherwise both endpoints are in Z, giving O_m((q+1)²) candidate row pairs. Their probability is bounded by the maximum row-pair atom, *not* by an independence product. At d=2 the exceptional off-Z partner is a single Möbius involution (the degree-two extension has a nontrivial automorphism); more than two distinct rational input-output pairs on it would determine that involution over Q.

## Stronger return for two independent adaptive edges

Write B=q+1, k=2m-|a|-|c|, let L_φ be the number of geometric fibers of φ wholly supported in Q (ramified fibers counted once). Set χ=1 if d=2 and a=c and 0 otherwise, and
```
 v_φ = min(H², C_m (1+L_φ)^floor(k/d))/|E|.
```
Uniformly for each such fixed field K,
```
 Pr(F_1/F_2∈K) ≪_m v_φ [1 + P {R B² + (B²+χ R)²}] .                    (1)
```
In particular if R≥s², the uniform upper bound is O_m(s²/R²). In the original R=N regime with s=O_m(N^(2ρ)), each nonresonant field (χ=0) costs only O_m(s/N²).

**Same-pair witness multiplicity.** Fix the first edge, and fix both row names of the second. Its eligible b lie in one coset modulo pullback divisors supported in Q: divide two candidates, so the two endpoints cancel. Freeze one feasible b' of weight ≤k. There are O_m(1) fibers it touches, each of size ≤d and with bounded coefficients. On each untouched fiber, a nonzero b must occupy a whole fiber inside Q, at weight cost at least d, because orders of a pullback are the common integer order times the ramification indices. Thus at most floor(k/d) such fibers are used, giving ≤C_m(1+L_φ)^floor(k/d) possible b. A fixed b and row pair determine the edge. For a coset of the first word the probability from any *specified* partner row pair is therefore ≤v_φ.

**Visible fibers, now averaged.** Ignore the exceptional union of whole fibers over φ(Q) and the branch values; it has O_m(B) points and depends on φ,Q only, not a sampled word. In every remaining (regular) fiber take the signed multiplicity vector of the two movable endpoint divisors modulo the integer span of the all-ones vector. Call a fiber visible if this class is nonzero. Equality of cosets of pullbacks implies identical sets of visible fibers for the first and second edge.
* With two visible names, each partner must place its two endpoints in these exact fibers; there are O_m(1) partner row pairs. Their probability is O_m(v_φ).
* With one visible name, the first pair has an exceptional endpoint or has both endpoints in the same regular fiber. (A single endpoint in a regular fiber cannot be invisible.) This leaves O_m(RB) initial pairs, each of mass ≤P. For any one visible name the partner has both endpoints there or one there and one exceptional, giving O_m(B) partner pairs.
* With none visible, the two endpoints are exceptional, or both fill a single regular quadratic fiber with equal gains. There are O_m(B²+χR) pairs for each draw.

Combining the three bounds proves (1); the first-draw counts use P and the fixed-coset second-draw counts use v_φ. For R≥s² use v_φ≤P≪s/R²; for χ=0, R=N, the terms P(RB²+B⁴)=o(1). This separates the actual anchor-fiber structure and the possible quadratic involution of endpoints.

## Removing resonant endpoint partners at negligible cost

In the original R=N,H=N² regime one can retain (1-o(1))|E| edges with a uniform proper-field ratio return
```
 Pr(F_1/F_2∈K) ≪_m s/N²                                                (2)
```
**including** quadratic equal-gain fields. This is one common deletion independent of the tested field. Each quadratic field corresponds to a nonidentity Möbius involution; at most two of its geometric fibers are singletons. An involution with ≥4 complete fibers in Q therefore swaps two disjoint ordinary pairs of anchor directions. Such pairs determine the involution: three distinct inputs and outputs are already specified. Hence there are at most O(q⁴) such involutions. Remove all edges whose endpoint row pair is swapped by one of them. Each involution costs at most RH² edges, so the removed fraction is O_m(s(q+1)⁴/R)=o(1).

Apply the visible-name proof with this remaining law (replace |E| and P by their new values). For every dangerous involution the χR term in the zero-visible count disappears, since all its swapped partner edges were deleted. For all other quadratic fields L_φ≤3 so v_φ≪_m1/|E|; even with the χR term their ratio bound is O_m((1+s)/|E|)≪_m s/N². All nonquadratic fields were already nonresonant. This gives (2). The deletion sacrifices the minimum-degree statement on the retained edge set; that statement holds on the original reservoir.

## Weighted pin test, and the exceptionally sharp axis

For any collection of distinct unordered off-diagonal pins (z_i,w_i) disjoint from the direction support, select one orientation per pin and one smooth formal arc of length k_i≥1 through each. Write κ_i for the collision probability of the jet F_e(z_i(t))/F_e(w_i(t)) modulo t^{k_i} for two independent *edges*. Take ε to be the maximum of 1/|E| and the supremum of the right-hand side of (1) over 2≤d≤2m. Then
```
 Σ_i k_i κ_i (κ_i-C_m ε)_+ ≤ (2m-1)² .
```
In particular for *one* arc of length k>(2m-1)² its collision probability is ≤C_m ε (by the no-birational-match argument below, not by dropping the k factor in this display). On the original R=N,H=N² reservoir ε≪_m s²/N². Thus any sufficiently long smooth jet there has effective support ≫_m (N/s)² despite the automatic original pin. On the common 1-o(1) edge restriction just constructed, one can take ε≪_m s/N² by (2), and the all-arc support bound improves to ≫_m N²/s.

For details take independent ratios G=F_1/F_2 and J=F_3/F_4. Their degrees are at most 2m. The probability of a matched jet for both is κ_i². The chance both match but do not jointly generate C(T) is ≤κ_i C_m ε: constants cost at most 1/|E| by freezing a denominator, while for a fixed nonconstant matched G there are only O_m(1) proper intermediate fields containing G, each of index 2 to 2m by Lüroth and the separable normal closure subgroup bound. Apply (1) to the independent ratio J for each such field. One should not freeze F_4 at this stage: averaging the two types of endpoint support is what gives the improvement. For any birational pair of matching ratios the two diagonal-divided pin equations have bidegrees ≤(2m-1,2m-1), no shared curve, and give local intersection multiplicity ≥k_i on the smooth arc and at its transpose. Indeed the arc evaluation maps the local ring onto the k_i-term truncation, and no diagonal component survives in characteristic zero. Summing over distinct support pairs costs at most 2(2m-1)² by Bézout. This proves both estimates, including the per-arc cutoff.

On the special coordinate axis (z,w)=(t,∞), equality modulo t^{2m} of two edge words already forces equality as rational functions. Their normalized numerator/denominator combinations of degrees ≤m have a cross-difference of degree ≤2m-1 since their value is 1 at infinity, and the denominators are nonzero at zero. Injectivity gives **exactly** κ=1/|E|, or effective support |E|≫_m (RH)²/s. The same applies after inversion of the axis at infinity since their values at zero coincide. In particular these formal jets encode the entire chosen physical edge, not just its slope pair. This is a finite exact encoding assertion, not a cheap probe granted by the geometry of the original points.

**Limit.** These bounds concern the high-entropy anchored defects forced by failure. We do not obtain a second cheap pin/jet for this same edge law, or a contradiction to failure of an iid law on the original labels. In particular the distinguished pin may remain automatic.