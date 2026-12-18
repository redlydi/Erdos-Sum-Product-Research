# Round XXVII Slopes audit

Source: `origin/research/sum-product-investigation` at `5bcaebec638311619b5f84b8d6dc84e74f51c677` (read-only). This branch does not modify that line. Every identity below that is marked proved was rechecked with exact `fractions.Fraction` or sympy arithmetic in `scripts/slopes_extraction_barriers.py` (18 checks, ledger in `results/slopes-barrier-ledger.json`). Nothing here is a Lean certificate, and nothing here proves truncated Vojta, Goel’s geometric induction, or weak Bombieri–Lang.

Rho is `1/300000` throughout.

## Verdict

**Shifts-(AC) is not re-opened.** The status note at this head discharges physical Shifts only together with auxiliary truncated Vojta and the rank-free reading of Goel, Corollary 4.5, Lemmas 5.2–5.3, and §5.4 Steps 1–5. That geometry is **BORROWED**. This audit does not re-prove it.

**Slopes-(AC) is OPEN. Full rational (AC) is OPEN.** Round XXVII proves several conditional incidence bounds and three sharp negative statements about routes that do not extract a packet. It does not produce, from an all-law Slopes failure, any of the three objects that those bounds would forbid:

1. a bounded-format high-rank nonformal determinant packet;
2. a projected or algebraic word gap on enough rows;
3. an economical projective or cofactor menu.

The late addendum `dot-round-27-slopes-algebraic-observable-gaps.md` was pending an independent audit. The exponent arithmetic, the eliminant, and the degree growth check out. The note does not extract an observable, does not improve the projected-gap threshold, and still depends on the borrowed unit-equation bound (U). It is not a Slopes theorem.

## Shifts, one label

| Claim | Label |
| --- | --- |
| Weighted physical restriction and `E_m(U) ≤ N^{-1-2m+o(1)}` for the uniform Shifts law | **BORROWED** auxiliary input. The status note records an internal audit of the deduction. This branch does not repeat it and does not remove the Vojta–Goel hypothesis. |
| Full original (AC), both configurations, with no auxiliary preprint | **OPEN**. Slopes is the missing half. |

## Toric pattern counts

Manuscript: `proofs/dot-round-27-slopes-toric-pattern-counts.md`. Conditional on (U).

**§1, every-law dual.** If every probability law on the slope set has `L^{2m}` Fourier norm at least `N^{-ρ}`, the convex hull of the character functions stays at least that far from zero, and one dual meets every slope. The quantifier is necessary. The three rational vectors `(2,0)`, `(-1,1)`, `(-1,-1)` average to `0`, so no linear functional is positive on all three. Dropping “every law” is **REFUTED** by that example. The half-plane triple `(1,0)`, `(1,1)`, `(1,-1)` does admit the dual `(1,0)`, with every tested convex combination pairing at least `1`. **PROVEN INDEPENDENTLY** as a separation fact. Hermitianization is the same real-part projection used for Shifts; it is not re-expanded here.

**§1, monomial fibers.** After freezing a corank set of coordinates, a full-rank monomial system has at most one positive rational completion. Witness: `x^2 y = 6z`, `x y^2 = 12`, `z=3` gives the only candidate `(x,y)=(3,2)`, and `z=3/2` has no rational cube root. The repeated equation `x/y=2`, `x^2/y^2=4` leaves the ray `(2,1)`, `(4,2)`. **PROVEN INDEPENDENTLY.** The passage from that count to `|S| ≪ N^{k-d+2ρ(d-d_0)+2η}` multiplies in (U) and is **BORROWED**.

**§1, weaker `q ≤ k/2` bound.** Directions through the origin in `Q^q` number at least `q`, and each nonzero direction class has at least two slots, so `q ≤ k/2`. When `β > 2ρ`, the ratio `N^{2ρ}/s` is smaller than `1` and the upper bound is worst at the smallest rank `d=k/2`. When `β ≤ 2ρ` the large-rank end is worse, so the writeup’s “weaker bound” is false in that range. **REMAINING RESTRICTIONS & QUANTIFIERS:** `β > 2ρ` is required for that comparison. Both directions were checked with `ρ = 1/300000` and with `β = ρ`.

