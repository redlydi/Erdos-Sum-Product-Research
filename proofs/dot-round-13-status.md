# Round XIII: Independent research after the external proof

**OPEN: no new independent proof of unrestricted integer Erdős–Szemerédi or both original AC configurations in this round.** The already checked external proof remains documented separately; it was not invoked as an arithmetic shortcut, and its certificate was not replayed. The present arguments use ordinary group, lattice, entropy, unit-equation and Mordell–Lang results with their hypotheses stated.

Exactly six GPT-6.2 Astra Ultra agents started in parallel, five for mathematical discovery and the sixth for independent audit and Lean. All contributed real results. No separate Codex job or model substitution was used. Starting HEAD `b52e7c4025bfbb7f781bf215e07f4be9df365f13`; related Astra HEAD `979b66e222e9dd3f8a53e2832e545c922e0626a1` was read without changes.

## 1. Slopes — substantial independent advance

[Adaptive prime-probe theorem](dot-round-13-sublogarithmic-slopes.md): for M distinct rational ratios from common short integer words, with ambient dimension d=o(log N) and anisotropic covolume budget o(log N log log N), the multiplicative collision probability at each fixed moment m is at most M^(−m) N^o(1), without any restriction on the multiplicative rank of the ratios. The proof combines adaptive lattice-index coding and a Shearer count of repeated rare prime departures, followed by deterministic repair of singleton deviations. It is not a generic polynomial-evaluation assertion.

This proves original Slopes AC at each fixed m on sufficiently many actual rows admitting their own polynomial-volume rational GAPs of rank o(log N), even with unrelated generators of arbitrary heights. It removes the previous nonannihilation/polynomial test for these compressed rows. An independent direct-integer corollary: every n-element positive integer subset of such a word box has |A^(m)|≥n^(m−o(1)) for every fixed m, without a small-sum assumption. [Anisotropic joint spectra](dot-ac-round-13-anisotropic-spectrum.md) and [mixed three-row Möbius rigidity](dot-ac-round-13-three-row-mobius.md) give additional rank constraints.

**Missing:** the Astra common-prefix inverse gives coefficients evaluated at unbounded rational slope parameters. Its symbolic compression does not establish a sufficiently small short-word box for the actual scalar carrier. The [rank-one compression barrier](dot-ac-round-13-rank-one-compression-barrier.md) refutes inferring a bounded-rank polynomial-index GAP from such a rank statement alone; the stronger critical-scale multiplicative example is in the adaptive prime note. Neither is an AC counterexample.

## 2. Shifts — elliptic-source obstruction resolved

[Uniform elliptic-image energy](dot-ac-round-13-elliptic-shifts-mordell-lang.md): using established uniform Mordell–Lang and connected-kernel cancellation, finite sets of M distinct scalar values on a degree-bounded elliptic image have additive and multiplicative m-energy at most K_(m,d)^(1+r) M^m, where r is the rank of the occupied point-difference group. This works for arbitrary selection of rational points on a fixed triple-product fiber, and uniformly on varying curves when the occupied rank is small. It therefore resolves the six-edge fixed elliptic-source obstruction at the averaged collision level, not just for a carefully selected sample. Cubic classes of a(1+a) in genuine stars yield a height-free occupied elliptic-rank obstruction. [Orbit trades and primitive primes](dot-ac-round-13-elliptic-shifts-orbit-trades.md) additionally classify persistent raw identities and independent palettes on fixed cyclic families.

**Missing:** forcing sufficiently concentrated cubic classes or low occupied elliptic rank on arbitrary physical rows. Arbitrary centers and unrestricted row data do not give that concentration for free.

## 3. Direct integer route — sparse rational and Minkowski charts

[Sparse rational-image moments](integer-round-13-sparse-rational-images.md): a direct unit-equation/torus argument bounds all fixed additive moments of sparse rational images of bounded-rank groups; multiplicative moments also obey the estimate for nonmonomial maps. Constants depend on sparsity and moment, not degree or coefficient heights. A fully post-product choice of arbitrary row-wise and column-wise bounded Minkowski-sum charts from unrelated small-rank groups cannot cover noticeably more than one quarter of a typical crossed sum grid. The key is that on each unit-equation cell, two Laurent sums of product z must be monomial units, so all actual rational middle factors lie in one low-rank valuation flat. The note also proves a two-observation energy bound and constructs a thinning example ruling out deriving two-view ambiguity solely from one-view product deficit and high rank.

**Missing:** forcing the applicable chart cover or a rich joint-observation fiber from both full support deficits, rather than from entropy alone.

## 4. New mechanism — complementary rank, mixed invariants and rotation

[Complementary-rank and pinned-rotation theorem](integer-round-13-complementary-rank-and-pinned-rotation.md): a matroid min-max argument shows that either a sum fiber admits separately multiplicatively independent choices in both operands, or one low-rank group covers exactly one endpoint of almost all its pairs. Products on the other three quarters of two such genuine grids have uniformly bounded multiplicity. A unit-equation/KST argument imposes chart-rotation information cost on true product-sibling grids, even after observing the products. The mixed invariant (a+b)^2/(ab) has a pinned conic restriction. On the *actual* product diagonal, fixed gcd gives an affine valuation projection of the normalized share, hence concentration of the shares in a low-rank flat requires polynomially many distinct gcds on those same representations.

