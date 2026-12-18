# Independent audit of the affine collision test

**Scope.** Line-by-line audit of `proofs/affine-collision-test.md` (AC) on `research/grok-independent` at `1797456148919e17e7836134fda51b8727096a0b`, together with the parts of `proofs/astra-cube-graph.md` that the reduction invokes. The other two team branches were read with `git show` / `git ls-tree` and were not checked out.

**Verdict.** The finite counting lemma, the greedy extractions, the walk bound, and the implication

> unrestricted rational (AC), at arbitrarily large fixed moments, implies the graph bound (1), hence the integer Erdős–Szemerédi statement

are **PROVEN** as written, for every fixed `δ ∈ (0,1]`, once `n` is large. Estimates I and II imply (AC) at each fixed moment; that direction is **CONDITIONAL** on those estimates. One literal constant in the converse rounding sentence is **REFUTED** and is repaired below without changing the conclusion. Unrestricted rational (AC) itself is **OPEN**. The same collision statement over the bounded-root-discriminant totally real towers of Bloom–Sawin–Schildkraut–Zhelezov is **REFUTED** at every sufficiently large fixed moment. That refutation does not transfer to `ℚ`.

Nothing in this note is a proof of the integer conjecture.

Tags mean:

- **PROVEN** — the claim was re-derived in this audit, including every exponent it uses.
- **CONDITIONAL** — the deduction is correct if a stated external input is granted.
- **REFUTED** — the claim is false, or false in the sense named (reals, a method, a literal constant).
- **OPEN** — not proved and not refuted here.

Scalar identities below were recomputed by `scripts/ac_audit_checks.py`. The script does not prove asymptotics. It checks exact rational comparisons, one explicit matrix, and one rounding example.

## 1. What (AC) asserts

The test lives in the abelian groups `ℚ² × ℚ_{>0}` (Slopes: two additive coordinates and one positive multiplicative coordinate) and `ℚ × ℚ_{>0}²` (Shifts: one additive coordinate and two positive multiplicative coordinates). The operation `★` is componentwise. Commutativity is used and holds.

`ρ = 1/300000`.

**Quantifiers, in this order.** For every fixed integer `B ≥ 1`, for arbitrarily large fixed integers `m`, and then for all sufficiently large `N` depending on `B` and `m`, each of the two labelled configurations admits a law `ν` (allowed to depend on the configuration and on `m`, and allowed to live on a subfamily) such that two independent `m`-lists satisfy

```text
Pr[L_1 ★ ⋯ ★ L_m = L'_1 ★ ⋯ ★ L'_m] < N^{-2ρ m}.     (AC)
```

There is no height bound. The law may be chosen after the labels are known. Failure of (AC), in the sense used by the reduction, means: for that fixed `B`, for all large `m`, there are arbitrarily large `N` carrying a configuration on which **every** law has collision probability at least `N^{-2ρ m}`.

**Slopes.** `N` distinct positive slopes. Each slope has an intercept and `N²` points of the line, with all `N³` abscissae distinct and all `N³` ordinates distinct. The label is `(x, y, r)`.

**Shifts.** `N` distinct nonzero shifts. Shift `h` has `b N²` pairs `y = x + h`, with `1 ≤ b ≤ N^B`, all `2 b N³` endpoints distinct and positive, and the endpoints covered by at most `b` dilates `c_j C`. The label is `(h, x/c_{j(x)}, y/c_{j(y)})`.

**PROVEN.** These are the quantifiers the later sections actually use. A theorem at one fixed `m`, or a saving `o(m)` rather than `2ρ m`, does not discharge (AC). The same observation is made in `dot-ac-status.md` on the sum-product branch and is correct.

## 2. Parameter ledger

Cube parameters, fixed `0 < δ ≤ 1` (the cube note writes `δ < 1`; every identity below also holds at `δ = 1`):

```text
λ = δ/16,    γ = δ²/10^8,    σ = γ²/10^9,    s = ⌈1024/γ⌉.
```

AC parameters:

```text
k = ⌈4/δ⌉,    N = ⌊n^{3λ}⌋,    B = ⌈8/δ⌉,    J = 2^{s+1}.
```

The cube walk uses the smaller length `⌈2/δ⌉`. The AC walk is longer because the additive transition and the backward branching are weaker once I and II are not used.

