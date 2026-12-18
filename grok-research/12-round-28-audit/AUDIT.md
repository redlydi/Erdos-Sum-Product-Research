# Independent line audit of Round XXVIII

Audited tree: `2045eb47d358b4218048c69d003ce14e89cab793` (Round XXVIII checkpoint, parent `c28cc5c9`). Rechecked while the audit was open:

- `origin/research/sum-product-investigation` at `7a48c7f708fa9c419d0ddea2662531d9b64f5f96` (2026-12-18 15:03:29 +0300)
- `origin/research/dot3-slopes-extraction` at `0e6a328a58fb153ef7047f5b3050d55d81f90efd` (2026-12-18 14:52:37 +0300)

Both contain `2045eb47`. Of the eighteen required notes plus `formal/SlopesCongruenceDetFiltration.lean`, three notes gained short clarifications after `2045eb47`. Those diffs are audited below. Every other required file is byte-identical from `2045eb47` through both later heads.

This audit checks the five requested clusters. It does not re-prove Round XXVII Shifts, and it does not treat the authors' open status for unrestricted Slopes as a counterexample. Full Slopes and a new rational AC deduction remain open in `proofs/dot-round-28-status.md` and in `proofs/dot3-global-extraction-status.md`.

## Verdict

The stated inequalities in all five clusters hold, at the quantifiers written in the proofs. Three items need a local repair. None of them overturns a displayed bound.

1. **Moment label.** `proofs/dot-round-28-slopes-bilinear-terminal-ratio-kernel.md`, line 12, invokes weighted unit restriction at moment `2m` in a sentence that has already required the vertex Fourier norms in `L^{4m}`. The Hölder identity uses `4m`. The exponent `N^{ρk+o(1)}` survives if the citation is changed to the fixed even moment `4m`, which the unit-restriction theorem supplies.
2. **Slack order.** `proofs/dot-round-28-slopes-affine-coset-caps-and-masked-rank.md`, display (2) and line 25. The rank lower bound `(1-ρ)K-(σ+ξ)jL`, with an arbitrarily small slack times `jL`, is an identity of exponents once the tolerance `η` in the per-row cap is chosen after the slack `ζ`, with `η<2ζ`. Line 25 already says "by suitably smaller tolerance". The display should say that order explicitly. With the order reversed, the same identity is a positive power of `N` and the probability bound does not tend to zero.
3. **Vojta pin.** `proofs/dot-round-28-slopes-triangular-cross-ratio-primes.md`, line 9, links `TruncatedVojta.lean#L249-L263`. Those lines are `Extends` and `IsOrder`. The truncated height inequality in that file is `truncated_height_inequality` at lines 282–293, and it ends in `sorry`, as do `height_bound_on_open` and `strong_bombieri_lang`. The note already treats truncated Vojta as an external hypothesis. The constant `b>4A/ε` is sufficient for the inequality stated in the prose. The pin should be repaired. The conditional list theorem is not thereby false, and a missing Lean proof of Vojta is not a counterexample to the conditional argument.

Exact checks live in the five scripts next to this file. They use `fractions.Fraction` and SymPy. Re-running them on this tree produced:

- `verify_relative_lambda.py`: 93 checks passed
- `verify_donor_paths.py`: 1481 checks passed
- `verify_conductor.py`: 1271 checks passed
- `verify_quadratic_rank.py`: 30949 checks passed
- `verify_type_entropy.py`: 37 checks passed

The upstream experiments at `2045eb47`, which are unchanged on the later heads, were rerun here:

- `experiments/dot-round-28-slopes-congruence-conductor.py` printed `720 integral matrices, 592 nonzero, 83 nonzero with positive predicted val; all passed`
- `experiments/dot-round-28-mds-trade-polynomials.js` printed `{"maxJ":9,"fullSparkMinors":498,"distinctMonomialTerms":4754,"physicalMasks":466,"exactZeroPolynomialChecks":1538}`

Lean 4 was not installed in this environment, so `formal/SlopesCongruenceDetFiltration.lean` was read line by line and matched to the recorded log, and was not recompiled here.

Project constants used when a note specializes: `ρ=1/300000`, `Q=N^2`, `σ=ρ m/j`, and `E_m ≥ N^{-2ρm}` on an all-law failure.

---

## 1. Relative lambda

### Quotient rare-prime tree

`proofs/dot-round-28-unit-restriction-modulo-nuisance.md`, displays (1) and (2).

The `L^p` bound keeps duplicate cosets uncombined. That is the form the all-ones coset count needs. If duplicates were merged, the right-hand side would drop and the cardinality bound would point the wrong way.

On an ordinary step whose valuation kernel contains `H`, the squared smoothness charge is `‖ord‖^2+(p-1)‖rare‖^2` with `p=2m`, so the coefficient is `2m-1`. On a step whose valuation is nontrivial on `H`, the triangle inequality expands as `(1+θ)‖ord‖^2+(1+1/θ)‖rare‖^2`. A nontrivial image in the torsion-free group `Q>0` drops the rank of `H` by at least one, so there are at most `s` obstructed ordinary steps. Rare steps are at most `log|T|/log(1/α)`.

The theorem is the square root of that path charge. Choose `θ>0` first so that `(1/2)log(1+θ)<ε`; the smoothness constant `M=max{p-1,1+1/θ}` depends on `θ`. Then choose `α` so that `log M/(2 log(1/α))<ε`. The residual `O_α(log|T|)` covers are absorbed in `|T|^ε`. The quantifier order in the note matches this dependence.

### Ratio-fiber induction

Same note, the paragraph after display (2). For `p≥2` the product inequality `Λ(piece) ≤ Λ(distinct image) · max Λ(fiber)` follows by disintegrating over characters of the quotient and applying Minkowski's inequality in `L^p(ℓ^2)`. There is no extra square root in the number of fibers, and no splitting hypothesis.

If `M` actual ratios lie in one `qH`-coset, the lower-arity bound with all weights one gives `M ≤ C exp(η s) M^{η+1/2}`, hence

`M ≤ (C exp(η s))^{1/(1/2-η)}`.

The solved exponent equals `3η` at `η=1/6` and is strictly smaller for `η<1/6`. The note's `C_η exp(3η s)` for `η<1/6` is therefore valid; the boundary `η=1/6` also closes after increasing the constant. Splitting the quotient fiber into at most `M` actual fibers costs `sqrt(M)`, which is `exp((3/2)η s)`. The image contributes `exp(η s)|T|^η` and each actual fiber contributes another `exp(η s)|T|^η`. The product is exactly