**Missing:** ruling out the joint rotation/gcd diversity at the global n² scale. A local Cartesian grid of r_s r_t factors need not have that scale.

## 5. Inverse structure and counterexamples — actual fibers and binary digits

[Two-sided adaptive tries](integer-round-13-two-sided-adaptive-tries.md) prove that under simultaneous fixed deficits, nearly every actual product posterior resists all product-adaptive predictors with too few mistakes, in any prescribed prime order. In particular typical true product fibers have a topological binary decision subtree of depth Ω(log n) on distinct prime queries; this is stronger than affine rank alone, and is not a claim of a common fixed-coordinate cube. [Shared-light binary digits](integer-round-13-shared-light-digits.md) strengthen the necessary condition to Ω(log n) distinct aligned light primes for ANY least-significant-first digit interleaving. The proof uses conditional KL, robust joint block lists, and sparse orientation repair. The companion note also derives robust shattering and provides precise fixtures separating adaptive and fixed-coordinate conditions.

**Missing:** finding a contradiction between the necessary online branching/shattering structure and additive compression. Repeated-digit or conditional-support shattering is not independence of actual arithmetic generators.

## 6. Independent verification

The auditor checked the joint-prime lattice/counter code, adaptive trie decoding (including binary carries), torus and connected-kernel energy proofs, fixed-source overlap, complementary rank, conic and chart-collapse arguments. Two finite algebraic modules were compiled with Lean 4.19 and Mathlib:

- [DigitCompressionAudit.lean](../formal/DigitCompressionAudit.lean): bounded signed no-carry and affine-relation lifting (2 named theorems).
- [CollisionRepair.lean](../formal/CollisionRepair.lean): singleton signed-balance repair, uniqueness under balanced modal forecast, and two binary parity facts (4 named theorems).

Both exit 0; each printed only standard Lean axioms (or a subset). These are local kernel lemmas, not an end-to-end formalization of this round's major analytical or algebraic-geometry theorems.

Exact executable checks were independently rerun: [anisotropic spectra](../experiments/round-13-anisotropic-spectrum.js) (90,400 words), [prime collision decoder](../experiments/round-13-adaptive-prime-collision.js) (84,104 balanced tuples), [adaptive branch](../experiments/round-13-adaptive-branch-check.js) (549,120 designated factors), [digit carry](../experiments/round-13-adaptive-digit-check.js) (8,696 pairs), and [complementary rank](../experiments/round-13-complementary-rank.js) (50,638 matroid partitions and 34,225 shifted-pair identities). These tests are separate from mathematical proofs.

## Next mathematical target

The strongest new result is the near-minimal fixed-moment energy theorem for actual low-complexity rational carriers. An independent full proof would require a genuine passage from arbitrary physical Slopes to such a carrier or a new estimate for the complementary high-complexity case, plus unrestricted Shifts (or a complete direct integer argument). None of these missing implications is being treated as an established lemma.

All proof notes and test code are saved in `research/sum-product-investigation`; neither `main` nor the Astra branch was merged or modified.

## Commit index

- Slopes: [f39ed38](https://github.com/redlydi/Erdos-Sum-Product-Research/commit/f39ed384a5dd19144710a69fc4f0e242a3ad363a), [0341603](https://github.com/redlydi/Erdos-Sum-Product-Research/commit/0341603e70697c654b5417913df930737eb7f3f2), [f1fc40c](https://github.com/redlydi/Erdos-Sum-Product-Research/commit/f1fc40cf2a2ad365b26ae8d4356502729768053e).
- Shifts: [daa771f](https://github.com/redlydi/Erdos-Sum-Product-Research/commit/daa771f424565de027d532188c6c4f6fc0d2c629), [7fb9014](https://github.com/redlydi/Erdos-Sum-Product-Research/commit/7fb90145cc01d7b5ce2027a4f07ed0c4171c51c9).
- Direct sparse rational images: [253f6ca](https://github.com/redlydi/Erdos-Sum-Product-Research/commit/253f6ca30768cf07c63c822b07b4bbd0b2056a2c).
- Complementary rank and pinned rotation: [83efbf3](https://github.com/redlydi/Erdos-Sum-Product-Research/commit/83efbf35bd1603cefed71becb28b2f3ed6ccd).
- Adaptive inverse structure: [99e9c2f](https://github.com/redlydi/Erdos-Sum-Product-Research/commit/99e9c2fe0274f32afe83cb14504346f48693cbd2), [f8af9ad](https://github.com/redlydi/Erdos-Sum-Product-Research/commit/f8af9adeb0e45361d027e61814a36f673ee8bf99).
- Audit and formal lemmas: [9c2cab2](https://github.com/redlydi/Erdos-Sum-Product-Research/commit/9c2cab2c10bbaf1fed94efdf56619626d42ad12b), [1668f9f](https://github.com/redlydi/Erdos-Sum-Product-Research/commit/1668f9f353ca5da5573f4dcc1637a06abec135f2), [f204566](https://github.com/redlydi/Erdos-Sum-Product-Research/commit/f204566289862871006f3a459e8de780db752352).

[Complete branch comparison](https://github.com/redlydi/Erdos-Sum-Product-Research/compare/b52e7c4025bfbb7f781bf215e07f4be9df365f13...research/sum-product-investigation). Every new file was re-fetched and compared to the exact verified content.