**PROVEN**, by exact rational arithmetic on a grid of `δ` and on all reduced `p/q` with `q ≤ 4000` for the ceiling ratio:

| Identity | Result |
|---|---|
| `25λ - 2δ = -7λ` | equality, for every `δ`, because `λ = δ/16` |
| `k λ ≥ 1/4` and `7 k λ ≥ 7/4 > 1` | true; equality `kλ = 1/4` on a positive-density set of `δ` |
| `6(k+1)γ ≤ 36δ/10^8 < 3λρ` | true. On the tested grid the ratio of the two ends is at most `0.57024` (`δ = 99/100`). Over `p/q` with `q ≤ 4000`, `(k+1)δ ≤ 11997/2000 = 5.9985 < 6`, which is the inequality behind `36δ/10^8` |
| `30 ≤ 6(k+1)` | true because `k ≥ 4` |
| `3λ B ≥ 3/2 > 1` | true, so `n^{1-μ} ≤ N^B` for large `n` |
| `2ρ = 1/150000 < η = 1/125000 < 10^{-5}` and `2η = 1/62500 < 10^{-4}` | true |
| `v = 2η/(B+4) < a/16` with `a = 1/(B+4)` | true, since `2η < 1/16` |

The constant `ρ = 1/300000` is not ornamental. The converse needs a popularity exponent `η` with `2ρ < η < 10^{-5}` and `2η < 10^{-4}`, so that I applies at `a = 1` and II applies after the base change `n_0 = N^{B+4}`. The chosen pair `(ρ, η)` sits in that open interval.

**Ineffective but finite moment.** `J = 2^{s+1}` with `s = ⌈1024/γ⌉`. The script prints, without building the integer,

```text
δ = 1:     log10(J) ≈ 3.082547×10^10
δ = 1/2:   log10(J) ≈ 1.233019×10^11
δ = 1/10:  log10(J) ≈ 3.082547×10^12
```

The moment required by the comparison in §4.6 is larger than a constant multiple of `J`. It is finite for each fixed `δ`. The reduction is a proof, not a feasible numerical certificate.

## 3. Finite counting lemma

**Claim.** If every label translates at least a fraction `p` of one common finite nonempty `W` back into `W`, then every law satisfies

```text
Pr[product of m labels = product of m independent labels] ≥ p^{2m} / |W|.
```

**PROVEN.** Let `M_ℓ` be the partial permutation of `W` given by translation by `ℓ`, with rows indexed by the image. Let `K = Σ ν(ℓ) M_ℓ` and let `e` be the unit constant vector. Then `⟨e, Ke⟩ ≥ p`, so the largest singular value of `K` is at least `p`. The eigenvalues of the positive semidefinite matrix `KK^⊤` are squares of singular values, hence

```text
tr((KK^⊤)^m) ≥ p^{2m}.
```

Expanding the trace counts alternating forward and inverse translations that stay inside `W`. For a fixed pair of `m`-lists the number of legal starts is at most `|W|`, and it is zero unless the alternating displacement is the identity. Abelianness rewrites that identity as equality of the two unordered `m`-fold products. Therefore the trace is at most `|W|` times the collision probability, which is the lemma.

The inequality direction is the one the reduction needs. Walks that leave `W` are invisible to the trace, so the trace is a lower bound for the collision probability only after division by `|W|`, not an equality. The note's warning that one may not replace this by a claim about unrestricted iterated sumsets is correct: a single popular step does not bound the `m`-fold sumset.

**Explicit matrix, computed.** On `W = {0,1,2,3,4,5}` with the uniform law on translations by `1` and `2`, the minimum return fraction is `p = 2/3` and `⟨e, Ke⟩ = 3/4 ≥ p`. For `m = 1,2,3` the trace dominates `p^{2m}` and the exhaustive collision probability dominates `p^{2m}/|W|`:

| `m` | trace | `p^{2m}` | collision probability | lemma lower bound |
|---|---|---|---|---|
| 1 | `9/4` | `4/9` | `1/2` | `2/27` |
| 2 | `25/16` | `16/81` | `3/8` | `8/243` |
| 3 | `39/32` | `64/729` | `5/16` | `32/2187` |

## 4. The reduction

Assume the graph bound (1) of the cube note fails for arbitrarily large `n`. The cube smoothing, bins, and substochastic walk are used only in their finite form. I and II are not used. The output is a Slopes or Shifts configuration on which every law collides more often than (AC) allows.