`exp((7/2)η s) |T|^{2η}`.

Then take `η ≤ min(ε/2, 2ε/7)`. The induction is on the arity and does not feed display (1) back into the same arity. The quotient `qH` has rank at most `s`.

### Decorated observable gaps

`proofs/dot-round-28-slopes-decorated-observable-gaps.md`, displays (1), (2), (3).

The count in (3) is `O(M^{k-d} N^{τ d + 2ρ(d-d_0)+ε})`. Dividing by `M^k` with `M=N^β` produces the loss

`(β-τ)d - 2ρ(d-d_0) = (β-τ)d_0 + (β-τ-2ρ)(d-d_0)`.

With `β-τ>2ρ` and `d-d_0 ≥ n_0 + Σ_{b≥3}(b-1)`, the minimum is the expression in lines 54–55. Per slot:

- a pair contributes `(β-τ)/2`
- a group of size `b≥3` contributes `(β-τ-2ρ)(b-1)/b`, minimized at `b=3` by the factor `2/3`
- a zero-character slot contributes `(β-τ-2ρ)`, which is the larger of the three

So the collision probability is `≪ N^{-2ℓ r + ε}` with `r = min{(β-τ)/2, 2(β-τ-2ρ)/3}`. That is display (1).

The physical tensor gives `E_m^+ ≥ N^{-2 j ρ m}`. Beating it requires `r > j ρ`, which rearranges to

`β - τ > max(2j, 2 + 3j/2) ρ`.

The two arguments meet at `j=4` (both equal `8ρ`). For `j<4` the large-group rate binds; for `j>4` the pair rate binds. Display (2) is exactly this threshold. The witness is one genuine ordered tuple per output, chosen before the tensor, so the dual coefficients `≥ N^{-jρ}` apply to the selected tuples.

Pair analysis, lines 46–50. Equal degree of the rational maps forces `|p|=|q|`. One fixed nonzero root or pole has `O(deg f)` images, so the `λ` list is `O(deg f)`. If `F` has no finite nonzero root or pole then `F=a X^e`, the inverse sign is impossible, and the direct sign forces `λ^e ∈ H`. Saturation of `H`, which the note assumes, gives `λ ∈ H`. The monomial is then a legal row of the preassigned lattice and does not increase `d`.

Commit `9d6a4ee` adds, on line 44, that the direction-class sum may be the zero constant. If `α f(r_i t^p) + β f(r_j t^q) = 0` with `α,β ≠ 0`, the degrees still match, so `|p|=|q|`, and `f(λ X^{±1}) = c f(X)` with `c ≠ 0`. Differentiating gives `F(λ X^{±1}) = c F(X)` with the same `c`. The later divisor and saturation argument is unchanged. The clarification is correct.

Coset cap for rank `≤ c_{m,τ} log N` when `τ>4ρ`: this is the all-law specialization of the Round 23/25 flat cap, with `c_{m,τ}` small enough that the norm gain exceeds `ρ`. For larger rank the cap is an explicit hypothesis. The proof selects one actual witness per quotient class before applying relative unit restriction. A different subgroup for every hidden outcome is excluded in the same paragraph.

### Actual displacement rank

`proofs/dot-round-28-slopes-actual-displacement-rank.md`.

The flat cap on `M` rows in one rank-`r_0` flat is

`N^{-1} + (2m-1)^{r_0/2} N^{-1/(2m)} M^{-(m+1)/(4m)}`.

Here `θ=(m+1)/(4m)=1/4+1/(4m)>1/4`, so `M ≥ N^τ` gives `M^{-θ} < N^{-τ/4}`. The condition `a log(2m-1)/2 < τ/4 - ρ` is then sufficient, and it needs `τ>4ρ` to leave a positive gap. Equality `τ=4ρ` leaves a zero gap. The sufficient threshold is slightly stricter than `τ > ρ/θ = 4ρ m/(m+1)`. The `m=1` case is excluded in the note; the constant `2m-1` is the Round 21 constant for `m≥2`. The square-root form `C^{r/2}`, rather than the intermediate squared `C^r`, is the form that matches the two-copy inequality.

Forecast (2). The iid prior of an existential pivot event of rank `s` is at most `N^{2s} N^{-A(D-s)+η L}`. The puncture-square inequality multiplies by `(β^{-1} sqrt(log N))^L N^{σ K}` and takes a square root, which is why the displayed exponent has `s` and `A/2`, not `2s` and `A`. The terminal law is not conditioned on the pivot values; the enumeration sits inside the prior. With `A=1-2ρ-τ`, `D≥(1-σ)jL` and `K≤jL`,

`s(1+A/2) ≤ [A(1-σ)/2 - σ - ζ] j L`

makes the `N`-exponent at most `(η-ζ)L` after `η<ζ`. That is the real threshold.

The phrases "close to one third of `jL`" and "close to one fifth of `K`" are the `ρ→0` limits with `τ↓4ρ` and `σ=ρ` (the case `j=m`). The exact ratios are

`s/(jL) = (1-9ρ+6ρ^2)/(3-6ρ)`, `s/K = (1-10ρ)/(5-6ρ)`.

At `ρ=1/300000` the first is `1/3` minus a gap smaller than `10^{-4}`. The numerator `1-9ρ+6ρ^2` is positive for `ρ < (9-√57)/12 ≈ 0.1208` and is negative at `ρ=1/8`. At the project `ρ` both informal phrases are accurate descriptions of the limit. The boxed inequality is the statement that holds for general `ρ`.

Component rank, same paragraph. A component with `h` hidden vertices and at least one visible vertex has projected difference rank `h`: the differences against the visible anchor are independent on the hidden coordinates. An entirely hidden component of size `h≥2` has rank `h-1 ≥ h/2`. Both were checked on an explicit integer matrix. The one-fifth threshold uses the sharper remaining rank `(K-s)/2`.

### Same-fiber coset sparsity

`proofs/dot-round-28-slopes-same-fiber-coset-sparsity.md`, displays (2)–(4).

Both equations in (1) have blocks of size at least 2. A component of size 2 would force the two slopes to agree. Every active component therefore has size at least 3, so there are at most `floor(j/3)` free scales, and each free scale has at most `Q` choices on its known row. Ratios inside a block are bounded by the all-ones corollary of relative unit restriction. That is (2).

