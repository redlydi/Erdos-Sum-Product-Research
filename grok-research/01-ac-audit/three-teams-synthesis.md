# Three-team synthesis

Read-only snapshot, 18 December 2026. Branches were inspected with `git fetch --all`, `git ls-tree`, and `git show`. They were not checked out, committed to, or merged.

| Branch | Role in this note | Tip read |
|---|---|---|
| `research/astra-breakthrough` | Team Astra. Identical to `research/grok-independent` at this tip | `1797456148919e17e7836134fda51b8727096a0b` |
| `research/sum-product-investigation` | Team Dot-1. AC program through Round XXVI, mostly Slopes at the tip | `63c3c010cdf763081f4c5d5f3943c7ad5ca0b4fc` |
| `research/dot2-algebraic-spectral` | Team Dot-2. Algebraic, spectral, and packet work, mostly Shifts at the tip | `cfa8c2ab8243278fbded0776f522eebb19176dbd` |

The three lines diverge at `f959411a88a4468ec6d1618d61767a5cfe2e7bc4`. Everything before that commit is shared. Astra then has 110 files. Dot-1 has 617. Dot-2 has 491. The line-by-line re-proof in this directory is the AC note and the cube reduction it imports. Statuses of the other notes are the statuses those branches record, checked against the openings, theorems, and numerical cutoffs cited below. They are not fresh proofs of several hundred papers.

The integer conjecture is **OPEN** as an independent theorem of this repository. Both Dot branches record an external Lean certificate and a Qiu–Vojta chain. This audit did not replay either certificate, and neither is used as a lemma in the AC audit.

## 1. Shared trunk

These arguments are on all three tips because they predate the split. They prove statements about restricted families. They do not prove the unrestricted conjecture, and the trunk's own README says so.

**PROVEN** on the stated classes, as written in the trunk and not re-opened here:

- Height-and-rank control of ambiguous sums: if `A` lies in `uΓ` times a logarithmic-height ball of radius `L`, with `rank(Γ) = r`, then the number of ordered `k`-tuples whose sum has another representation is at most `exp(O_k(1+r+L/log(2+L))) n^{k-2} |AA|`. Small `r` and `L` give the exponent `2-o(1)`. Reference: `proofs/collisions.md`, `proofs/sharpness.md`, `proofs/fields.md`.
- Full products of a bounded-height coefficient set with a dense box in a fixed-rank multiplicative lattice, in a fixed number field: the `k`-fold sumset misses the full simplex by `O((log Y / Y)^ρ)`. Reference: `proofs/lattice.md`.
- Sets whose elements have average `o(log n / log log n)` distinct prime factors, later improved to average `o(log n)`: exponent `2-o(1)`. Reference: `proofs/few-prime-factors.md`, `proofs/mixed-prime-inverse.md`.
- Multiplicative cubes with pairwise coprime generators: a uniform sum-and-difference exponent `1.97469495`, with a matching ceiling for the spherical-code method used to prove it. Reference: `proofs/boxes-code-barrier.md`. The earlier exponent `1.97272` is in `proofs/boxes-strong.md`.
- Long geometric blocks `B{1,q,…,q^{d-1}}` with `d / log|A| → ∞`: sums and differences `2-o(1)`, and a positive-density quadratic bound when `d ≥ |A|^ε`. Reference: `proofs/entropy-multipliers.md`.
- Elementary gcd/lcm separation, fraction energy, multiscale lattices, height doubling, p-adic Sidon and energy criteria, affine generator boxes, and random subcubes from coprime pools. Each hypothesis is part of the theorem. References: `proofs/arithmetic.md`, `proofs/energy.md`, `proofs/multiscale.md`, `proofs/height-doubling.md`, `proofs/padic-sidon.md`, `proofs/padic-energy.md`, `proofs/affine-generator-boxes.md`, `proofs/random-subcubes.md`.

**REFUTED** as general statements, by explicit examples in the trunk:

- A uniform bound `min(E₊, Eₓ) ≤ n^{3-δ}`: an interval union a geometric progression has large additive energy.
- An absolute bound on the maximum multiplicity of coprime-support pair sums inside a cube: the Chinese-remainder construction in `conjectures/primitive.md` makes that multiplicity arbitrarily large. The entropy conjecture stated there remains **OPEN** and would give `2-o(1)` only for the full cube.
- Transfer of the all-moduli congruence condition from additive cubes to arbitrary sets: additive cubes satisfy the condition and still have the maximum number of products (`proofs/all-moduli-residue-obstruction.md`). Local shadows and orientation codes likewise kill several proposed deductions without touching the integer conjecture (`proofs/local-shadow-obstruction.md`, `proofs/support-orientation-sharpness.md`).