### 4.1 Retained bin

**PROVEN** for large `n`.

- Popular differences and ratios are symmetric and inverse-closed: `|T ∩ (T+h)| = |T ∩ (T-h)|`, and multiplication by `r` is a bijection of `ℚ_{>0}`, so `r ∈ R_v(Z)` if and only if `r^{-1}` is. The identity ratio is in `R_v`.
- A maximal packing of the full balls `B(y) = A ∩ yR` inside `A` has at most `b ≤ n^{1-μ}` centers, because the balls are disjoint and each has size at least `n^μ`.
- If `B(z)` meets `B(c)`, the intersection point gives `z/c ∈ R · R^{-1} ⊂ R^{(2)}`. The special cases `z = c`, `z ∈ cR`, and `c ∈ zR` are included because `1 ∈ R`. The four-factor quotient bound in the cube note is the quotient of two such normalized endpoints and is not needed here.
- `3λ B ≥ 3/2 > 1 - μ`, and `N ≥ n^{3λ} - 1`, so `b ≤ N^B` for large `n`. This is false for tiny `n` with `N = 0` or `N = 1`. The reduction only claims large `n`.
- The two-move noise sets have size at most `n^J`. The cube lift produces a set of size at most `n^{2^s}` before the two-move square, and `(n^{2^s})^2 = n^J`.

### 4.2 Pruning shifts

A shift is bad when `|D ∩ (D+h)| > 8 b N³`.

**PROVEN** that at least `N` bad shifts produce a legal Shifts configuration.

For a fixed shift, one used endpoint lies on at most two pairs of that shift (as a left endpoint and as a right endpoint). Those two pairs are distinct because `h ≠ 0`. Before the last pair is chosen, fewer than `2 b N³` endpoints have been used, so fewer than `4 b N³` pairs of the current shift are excluded. The bad shift has more than `8 b N³` pairs, so more than `4 b N³` pairs remain. That is more than the `b N²` pairs required. The same endpoint ledger is global, so all `2 b N³` endpoints are distinct. They are positive because `D ⊂ A ⊂ ℚ_{>0}`, and they lie in the `b` dilates of the set of normalized endpoints.

The script checks the integer form of this slack at `(b,N) ∈ {(1,2),(3,5),(1,10),(4,7)}`: the safe remaining count is at least `37, 1505, 4005, 5493` against needs `4, 75, 100, 196`.

**PROVEN** that fewer than `N` bad shifts may be deleted at cost `o(1)`.

A specified surviving transition satisfies `P(x, x+h) ≤ n^{-δ+3λ}`. The row degree is at least `n^{1-λ}`, a non-failed group has size at least `n^{δ-2λ}`, and at most `n` partners are available, so one shift contributes at most `n · n^{-1-δ+3λ}`. Deleting fewer than `N ≤ n^{3λ}` of them costs at most `n^{-δ+6λ} = n^{-5δ/8}`.

After deletion, `|D ∩ (D+h)| ≤ 8 b N³` and `b ≤ n^{1-μ}`, so

```text
P(x, x+h) ≤ 8 N³ n^{-δ-μ+3λ}.
```

The multiplicative bounds are unchanged from the cube note and do not use II:

```text
max w ≤ n^{-δ+3λ},    Σ w ≤ n^{μ-δ+4λ},
```

because `d_R(r) ≤ |D| ≤ n` and `Σ_r d_R(r) ≤ n^{1+μ+λ}` by counting pairs inside balls of the retained bin.

### 4.3 Pruning slopes

At history `i`, with `V_0 = {0}` and `V_i = r_i V_{i-1} + H`, a slope is bad when some fiber `rv + h = z` has more than `4 N³` representations.

**PROVEN** that the `i = 1` history never fires. `V_0 = {0}` contributes at most one pair, which is not more than `4 N³`. Extraction can occur only for `i ≥ 2`. The later uniform exponent still uses the worst index `i ≤ k`, so this is not a hole.

**PROVEN** that `N` bad slopes at one history produce a legal Slopes configuration. On the line `y = r x - z` the coordinate `r ≠ 0` makes `x ↦ y` bijective, so each previously used abscissa or ordinate excludes one point. Fewer than `N³` used abscissae and fewer than `N³` used ordinates exclude fewer than `2 N³` points from a line of more than `4 N³` points. At least `N²` points remain. The script's integer lower bound at `N = 2,5,10,7` is `18, 252, 2002, 688` against needs `4, 25, 100, 49`.