The sharpness fixture uses, on each triple, the anchor or one of `Q-1` powers of 2. That is `Q` choices per triple and `Q^{j/3}` fillings of one terminal, with all nonzero changes in a single rank-one coset. The exponent `floor(j/3)` is achieved. The configuration is a fixed fiber, and the note says so.

Display (3). A bad fiber has retention weight below `Q^{(1-σ-ξ)j}`. Summing at most `N^j` row tuples and dividing by `(NQ)^j β p_j` produces exactly `Q^{-(σ+ξ)j}/(β p_j)`. With `p_j ≥ E_j/log N ≥ N^{-2σ j}/log N` and `Q=N^2` this is `(log N) β^{-1} N^{-2ξ j}`.

Display (4) is (2) divided by the retention threshold. The dictionary factor `(jQ+1)^s` in the simultaneous test costs `j^{s(1+o(1))}` after the `N^{2s}` from `Q=N^2` is cancelled against the main term. For any fixed positive slack the logarithm is at most `jL(-δ log N + log j)` plus lower order, which is negative once `N > j^{1/δ}`. The cutoff `s ≤ C log N` does not leave a fixed power of `N`.

### Affine coset caps and the masked rank

`proofs/dot-round-28-slopes-affine-coset-caps-and-masked-rank.md`, displays (1) and (2), line 25.

Per-row cap (1). An additive `m`-word on one row, after removing the shared shift and scale, splits into at most `m` blocks. Each block has `≤ C exp(η' s)` projective ratio tuples, and one free value of at most `M` choices. The collision is `≤ C exp(η' s) M^{-m}`. Comparing with `N^{-2ρ m}` gives the critical scale `M = N^{2ρ} exp(ε s)` with `ε=η'/m`. The `s`-powers cancel exactly at that choice.

Masked rank (2). A masked row with `k` tested slots and fiber `F ≥ Q^{(1-σ-ξ)j}` contributes at most `N^{(2ρ+η)k} Q^{j-k}/F` candidates. Raising to `L` independent draws and inserting the threshold for `F` produces the displayed power

`N^{-(2-2ρ-η)K + 2(σ+ξ) j L}`,

times `(2^j)^L (jQ+1)^s` from masks and a basis of the valuation span. Set

`s = (1-ρ)K - (σ+ξ+ζ) j L`.

The `N^{2s}` hidden in `(jQ+1)^s`, because `Q=N^2`, cancels the leading `2(1-ρ)K`, and the exponent that remains is exactly

`η K - 2 ζ j L`.

Since `K ≤ j L`, this is `≤ j L (η - 2ζ)`. It is negative for every `K` in range precisely when `η < 2ζ`. Line 25 chooses that smaller tolerance. The bound "rank exceeds `(1-ρ)K-(σ+ξ)jL` up to an arbitrarily small slack times `jL`" is true in that order. If `η` is fixed first and `ζ < η/2`, the same identity is positive on the full mask `K=jL`, and the probability bound tends to infinity rather than to zero. The repair is one sentence putting `ζ` before `η`.

At full mask and `j=m`, so `σ=ρ`, the rate before the `ξ` slack is exactly `1-2ρ`. "Close to `1-2ρ`" matches.

The basis is enumerated from a dictionary of size `≤ jQ` and frozen before the fresh draws. The cap is then applied to that fixed group. The cost of the dictionary is the factor already present in (2). There is no hidden conditioning on the sampled alternative.

The source-book rank in the following section has the same shape: a strict inequality of exponents saves `N^{-η n}` on each of `n ≤ C' log N` rows, which absorbs an enumeration `N^{ε n}` once `ε<η`. The saving is per row, so it is not a single `N^{-η}` fighting an `(log N)^2` factor.

---

## 2. Donor paths

### Transverse walks

`proofs/dot-round-28-slopes-transverse-donor-walks.md`, displays (2)–(4).

Each of `q` forward gains needs a later parallel slot, and those later indices are distinct, so `L ≥ 2q` and `d=L-q ≥ ceil(L/2)`. For `|S| ≥ N^{2ρ}` the pattern count `|S|^q N^{2ρ(L-q)}` increases with `q`, so the maximum is at `q=floor(L/2)`. Then `L-floor(L/2)=ceil(L/2)`, which is the displayed bound. For a closed walk of even length `L=2k` on the full palette `|S|=N`, the exponent is exactly `(1+2ρ)k`. The trace argument then gives `‖A‖_{2→2} ≤ N^{1/2+ρ+o(1)}` after `k` is taken large relative to the bank-size exponent `C`.

The matching fixture, as clarified in `9d6a4ee`, puts every `m`-fold product in a set of size `O_m(N)`. Cauchy–Schwarz gives multiplicative collision probability `≫_m N^{-1}`, hence moment root `≫_m N^{-1/(2m)}`. This beats `N^{-ρ}` from below once `m>1/(2ρ)`. The mixed law on a `B_m` subset of one donor passes AC. The fixture is a sharpness example for the slope dual, and the note says it is not an all-law failure.

### Reverse poles and the `K^{L/2}` bound

`proofs/dot-round-28-slopes-reverse-donor-poles.md`, lines 3–24.

`Δ=L-2q`. Forward and backward gain classes `G,H` each have `q` members. With `t=|G \ H|`, at least `2t` of the `Δ` extra slots are used by `H\G`, so at least `q-t-(Δ-2t)=q+t-Δ ≥ q-Δ` classes are two-slot bi-gains. Thus `d_0=max(0,q-Δ)=max(0,3q-L)`. Patterns with `2t>Δ` cannot occur; the upper bound is unaffected.

On each such class the forward pole survives until the reverse index, and the only cancellation is `r_j(t)=a_{j-1}`. Equal divisor supports on a primitive character force `w_j=±w_i` and one of

`r_j/r_i = a_{j-1}/a_i`, `r_i r_j = a_i a_{j-1}`.

Disjoint supports make these rows independent, and they lie in the saturation of the block lattice. When `q≥L/3`, `d-d_0=2(L-2q)`, so `2ρ(d-d_0)=4ρ(L-2q)`. When `q≤L/3`, `d-d_0=L-q ≤ 2(L-2q)`. The second inequality of the note follows.

For `K≥N^{8ρ}`,

`K^q N^{4ρ(L-2q)} / K^{L/2} = N^{4ρ(L-2q) - 8ρ(L/2-q)} = 1`.

