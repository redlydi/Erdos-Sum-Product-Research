# DOT-3: physical Shifts and the Affine Collision reduction

This is the **project's own formalization**, not an invocation of an external
Erdős–Szemerédi theorem. The underlying paper deduction and its external
arithmetic inputs are in [the Round IV audit](../../proofs/dot3-r4-full-ac-dependency-audit.md).
The versioned [Round V integration status](../../proofs/dot3-r5-lean-integration-status.md)
states which endpoints have and have not been established.

## Reproduce

Lean **4.19.0**, Mathlib **c44e0c8ee63ca166450922a373c7409c5d26b00b**.
This intentionally does not import compiled Qiu v11 artifacts (Lean 4.34.1).
With a matching toolchain installed:

~~~sh
cd formal/ac
lake update
lake exe cache get
python3 check.py
~~~

You may pass `--workspace /path/to/already/provisioned/lean-4.19-project`.
The script checks the exact versions, builds the unmodified sibling files in
import order, and separately audits all local theorem, definition, opaque and
axiom transitive axiom dependencies. It treats warnings as errors, rejects
`sorryAx`, and accepts only `propext`, `Classical.choice`, and `Quot.sound`.
See [the replay log](verification-2026-12-18.log) for module SHA-256, commands'
outcomes and axiom lists. A local no-axiom theorem with an explicit input is
not evidence that the input has been discharged.

## Round VI endpoint

`ACToInteger` checks `Dot3AC.integerTarget_of_affineCollision :
Dot3AC.AffineCollision → Dot3ES.IntegerTarget` on Lean 4.19.0. The premise
is the original physical rational AC, not a smoothed-graph assumption.
`ACToIntegerBoundary` audits the literal theorem type. See the [Round VI
dependency map](../../proofs/dot3-r6-lean-status.md). AC itself has not yet
been checked unconditionally.

## Interfaces

* `ACDefinitions` and `ACLawTransport`: exact physical addresses, independent
  word laws, aggregation of repeated numerical labels, and the same fixed
  moment for both layouts. `ACJoin` is the exact conditional integration point
  for Dot‑1’s uniform Slopes theorem and the one-block arithmetic input. `ACWordConvolution` proves finite word identities.
* `ACCollisionGroup`: exact rational groups with nonzero unit coordinates,
  and Cartesian product return counts. Shared Slopes integration can transport
  a physical address law without replacing it by a deduplicated label law.
* `CommonMovesWord`: a genuine weighted alternating-path proof of the return
  obstruction for every moment. `Dot3PhysicalReturn` plugs in both exact
  layouts. The parameter modules check the real/natural floor, gauge budget,
  and order of quantifiers independently of extracting a return board.
* `PhysicalShiftWalk` and `ACShiftRow`: physical named-gauge paths and their
  monomial records in the exact `ShiftsLayout`.
* `Dot3SmoothingGlue` and `Dot3SmoothingUniform`: finite entropy calculus,
  conditional laws, retaining a common physical edge set, and maximal centers.
* `ACAdaptiveSurvival`, `ACGroupedKernel`, and the layout modules: exact
  reversible-kernel balance with the actual incidence marginal, history-based
  deletion, backward rational walk fibers, and the two genuine layout branches.
* `ESStatement`: independent Mathlib statement and the signed-integer
  transfer from the positive-rational target, including bounded-size inputs.

`QiuFixedDifference.lean` is reused byte-for-byte from Dot‑1 at
[fedc8aea71010b9a985fdbdff2c8f906d7756ad1](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/fedc8aea71010b9a985fdbdff2c8f906d7756ad1/formal/QiuFixedDifference.lean).
Our physical Shifts proof uses its generic finite pruning/branching lemmas;
it does not import a finished Estimate II or an external ES result.