**PROVEN** that pruning fewer than `N` bad slopes at a step costs at most `N max w ≤ n^{-5δ/8} = o(1)`.

### 4.4 Survival versus branching

**PROVEN.** Detailed balance for the unpruned substochastic matrices is the cube argument: an ordered pair of edges in a group of size `q` carries flow `1/(|F| q)` in both directions, so `π K_0 ≤ π`. Deleting bad shifts, bad slopes, small groups, and additive loops only removes mass. The small-group loss is `o(1)` and the loop loss is `n^{-δ+2λ} = n^{-7δ/8}`. Over the fixed number `k` of steps the surviving mass is `1 - o(1)`, and it remains pointwise dominated by `π`.

If no configuration was extracted, every surviving slope has all fibers of size at most `4 N³`. For a fixed start, endpoint, and multiplier list, backward decoding therefore has at most `(4 N³)^k` branches: the endpoint and the multipliers determine the last residual, and each residual has at most `4 N³` predecessors.

Each concrete path has probability at most the product of the uniform bounds `α = 8 N³ n^{-δ-μ+3λ}` and `w(r_i)`. Summing over at most `n` endpoints, all multiplier sequences, and at most `(4 N³)^k` branches gives

```text
survival ≤ n (4 N³ · α · Σ w)^k
        = n (32 N^6 n^{-2δ+7λ})^k.
```

The factor `μ` cancels. Since `N ≤ n^{3λ}`,

```text
N^6 n^{-2δ+7λ} ≤ n^{18λ - 2δ + 7λ} = n^{25λ - 2δ} = n^{-7λ},
```

the last step being the identity in §2. Hence survival is at most `32^k n^{1 - 7kλ}`. For fixed `δ` the constant `32^k` is fixed and the exponent is at most `-3/4`, so the upper bound is `o(1)`. This contradicts survival `1 - o(1)`.

The extra factor `n` is loose: the path weight already contains the starting mass and `Σ π ≤ 1` would remove it. Keeping it is valid, and `7kλ ≥ 7/4` was chosen so that this loose factor still tends to zero. Replacing `4` or `8` by a larger absolute constant would still be absorbed by `32^k`. The exponent identity is the sharp point, and it holds with equality in the power of `n`.

**PROVEN** as a dichotomy. For all large `n` at which (1) fails, either the Shifts configuration or the Slopes configuration is produced. Both constructions use only finite counting.

### 4.5 One witness set for every label

**PROVEN.**

Slopes labels extracted at history `i` are pairs `(v, -h)` on a line of slope `r`, with `v ∈ V_{i-1}` and `h ∈ H_{6γ}(T)`. The set `V_{i-1}` is a sum of at most `i-1 ≤ k-1` rational multiples of `H`. The cube lift (2), including the empty sum as a singleton and including zero coefficients, places every such `v` in `H_{(i-1)6γ}(T_v)` with `|T_v| ≤ |T|^{i-1}`. Translation by `-h` is popular on `T` at exponent `6γ`, and multiplication by `r` is popular on `Z` at exponent `6γ`. On the product witness the returned fraction is at least

```text
n^{-6γ(i-1)} · n^{-6γ} · n^{-6γ} = n^{-6(i+1)γ}.
```

The product set has size at most `n^{(k-1)J + J + J} = n^{(k+1)J}`.

Shifts labels are `(h, x/c, y/c)` with `h ∈ H_{6γ}(T)` and both normalized endpoints in `R^{(2)}`. Two applications of the product lift, allowing an identity factor so that the two marginal witness sets combine at exponent `η` rather than `2η` in the converse and at exponent `6γ` rather than `12γ` before the quotient here, put each normalized endpoint in `R_{12γ}(Z')`. The three-coordinate overlap is at least `n^{-30γ}`. For `k ≥ 4`, `30 ≤ 6(k+1)`, and `|W| ≤ n^{5J} ≤ n^{(k+1)J}`.

Thus in both cases one may take

```text
|W| ≤ n^{(k+1)J},    p ≥ n^{-6(k+1)γ}.
```

The witness depends on the graph's noise sets and on the extracted history. It does not depend on the law subsequently placed on the labels. This is why the lower bound holds for every law, including a law chosen after the labels are inspected.

