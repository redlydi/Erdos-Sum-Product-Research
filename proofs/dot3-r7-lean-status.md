# Round VII: physical Shifts discharged, rational Slopes linkage

This is a continuation of [Round VI](dot3-r6-lean-status.md), not a claim that the
unconditional integer theorem is in the environment. Baseline
`030df88b4949f4d8973cac98a5d90a87454c1c6d`. Dot-1 read-only
`df875dd9c8d470c7cd1fd9cb6297b63393339854`; Dot-2
`cfa8c2ab8243278fbded0776f522eebb19176dbd`; Astra final
`c244458c0505916c423fe8b08de74fb1d5147192`; Grok
`1797456148919e17e7836134fda51b8727096a0b`. Six real GPT-6.2 Astra agents
at Ultra were reactivated. Only this branch was changed.

## PROVEN: physical Shifts, with its covering premise actually discharged

[Lean 4.34.1 arithmetic and Shifts job](https://github.com/redlydi/Erdos-Sum-Product-Research/actions/runs/50318596510/job/155217522724)
passed both the pinned arithmetic build and the physical endpoint replay.
The checked declaration is
`qiuPhysicalShiftsClosed (B m : ℕ) (hm : 0 < m) :
Dot3AC.ShiftsUniformEventually B m`.
It applies the actual `Erdos52.Cover.covering` from the pinned arithmetic
source, not a local axiom or a supplied hypothesis. Its log reports only
`propext`, `Classical.choice`, and `Quot.sound`. The logged 29,735-constant
scope scan is for the preceding parameterized physical proof. Standard-axiom
audit of the closed declaration and forbidden-constant scanning are distinct
checks. The [core arithmetic-only run](https://github.com/redlydi/Erdos-Sum-Product-Research/actions/runs/50316164890)
also passed. No finished Estimates I/II or external Erdős–Szemerédi result
is used in the physical proof.

The Lean 4.19 target and the Lean 4.34 target are separate source replays.
A 4.34 object is not loadable as a 4.19 proof.

## PROVEN: exact finite components of the Slopes argument

* `SlopesSpectralStop` and `SlopesStopCalibration`: stop at a genuinely
  large vertex of a fixed-depth tree; large children and exact cells are
  quantified separately. The literal thresholds .519, .514, .505, and
  .503 are calibrated in the original size, not in the retained size.
* `SlopesStaticCatalogue`: disjoint physical parent counts at fixed depth
  give the static .012 exponent, independent of how any frequency chooses
  its stopped parent.
* `SlopesSpectralBias` and `SlopesSpectralUnion`: pass from a common
  probability bias to actual large-signal mass and from a fixed finite
  catalogue to a joint Markov bound. The density cost is paid once.
  The final exponent comparison is exactly `J - .370 D < -4/300000`.
* `SlopesValuationPartition`, `SlopesValuationSplit`, and
  `SlopesValuationTree`: actual heavy and single-level rare physical
  cells, exact cardinal partition, and deterministic weighted induction
  charging rare steps by a size potential. The one-layer harmonic
  energy estimate is not asserted by the deterministic induction.

## Build fixes

The first exact failure in [run 50318596493](https://github.com/redlydi/Erdos-Sum-Product-Research/actions/runs/50318596493)
was not a rejected theorem: plain Elan was called in the isolated
fixture directory without any default. Commit `35a9e131385537046db498abf0f26f78e72ad8e9`
resolves the selected compiler from the project directory before creating
fixtures. All original negative tests remain unchanged and passed locally
and [in Actions](https://github.com/redlydi/Erdos-Sum-Product-Research/actions/runs/50321433718).
The latter run exposed a real source omission in the separate build:
`ReadsLaterZero` was missing. Commit `aae4623a47cf36c41f46c4909e75e4fbb4af9758`
defines the exact recursive per-member relation and disables auto-implicit
binding in the three affected modules. A local strict Lake build of the
decoder/selector passed, and the [clean CI replay](https://github.com/redlydi/Erdos-Sum-Product-Research/actions/runs/50322846856)
passed the Lake build stage. The clean proof-boundary audit is a separate stage.

## OPEN: end-to-end Slopes and one-toolchain unconditional endpoint

The checked Slopes components do not yet instantiate a single actual
sequence of choices from an arbitrary failed original physical law through
the retained arithmetic table, cell records and triangular contradiction.
In particular, the good physical addresses, secants, multiplier palette
and spectral law must come from the same convolution step. Independent
existential palettes do not give that linkage. `Dot3AC.integerTarget_of_affineCollision`
is exactly the previously proved implication, not a no-premise theorem.
