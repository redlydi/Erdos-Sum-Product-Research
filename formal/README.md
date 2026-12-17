# Lean scope and reproduction

**FORMALLY VERIFIED** for the following standalone finite inequalities.

* `GraphCS.lean`, theorem `SumProduct.network_sq_le`. The square of the weighted sum over the six edge labels of a tetrahedron is at most the product of the four sums of squared vertex weights. All labels range over the same arbitrary finite set and the weights are natural numbers. The application uses indicator weights, with signs incorporated inside each indicator.
* `Counting.lean`, theorem `SumProduct.sum_product_cover`. Given a family of subsets of ordered pairs in A² covering all pairs that have a second representation of their sum up to swapping, if each subset has product energy at most D times its size and each product occurs in at most K subsets, then |A|² ≤ 2|A+A| + DK|AA|. No disjointness is assumed. The proof includes the local energy-to-image estimate and double counts products across subsets.

The hypotheses about a cover are inputs to this combinatorial lemma. No claim is made here that every set admits such a cover with small parameters. The arithmetic construction, the subspace theorem, and the final asymptotic estimates have **not** been checked by Lean.

## Reproduce

From this directory with Elan installed, run

```sh
lake update
lake exe cache get Mathlib.Algebra.Order.BigOperators.Ring.Finset Mathlib.Data.Finset.Prod
lake env lean GraphCS.lean
lake env lean Counting.lean
```

The development check used the official Linux Lean 4.19.0 binary, Mathlib v4.19.0, its locked dependencies and prebuilt module cache. Lean was invoked directly with those module directories on LEAN_PATH. The Lake commands above are the equivalent project workflow. The log records the direct checks. Both files include an axiom audit.

## Vector energy

Two further verified results are [signed_flow](Flow.md) and [vector_energy_bound](VectorEnergy.md). See the latter for the commands to check both additional modules. The vector theorem bounds all additive quadruples of any finite set of signed exponent vectors. Its divisor weights are slightly larger than those in the handwritten proof.


`lean formal/ResiduePeelingChecks.lean` checks three algebraic statements: the shifted-product congruence, the second-order term when multiplying two digits, and injectivity of the four singleton residue signatures. It does not formalize the graph entropy or affine cube theorems. Tested with Lean 4.19.0; only `propext` and `Quot.sound` are reported.


Run `lean formal/MixedPrefixChecks.lean` to verify scaled-unit prefix correspondence used by the joint valuation code. Tested with Lean 4.19.0; only `propext` is reported. The entropy proof is not formalized.