### 4.6 Comparison with the AC threshold

**PROVEN** for large `n`, after `m` is fixed from the displayed inequality.

The counting lemma yields

```text
Pr ≥ n^{-m(12(k+1)γ + (k+1)J/m)}.
```

Section 2 gives `12(k+1)γ < 6λρ`, so a finite `m`, depending only on `δ`, makes the parenthesis strictly smaller than `6λρ` by some `η_δ > 0`. Then `Pr ≥ n^{-6λρ m + η_δ m}`.

For large `n`, `N > n^{3λ}/2`, so

```text
N^{-2ρ m} < 2^{2ρ m} n^{-6λρ m}.
```

The power `n^{η_δ m}` dominates the constant `2^{2ρ m}`. Hence `Pr > N^{-2ρ m}` for every law. The source compresses the factor `2^{2ρ m}` into the words "for large `n`". The comparison is valid in that order: `δ` first, then one finite `m`, then `n`, then `N = ⌊n^{3λ}⌋`.

This is an unconditional implication from (AC) to the graph bound, for the complete graph as well as for dense subgraphs. It is not a proof of (AC).

## 5. Cube arguments imported by the reduction

The following finite pieces of `proofs/astra-cube-graph.md` were re-derived. They do not use I or II.

**PROVEN.** Hypercube homomorphism count. If `e = p n²` is the number of ordered edges, the common-neighbor matrix satisfies `Σ c(x,y) = Σ_z d_z² ≥ e²/n` and `Σ c² ≥ (Σ c)²/n²`, so the number of labelled 4-cycle homomorphisms is at least `n⁴ p⁴`. The line graph on ordered edges therefore has density at least `p²`. Induction on dimension produces at least `n^{2^s} p^{s 2^{s-1}}` cube assignments. Loops and the symmetrization `G ∪ G^⊤` are allowed. The numerical form checked by `experiments/astra_cube_checks.py` is a finite regression of this count; `libz3` is not installed in this environment, so that script was not re-executed. The scalar margins it asks Z3 to refute were recomputed directly for the AC parameters in §2. Those AC parameters are not the ones in the Z3 query, which uses the cube length `2 ≤ kδ ≤ 3`.

**PROVEN.** Entropy telescope. Subadditivity makes `D_t/2^t` nonincreasing. The homomorphism lower bound gives `D_s/2^s ≥ (1 - sσ/2) log₂ n`. Across a split, `b_m ≤ 2 h_t - h_{t+1}`, and summing the normalized deficits telescopes to at most `2 log₂ n` per operation. Some dimension therefore has `(b⁺ + b×)/m ≤ (4/s) log₂ n`.

**PROVEN.** Information identity (5). With `Y = U ∘ W` and `S = U ∘ V`, cancellativity gives `H(Y | S, R, e) = H(W | R, e)`, and `Y = W ∘ U`, so

```text
I(e; Y | S, R) = (b_i - b_{i-1}) + I(e; W | R).
```

Also `I(e; W | R) ≤ d_i`. Summing on the index, the two operations contribute two copies of `I(e; W | R)` each, and one outer `d_i`, for a total of `5 Σ d_i` plus the two terminal `b_m`. The average is at most `(4/s + 5 s σ) log₂ n`. With `s ≥ 1024/γ` and `σ = γ²/10^9` this is `< γ log₂ n / 100`.

**PROVEN.** The positive-part bound `E[(log₂(P/Q))₊] ≤ D_{KL}(P‖Q) + 1`, because on `{P < Q}` one has `log₂(Q/P) ≤ Q/P`. Atoms heavier than `n^{-2+γ}` therefore carry mass at most `1/100 + 1/(γ log₂ n)`. If any of the four other costs exceeds `γ log₂ n / 8`, their sum does, and Markov gives mass at most `8/100`. The retained edge set has size at least `n^{2-γ}/2` for large `n`.

**PROVEN.** Output covering. After trimming, `F_e ≤ n^γ P_u` and `F_e ≤ n^γ Q`, with mass at least `1/2`. For an independent set, Cauchy–Schwarz and `Σ min(P_u, P_{u'}) < n^{-3γ}` give `q ≤ 8 n^γ ≤ n^λ` for large `n`. A composition of two exponent-`3γ` moves is an exponent-`6γ` move on the squared lift.