The pattern-count `N^η` remains, which is the stated `K^{L/2} N^{o(1)}`. For `K≥N^{8ρ+δ}` every pattern with `q<L/2` is a negative power, and `q=L/2` is at most `K^{L/2}` by fixing one entry of each pair. The two-bank norm is then `≤ sqrt(K) N^{o(1)}`. The hypothesis `K≥N^{8ρ}` is stated. The project value `ρ=1/300000` satisfies `ρ<1/8`, so the full palette meets it.

The reciprocal fixture was checked exactly. For `P_0=(2,2)`, `P_2=(1,4)`, and `P_1(t)=(2(1-t)/(2-t), 4(1-t)/(2-t))`, the hop slopes are `t` and `4/t`, `P_1` lies on the slope-2 donor, and the stated sign ranges keep the coordinates positive and off the fixed donor ordinates. Concatenating independent blocks produces exactly `K^{L/2}` walks. The note identifies this as an inverse-sign class and not an all-law failure. The square-root length is sharp for this counting method.

### Ratio graph, entropy, and posterior paths

`proofs/dot-round-28-slopes-ratio-graph-and-posterior-paths.md`, displays (1)–(4), and the paragraphs added in `41f7896` (lines 33–40 of the current file).

The incidence `y'=f(r) x'` with `f(r)=(r-u)/(v-r)` has a zero at `u` and a pole at `v`, so the graph is non-toric. The fixed-moment non-toric bound is `N^{o(1)}`. Pairing `s_r/γ_r` against the slope dual, whose coefficients are at least `N^{-ρ}` on `R` and whose conjugate norm is 1, gives (2).

Hölder with exponents `2ℓ`, `2(2ℓ)'`, `2(2ℓ)'` sums to 1. Interpolating `‖p̂‖_{4ℓ/(2ℓ-1)}` between `L^2` and `L^∞` produces the factor `|A|^{1/(4ℓ)}`, because the interpolation weight is `θ=1/(2ℓ)` and `‖p̂‖_∞ ≤ |A|^{1/2} ‖p‖_2`. Large fixed `ℓ` absorbs any `N^ε`. Display (1) follows.

Entropy (3). Testing with square roots of the marginals and applying Jensen produces the coefficient 2 on `H(X,Y,R)` and the coefficient 2 on `ρ log N`. Both match the square-root test.

Posterior (4). For each fixed assignment of `s+L` slots, the residual collision probability is at most `E^{(2m-s-L)/(2m)}`. That exponent equals `1-(s+L)/(2m)`. A menu of `N^γ` schedules, each with at most `N^{L/2+o(1)}` walks, each of raw probability `N^{-L}`, divided by the collision probability `E`, contributes

`E^{-(s+L)/(2m)} ≤ N^{ρ(s+L)}`

because `E≥N^{-2ρ m}`. The product is `N^{γ-L/2+ρ(s+L)+o(1)}`. The hypothesis `s+L≤2m` is stated. Endpoint banks of size `N^2` on `L+1` donor lines contribute `γ=(L+1)λ+4`; if the endpoints are already in the schedule the `4` is omitted. The edge labels remain a palette of size `K`, typically `R`. The menu pays `γ`. The walk count stays `N^{L/2}`.

Commit `41f7896` records that (4) is an average over the reveal, and it gives the pointwise form. At a fixed reveal,

`Pr(W | C, D=d) ≪ N^{γ-L/2+o(1)} E^{1-(s+L)/(2m)} / Pr(C|D=d)`.

The numerator is the unconditioned count above. Reveals with `Pr(C|D=d) < E N^{-a}` have mass at most `N^{-a}` under `D|C`, because their total collision mass is `< E N^{-a}` and the denominator is the energy `E`. Off that set, (4) holds with `a` added to the exponent. On a retained event of conditional mass `≥ N^{-b}`, dividing costs an extra `b`. A core that hits a menu with probability `N^{-o(1)}` on that event must therefore satisfy

`γ ≥ L/2 - ρ(s+L) - b - o(1)`.

The algebra matches the paragraph. A core built on a different terminal still has to pay its own transfer. The clarification tightens the reading of (4); it does not change the exponent.

### Bilinear kernel

`proofs/dot-round-28-slopes-bilinear-terminal-ratio-kernel.md`, lines 10–14.

The optimizer `G = |μ̂|^{2m-2} μ̂ / ‖μ̂‖_{2m}^{2m-1}` has conjugate norm 1, because `1/(2m)+1/(2m)'=1`. Its Fourier coefficients are `(m,m-1)` convolution probabilities divided by a positive constant, hence nonnegative on the whole group, and `γ_r ≥ ‖μ̂‖_{2m} ≥ N^{-ρ}` on `R`. The tensor of `k` copies has coefficient at least `N^{-ρ k}` on every allowed edge and conjugate norm 1. An arbitrary signed dual is not a legal majorant. That part of the argument is correct.

Hölder for the edge sum is

`1/(2m)' + 1/(4m) + 1/(4m) = 1`.

The vertex norms are `L^{4m}`. Line 12 cites unit restriction at moment `2m`. On a probability space, an `L^{2m}` bound does not control `L^{4m}`: a bump of height `H` and mass `1/H` has norm ratio `H^{1/(4m)}`, which grows with `H`. The repair is to invoke unit restriction at the fixed even moment `4m`. The sets have size `≤ N^C`, so the `ε`-loss is still `N^{o(1)}`, and the operator bound `N^{ρk+o(1)}` is unchanged.

The entropy consequence `H(X|Y)+H(Y|X) ≤ 2ρ k log N` has the same factor 2 as the square-root test. It matches.

---

## 3. Determinant conductor

### Valuation and the absolute factor

`proofs/dot-round-28-slopes-polynomial-congruence-conductor.md`, display (1), lines 14–22.

`M_{L-s}/M = ∏_{i=1}^k (1-s/(L+i)) ≥ 1 - k s/(L+1)`, checked as an identity on `binom(L+k,k)` for `2≤L≤11` and `1≤k≤4`, and by Bernoulli for the last step. For every integer `t ≤ n L/(2 k d M)` the summand is at least `n/2`. If `T=n L/(2 k d M)≥1`, then `floor(T)≥T/2`; the note uses the stronger `T≥2`. The sum of summands is then at least `n^2 L/(8 k d M)`. Inserting `n≥π M/2` produces