**OPEN** already in the trunk, and still open as an independent argument: arbitrary finite `A ⊂ ℤ_{>0}`. The literature survey `literature/status.md` records the real conjecture as **REFUTED** by Bloom–Sawin–Schildkraut–Zhelezov, and the strongest unconditional real exponent it checked as the Zhang–Wang–Zeng consequence `135/101 - ε`. That survey did not audit every lemma of that preprint.

## 2. Team Astra

Astra's new contribution is a graph reduction, then a second reduction that replaces Estimates I and II by the affine collision test, then a sequence of geometric constraints on hypothetical failures.

### Graph reduction

`proofs/astra-cube-graph.md`. For a directed graph on a positive rational `n`-set, `λ = δ/16`, `γ = δ²/10^8`, `σ = δ⁴/10^{25}`. If the edge set has size at least `n^{2-σ}`, then under I and II the sumset or the product set of those edges exceeds `n^{2-δ}`.

**PROVEN** in `ac-independent-audit.md`: the finite engine. Cube counting, the entropy telescope, the information identity, the popular-move covering, the bins, and the weighted walk with the `μ`-cancellation. The numerical margin `n^{1-k(2δ-8λ)} ≤ n^{-2}` is an identity at these parameters.

**CONDITIONAL**: the appeal to Qiu's Estimates I and II, which that paper deduces from a truncated height inequality. `proofs/vojta-input.md` separates this from a machine check of the sum-product deduction. Sutherland's reported Lean check is of the height inequality, not of I, II, or the graph argument.

### Affine collision reduction

`proofs/affine-collision-test.md`. Full audit: `ac-independent-audit.md`.

**PROVEN**: the counting lemma `tr((KK^⊤)^m) ≥ p^{2m}`, both greedy extractions, the branched survival bound `32^k n^{1-7kλ}`, the common witness set of size `n^{(k+1)J}`, and the implication from (AC) at a sufficiently large finite moment to the graph bound. The moment is finite and enormous (`log₁₀ J` is already `10^{10}` at `δ = 1`).

**CONDITIONAL**: I and II imply (AC) at every fixed moment, by the minimax, the overlap `N^{-2ρ}/4`, and one application of I on Slopes or II on Shifts.

**REFUTED**: the literal sentence that the written rounding procedure has `ℓ¹` error at most `N^{-2}`. The procedure can move `2N^{-2}`. The overlap budget of `2N^{-2}` already covers that, and `η = 1/125000 > 2ρ` still absorbs it for large `N`.

**OPEN**: rational (AC) with no height bound, at arbitrarily large fixed `m`, for every fixed center budget `B`.

**REFUTED**, not over `ℚ`: the identical statement for the real points of the bounded-root-discriminant towers, at every large fixed `m`. For the concrete box constants `C = 2`, the leading logarithm drops below `2ρ m` at `m = 14902601`. Details and the bounded-prime cross-ratio obstruction are in the audit.

### Later Astra geometry

Round XV (`proofs/astra-round-15-status.md`) and the two notes after it stay inside necessary conditions.

**PROVEN** there on supplied data, as those notes state, and not re-proved line by line here:

- Slopes word bounds out to degree `o(log² N)`, and a Galois-isotypic bound for bounded-degree algebraic roots without a joint splitting hypothesis (`astra-round-15-near-quadratic-word-degree.md`, `astra-round-15-varying-algebraic-roots.md`).
- One physical iid law from alternating projective observations, a projective Bessel inequality, and a jet bound at a distinguished pin (`astra-round-15-mixed-capacity.md`, `astra-round-15-projective-pins.md`). A compressed nonstationary jet would give the exponent; its existence is not forced. That step is **CONDITIONAL**.
- Stress dimension of pinned Shifts cycles, and an elementary paired-output bound on two-forest graphs (`astra-round-15-physical-cycle-stress.md`). The exact Pappus regression in `experiments/astra-round-15-pappus-rank.py` is a finite certificate for one configuration, not a general theorem.
- Incidence and genus bounds for true re-pairings, and a denominator-prime lower bound for a rich product bin inside one polynomial index chart (`astra-round-15-true-repairing-incidences.md`, `astra-round-15-index-chart-spherical-code.md`).
- Branch-cover control of adaptive discriminant menus (`astra-round-15-discriminant-menus.md`).
- Eight local Lean lemmas in `formal/AstraRound15Local.lean`, recorded with an exit-0 log. They are local identities, not the energy theorems.

**REFUTED** as proposed deductions:

- Universal deformation of relative rational slopes from exact 3:3 words. A rigid fixture still has a good joint law (`astra-round-15-anchored-slopes-rigidity.md`).
- Passage from the paired cycle tests alone to the scalar high-moment exponent. An additive parabola separates them (`astra-round-15-physical-cycle-stress.md`).
- The hope that having both an additive three-seed repair and a multiplicative three-seed repair, in every palette, forces a small sumset and a small product set. `proofs/astra-simultaneous-flat-repair-barrier.md` builds arbitrarily large positive integers, partitioned into `n^{2/5-o(1)}` palettes of size `n^{3/5+o(1)}`, in which every element has both repairs in every palette, while a `1-o(1)` fraction of ordered pairs has a unique unordered sum representation and a unique unordered product representation. Both supports have size `(1/2+o(1))n²`. The construction was read in full. The base-`(2t+1)` digit separation and the carry gap `D_{b+1} > 4m(D_b+m)` do what the note claims. The coloring argument is a standard second-moment deletion and was not re-expanded numerically.

**OPEN**, and stated as the remaining gap in `astra-collision-posterior.md`: a half-collision can be predicted only at a cost that still permits one large component of superpolynomial relative height. The posterior bounds are necessary conditions. They do not produce the single iid law (AC) requires. The normalized pair-rank lower bound in that note uses the Evertse–Schlickewei–Schmidt theorem on a walk of fixed length; it is **CONDITIONAL** on that theorem and does not close AC.

## 3. Team Dot-1

Dot-1 owns the long AC program: `proofs/dot-ac-*.md` and Rounds VII–XXVI. The tip is Round XXVI and is entirely about Slopes.

### What they treat as imported

**EXTERNAL, NOT RE-AUDITED HERE.** The README says a Lean certificate of Levent Alpöge and an anonymous collaborator was replayed locally: 162,845 declarations, exit 0, log `formal/erdos-szemeredi-replay.log`. This audit did not run that replay and does not treat it as an internal proof.

**CONDITIONAL.** `proofs/dot-ac-round-8-full-ac-height-chain.md` and `proofs/dot-ac-round-11-integer-es-from-vojta.md` deduce both original AC configurations, and then the integer conjecture, from the truncated height inequality plus Qiu's derivation of I and II. The note says this is not an independent proof and not a Lean certificate of AC. That description matches the dependency audited in `vojta-input.md`. The uniform-law strengthening in the same note is additional content inside the conditional chain; it was not re-proved here.

### Unrestricted and partial AC

**OPEN.** Unrestricted rational Slopes and unrestricted rational Shifts at arbitrarily large fixed `m`. The checkpoint `proofs/dot-ac-status.md` says so, and Round XXVI repeats it.

**PROVEN** on restricted inputs, according to that checkpoint and the notes it cites. The list is the map of the approach, not a claim that each proof was re-read to the last estimate:

- Fixed-dimensional and slowly growing rational-function models, including one- and two-radix models, by specialization into a controlled extension and an ideal-unit count (`dot-ac-bounded-dimensional-specialization.md`, `dot-ac-growing-degree-budget.md`, `dot-ac-fixed-parameter-growing-degree.md`).
- Polynomial-length rational progressions and adelic boxes, by a direct divisor argument (`dot-ac-rational-adele-boxes.md`).
- Slopes with separated projective scales, at every fixed moment, with rich fibers (`dot-ac-slopes-separated-projective-scales.md`).
- Progression-rich and reciprocal-polynomial Slopes fibers (`dot-ac-slopes-local-progression-theorem.md`, `dot-ac-slopes-reciprocal-fibers.md`).
- Growing digit boxes under an entropy inequality (`dot-ac-slopes-growing-boxes-and-aligned-layers.md`).
- Shifts with a deep prime-mass hypothesis, and Shifts whose raw collisions or witnesses are sparse along a character-filtered center walk (`dot-ac-shifts-deep-prime-mass.md`, `dot-ac-shifts-twisted-center-trace.md`).
- A sublinear unrestricted saving for both configurations: Slopes `N^{-c log m / log log m}`, uniform Shifts `N^{-1-c_B log m}` (`dot-ac-unrestricted-growing-moment-savings.md`). This is not (AC). A weaker sufficient input for the graph reduction, a divergent sum of dyadic savings, is identified and not proved (`dot-ac-divergent-dyadic-profile.md`).
- Shifts is equivalent to a one-row problem up to the exponent (`dot-ac-one-row-equivalence.md`). Separating the shift values does not remove the unrestricted row.

**REFUTED** as methods or as extensions, by constructions Dot-1 records:

