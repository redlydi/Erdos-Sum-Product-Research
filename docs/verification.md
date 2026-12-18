# Verification scope and evidence

The public entry point is [`import SumProduct`](../SumProduct.lean). The
[terminal module](../SumProduct/ErdosSzemeredi.lean) contains these closed
theorems:

- `SumProduct.erdos_szemeredi_positive_integers`: for every real
  `ε > 0` there is one `C > 0`, independent of the finite nonempty positive
  integer set `A`, such that
  `C · |A|^(2 − ε) ≤ max(|A + A|, |A · A|)`.
- `SumProduct.erdos_szemeredi_integers`: the same statement for every
  finite nonempty set of signed integers.

Both sets on the right are images of the full two-fold Cartesian power of
`A`; ordered pairs may repeat their entries. This does **not** assert the
conjecture for arbitrary finite sets of reals.

## What is checked

[`scripts/verify.sh`](../scripts/verify.sh) is the local and CI entry point.

1. Check the Lean compiler, exact local Lean source inventory and SHA-256
   digests, the committed Lake dependency revisions, the materialized Git
   checkouts, and the pinned upstream arithmetic source manifest.
2. Build the public package under Lean 4.34.1. The root package makes
   warnings fatal. It does not run the upstream `Answer` or `Review`
   targets.
3. Re-run the [affine-collision](../SumProduct/Audit/AffineCollision.lean)
   and [integer](../SumProduct/Audit/Dependencies.lean) guards directly.
   They compare the **elaborated** theorem types to the literal expected
   types, traverse checked proof bodies, require the intended proof
   dependencies, and allow only `propext`, `Classical.choice`, and
   `Quot.sound`. The no-external-estimate test is on reachable
   declarations, not text in a build log.
4. Check that the ordinary public import exposes both theorems, and
   replay the terminal module with `leanchecker`. The optional
   `--fresh` mode also requests fresh replay of imported proof objects
   through the dependency-audit module.

The proof uses the pinned [Qiu v11 arithmetic
package](https://github.com/jxzd123452/erdos-52-lean/tree/67a22bf6cdb6f6bd178eb767e6d0948750d474d6).
Common prime support, Laurent cancellation, and the relevant finite
congruence, sampling and monomial results are dependencies whose proofs
are built in the same Lean toolchain. The bundled arithmetic source may
contain **unused** declarations. The audited proof uses neither a finished
Qiu Estimate I/II nor an external finished sum–product theorem. The
Slopes and Shifts results feed the original physical Affine Collision
statement and the repository's own AC-to-integer reduction.

## Reading the evidence

- `summary.txt` is written only after the build, direct guards, public
  import check, and kernel replay all succeed. It records the commit
  (when running from a Git checkout), compiler, dependency pins, and
  whether a fresh replay was requested.
- `affine-boundary.log` and `integer-boundary.log` contain the literal
  theorem audit and checked dependency ancestry. `kernel.log` records
  the selected replay command's output.
- `--source-only` checks the source bytes and dependency pins. It does
  **not** build or prove the theorem and does not create `summary.txt`.
- [The Lean workflow](../.github/workflows/lean-proof.yml) also runs the
  actual Lean negative fixtures for extra premises, `sorryAx`, an
  imported nonstandard axiom and a forbidden transitive import. The
  separate shell-driver tests exercise failure propagation with stubs;
  they are not Lean proofs.

For comparison, the
[pre-migration proof commit](https://github.com/redlydi/Erdos-Sum-Product-Research/tree/856869244f76ae1c922bcdc788384b4d623ff551)
passed its
[clean native Lean workflow](https://github.com/redlydi/Erdos-Sum-Product-Research/actions/runs/50327863808).
That is evidence for the pinned historical source, not a substitute for
replaying the current layout. Use the evidence artifact for the exact
revision under review.
