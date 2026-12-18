# Erdős–Szemerédi Sum–Product Research

Research on the integer sum–product problem, rational affine collisions, additive and multiplicative energy, and formal verification in Lean 4.

## Research question

For every finite nonempty set $A\subset\mathbb Z_{>0}$ and every $\varepsilon>0$, the Erdős–Szemerédi conjecture asks for a constant $c_\varepsilon>0$, independent of $A$, such that

$$
\max\{|A+A|,\ |AA|\}\ge c_\varepsilon |A|^{2-\varepsilon}.
$$

Here $A+A=\{a+b:a,b\in A\}$ and $AA=\{ab:a,b\in A\}$. This project investigates unrestricted integer sets, as well as structural mechanisms that might yield independent, simpler proofs.

## Current status

**A full external Lean-certified proof of the integer conjecture exists.** The December 2026 proof by Levent Alpöge and an anonymous collaborator includes a stronger number-field and many-fold theorem. [Andrew Sutherland's independent verification](https://math.mit.edu/~drew/alpoge-anon-claude/projects/03-effective-mordell-skolem-ridout/index.html) reports that the exact formal target `ErdosSzemerediProof.theoremProved` passed the Lean kernel, comparator, and independent kernel checks with only `propext`, `Classical.choice` and `Quot.sound`.

The exact published certificate was also independently replayed locally in this project with nanoda: **162,845 declarations checked, no errors, exit 0** ([captured log](formal/erdos-szemeredi-replay.log)). The specialization to two-fold sums and products over $\mathbb Q$ gives the integer result. This repository formally checks the specialization against the published statement's definitions. It also documents a separate route through the rational-point truncated Vojta inequality and Xihe Qiu's [Theorem 1.1](https://doi.org/10.5281/zenodo.25202122), whose premise is supplied by the [independently checked Vojta theorem](https://math.mit.edu/~drew/vojta/).

**Attribution and verification boundaries:** the external full proof is not an original discovery of this project. The project’s own spectral AC route has a [complete paper deduction with standalone arithmetic inputs](proofs/dot3-r4-full-ac-dependency-audit.md), without importing Qiu Estimates I–II or the external finished theorem. Its end-to-end Lean replay is not complete. The [Lean AC package](formal/ac/README.md) records the verified modules and the actual remaining interfaces. The project makes no claim of peer review or scientific priority for its own results.

| Result | Status | Reference |
|---|---|---|
| Full integer Erdős–Szemerédi | External, kernel-certified | [Source, audit, and specialization](proofs/dot-round-12-alpoge-verified.md) |
| Full integer bound via Qiu–Vojta | Literature-dependent deduction | [Proof by specialization](proofs/dot-ac-round-11-integer-es-from-vojta.md) |
| Full rational Affine Collision Conjecture (AC) via Qiu–Vojta | Literature-dependent deduction | [Both original configurations](proofs/dot-ac-round-8-full-ac-height-chain.md) |
| Project spectral Slopes → full AC → integer bound | Paper deduction from named auxiliary theorems; end-to-end Lean replay open | [Proof and dependencies](proofs/dot3-r4-full-ac-dependency-audit.md), [Lean AC package](formal/ac/README.md) |
| Formalized parts of Qiu's proof | Kernel-checked local theorems; remaining hypotheses explicit | [Lean modules and scope](formal/README.md) |

## Independent research results

The following are selected results developed in this repository. Their precise hypotheses and proof status are recorded in the corresponding notes.

**Earlier independent advances (Round XIX).** [True minimum forecasts](proofs/integer-round-19-padic-minimum-forecasts.md), [mixed-switch moment](proofs/integer-round-19-mixed-switch-moment.md), and [unit-residue refinement](proofs/integer-round-19-unit-residue-refinement.md) give genuine rectangular descent and stronger constraints on the dimensions of actual hypothetical counterexamples. [Both-operation proper dictionaries](proofs/integer-round-19-proper-both-operation-dictionaries.md) and [height-separated transfer rectangles](proofs/integer-round-19-transfer-height-rectangles.md) expose the remaining high-relative-height region. [Random physical Slopes palettes](proofs/dot-round-19-slopes-random-physical-palettes.md), [optimized Shifts escort frames](proofs/dot-round-19-shifts-optimized-escort-frames.md), and [independent cubic rotations](proofs/integer-round-19-independent-cubic-rotations.md) advance actual collision-law constraints. See [Round XIX](proofs/dot-round-19-status.md) for precise scopes, independent audits, local Lean checks and the parallel team's separate results. That round did not close unrestricted AC or the integer conjecture.

**Earlier advances (Round XVIII).** [Common-operation dictionary](proofs/integer-round-18-common-operation-dictionary.md) proves a new necessary structural condition for hypothetical simultaneous deficits in arbitrary integer sets: almost every operand has a genuine three-seed representation in one common operation from a power-smaller dictionary. [Prime/name collision covers](proofs/integer-round-18-prime-name-collision-cover.md), [growing-degree and moment estimates](proofs/integer-round-18-growing-degree-prime-cover.md), and [multiplicative](proofs/integer-round-18-unit-chart-coloring.md) / [additive](proofs/integer-round-18-additive-orbit-pole-coloring.md) B_h colorings expand the allowable bounded-index algebraic models. [Disjoint physical Slopes jets](proofs/dot-round-18-slopes-disjoint-conflict-jets.md), [Shifts exterior frames](proofs/dot-round-18-shifts-exterior-frame-compression.md), and [interactive product forecasts](proofs/integer-round-18-interactive-batch-forecasts.md) further constrain possible unrestricted failures. The [Round XVIII record](proofs/dot-round-18-status.md) documents independent audits, four local Lean checks, exact experiments and counterexamples. The independent full conjecture and unrestricted AC remain open.

**Earlier advances (Round XIV).** [Polynomial-word deformation](proofs/dot-round-14-slopes-polynomial-word-deformation.md) and its [multiradix extension](proofs/dot-round-14-slopes-multiradix.md) extend the sharp ratio-carrier bounds to bounded-dimensional function-field models; [physical-star palette localization](proofs/dot-ac-round-14-star-palettes.md) and [mixed elliptic quartic-class bounds](proofs/dot-ac-round-14-mixed-elliptic-star-classes.md) sharpen the Shifts inverse; [neighbor-trained adaptive orders](proofs/integer-round-14-neighbor-trained-adaptive-orders.md) and [primitive quartic diagonals](proofs/integer-round-14-primitive-quartic-diagonals.md) give new necessary conditions for unrestricted integer counterexamples. These results, counterexamples and eight new kernel-checked local lemmas are documented in the [Round XIV record](proofs/dot-round-14-status.md). The independent full conjecture and unrestricted AC remain open.

**Earlier advance (Round XIII).** [Adaptive prime-probe decoding](proofs/dot-round-13-sublogarithmic-slopes.md) gives essentially optimal fixed-moment multiplicative energy for rational ratios of sufficiently compressed integer word boxes, and proves Slopes AC for polynomial-volume row-local progressions of sublogarithmic rank with arbitrarily large rational generators. A direct corollary gives near-maximal iterated products for all integer sets admitting these boxes. [Uniform elliptic-image energy](proofs/dot-ac-round-13-elliptic-shifts-mordell-lang.md) handles fixed elliptic sources in Shifts and variable bounded-degree elliptic sources of sufficiently small occupied rank. These are independent advances, not a proof of unrestricted AC.

- **Adaptive product-fiber structure.** [Two-sided tries and online-predictor obstruction](proofs/integer-round-13-two-sided-adaptive-tries.md), [aligned binary-digit light primes](proofs/integer-round-13-shared-light-digits.md), and [complementary rank and pinned rotation](proofs/integer-round-13-complementary-rank-and-pinned-rotation.md) give necessary constraints on actual hypothetical counterexamples.
- **Sparse rational-image estimates.** [All-moment energy and adaptive Minkowski chart collapse](proofs/integer-round-13-sparse-rational-images.md) use the classical unit-equation theorem and give bounds independent of degrees and coefficient heights.
- **Prime-valuation methods.** [Few-prime-factor estimates](proofs/few-prime-factors.md), [mixed-prime inverse theorem](proofs/mixed-prime-inverse.md), [robust block decoding](proofs/integer-robust-prime-blocks.md), and [light-trie rank theorem](proofs/integer-round-11-light-trie-rank.md). A hypothetical simultaneous deficit forces typical product fibers to escape all sufficiently low-dimensional affine valuation flats, without a bound on ambient prime support.
- **Rational affine collision methods.** [Finite-size collision profile](proofs/dot-ac-round-10-finite-size-area.md), [large-moment tail](proofs/dot-ac-round-11-universal-large-moment-tail.md), [concurrent Slopes secants](proofs/dot-ac-round-11-disjoint-prefix-secants.md), and [local Shifts trace](proofs/dot-ac-round-11-shifts-local-trace.md). These sharpen the reduction and identify obstructions to independent proofs.
- **Direct arithmetic and geometry.** [Projective chart rigidity](proofs/integer-round-11-projective-chart-rigidity.md), [additive normalization](proofs/integer-round-11-projective-additive-normalization.md), and [adaptive chart escape](proofs/integer-round-10-adaptive-chart-escape.md). These give quantitative restrictions on true product-fiber configurations.
- **Special classes.** [Multiplicative cubes](proofs/boxes-code-barrier.md), [deterministic affine generators](proofs/affine-generator-boxes.md), [multiplicative lattices](proofs/lattice.md), and [random subcubes](proofs/random-subcubes.md). The scope of each result is explicitly stated.
- **Counterexamples and method barriers.** [All-moduli obstruction](proofs/all-moduli-residue-obstruction.md), [local-shadow obstruction](proofs/local-shadow-obstruction.md), and [large-moment physical examples](proofs/dot-ac-round-11-universal-large-moment-tail.md). These refute intermediate strategies, not the integer conjecture.

## Formal verification and reproducibility

Two distinct verification tracks are maintained:

1. **External complete certificate.** The published full proof can be replayed with the SHA-pinned export and a strict Lean-proof checker:

   ```bash
   bash formal/replay-erdos-szemeredi.sh
   ```

   The uncompressed proof export is approximately 2.94 GB. See [the certificate record](proofs/dot-round-12-alpoge-verified.md) for the audited source, target theorem and verification boundaries.

2. **Local Lean development.** The formal modules use Lean v4.19.0 and Mathlib v4.19.0. They include the exact real-$\varepsilon$ statement, the external statement specialization, finite path and resampling estimates, the rare-atom entropy inequality, determinant identities, and substantial components of Qiu's Estimates I and II.

   ```bash
   cd formal
   lake update
   lake exe cache get
   python3 check-qiu.py
   ```

   The audit runs the Lean compiler and checks the dependency axioms of every local theorem. Conditional statements are checked as implications; their premises are not silently assumed. See [formal/README.md](formal/README.md) for details.

Reproducible computational experiments are in [experiments/](experiments/README.md). Finite computations are not substitutes for general mathematical or kernel-checked proofs.

## Repository organization

| Directory | Contents |
|---|---|
| [proofs/](proofs/) | Mathematical arguments, reductions, necessary conditions, and counterexamples |
| [formal/](formal/) | Lean source, verification scripts, and formalization scope |
| [experiments/](experiments/) | Reproducible numerical and exact finite computations |
| [literature/](literature/) | References and historical literature comparisons |
| [reports/](reports/) | Earlier research checkpoints |

Research notes use **PROVEN**, **CONDITIONAL**, **REFUTED**, and **OPEN** to distinguish mathematical claims. Formal verification is separately documented. Historic checkpoint notes describe the state of knowledge at the time of writing and are not the current project status.

## References

- P. Erdős and E. Szemerédi, *On sums and products of integers*, 1983.
- X. Qiu, [*The integer sum–product conjecture from the truncated Vojta inequality*](https://doi.org/10.5281/zenodo.25202122), 15 December 2026.
- OpenAI, [*Vojta's conjecture and strong Bombieri–Lang*](https://github.com/openai/math/tree/d8a83e95f2784780115951f4e26343f0de305676/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026).
- L. Alpöge and anonymous collaborator, [formal proof release and independent audit](https://math.mit.edu/~drew/alpoge-anon-claude/projects/03-effective-mordell-skolem-ridout/index.html), December 2026.

**Development branch:** `research/sum-product-investigation`. No merges to `main` are made as part of this research.
