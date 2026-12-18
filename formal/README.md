# Formal verification

This directory separates a published complete Lean certificate from the project's own independent formalization work. A checked implication is not a proof of its assumptions.


## Current AC-route development (18 December 2026)

The complete paper route is indexed in [proof dependencies](../docs/PROOF_DEPENDENCIES.md) and its formal obligations in the [roadmap](../docs/FORMALIZATION.md). Our end-to-end AC and ES theorems are **not yet kernel-certified**.

| Module | What is checked | Explicit boundary |
|---|---|---|
| [SlopesSpectralSelection.lean](SlopesSpectralSelection.lean) | Finite heavy/rare valuation-filter tree, rare-depth bound, weighted energy unrolling and extraction of a large leaf. Compiled and independently rerun under Lean 4.19.0; exit 0. | The one-step analytic norm inequality is a local premise; no Fourier layer construction or full Slopes proof is assumed. |
| [SlopesRecordSelection.lean](SlopesRecordSelection.lean) | Finite orientation and common-high-cell selection, including actual triangular iteration and distinct cell addresses. Independently rerun under Lean 4.19.0; exit 0. | The near-ball and separating-record bounds are explicit local premises, not a proof of the arithmetic table. |
| [SlopesValuationLayer.lean](SlopesValuationLayer.lean) | Signed rational p-adic least-layer repetition, finite collision cover, two-marked-slot Hölder and layer normalization. Independently rerun under Lean 4.19.0; exit 0. | The restricted character orthogonality identity and application to actual spectral frequencies remain to be connected. |
| [SlopesIndexedOrthogonality.lean](SlopesIndexedOrthogonality.lean) | Orthogonality from normalized invariant measure and character separation; actual indexed signed-word integral/count identity and norm bound. Independently rerun under Lean 4.19.0; exit 0. | The actual dual/Haar construction and its character data are separate premises; not a full Slopes proof. |
| [SlopesOriginalLawBridge.lean](SlopesOriginalLawBridge.lean) | Actual iid ordered-word mass and Hilbert norm identity in an arbitrary discrete abelian group, common normalized original-law vectors, many rows and genuine distinct same-row secants, support bound and slope cancellation. Independently rerun under Lean 4.19.0, exact source blob, exit 0. | The corresponding Fourier/spectral measure and arithmetic popularity lift are not yet assembled here. |
| [SlopesCommonSpectrum.lean](SlopesCommonSpectrum.lean) | From actual original word mass, construct one normalized spectral measure, bound its density by realized endpoint support, and lower-bound every subsequent subset's even moment using the same actual selected secants. Independently rerun under Lean 4.19.0; exit 0. | Ordinary measurable unit character and Haar orthogonality data are explicit premises; their canonical full rational-group instantiation and arithmetic popularity lift are not yet assembled here. |
| [SlopesTriangularMass.lean (Astra, pinned)](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/c244458c0505916c423fe8b08de74fb1d5147192/formal/SlopesTriangularMass.lean) | Finite decoding and collision cap; the source audit records exit 0. | The residue readings and their fiber bounds must still be constructed. |

To check the new local finite module from a matching Lean/Mathlib workspace, run:

~~~bash
cd formal
lake env lean SlopesSpectralSelection.lean
lake env lean SlopesRecordSelection.lean
lake env lean SlopesValuationLayer.lean
lake env lean SlopesIndexedOrthogonality.lean
lake env lean SlopesOriginalLawBridge.lean
lake env lean -o SlopesOriginalLawBridge.olean SlopesOriginalLawBridge.lean
lake env bash -c 'export LEAN_PATH=".:$LEAN_PATH"; lean SlopesCommonSpectrum.lean'
~~~

The three reported theorems rare_depth, energy_from_leaves, and exists_large_leaf use only propext, Classical.choice, and Quot.sound. A root rerun against the same source confirmed exit code 0. The independent reruns of SlopesRecordSelection and SlopesValuationLayer likewise reported only these three standard axioms for all six printed theorems (exists_split, select, two_marked_holder, repeated_min, collision_cover, layer_square).

The [combined local axiom-audit log](ac-local-audit-2026-12-18.log) records all 39 local theorem/axiom declarations from these four modules under the standard allowlist, not only the printed top-level results. The [original-law bridge replay](ac-original-law-replay-2026-12-18.log) separately records the exact source SHA-256, standard axiom reports, and successful local run using a complete Mathlib workspace.

The [common spectrum replay](ac-common-spectrum-replay-2026-12-18.log) separately records the independently verified exact Git source and four printed theorem axiom reports.

The following sections document the separate external certificate and historical local modules. They are retained for reproducibility, not presented as the new AC-route proof.

## 1. Complete published theorem

