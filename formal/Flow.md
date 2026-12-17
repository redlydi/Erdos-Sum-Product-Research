# Signed edge decomposition

**FORMALLY VERIFIED** in `Flow.lean`. The theorem `SumProduct.signed_flow` takes four integer vectors indexed by any type whose coordinatewise sum is zero. It produces six integer vectors with the specified signed incidence equations and coordinatewise equality between each vertex's absolute value and the sum of the incident absolute values. In particular there is no cancellation at each vertex. This checks the existence part of the signed prime-exponent construction. The passage to prime exponents and the divisor count are outside this lemma.

Run `lake env lean Flow.lean` inside the project after the setup in README.md. The direct Lean check used the same compiler and Mathlib imports as GraphCS.lean. Its output is in Flow.log.