`π^2 M L / (32 k d) ≥ π^2 M L / (32 k D)`.

Chebyshev: `Var(Bin(M,π)) ≤ M π`, so `Pr[n<π M/2] ≤ 4/(π M)`, and `4/(π M)≤1/8` if and only if `π≥32/M`. Together with `Pr[Δ=0]≤M τ_L≤1/8`, both good events hold with probability at least `3/4`.

The expectation of the valuation is therefore at least `(3/4)` times `π^2 M L/(32 k D)`, while `E log|Δ| ≤ M(log M + L H)`. Summing the prime contributions, which a nonzero integer pays once, gives

`Σ π_p^2 log p ≤ (128/3) k D (H + (log M)/L)`.

The factor `128/3` is absolute. Display (1) writes `≪ k D (H+(log M)/L)` with an absolute implied constant. That reading matches the factor above. The threshold `32 k D/L` is stronger than the `8 k D/L` that would make `T≥2`; the extra room is harmless, and the `32` in the valuation denominator is the product of the `1/4` from `n≥π M/2` and the `1/8` from the sum of summands.

### Basic and adaptive cutoffs

Display (2) and `proofs/dot-round-28-slopes-adaptive-congruence-basis.md`, display (1) and the improved-scale paragraph.

Schwartz–Zippel on the `N`-grid gives prior zero probability `≤ L/N`. Cauchy–Schwarz and retention give `τ_L ≤ N^{σ k + κ + o(1)} (L/N)^{1/2}`. With `M ≤ N^{k c + o(1)}`,

`M τ_L` has exponent `k c + σ k + κ + (c-1)/2`,

which is negative exactly when

`c < (1 - 2 σ k - 2 κ)/(2k+1)`.

At equality the exponent is identically zero, so the strict inequality is necessary. The side condition `σ k + κ < 1/2` makes the cutoff positive. `L = ceil(C k D N^c)` with `C≥64` gives `32 k D/L ≤ N^{-c}/2`. Then `(log M)/L → 0`, and `Σ π_p^2 log p ≪_{k,D} H+1`. The log-radical of `{π≥γ}` is at most `(1/γ^2)` times that sum.

The adaptive argument conditions each row on missing the span of the previous rows. Height is nonnegative, so the conditional expected height is at most `H/(1-τ_L)`. The conditional hit probability is at least `π-τ_L`, because `P(hit and outside) ≥ π-τ` and dividing by `P(outside)≤1` only weakens the lower bound. Linearity of expectation gives `E n ≥ M(π-τ)` even though the rows are dependent. Jensen applies because `f(x)=Σ_t (x-M+M_{L-td})_+` is convex and increasing. For `τ≤1/2` the height factor `1/(1-τ)≤2` is absorbed in the implied constant; an absolute factor `64` works in place of `128/3`.

The column calculation `t ≤ π L/(4 k d)` gives summands `≥ π M/4`, and `π≥16 k D/L` gives at least `π L/(8 k d)` such integers `t`. The product is again `M π^2 L/(32 k D)`.

The improved scale drops the condition `M τ_L ≪ 1`. One needs

`σ k + κ + (c-1)/2 < -c`,

which rearranges exactly to

`c < (1 - 2 σ k - 2 κ)/3`.

The denominator `3` does not depend on `k`. At equality the exponent is identically zero, so the strict inequality is necessary. For every `k>1` and positive numerator, this cutoff is strictly larger than the basic cutoff `(2k+1)`. `L=ceil(64 k D N^c)` gives `16 k D/L = N^{-c}/4`.

### Projective charts

Same adaptive note, the projective paragraph. The complement fraction of the Segre–Veronese matrix satisfies `1-∏(1-a_i) ≤ Σ a_i` with `a_i=t d_i/(L+1)`, hence `≤ k t D/(L+1)`. The same convex estimate applies. The prior on a product of `k` palettes is at most `k L/N` by a union of one-variable root counts. The exponent of `c` is unchanged.

Bad reduction of `k` cross-ratio charts: each chart entry is a product of two positive integers `≤ T` or a difference `≤ T`, so the log height is `≤ 2 log T + O(1)` and the log-radical is `O_k(log T+1)`. The note's `O(log T)` precision matches.

### What Lean certifies

`formal/SlopesCongruenceDetFiltration.lean`.

- `overlap` (lines 9–13) is the standard inclusion `R.card + C.card - |ι| ≤ (R∩C).card`, with natural-number subtraction.
- `det_filtration` (lines 15–18) says: if every row `a ∈ R` and every column `b` is divisible by `p` to the power of the number of sets `C_j` containing `b`, then `p` to the power `Σ_j (R.card + C_j.card - |ι|)` divides `det`. The proof is the Leibniz expansion, the overlap inequality on each permutation, and `prod_dvd_prod`.

When `C_t` is the set of columns with monomial multiplicity `≥ t` and `n=R.card`, the exponent is `Σ_t max(0, n-M+M_t)`. That is the divisibility lemma quoted in the prose. The script checks the equality on several `(n,M,(M_t))` tuples, including cases where natural subtraction saturates at zero.

The recorded log for this file (Lean 4.19.0, mathlib v4.19.0, exit 0) lists the axioms `propext`, `Classical.choice`, and `Quot.sound`. The file contains no `sorry`. It does not prove expectations, Chebyshev, Schwartz–Zippel, the sum `π_p^2 log p`, either cutoff, Vojta, or Slopes. The status note's description of the certificate matches the file. This environment has no Lean executable, so that log was read and not reproduced.

The Python experiment's `720` matrices are `2` values of `k` in `{1,2}`, degree bounds `L∈{2,3,4}`, `d=1..L`, `4` primes and `10` trials: `2·(2+3+4)·40=720`. The rerun matched the status counts `592` and `83`.

---

## 4. Quadratic rank

### Triangular primes and the Vojta constant

`proofs/dot-round-28-slopes-triangular-cross-ratio-primes.md`, line 9 and display (1).

Shallow radical: `Σ_{p∉P, 1≤m_p<L} log p ≥ (1-3/L-ε) h(z)`, because `Σ_p m_p log p = log|n d (n-d)| ≤ 3h+log 2` and the deep primes `m_p≥L` contribute at most `(3h+log 2)/L`.

