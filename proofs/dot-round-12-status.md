# Round XII: Lean verification of integer sum–product

## Main conclusion

**Externally kernel-certified full proof.** The proof release of Alpöge and an anonymous collaborator contains a full Lean proof of the stronger number-field/many-fold theorem. The December 16 independent audit checks the exact target with only the three standard Lean axioms. The [source and verification record](dot-round-12-alpoge-verified.md) identifies the pinned upstream tree, exact formal statement, proof wrapper, and public kernel/comparator logs.

We separately verified the integer specialization in Lean 4.19 against the same published comparator definitions (definition equality by reflexivity). This is not a new independent full proof from this project, and the 4.19 interface check does not import the large 4.34 solution module. The external proof and our specialization are separate checked artifacts. **LOCAL INDEPENDENT KERNEL REPLAY: PASS (December 17).** The strict six-worker nanoda 0.4.17 run checked the exact 2,936,632,068-byte exported solution with SHA-256 `1b14421dc5dd16cff69cd8f79ede1b56279ae5aec1cbb47fd192270fd2ad5343`. It printed the named target, reported 162,845 checked declarations with zero errors, and exited 0 with only the three standard Lean axioms permitted. See the [replay script](../formal/replay-erdos-szemeredi.sh) and the [actual archived replay log](../formal/erdos-szemeredi-replay.log). This is a local independent Rust implementation of the Lean proof kernel, in addition to the prior external Lean and comparator audits.

## Our formalization of Qiu's route

All six GPT-6.2 Astra Ultra agents actually worked on the following independent directions. The original task was the Qiu–Vojta chain; the complete direct external certificate was found in the course of the search. No other model or separate Codex job was started.

| Direction | Lean result | Precisely what is not yet proved |
|---|---|---|
| Final deduction and alternating walks | `QiuBridge.es_from_walk_extraction`; exact real-exponent conclusion; symmetric substochastic kernels, endpoint recovery and probability contradiction | The explicit `WalkExtraction` hypothesis from §§2–3 and Estimates I–II |
| Fixed differences | `estimate_II_of_monomialCap`, giving the full desired Estimate II as an implication, with graph pruning, nondegenerate records and scale estimates proved | The `MonomialCap` analytic bound (Proposition 7.1) |
| Congruences and samples | Signed-sum count (Lemma 13.3), adaptive transfer, row/target counts, low-fiber bound, exceptional-edge counting and residue-refinement contradiction | Full sampling-table construction and arithmetic simultaneous-congruence theorem needed for Estimate I |
| Entropy | Full rare-atom binary inequality (Lemma 6.2); finite-law chain rules, information bound for uniform overlaps, smoothing-packing estimate | Complete smoothing and multiplicative entropy theorems (Lemma 3.1, Theorem 6.1 and Proposition 7.1) |
| Geometry and exact interface | Laurent determinant nonvanishing, divisibility and specialization; exact comparator definitions and integer specialization | Full geometric Vojta applications (Propositions 5.1 and 8.1) |
| External proof | Pinned direct proof target, verified export checksum and strict replay script | Done: local strict proof-export replay, exit 0. Native source rebuild not rerun. |

The repository now has 23 newly added Lean modules with a combined 406 local theorem/axiom declarations inspected by the whole-local-theorem audit (including helper theorems). Modules with hypotheses remain explicitly conditional. Every module compiled; all theorem dependencies were confined to `propext`, `Classical.choice`, and `Quot.sound`. The checker was also tested on deliberately invalid fixtures, rejecting both a synthetic additional axiom and `sorryAx`.

## Reproduction and artifacts

- [Formal verification scope and module index](../formal/README.md)
- [Actual compiler and dependency-audit output](../formal/round-12-audit.log)
- [Strict local axiom checker](../formal/check-qiu.py)
- [Pinned external proof replay](../formal/replay-erdos-szemeredi.sh)
- [Updated research README](../README.md)

**Open in the independent local effort:** proving the full chain of Qiu's paper in one Lean environment, without importing an unproved premise. This remains a separate mathematical formalization project, not a missing step in the external full proof. No priority claim or peer-review certification is made.

Baseline: `a376995b36e24d173013109b6681ff6075026a9a`. Work confined to `research/sum-product-investigation`.