**§2, additive moments.** A two-term minimal block of positive rationals is one value with opposite signs. Same-sign pairs do not cancel. The block `1+3-4` is minimal of size `3`. For every block size `b ≥ 3`, the excess `(b-1)(1-2ρ) - b/2` is at least `1/2 - 4ρ > 0` because `ρ < 1/8`. **PROVEN INDEPENDENTLY.** The conclusion that a hypothetical failure has `E^+_ℓ(U_R) = (ℓ!+o(1)) N^{-ℓ}` still needs (U) to kill non-permutation patterns. That asymptotic is **BORROWED**.

**§3, dissociation sampling.** With `p = N^{-2ρ-ε}`, a packet with `k-1` pivots contributes `N^{-ε(k-1)}`, which is at most `N^{-ε}`. Checked for `k = 2..7` and `ε = 1/10`. **PROVEN INDEPENDENTLY** as exponent arithmetic. The resulting partition of a failing alphabet into `O(N^{2ρ+2ε})` bounded-coefficient dissociated pieces is **BORROWED** with (U).

**§4, the obstruction the manuscript already states.** A fixed-format theorem does not see a relation whose shortest witness is longer than the format. **PROVEN INDEPENDENTLY** by an explicit family, recorded under barrier 1 below. Extraction of a bounded high-rank packet from a failing supplier book is **OPEN**.

## Projected secant gaps

Manuscript: `proofs/dot-round-27-slopes-projected-gap-rigidity.md`. Conditional on (U) and on the toric count.

**Transverse ratio.** On the line `y = r x + t`, a zero-sum coefficient word in two independent rational linear forms has ratio `(u' + v' r)/(u + v r)`. Forty random rational trials with exact `Fraction` matched this value. If the two forms are dependent, the ratio can ignore `r`: horizontal forms `(1,0)` and `(2,0)` give the constant `2`. If `u v' - v u' ≠ 0`, the Möbius map is injective on every rational away from the pole (checked on all `r` with height at most `8` in numerator and denominator `≤ 5`). **PROVEN INDEPENDENTLY.** The tensor lower bound `E^+_m(f_* U_A) ≥ N^{-2 j ρ m}` uses the all-law physical dual and is part of the conditional theorem; the identity it is applied to is not borrowed.

**Reciprocal poles, with a sign lock the note does not spell out.** For `c ≠ 0` and `r_i r_j = c^2`, the rational functions

```text
1/(r_i T^p - c) + T^p / (r_j - c T^p)  =  -1/c
```

for `p = 1,2,3`, with `c=3`, `r_i=5`. The difference of those two terms is not constant. Identical weights cancel if and only if the signs are opposite, and then the sum is `0`. Unequal absolute weights (`p=1` against `q=2`) stay nonconstant. So the monomial alternatives `r_j = r_i` and `r_i r_j = c^2` are right, and each is available only for one sign pattern. Signs are part of the fixed block pattern, so the `O(1)` pattern factor absorbs the lock. **PROVEN INDEPENDENTLY.** **REMAINING RESTRICTIONS & QUANTIFIERS:** the note’s sentence that does not mention signs is incomplete, not false.

**The exponent `max(2j, 2 + 3j/2) ρ` is sharp for this accounting.** For `j=2`, pairs saturate at `4ρ = 1/75000` and two blocks of size `3` saturate at `5ρ = 1/60000`. Replacing `5ρ` by `4ρ` leaves a shortfall of `4ρ = 1/75000` on the double-triple pattern, which is not enough to beat the physical lower bound. **PROVEN INDEPENDENTLY** as a limitation of the method. The conditional multiplicity bound `< N^{5ρ+ε}` is **BORROWED** with (U). For `j=2` the published `5ρ+ε` is exactly this maximum.