The prose lower bound on a `b`-tuple is `(1-ε/2) Σ h(z_i) - w(P)`, and `w(P)≤ A min h`. If the truncated conductor charges `log p` once on the whole tuple, the contradiction gap is

`(ε/2) Σ h - A (Σ h)/b`,

which is positive once `b>2A/ε`. The written constant `b>4A/ε` is strictly stronger, so it closes this reading, and it also closes a reading that pays `2A` (once in `w(P)` and once against a per-coordinate radical that has already removed deep primes). The constant is sufficient. The sketch does not spell this arithmetic; the script does. The exceptional grid is finite because a proper closed set in `(P^1)^b` is cut by one nonzero polynomial of some fixed degree, and one-variable interpolation then applies.

The GitHub anchor on line 9 does not point at that inequality. Lines 249–263 of the pinned file are the definitions `Extends` and `IsOrder`. The inequality the prose describes is `truncated_height_inequality`, which is `sorry`. Repair the citation. Keep the hypothesis external, as the note already does.

Rank on the fresh-prime event: fewer than `q` failed steps means at most `q-1` failures, so the rank is at least `j-3-(q-1)` after the three anchors. The off-by-one matches the wording. A single bad extension has prior `O(N^{2c}/N)=O(N^{-1+2c})`, uniform in the chart because there are `O(N^{2c})` rationals of height `< c log N`. Four-slot Cauchy with `Ξ ≤ N^{8σ}` gives

`N^{-(1-2c)/2 + 4σ}`.

For small `c` this tends to zero exactly when `σ<1/8`. At `σ=1/8` and `c=0` the exponent is zero. Distinct rows need only `σ<1/4`, which `σ<1/8` implies. A fresh prime for one triple is not fresh for a disjoint triple once the chart transition lies in `PGL_2(Z_p)`, which it does when the three reductions are distinct. The valuation matrix is triangular across disjoint triples.

### Projective packing and the `j^2/32` bound

`proofs/dot-round-28-slopes-quadratic-genuine-cross-ratio-rank.md`, sections 1–3, display (1).

The constants `θ=1/10000`, `a=1/1000`, `c=1/16`, `n_0=32` fit the dichotomy for every `n≥32`:

- Large packing, at least `ceil(n/8)` quartets. Dropping the one quartet that contains `x` leaves at least `n/16` triples. The five-point bound supplies height `≥ a D/2 - O(1)`. The slope `a/2 - θ = 1/2500` is positive, so a large absolute `D_0` absorbs the `O(1)` and the comparison with `θ(1+D)`.
- Small packing, at most `floor((n-1)/8)` quartets. The remainder has more than `n/2` points and diameter `< a D`. Disjoint triples in the remainder number at least `n/16`. Chart change costs `≤ 4 a D + O(1) = D/250 + O(1)`. Starting from a point of height `≥ (D-O(1))/4` leaves slope `1/4 - 1/250 > 1/5 > θ`.

The row-coefficient bound `3D+O(1)` and the comparison bound `4D+O(1)` are consistent: `4>3`, and the adjugate of a `2×2` matrix has the same projective height. A random search over 1500 rational 5-tuples, with an additive allowance of `5` in the natural logarithm, found no violation of the triangle inequality on the five quartet heights and no violation of `H(A∪{x}) ≥ H(Q)/2`. That search supports the `O(1)`; the proof is the anchor argument above.

Display (1) sums `n/16` over successful insertions. At most `q-1` steps fail. Failing the largest indices minimizes the sum. If `q ≤ (1-α)j + C` with `α=1-2σ-δ`, the number of successes satisfies `S ≥ α j - n_0 - C - 1`, and

`α^2 j^2/32 - rank ≤ α (n_0+C+1) j / 16`.

So the note's `α^2 j^2/32 - O(j+n_0^2)` holds with an explicit implied constant depending only on `α` and the `O(1)` inside `q`. The script checks the inequality for `α ∈ {1/2,3/4,9/10}`, `C ∈ {0,1,5,20}` and every `j` from `32` to `239`. A comparison at a single moderate `j`, before the linear term is subtracted, can look negative; the `O(j+n_0^2)` with `n_0=32` is what makes it true. The `σ<1/8` hypothesis is the four-slot input above. Without it, the small-diameter initial segment still has absolute bounded length, as the note says.

Passing to pair determinants `d_i d_l (r_l-r_i)`: the three perfect-matching products cancel every `d` factor. Quotienting by the `j` native slopes costs at most `j`, or `2j` if the secant lengths are included.

### Sharpness and decoding

`proofs/dot-round-28-slopes-cross-ratio-rank-sharpness-and-decoding.md`, the opening paragraph.

Same-class pairs at one prime number at least `(M^2/3 - M)/2 = M(M/3-1)/2`. Each projective pair contributes total weight at most `B=2D+log 2`. Summing `log p` therefore gives `(M/3-1) W ≤ (M-1) B`. At `W≥6B` this holds for every `M≤5` and fails for every `M≥6`. The sentence "at most 6 rational candidates" is true because the proof gives `M<6`. The sharp count is 5, with equality allowed at `M=5`, `W=6B`.

The Klein claim was checked on `(1,2,3,4)`, `(1,2,3,6)`, `(2,3,5,7)` and `(1,4,5,20)`. For each quadruple, each of the three double transpositions extends to a Möbius transformation over `Q` that permutes the four points. At most one of the three is an inversion. A non-identity positive scale preserves no finite positive set, and the composition of two inversions is a positive scale, so a nontoric self-mate remains. The cutoff `h≥5` is sharp in the sense the note states: every length-four tuple is exceptional, and the `N^4` source bound has no room left at `h=4`.

The geometric-progression example `r_i=M^i` has row-only terminal mass `Θ_j(1/N)` and formal cross-ratio rank `binom(j,2)-j`. The script checks that the weight vectors `t_{ik}=w_i+w_k` span a `j`-dimensional space of pair coordinates for `j=4,5,6,8`, so the quotient rank is `binom(j,2)-j`. The example meets the row-only square bounds when `2σ j ≥ 1` and keeps a physical square factor at least `N^2`. It is a sharpness example with the wrong terminal mass, which is how the note uses it.

---

## 5. Type entropy

### Trained cofactor cancellation

`proofs/dot-round-28-slopes-trained-cofactor-entropy.md`, display (1) and lines 19–23.

