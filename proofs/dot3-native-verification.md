# Native Lean verification: original AC and integer Erdős–Szemerédi

**PROVEN.** The proof source is
[`856869244f76ae1c922bcdc788384b4d623ff551`](https://github.com/redlydi/Erdos-Sum-Product-Research/commit/856869244f76ae1c922bcdc788384b4d623ff551)
on `research/dot3-slopes-extraction`. The two terminal theorems use no
assumptions of AC, Slopes, Shifts, or auxiliary arithmetic estimates:

* `Dot3AC.integer_sum_product_closed`: signed integer Finsets.
* `Dot3AC.positive_integer_sum_product_closed`: nonempty positive integer
  Finsets, with literal Cartesian pair-image sum and product cardinalities
  verified by the proof boundary.

The same collection checks `Dot3AC.affineCollision_closed`,
`Dot3AC.slopesUniform_closed` and `qiuPhysicalShiftsClosed`. The separate
native proof statements for Slopes and original AC preserve the initial
quantifier order, actual physical labels, and strict collision threshold.

## Verified evidence

* Lean 4.34.1, build ID `5045d0056413266e57c625dcd7c365b10e377c52`.
* The 118-file source manifest was checked against a fresh archive of the
  proof commit. Its SHA-256 is
  `47dd56152ebccb2a833a5e1f9b99f6b1ce0e590207e6d3bfd7abc5898cc56c10`.
* The complete local native `lake build` and fail-closed proof audit ran
  with warnings treated as errors and exited **0**, reporting **5055 jobs**.
  The native project modules were compiled from the manifest, not from
  previous local Dot-3 object files. The pinned Qiu prerequisites were
  built separately from source under the same compiler.
* Independent `leanchecker -v ESClosedNative` replay of the final
  declarations exited **0**. This command checks the module's declarations
  in their imported environment; it is not the `--fresh` mode.
* [Native CI](https://github.com/redlydi/Erdos-Sum-Product-Research/actions/runs/50327863808)
  passed the standalone arithmetic build and the complete native Lake build
  and proof audit on the exact proof snapshot. The hosted logs confirm
  5055 successful native build jobs and the same final provenance counts.
  The checked job is `155247412768`.
* [Auxiliary and physical Shifts CI](https://github.com/redlydi/Erdos-Sum-Product-Research/actions/runs/50324511913)
  independently built the pinned arithmetic, the named closed physical Shifts
  theorem, and the native sampling and residue-fibre components.

| Kernel declaration | Checked transitive constants |
|---|---:|
| `Dot3AC.slopesUniform_closed` | 110,133 |
| `qiuPhysicalShiftsClosed` | 108,363 |
| `Dot3AC.affineCollision_closed` | 110,482 |
| `Dot3AC.integer_sum_product_closed` | 111,163 |
| `Dot3AC.positive_integer_sum_product_closed` | 111,164 |

Each axiom report is exactly `[propext, Classical.choice, Quot.sound]`.
The proof-body audits require the actual physical and arithmetic stages;
they reject external final Estimates I/II and finished external ES
proofs. The geometric inputs are the pinned Lean theorems
`Erdos52.Cover.covering` and `Erdos52.laurent_cancellation`; their
proofs are built and consumed, not introduced as axioms. See the
[native replay guide](../formal/native-ac/README.md) for the mathematical
and toolchain boundaries.

## Initial CI regression

The first supplied run failed before Lean checked a negative test: Elan
could not find a default toolchain after the test changed to its isolated
working directory. Commit
[`35a9e131385537046db498abf0f26f78e72ad8e9`](https://github.com/redlydi/Erdos-Sum-Product-Research/commit/35a9e131385537046db498abf0f26f78e72ad8e9)
resolves the already pinned executable before isolating fixtures; no guard
was weakened. The follow-on build exposed a missing source relation, restored
in
[`aae4623a47cf36c41f46c4909e75e4fbb4af9758`](https://github.com/redlydi/Erdos-Sum-Product-Research/commit/aae4623a47cf36c41f46c4909e75e4fbb4af9758).
[The repaired Lean 4.19 run](https://github.com/redlydi/Erdos-Sum-Product-Research/actions/runs/50322846856)
passed all nine fixtures, the Lake build, and the separate declaration audit.
The native proof uses only Lean 4.34.1 objects; it does not depend on importing
the 4.19 build.