- Real Slopes and real Shifts at every large fixed moment, along the same towers, with specialization to large finite fields that creates no new collisions in their argument (`dot-ac-real-slopes-barrier.md`, `dot-ac-real-shifts-and-primes.md`). The real Slopes support bound is the one checked in the AC audit. The finite-field specialization was not re-checked beyond the statement that new relations would only add collisions.
- Bounded-prime projective normalization, by the slopes `1+P^i`. Checked in the AC audit for the valuation identity.
- Several proposed inverses that survive on examples which already satisfy (AC): disjoint projective minors (`dot-ac-slopes-disjoint-projective-minors.md`), exact short dictionaries that do not yield raw local witnesses (`dot-ac-shifts-dictionaries-local-witness-obstruction.md`), and a dense two-block row on which every law fails at least one multiplicative marginal while a joint law succeeds (`dot-ac-shifts-growing-factorials-and-uniform-obstruction.md`).
- A same-scale spectral upper bound can miss the Shifts minimum by a polynomial factor (`dot-ac-spectral-gap-cross-scale.md`). The note says the cross-scale direction remains valid.

### Rounds XIV–XXVI, in one paragraph each

The round status files are the authoritative scopes. Each round says the independent conjecture and unrestricted AC stay open.

- **XIV.** Polynomial-word deformation and multiradix models for bounded-dimensional function fields; Shifts palette localization; neighbor-trained adaptive orders. Necessary conditions and counterexamples to intermediate claims.
- **XV–XVII.** Rich fibers, chart colorings, fixed-moment energies in rank-free triple bins, and a weighted all-moment bound for fixed-degree rational inverse charts. Hypotheses are chart or degree hypotheses.
- **XVIII.** A common-operation dictionary: under a hypothetical double deficit, almost every operand has a three-seed representation in one operation from a power-smaller dictionary. Astra's later flat-repair construction shows that the repair conclusion without the two small-support hypotheses does not force those hypotheses.
- **XIX.** Rectangular descent, p-adic minimum forecasts, and escort frames. The high-relative-height region is explicitly left open.
- **XX–XXV.** Anchor orbits, paid secant recovery, posterior-stable integral generation, positive repair cores, and a full maximal-ray obstruction. The ray obstruction needs the actual high-rate positive terminal; a giant-ray palette with integral erasure stability is not a counterexample.
- **XXVI**, tip `63c3c01`. Hereditary bundle rank, mixed-supplier girth, integral secant rigidity, and one-coordinate chart banks. The chart-bank theorem gives linear-in-`m` decay `N^{-2j/5+o(1)}` for abscissae that already lie on a common short digit chart. The status file says this structure is not forced from an arbitrary rational failure. The concrete missing statement is that a failed closed positive core cannot simultaneously have large per-prime cuts, a large secant index, and high hereditary repair rank. A row-block extension of the digit theorem was added in the same round and is marked there as not independently audited end to end. That marking is respected here: **OPEN** as an audited claim, **CLAIMED** by its author.

## 4. Team Dot-2

Dot-2 shares Dot-1's early AC files and then builds an algebraic and spectral layer. Its fifth-pass status and the night checkpoint both say full rational AC is open. The tip continues that Shifts program.

### Packet and spectral layer

**PROVEN** on the packet hypotheses those notes name, as recorded, not re-derived here:

- Sparse Laurent images of a supplied rank-`r` parameter group have additive `m`-fold collisions `exp(O_{m,s}(1+r)) M^m` (`dot2-sparse-algebraic-specialization.md` in the first-pass status). The chart is an input.
- Nominal name budgets for Shifts packets of bounded slot number inside a fixed finite `GL₂(ℤ)` menu: four and five slots in full, six and seven in the single-relation and signed-anharmonic cases, and selected several-relation patterns (caps, Sidon blocks, standard-direct `2+3`). The night checkpoint `dot2-night-ac-checkpoint.md` records which menus remain outside, including genuinely nonsigned `H` legs. A nominal budget is not a proof for arbitrary moments or arbitrary centers.
- p-adic similarity entropy: a small sumset limits popular valuation shifts and gives near-quadratic sums for a superlogarithmic stack of powers of one ratio (`dot2-p-adic-similarity-entropy.md`). A small product set does not force the same shifts; squarefree cubes are the obstruction named there.
- Local Lean checks in `formal/Dot2NightLocalChecks.lean` and the later `Dot2Night1*.lean` files. The checkpoint reports exit 0 and the three standard axioms for the declarations it prints. Those are local lemmas.

**REFUTED** as extractions:

- Flat weighted spectra do not characterize failure. There are rational Shifts configurations with flat twisted singular spectra and tiny optimized energy; the center budget for exact flatness is sharp in order (`dot2-joint-flat-spectral-and-incidence.md`).
- Presence of many irreducible balanced cycles does not characterize failure (`dot2-physical-path-dictionaries.md`).
- A Boolean transversal can fail for every one of its laws while the rich configuration satisfies AC (`dot2-night-cyclic-physical-rank.md`). Cyclic rank gain is not an unrestricted extraction.
- Individual positive witnesses of every root do not force a small universal palette (`dot2-night-hidden-slopes-and-common-bin-barrier.md`).
- Global padding can satisfy AC on a disjoint-row transversal that has no repeated nonunit ratio and no fixed-rank mass (`dot2-night-slopes-profile-and-full-palette-barriers.md`).

### Finite-moment theorems at the original `ρ`

These are the strongest unconditional ranges Dot-2 states. The arithmetic comparison with `ρ = 1/300000` was recomputed. The geometric inequalities those ranges rest on were not.

**PROVEN** as a numerical cutoff of the stated exponents, and **CLAIMED** as a theorem in the cited note:

- Slopes, no height or rank restriction, every fixed `2 ≤ m ≤ 824987`: `dot2-night-slopes-triple-prefix-incidence.md`, from `2ρ m < 11/2 - 24ρ`. At `m = 824988` the two sides are equal (`slope_next_cmp = 0` in the script), so the strict inequality stops at `824987`. This is not arbitrarily large `m`.
- Shifts with one center, uniform law, every fixed `3 ≤ m ≤ 1049999`: `dot2-night-single-center-shifts-moments.md` and the convex-row bound in `dot2-shifts-convex-moments-and-local-gauges.md`. The exponent used is `7 - 2ε`, and `2ρ · 1049999 < 7`, while `2ρ · 1050000 = 7`. The endpoint `m = 1050000` is explicitly not inferred from that display alone.
- A uniform raw saving per doubling of the moment, `E_{2k} < n^{-δ} E_k` for some absolute `δ > 0` and large `n` (`dot2-shifts-convex-moments-and-local-gauges.md`). Iterating a doubling saving produces a sublinear function of `m`, not the linear saving `2ρ m`. The note says this, and says arbitrary gauge rank is still open.

**OPEN.** Both original configurations at arbitrarily large fixed moments; the passage from bounded packets or one-center rows to arbitrary `b ≤ N^B`; a linear-in-`m` bound for mixed translated rational rows.

## 5. Closed, refuted, and open

**PROVEN** inside this repository, for restricted `A` or restricted configurations:

- The trunk theorems in §1.
- The finite cube engine and the implication (AC) `⇒` graph bound `⇒` integer conjecture.
- The implication I+II `⇒` (AC), as a deduction from those estimates.
- Many structured AC theorems: rational-function models, progressions, separated scales, digit charts, one-center Shifts up to an explicit moment, Slopes up to an explicit moment, and a sublinear unrestricted saving.

**CONDITIONAL**, and not an independent proof:

- Qiu I and II, the graph bound, and full rational (AC), all of them from the truncated height inequality. The external Alpöge certificate, if accepted, would settle the integer conjecture by a different route. It was not replayed here.

**REFUTED**:

- The real and unbounded-degree forms of AC, at large fixed moments.
- Field-uniform and bounded-prime-normalization proofs of rational AC.
- The literal rounding constant `N^{-2}` in the AC converse; the corrected constant `2N^{-2}` still works.
- A list of intermediate strategies: all-moduli transfer, both-operation palette repairs without small supports, flat spectra, cycle presence, paired cycle tests alone, and several dictionary shapes that coexist with a good law.

**OPEN**, and this is the independent target the three branches agree on:

- Unrestricted rational Slopes at arbitrarily large fixed `m`, with arbitrary fibers and no height bound.
- Unrestricted rational Shifts at arbitrarily large fixed `m`, for every fixed `B`, including rows whose centers are arbitrary.
- Any deduction of those two statements that does not import a height inequality or an external certificate.
- The integer conjecture as a theorem proved inside this repository from those statements.

The three programs are trying to force one iid law on the original labels whose `m`-fold collision is `N^{-2ρ m}`. Astra reduced the integer problem to that sentence and then constrained the geometry of a failure. Dot-1 pushed the Slopes failure into hereditary secant rank and digit charts, and showed the charts give the linear saving once they are present. Dot-2 pushed Shifts into packets, gauges, and finite moments, and showed one center and a doubling inequality. In each case the missing step is the same: the structure that would feed the saving is not known to follow from the mere failure of every law.