An orbit of a `c`-plane through `1` and `r` cuts the product equation, a proper degree-`j` hypersurface in `P^{2c-1}` because `u` and `v` are separate variables. The ratio image has dimension at most `2c-2`. The grid bound `O_j(N^{2c-2})` is the standard degree induction at fixed `j`; the degree depends only on `j`. The note sketches the induction rather than expanding every Bézout constant. At fixed `j` the `O_j` is the right shape.

Fillings of an affine `(j-c)`-plane number at most `M^{j-c}`. Dividing by `(NM)^j` and summing tuples,

`N^{2c-2} M^{-c} = N^{-2}`

at `M=N^2`, for every `c`. The `c` cancels exactly, and the remaining `N^{-j}` produces `N^{-j-2}/p_H`. Replacing every fiber by `M^{j-2}` would leave a factor `M^{c-2}`, which grows with `c`. The warning in the note is the right warning.

Sampled version. `j` points in affine dimension `≤ j-2` are affinely dependent, so some point lies in the span of the others. The union over the `j` choices of which point is held out is necessary: for `j=4`, three collinear points and one point off the line still span an affine plane, and the off-line point is not in the span of the three. The note takes that union.

Filling tail. Fibers smaller than `M^{j-σ j-δ}` have total original mass `N^{-2σ j - 2δ}`. Dividing by `p_H ≥ N^{-2σ j - o(1)}` leaves `N^{-2δ+o(1)} = M^{-δ+o(1)}`.

Book cost. Display (1), times `N^κ` books, times `b^u` orbits with `b=N^{λ+o(1)}`, at `p_H ≥ N^{-2σ j}`, is

`N^{κ + λ u - (1-2σ)j - 2 + o(1)}`.

The free column shifts and dilations do not change the orbit of the difference annihilator, so they are not charged. That matches the paragraph.

### Free controls

`proofs/dot-round-28-slopes-free-cofactor-controls.md`, displays (1) and (2).

Display (1). At a frozen readout the ratio parameters lie in a codimension-`h` subspace of `P^{2c-1}`. Dropping the product equation, the grid has size `O_j(N^{2c-1-h})`. Times `N^k` readouts and the filling price `M^{-c} N^{-j}/p_H`,

the `N`-exponent is `-j - 1 + k - h`.

The jump from the no-readout `-j-2` to `-j-1` is exactly the dropped product equation. When the constraint rank equals the number of reads, `h=k`, the exponent is `-j-1` and does not grow with `k`. "As many independent control slopes as desired cost no extra address exponent" is this cancellation. A transcript whose constraint rows are dependent still pays `k-h`.

Display (2). Transcripts `(NM)^k`, the same row count `N^{2c-1-h}`, and a slice of dimension `≤ j-c-g`, give exponent

`-j - 1 + (k-h) + 2(k-g)`.

The identity `3k - h - 2g = (k-h)+2(k-g)` was checked in SymPy. Full physical control, `h=g=k`, collapses to `-j-1`, the same exponent as a full-rank slope readout. The sentence "free at this precision" matches that exponent.

`g=k` if and only if `W` has no nonzero vector supported on the read set: the projection of `W^⊥` onto those coordinates has rank less than `k` exactly when a nonzero read-supported vector is orthogonal to `W^⊥`, hence lies in `W`.

Exchangeable validation. An affinely independent set in dimension `≤ j-2` has size at most `j-1`. Among `L+1` exchangeable samples, the fresh index fails to be captured with probability at most `(j-1)/(L+1)`. The note explicitly refuses the no-slack claim for an arbitrary one of `j` training samples. That refusal matches the off-line example above.

### Projective shape rigidity

`proofs/dot-round-28-slopes-projective-shape-rigidity.md`, display (1).

Four monomials of constant cross-ratio have equal exponents. If `n_2<n_3` after sorting, `ord_0 F = n_3-n_2>0`. If both extremes vary and the middle two exponents agree, the limits at `0` and `∞` are `b_3/b_2` and `b_2/b_3`, which differ for distinct positive `b_i`. SymPy checked both on `(b_i)=(2,3,5,7)`. A single varying exponent is then fixed by the three constant anchors. The lemma holds on these cases.

Source affine rank `≤ 3` means the exponent vectors lie in a 3-dimensional affine subspace, so their linear span has dimension at most 4. An invertible projection onto four coordinates meets `(log R)^h` in at most `N^4` points. The ratio images of the `2h` tensor contribute `N^{2·(2h)·ρ}=N^{4ρ h}`. The product is `N^{4+4ρ h+ε}`. The `4` is the linear rank, not the affine rank. Counting `N^3` would be the wrong projection.

For a degree-`d` rational mate and `h≥4d+2`, the same anchor argument gives affine rank `≤ 4d` and count `N^{4d+1+4ρ h+ε}`. The `d=1` positivity argument is better by one, `N^4` against `N^5`, and the note says so. Polynomials of degree `d` need `h≥2d+2` and give `N^{2d+1+4ρ h+ε}`.

Unconditioned probability of a bad `h`-tuple is `O(N^{-(h-4)+4ρ h+ε})`. The collision inflation `N^{ρ h}` produces `N^{-(h-4)+5ρ h+ε}`. At a positive terminal, Cauchy–Schwarz with `Ξ_{t,h}≤ N^{2σ h}` halves the prior and adds `σ h`:

`N^{-(h-4)/2 + (2ρ+σ) h + ε}`.

At `h=5` this is `N^{-1/2 + 10ρ + 5σ}`. With `ρ=1/300000` and `σ≤ρ`, the exponent is `-1/2+15ρ<0`. The note's "polynomially small at the original `ρ`" holds. At a general `ρ`, the same expression is negative when `10ρ+5σ<1/2`. At `ρ=σ=1/20` it is positive, and the note does not claim that case.

A common product at all `j` slots leaves at most two positive words of the same ordered shape: the original, and `(a/r_i)` with `a^j = R^2` when that positive rational exists. A positive scale is unique. That count is exact.

### MDS barrier

`proofs/dot-round-28-slopes-mds-high-filling-barrier.md`.

`d=T^{j-1}` and `d'≤(T+2)^{j-1}`, so `d'/d=(1+2/T)^{j-1}→1`. For each fixed `j,s` and any `ε'>0` there is a finite `T` with `s(1+d'/d)<2s+ε'`. The script finds one by doubling `T`. Output count `(C H)^{s(d+d')} ≤ M^{2s+ε''}` for large `N`, because `H∼ M^{1/d}` and `d` is fixed before `N`. One output therefore has at least `M^{j-2s-ε''}` fillings, and the pivot upper bound is `M^{j-2s}`.