**What geometry alone does.** Two lemmas, both unconditional.

*Pair existence.* Any two secants on distinct rational slopes `r ≠ s`, with nonzero differences `δ, ε`, determine

```text
u = -r δ + s ε,   v = δ - ε,   h = ε (s - r) δ ≠ 0,
```

and both secants realize `u Δx + v Δy = h`.

*Triple obstruction.* For slopes `1 ≤ r < s < t` and steps `T^r, T^s, T^t` with integer `T ≥ 2`, every triple of nonzero integer multiples `a T^r`, `b T^s`, `c T^t` has

```text
det = (r-t) a c T^{r+t} + (s-r) a b T^{r+s} + (t-s) b c T^{s+t}.
```

The leading coefficient `(t-s) b c` is nonzero, so the only solution of the gap system is `u = v = 0`. Both orientations were included in the random identity checks.

Consequences, checked for `N = 2,3,4` with `N^2` points on each line, globally distinct positive `x` and `y`, and intercepts `M^j`:

- Equal step: the horizontal gap `u=1`, `v=0`, `h=1` lies on all `N` rows.
- Lacunary step `T = N^2`: maximum multiplicity of a nonzero rational projected gap is exactly `2`. One explicit pair for `N=4` is `u=496`, `v=-240`, `h=4096`, and row `3` does not realize it. Difference sets of distinct rows are disjoint, so there is also no shared horizontal gap.

`N^{5ρ+ε}` tends to infinity, so multiplicity `2` never meets the conditional threshold. Multiplicity `N` exceeds it. Geometry can do either, and the failure hypothesis is what would have to choose. **PROVEN INDEPENDENTLY.** Forcing a rich gap out of all-law failure is **OPEN**. The manuscript’s own remaining-gap paragraph is correct; the families above are the concrete versions.

## Algebraic observable gaps (the pending addendum)

Manuscript: `proofs/dot-round-27-slopes-algebraic-observable-gaps.md`. The head’s status line says independent audit was pending. This is that audit. The note is not used in the main Round XXVII theorems, and it should stay that way.

**Eliminant.** For `Y_1 - Y_2 = B` on the models `Y^D = X^2 + 1` (`D=2,3`) and `Y^4 = X^3 + X + 1`, the resultant in the two ordinates is not the zero polynomial. Total degrees are `4`, `9`, and `16`. On the hyperbola, the eliminant at `B=0` vanishes at `(X_1,X_2)=(0,0)` and not at `(0,1)`. **PROVEN INDEPENDENTLY.** **REMAINING RESTRICTIONS & QUANTIFIERS:** there is no uniformity in degree. A format fed to (U) gets worse as `D` grows, exactly as the note warns.

**`U = -X F_X / F_Y` is nonconstant** on `Y^2 = X^2+1`, `Y^3 = X^2+1`, and `Y^2 = X^3+1`. **PROVEN INDEPENDENTLY.** If `U` were a nonzero constant, `Y` would be logarithmic.

**Slot inequality (A)’s exponent.** For every pattern of constants, pairs, and parts of size at least `3`, with `k ≤ 8`, and for `ρ ∈ {1/300000, 1/20, 1/9}` and `β/ρ ∈ {5/2, 4, 8, 20}` above `2`, the saved exponent is at least `k min(β/2, 2(β-2ρ)/3)`. **PROVEN INDEPENDENTLY** by exhaustive enumeration. This is the same threshold as the projected-gap count: `β > max(2j, 2+3j/2) ρ`. The addendum does not improve that threshold.

**Non-rational branches.** The only rational point of `Y = 1 + √2 X` is `(0,1)`, the intersection with the conjugate line. **PROVEN INDEPENDENTLY** for this curve. The note’s Bézout claim for a higher-degree absolutely irreducible component defined over a larger field is the same intersection idea and was not given a separate computational certificate. It is not refuted.