The direct Alpöge–anonymous proof of Erdős–Szemerédi was checked by [Sutherland's December 16 independent audit](https://math.mit.edu/~drew/alpoge-anon-claude/projects/03-effective-mordell-skolem-ridout/index.html). Its verified target is `ErdosSzemerediProof.theoremProved : ErdosSzemeredi.Statement`. It includes a many-fold bound over number fields. No additional conjectural hypothesis is needed to deduce the integer case.

The local files [ComparatorSignature.lean](ComparatorSignature.lean), [DirectIntegerBridge.lean](DirectIntegerBridge.lean) and [ComparatorSignatureBridge.lean](ComparatorSignatureBridge.lean) check the exact published statement's interface and its specialization to two-fold sums/products and all positive real exponents. The signature file contains only definitions, not an asserted proof. These three files use Lean v4.19.0; they do not import the large external v4.34.1 solution. The externally audited theorem and the checked implication are distinct artifacts.

The [certificate replay script](replay-erdos-szemeredi.sh) downloads the byte-pinned export, checks SHA-256, and replays the proof with nanoda, allowing only Lean's three standard axioms. The export is approximately 2.94 GB uncompressed. Our local run checked **162,845 declarations without errors and exited 0**; the [actual output](erdos-szemeredi-replay.log) confirms the named theorem and the three permitted axioms. The default script uses six workers; set `LEAN_REPLAY_THREADS` for another worker count.

```bash
bash replay-erdos-szemeredi.sh
```

See [the evidence record](../proofs/dot-round-12-alpoge-verified.md) for source provenance and the independent checker logs.

## 2. Qiu formalization

The following modules contain actual Lean proofs of selected parts of Qiu's [December 15 manuscript](https://doi.org/10.5281/zenodo.25202122), not a full kernel-checked derivation of the manuscript's Theorem 1.1.

| Module | Scope |
|---|---|
| [QiuESReal.lean](QiuESReal.lean), [QiuESQuantifiers.lean](QiuESQuantifiers.lean) | Exact real-exponent conclusion; distinct supports and final finite-size adjustment, conditional on the large-set bound. |
| [QiuWalk.lean](QiuWalk.lean), [QiuPairKernel.lean](QiuPairKernel.lean), [QiuWalkScales.lean](QiuWalkScales.lean), [QiuWalkToES.lean](QiuWalkToES.lean) | Resampling transition kernels, endpoint reconstruction, probability comparison, and the final implication from an explicit missing `WalkExtraction` premise. |
| [QiuFixedDifference.lean](QiuFixedDifference.lean), [QiuRationalDifference.lean](QiuRationalDifference.lean) | Two-color path pruning, nondegenerate arithmetic records, and full Estimate II conditional on the explicit `MonomialCap` bound. |
| [QiuAdaptiveSampling.lean](QiuAdaptiveSampling.lean), [QiuSignedSumCount.lean](QiuSignedSumCount.lean), [QiuEstimateIRefinement.lean](QiuEstimateIRefinement.lean) | Conditioning, signed-sum counting, low-fiber comparison, exceptional-edge counting and adaptive residue refinement. The full sampling-table construction and Estimate I remain incomplete. |
| [QiuBinaryEntropy.lean](QiuBinaryEntropy.lean), [QiuEntropyKernels.lean](QiuEntropyKernels.lean), [QiuRecordEntropy.lean](QiuRecordEntropy.lean), [QiuEndpointInformation.lean](QiuEndpointInformation.lean), [QiuSmoothingCounts.lean](QiuSmoothingCounts.lean), [QiuSmoothingPacking.lean](QiuSmoothingPacking.lean) | Full rare-atom binary entropy lemma 6.2, finite-law accounting, endpoint information, and packing. The full smoothing and multiplicative entropy theorems remain incomplete. |
| [QiuAlternant.lean](QiuAlternant.lean), [QiuGeometricArithmetic.lean](QiuGeometricArithmetic.lean), [QiuSpecialization.lean](QiuSpecialization.lean) | Laurent determinant nonvanishing, local divisibility, algebraic height-inequality arithmetic, and polynomial specialization for uniform finite samples. The geometric Vojta applications still need formalization. |

The round's whole-local-theorem axiom audit checked 23 Lean files (406 local theorem/axiom declarations, including internal helper theorems) against the standard allowlist. It rejects a hidden additional axiom and rejects `sorryAx`; it does not claim that explicit theorem parameters have been discharged.

## 3. Reproduce the local checks

Use the pinned [lean-toolchain](lean-toolchain) and [lakefile.toml](lakefile.toml). With Elan installed:

```bash
cd formal
lake update
lake exe cache get
python3 check-qiu.py
```

On an already provisioned matching Mathlib workspace, `python3 check-qiu.py --mathlib /path/to/mathlib` reuses its cache. The script runs the ordinary Lean compiler, builds dependent modules in a temporary directory, examines every local theorem/axiom dependency, and fails on `sorryAx` or any axiom outside `propext`, `Classical.choice`, and `Quot.sound`.

The earlier helper modules are separate:
- `GraphCS.lean` and `Counting.lean`: finite combinatorial inequalities and conditional energy covers.
- `Flow.lean` and `VectorEnergy.lean`: [signed flow](Flow.md) and [vector energy](VectorEnergy.md).
- `ResearchChecks.lean`, `ValuationTransferChecks.lean`, `ResiduePeelingChecks.lean`, and `MixedPrefixChecks.lean`: elementary arithmetic and congruence identities.

They do not themselves prove the full conjecture.