**PROVEN.** Section 3 of the cube note, except the invocation of II. The bin count, the degree deletion, `Σ d_R ≤ n^{1+μ+λ}`, and the structural ball partition are finite. The bound `|D ∩ (D+h)| ≤ n^{1-μ+λ}` is exactly the step that uses II, and AC replaces it by the bad-shift threshold.

**PROVEN.** The numerical room in the cube's own use of I and II, as inequalities only: `24γ < λ/16`, `12 k γ ≤ λ/10^4`, and `6γ ≤ λ/10^5` for the cube length `k = ⌈2/δ⌉ ≤ 3/δ`. These are checks of exponents, not proofs of I or II. The resulting closed-form survival `n^{1 - k(2δ - 8λ)} ≤ n^{-2}` is an algebraic identity at `λ = δ/16`.

**CONDITIONAL.** The cube note's deduction of (1) from I and II. If I and II hold with the stated uniformity in the polynomial size of the noise sets, the forbidden-dilation count and the ball-intersection count close the walk. This audit did not re-prove Qiu's derivation of I and II, nor the truncated Vojta inequality those estimates cite. `proofs/vojta-input.md` states that dependency accurately: Sutherland's reported check is of the bounded-degree truncated height inequality, not of the sum-product deduction.

**PROVEN.** The cube note's §5 dichotomy, read as a finite statement. If an unbounded family violates (1) and neither the ball witness nor the dilation-list witness appears, the walk bound is contradicted. Excluding the witnesses is the only step that imports I and II.

## 6. Converse: I and II imply (AC)

Assume (AC) fails for one configuration at a fixed `m`. Then every law has collision probability at least `N^{-2ρ m}`.

**PROVEN.** `‖f_m‖₂²` equals that collision probability, so `‖f_m‖₂ ≥ N^{-ρ m}`. From `‖f_0‖₂ = 1`, some `j < m` has `‖f_{j+1}‖₂ / ‖f_j‖₂ ≥ N^{-ρ}`. Normalizing gives `Σ_ℓ ν(ℓ) ⟨τ_ℓ f, g⟩ ≥ N^{-ρ}`.

**PROVEN.** Finite minimax. Let `θ = N^{-ρ}` and let `K` be the convex hull of the score vectors `(⟨τ_ℓ f, g⟩)_ℓ` as `f, g` range over nonnegative unit vectors on the finite set `W_0` of products of at most `m` labels. If `K` misses the closed orthant `[θ, ∞)^{|S|}`, strict separation of a compact convex set from a closed convex set supplies a nonzero normal. The orthant forces that normal to be nonnegative, and normalizing it produces a law whose score is `< θ` for every nonnegative unit pair, contradicting the convolution calculation. Therefore some mixture satisfies `E[⟨τ_ℓ f, g⟩] ≥ θ` for every label.

`W_0` is finite of size polynomial in `N` for fixed `B, m`: at most `(m+1) |S|^m`, with `|S| ≤ N³` for Slopes and `|S| ≤ N^{B+3}` for Shifts.

**PROVEN.** Pointwise Cauchy–Schwarz on the mixture gives `Σ_z √(P(z) (τ_ℓ Q)(z)) ≥ θ`. Writing `m_z = min` and `M_z = max`, one has `Σ M + Σ m = 2` and `(Σ √(m M))² ≤ (Σ M)(Σ m) ≤ 2 Σ m`, so the overlap `Σ min(P, τ_ℓ Q)` is at least `θ²/2 = N^{-2ρ}/2`.

**PROVEN.** `min(P, τQ) ≤ min(P+Q, τP+τQ) = 2 min(R, τR)` for `R = (P+Q)/2`. Therefore `R` overlaps every one of its label translates by at least `N^{-2ρ}/4`. Three hundred random rational marginals in the script satisfied the two deterministic comparisons `Σ max + Σ min = 2` and `Σ min(P, τQ) ≤ 2 Σ min(R, τR)`, with no failure.

**PROVEN.** A coordinate projection is a homomorphism, so it does not increase `ℓ¹` distance between a measure and its translate, and the overlap does not fall.