**Class-sum constancy.** The Euler-operator and Newton–Puiseux step (a nonconstant algebraic series retains a nonzero leading coefficient under `T d/dT`) is the standard characteristic-zero argument and fits the note’s writeup. It was not expanded into a Puiseux certificate in code. **REMAINING RESTRICTIONS & QUANTIFIERS** on the audit: that step is accepted as classical, not re-certified termwise.

**Main inequality (A).** **BORROWED** through (U), with the eliminant and the exponent arithmetic proved above. It is a forbidden incidence for one common rational linear output on the same records. It is not an extraction. A row-dependent choice of coefficients is outside the claim; the note already says the coefficients must be common.

**Audit disposition.** No false identity was found in the checked steps. The addendum stays out of the proved column. It does not move Slopes-(AC).

## Mixed-character obstruction

Manuscript: `proofs/dot-round-27-slopes-mixed-character-obstruction.md`.

**Statement, proved here.** Let `F` be a rational function on `(G_a^2 × G_m)^L`. Suppose that whenever two ordered words of length `m ≥ 2` have the same group product, the products of the values of `F` agree, on a Zariski-open set of the collision variety. Then `F = c ∏_i r_i^{e_i}` with `c ≠ 0` and `e_i ∈ Z`.

The words `(x, yu)` and `(xu, y)` have the same product, so `F(x) F(yu) = F(xu) F(y)` as rational functions. Hence `F(xu) = F(x) K(u)`. At the identity, `F = F(e) K`, unless `F` vanishes identically. The cocycle `K(uv)=K(u)K(v)` is a rational homomorphism to `G_m`.

A rational homomorphism `c` of `G_a` satisfies `c(t+1)=c(1) c(t)`. Leading coefficients force `c(1)=1`, so `c` is periodic, hence constant, hence `c ≡ 1`. A rational homomorphism of `G_m` has no finite nonzero zero or pole (a generic translate would create infinitely many), so it is `c z^e`, and the cocycle forces `c=1`. A homomorphism of a product is the product of the factor homomorphisms. The additive coordinates contribute nothing.

**Code witness.** The identity holds on random rational points for `r`, `r^3`, and `1/r`. It fails on the explicit points `x=(0,0,1)`, `y=(1,2,3)`, `u=(4,5,2)` for the `x`-coordinate (`24` against `28`), the `y`-coordinate (`30` against `40`), `r x` (`36` against `60`), and `y - r x` (`0` against `3`). The two points `(1,4,5)` and `(9,7,5)` have the same slope monomials and different abscissae. A one-point configuration has no nontrivial collision, so a finite sample can miss the identity. **PROVEN INDEPENDENTLY.**

**REMAINING RESTRICTIONS & QUANTIFIERS.** This bans a universal rational lift, not a map defined only on a thin set of physical paths, not an exponential of an additive lattice, and not a determinant constraint. The note says this. A Shifts-style walk that recovers endpoints cannot be copied onto Slopes by a rational function of the whole mixed group. Whether some path-restricted map still injects into a unit equation is **OPEN**.

## Kummer blocks and cofactor menus

Manuscripts: `dot-round-27-slopes-kummer-blocks.md`, with the exponent check against `dot-round-27-slopes-projective-cofactor-decoding.md`.

**Jacobian inequality.** If `a > 0` and `a+b` is a positive multiple of `h`, then `a+b ≥ h` and

```text
h(a-1) - ((h-1)a - b) = a+b-h ≥ 0.
```

Checked on `1884` triples with `h < 18` and `a,b < 24`. The averaged coefficient `(h-2)/l - 1` is zero at `l = h-2` and positive for smaller `l`. **PROVEN INDEPENDENTLY.** This is why the writeup stops at `k < h-2`. The canonical-bundle and resolution language around that inequality was not re-derived. **REMAINING RESTRICTIONS & QUANTIFIERS** on the geometric packaging, not on the numerical inequality.