The terminal probability of `j!(N/j)` ordered tuples, each of fiber mass `M^{j-2s}/(NM)^j`, is exactly `(j!/j) N^{1-j} M^{-2s}`. Conditional density `M^{-(2s+ε)}=N^{-2(2s+ε)}` meets `N^{-2σ j}` when `2s+ε ≤ σ j`. The construction saturates the training-note filling threshold and keeps the unconditional terminal too small to be a high-rate counterexample. The note says this, and the exponent confirms it.

Full spark: the coefficient of `∏_{i∈J} r_i` in a `2s`-column minor is a product of two Vandermondes, and equal-weight squarefree monomials that differ by a multiple of `(1,...,1)` on `∏ r_i=1` are equal. The rerun of the JavaScript experiment found `498` full-spark minors, `4754` Laurent terms, `466` masks and `1538` exact zero checks at `maxJ=9`.

Interior trades: `B w^J=0` preserves both numeric sums because `x_i=a_i u_i` and `y_i=r_i a_i u_i`, and `a_i=Σ_b i^b Q^b` is the same factor on both. Adding `w^J` to the digits stays inside the grid for an interior word. That is a construction, not an extraction.

---

## Newer Dot-1 and Dot-3 commits

The five clusters were diffed from `2045eb47` to both later heads. The only edits inside the clusters are:

| Commit | File | What changed | Check |
|---|---|---|---|
| `9d6a4ee` | decorated gaps, line 44 | a cancelling two-member class still satisfies `F(λ X^{±1})=c F(X)` with `c≠0` | differentiation identity holds |
| `9d6a4ee` | transverse walks, fixture paragraph | collision probability `≫_m N^{-1}` inserted before the moment root | Cauchy–Schwarz on a support of size `O_m(N)` |
| `41f7896` | ratio graph, lines 33–40 | pointwise reveal bound and the core budget `γ ≥ L/2-ρ(s+L)-b` | exponent algebra holds; (4) is an average |

`7a48c7f` adds a Round XXIX unit-block note and does not edit these files.

On `origin/research/dot3-slopes-extraction`, the continuations that cite the five clusters were read for inherited constants.

- Donor power ties (`dot3-authentic-double-fill-donor-paths.md`) give one preassigned monomial per forward gain, hence `d_0≥q` and count `K^q N^{2ρ(L-2q)}`. The same cancellation that produces `8ρ` in Round XXVIII then produces a sufficient palette `K≥N^{4ρ}`. Round XXVIII's `8ρ` hypothesis stays valid; it is not sharp.
- Commit `16e8b88` shows the `4ρ` threshold is sharp for a theorem that uses only the slope spectrum. For any `λ<4ρ`, a large even `k`, and `β` strictly between `λ k/(2(k-1))` and `min(λ,2ρ)`, there are `Ω_k(M^{k-1})` fixed-schedule closed words on a palette of size about `N^λ`, with `M=N^β`, while every law on the palette still has multiplicative Fourier norm above `N^{-ρ}`. The parameter interval is nonempty for large `k`, and the `k=4` diagonal count is `(2/3)M^3` plus lower order. The fixture sits strictly below `N^{4ρ}`, so it does not enter the sufficient regime. It also sits below `N^{8ρ}`, so it does not touch the Round XXVIII hypothesis. The mixed law is padded to a `B_m` subfamily. The note presents it as a slope-spectrum sharpness example.
- Continuous cofactor calibration recovers `N^{-j-2}` when the parameter dimension is `0` and the intersection rank is `k_0=1`: the general exponent `D-j-k_0-1` becomes `-j-2`. That is the trained-cofactor cancellation.
- The global prime note uses the Round XXVIII flat cap at `τ=1/4` with `a log(2m-1)/2 < τ/4-ρ`. At `ρ=1/300000` the gap `τ/4-ρ` is positive for every fixed `m`.
- Round XXIX rational-nuisance charts cite relative unit restriction and the `τ>4ρ` coset law with the same quantifiers.

`proofs/dot3-global-extraction-status.md` records two further Lean files, `SlopesSiblingResampling.lean` and `SlopesDoubleFillCauchy.lean`, compiled elsewhere with axioms `propext` and `Quot.sound`. They are outside the five clusters. The status file states that they do not certify Slopes or AC. Round XXIX's cross-team corrections (`dot-round-29-grok-lacunary-gap-correction.md`, `dot-round-29-maf-geometric-range-and-gap-audit.md`) address other audits at `22a3fbd1` and `a7069ff4`. They do not retract a formula in the five clusters. Those Round XXIX notes were not line-audited here.

## What the notes themselves leave open

Every cluster note, the Round XXVIII status note, and the Dot-3 status note say that unrestricted Slopes is unresolved. The obstructions that are proved are conditional on an all-law failure, on a fixed format, on a paid menu, or on truncated Vojta. A missing extraction of a cheap donor schedule, a missing bound on growing-format minors, and a missing contradiction between the quadratic cross-ratio rank and the mixed energy are open steps. They are not counterexamples, and the sharpness fixtures (the reciprocal walks, the geometric progression, the MDS terminal, the `4ρ` slope-spectrum palette) are labelled as such in the notes. Their terminal masses or their hypotheses sit outside the statements they illustrate.

## Scripts

| Script | What it locks |
|---|---|
| `verify_relative_lambda.py` | `7/2` and `3η` fiber losses, decorated `max(2j,2+3j/2)`, one-third and one-fifth closed forms, component rank, masked exponent `ηK-2ζ jL`, flat-cap room |
| `verify_donor_paths.py` | `d≥ceil(L/2)`, `d_0=max(0,3q-L)`, the `8ρ` and `4ρ` cancellations, reciprocal hops, Hölder interpolation, posterior (4), the new reveal budget, bilinear `4m` |
| `verify_conductor.py` | monomial ratio, valuation `π^2 ML/(32kd)`, factor `128/3`, both cutoffs including equality, projective complement, Lean overlap form |
| `verify_quadratic_rank.py` | packing for every `n≥32`, explicit `j^2/32` constant, Vojta gap, decoder `M≤5`, Klein maps, formal rank, height stress |
| `verify_type_entropy.py` | exact `N^{-2}` cancellation, free-control exponents, shape powers, four-monomial limits, MDS output count |