**REFUTED**, as a literal bound for the procedure that is written. "Round down and distribute the remaining units to distinct atoms, with `ℓ¹` error at most `N^{-2}`." On the two-atom law `(1/2, 1/2)` with denominator `D = 3`, rounding down leaves mass `ε = 1/3` and placing the one leftover unit on a new atom produces `ℓ¹` distance `2/3 = 2ε`. The written procedure can move twice the leftover mass. The leftover mass itself is at most `N^{-2}`, because the denominator is `⌈N² |W_0|⌉` and each atom contributes less than one unit.

**PROVEN** after that correction. The overlap changes by at most the `ℓ¹` distance, hence by at most `2 N^{-2}`. The source's overlap-loss sentence already budgets `2 N^{-2}`. For large `N`,

```text
N^{-2ρ}/4 - 2 N^{-2} ≥ N^{-η},    η = 1/125000 > 2ρ,
```

because `η - 2ρ = 1/750000 > 0` and `N^{-2}` is negligible against `N^{-2ρ}`. Lifting the rounded marginal to a set as in the cube note preserves the overlap and keeps the witness polynomial in `N`. Every coordinate of every label is popular at exponent `η` on a common polynomial-size set.

**CONDITIONAL.** Slopes contradict I. Two distinct points on one line give `r = (y_1 - y_2)/(x_1 - x_2)`. Both differences lie in `H_η - H_η ⊂ H_{2η}`, and `r ∈ R_η`. At base `N` and `a = 1`, the inequalities `2η < 10^{-4}` and `η < 10^{-5}` are the hypotheses of I, so fewer than `N` such ratios exist. The configuration has `N` distinct slopes, and all abscissae are distinct, so the denominator is nonzero.

**CONDITIONAL.** Shifts contradict II. Combine the two multiplicative witness sets by a product lift with an identity factor, then take quotients: normalized endpoints of one covering class have quotients popular at exponent `2η`. Change base to `n_0 = N^{B+4}`, `a = 1/(B+4)`, `v = 2η/(B+4)`. Then `n_0^a = N`, the endpoint set has size at most `2 b N³ ≤ n_0` for `N ≥ 2`, and `v < a/16`. II bounds each shift by `b N` representations. The configuration has `b N²` endpoint-disjoint representations.

Uniformity: for each fixed `m` and `B` the witness degree is a fixed power of `N`. I and II, as stated in the cube note, allow that power to be chosen after the exponents and then take `N` large. The quantifier order matches (AC) at each fixed `m`. Since `m` is arbitrary, I and II imply the full moment range (AC) asks for.

**PROVEN** as a logical limitation, and correctly stated by the source. The argument does not show that (AC) implies the full estimates I and II. It only forbids the popular configurations that the minimax extracts from these two label geometries. The counting lemma and the minimax, by themselves, do not produce a small-collision law.

## 7. Is (AC) false over `ℚ` without a height bound?

**REFUTED** over the real embeddings of bounded-root-discriminant towers, at every large fixed moment. This is the argument of `dot-ac-real-slopes-barrier.md` on the sum-product branch. The box-count input is the cited theorem of Bloom–Sawin–Schildkraut–Zhelezov and was not re-proved here. The comparison that turns those boxes into a collision lower bound was checked.

Fix `C > 1` from the tower, `X = 16 √C`, `Y = 4C`, `N = 2^d`. For large `d` the positive unit box supplies `N` slopes and the positive additive box supplies the greedy point selection: fewer than `2 N³` forbidden elements against a box much larger than `2 N³`. Every law's `m`-fold support sits in a product of three boxes of controlled logarithmic size, of cardinality at most `10 [(2mX+1)(2mX e^Y+1)(5mY+1)]^d`. The collision probability is then at least the reciprocal of that cardinality. The `d`-leading condition is `log₂(bracket) < 2ρ m`. For the concrete constants `C = 2`, hence `X = 16√2` and `Y = 8`, the least such integer is

```text
m = 14902601,    log₂(bracket) ≈ 99.350671,    2ρ m ≈ 99.350673.
```

The slack is positive and independent of `d`. For that fixed `m`, large degree makes the lower-order `10^{1/d}` term harmless and produces collision probability strictly above `N^{-2ρ m}` for every law. The same quantifier order as (AC) is essential: `m` first, then `N = 2^d`.

This is not a rational counterexample. A proof of rational (AC) cannot consist only of deductions that remain valid for these real-algebraic configurations. In particular, a field-uniform incidence argument is obstructed.