**Uniform point bound.** **BORROWED** (weak Bombieri–Lang, via Abramovich–Voloch as cited). Not an unconditional theorem.

**Product identity.** For `r_{b i} = s_b (z_b + λ_{b i})` with the two sample shapes `(0,1,3,7)` and `(0,1,2,9)`, scales `2` and `3/5`, and parameters `1/7` and `4`, the product of the block polynomials times `(∏ s_b)^h` equals the product of the slopes. **PROVEN INDEPENDENTLY.**

**The hypothesis `k < h-2` cannot be dropped.** For `k = h = 4` and `f(T)=T(T-1)(T-2)(T-3)`, every `z ∈ {4,5,...,11}` gives `∏_{i=1}^4 f(z) = f(z)^4 ∈ 1 · (Q^×)^4`, and `f(z) ≠ 0`. The same pattern is infinite. **REFUTED:** a uniform bound without `k < h-2`. The stated theorem keeps the hypothesis, so the theorem is not refuted.

**Positive roots.** In `Q_{>0}`, `s^h = q` has at most one solution. The note’s “at most `h` possibilities” is true and loose for a positive alphabet. **REMAINING RESTRICTIONS & QUANTIFIERS.** The `O(N^{k-1})` word count is unchanged. That count, given the borrowed `O_{h,k}(1)` bound on `z`, is then elementary. **BORROWED** at the Lang step.

**Menu exponents.** With `Q = N^2` and at most `Q^{j-2}` planar fillings, `O(H) N^{k-1}` words produce conditional mass `O(H) N^{-(1-2σ)j + k - 5}` after dividing by a terminal of mass at least `N^{-2σ j}`. An affine menu with `O(1)` words per shape produces the cofactor note’s exponent `-(1-2σ)j - 4`. A projective factor `N` changes `-4` to `-3`. All three polynomial identities expand to zero. **PROVEN INDEPENDENTLY** as algebra. The input bounds on words per shape are **BORROWED**.

**Shapes are not a bounded menu.** Increasing `4`-tuples from `{1,...,N}`, normalized by the first two entries to `(0,1)`, give `1, 4, 10, 19, 34, 52, 79` distinct shapes for `N = 4,...,10`. **PROVEN INDEPENDENTLY.** An unextracted menu of all realized shapes is large enough that the conditional-mass bound need not go to zero. Finding a small menu inside a failing positive terminal is **OPEN**.

## The three extraction barriers

### 1. High-rank determinant packets

**OPEN** as an extraction. **PROVEN INDEPENDENTLY** as an obstruction to pretending the extraction is free.

Take six primes `2,3,5,7,11,13` and the seven positive rationals consisting of those primes and their product. The `7 × 6` valuation matrix has rank `6`. Every subset of size at most `6` has valuation rank equal to its size, so it satisfies no nontrivial monomial relation. The only multiplicative dependence uses all seven slopes. Any fixed-format application of (U) with fewer than seven slots does not see it. The same holds for the linear frame `e_1,...,e_6` together with the all-ones vector: every set of size `≤ 6` is linearly independent, and the whole set is dependent.

The cross-ratio polynomial `6(r_1-r_2)(r_3-r_4)-(r_1-r_3)(r_2-r_4)` is not formally zero. Its monomial exponent differences span a lattice of rank exactly `3`. It vanishes at `(2,3,5,7)`, persists under the Möbius map `(x+1)/(x+2)` (images `3/4, 4/5, 6/7, 8/9`), and does not vanish at `(2,3,5,11)`. On the `495` four-subsets of `{1,...,12}` it vanishes `22` times. A rank-`3` packet of this format is a real but thin condition. The toric machine would bound those `22`-style tuples under (U) and all-law failure. Nothing in the failure hypothesis, as proved in these notes, forces such a tuple to occur with high rank and bounded format. Round XXII minors whose size grows with the supplier book remain outside the fixed-format theorem. The manuscript’s §4 says this; the valuation family is the explicit witness.