**PROVEN** as a method obstruction inside `ℚ`, not as a counterexample. For `r_i = 1 + P^i` with `P` divisible by every prime up to a prescribed bound, and `i < j < k < l`,

```text
v_p( (r_i-r_j)(r_k-r_l) / ((r_i-r_k)(r_j-r_l)) ) = (k-j) v_p(P) > 0.
```

The identity `v_p(r_t - r_s) = min(t,s) v_p(P)` holds because `P^{|t-s|} ≡ 0 (mod p)` and therefore `P^{|t-s|} - 1` is a `p`-unit. Three explicit triples computed by the script match this formula: valuations `6, 2, 2` against expectations `6, 2, 2`. Cross ratios are `PGL₂(ℚ_p)`-invariant, so no projective normalization at such a prime keeps four of these slopes distinct in `ℙ¹(𝔽_p)`. Bounded-prime locally injective charts do not decide rational (AC). The original valuation tree sees this family after the translation `r ↦ r - 1`.

**PROVEN** as a height-sensitive complement, using `p_n ≪ n log n`. If every label has height at most `H`, each of the at most `L^{2m}` pairwise `m`-fold comparisons has a nonzero integer witness of `O(m log(2H) + log m)` bits. The bad primes are at most that many in total bit length. A prime outside them, of size polynomial in `N` when `m` and the height exponent are fixed and `L` is polynomial in `N`, preserves the collision polynomial and therefore its minimum. No such height bound is part of (AC). The counting lemma does not create one.

**OPEN** over `ℚ`. The repository's own later status files, through Astra `1797456`, sum-product `63c3c01`, and Dot-2 `cfa8c2a`, all say the same thing: no rational counterexample to unrestricted Slopes or Shifts is known, and no unconditional proof at arbitrarily large fixed `m` is known. This audit did not find one.

A direct support-size attack fails over `ℚ` for a structural reason. In the real tower the `m`-fold support is at most `exp(O(d log m))` with `d = log₂ N`, which is smaller than `N^{2ρ m} = exp(Θ(d m))` once `m` is large. Over `ℚ` an `m`-fold sumset of `N³` rational labels can be as large as `N^{Θ(m)}`, far above `N^{2ρ m} = N^{m/150000}`. Private prime factors in a single coordinate already make the uniform law's multiset collision about `(m/L)^m` on `L` labels, which is smaller than `N^{-2ρ m}`. The line equation `y = r x + t` is what might still force every law to collide. No theorem in the three branches removes that possibility for arbitrary rational lines, and the real tower shows that the forcing mechanism cannot be field-blind.

The necessary rational consequence recorded in that same barrier note is also **OPEN**, not a disproof. A fixed power saving `|AA| ≤ n^{2-δ}` produces, by Cauchy–Schwarz and greedy selection, a zero-intercept Slopes configuration with `N = ⌊n^{δ/4}⌋`. A genuine (AC) law at a large fixed moment would force

```text
max(|mA|, |A^{(m)}|) > n^{δ ρ m / 8 + o(1)}.
```

An iterated theorem of the shape "some large moment gives some positive power" does not imply this linear dependence on `m`. No rational family violating it is supplied.

Partial positive results are not the missing theorem. On the sum-product branch, `dot-ac-unrestricted-growing-moment-savings.md` claims a universal law with Slopes collision `N^{-c log m / log log m}` and, for the uniform Shifts law, collision `N^{-1 - c_B log m}`. Both savings tend to infinity with `m` and are weaker than `N^{-2ρ m}`. They do not prove (AC). This audit did not re-prove that note; the comparison of its stated exponents with `2ρ m` is immediate.

## 8. Status of the logical cycle

```text
I + II  ──CONDITIONAL──▶  (AC) at each fixed m
(AC) at large m  ──PROVEN──▶  graph bound (1)  ──PROVEN──▶  integer ES for every ε>0
```

The two arrows do not cancel the hypothesis. Proving (AC) without I, II, or a height inequality remains the independent arithmetic task named in the source, and it is **OPEN**. The integer conjecture is not declared solved by this reduction.

## 9. Checks

Command, from the repository root:

```bash
python3 grok-research/01-ac-audit/scripts/ac_audit_checks.py
```

It uses only the standard library. The output quoted in §§2–7 is the output of that command. `experiments/astra_cube_checks.py` was read and not run, because `libz3` is absent here. No Lean build was run. No claim is taken from an unread file.