### 2. Projected and algebraic word gaps

**OPEN** as an extraction. The conditional upper bound, if (U) is granted, is real, and the constant `5ρ` is sharp for the block method. The lacunary configuration shows that an admissible slopes picture can have gap multiplicity exactly `2`, which is below `N^{5ρ+ε}` for large `N`. The equal-step configuration shows multiplicity `N`, which would be forbidden under all-law failure, so a failing configuration cannot be that equal-step picture. Forbidding one picture is not the same as finding a gap in every failing picture. The algebraic addendum widens the forbidden observable from Möbius maps to bounded-degree correspondences and does not lower the number of rows one would need.

### 3. Projective and cofactor menus

**OPEN** as an extraction. One common positive product controls block parameters only under weak Lang, only for `k < h-2`, and only after the affine shapes are already known. Those shapes, on an interval alphabet, proliferate (79 shapes at `N=10` for length `4`). Knowing the shapes in advance is the economical encoding the cofactor note says is missing. Fixed cofactor data without that encoding do not cut the word count down to a useful menu. The `k=h` family is an infinite set of rational parameters with one prescribed product, which is why “one terminal scalar” is not a shape-free finiteness theorem.

## What this audit proves, unconditionally

These statements do not use Vojta, Goel, or Lang.

1. The transverse ratio on a rational line is the injective Möbius map `(u'+v'r)/(u+vr)` when the forms are independent.
2. Reciprocal pair poles cancel to a constant only for the sign-locked monomials `r_j=r_i` and `r_i r_j=c^2`.
3. For every `N ≥ 2` the equal-step configuration has a projected gap on all `N` rows, and the lacunary configuration `step = (N^2)^j` has no nonzero projected gap on any three rows.
4. The block-accounting threshold `max(2j, 2+3j/2)ρ` cannot be replaced by `2j ρ` inside the same argument.
5. A rational collision-preserving function of the whole mixed group is a monomial in the slope coordinates.
6. There are multiplicative configurations whose shortest monomial relation is longer than any fixed format.
7. The Kummer product identity holds, and it does not bound rational parameters once `k ≥ h`.
8. The conditional-mass exponents written in the Kummer and cofactor notes match the filling count `Q^{j-2}/(N Q)^j`.
9. Normalized `4`-point shapes on `{1,...,N}` are unbounded as `N` grows, at least through `N=10` where there are `79`.

## What remains borrowed or open

| Item | Label |
| --- | --- |
| Truncated Vojta, Goel Cor. 4.5 and §5.4, and therefore (U) | **BORROWED** |
| Toric tuple bounds (2) and (3), permutation-only additive moments, dissociation partition | **BORROWED** via (U) |
| Gap multiplicity `< N^{max(2j, 2+3j/2)ρ+ε}` under all-law failure | **BORROWED** via (U) |
| Algebraic observable inequality (A) | **BORROWED** via (U); exponent skeleton proved |
| Weak Lang uniform bounds for Kummer covers and cofactor curves | **BORROWED** |
| `k ≥ h` uniform bound on the cyclic cover | **REFUTED** |
| Universal rational Shifts-style lift on all of `(G_a^2 × G_m)^L` | **REFUTED** |
| “Every law” in the dual-witness step | necessary; dropping it is **REFUTED** |
| Sign lock on reciprocal pairs; positive `h`-th root uniqueness; degree blow-up of eliminants; `β>2ρ` for the weak toric comparison; path-restricted maps not covered by the mixed-character theorem | **REMAINING RESTRICTIONS & QUANTIFIERS** |
| Extracting a bounded high-rank packet, a rich projected or algebraic gap, or a small cofactor menu from all-law Slopes failure | **OPEN** |
| Rational Slopes-(AC) and full rational (AC) | **OPEN** |

No counterexample to Slopes-(AC) is claimed. The lacunary and equal-step families are obstructions to extraction steps, not failures of every law.
