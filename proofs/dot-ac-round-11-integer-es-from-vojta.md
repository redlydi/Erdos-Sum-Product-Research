# Round XI: the full integer sum–product bound from the cited proofs

**Complete deduction from the cited preprints.** The proof below uses the formalized truncated Vojta inequality and Qiu's subsequent (ordinary mathematical) proof. It is not a new independent proof of Erdős–Szemerédi, a claim of priority, or a Lean certificate for the sum–product theorem itself.

## Statement

For every real ε>0 there exists cε>0 such that every nonempty finite A⊂ℤ satisfies
```
max(|A+A|, |AA|) ≥ cε |A|^(2−ε).
```

## Proof

1. **The height input.** Use OpenAI, [*Vojta’s conjecture and strong Bombieri–Lang*, Theorem A](https://github.com/openai/math/tree/d8a83e95f2784780115951f4e26343f0de305676/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026), represented by [`truncated_height_inequality`](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/lean/ComparatorChallenges/TruncatedVojta.lean#L247-L264). The matched solution at the pinned commit passed [Sutherland's December 15 comparator and independent kernel checks](https://math.mit.edu/~drew/vojta/). These checks concern the formal statement, not its interpretation or the proof below.
2. **Match the exact premise of Qiu's theorem.** In Theorem A take K=ℚ and degree bound 1. For a rational point the minimal field of definition is the bottom intermediate field, isomorphic to ℚ, so the normalized discriminant term is zero and the degree denominator of the prime count is one. Take the reduced divisor ideal of the SNC boundary on the fixed smooth projective integral X; the identity étale chart supplies the required normal-crossings condition. Take the given proper model over the S-integers and the fixed big line bundle. The proper valuative criterion identifies the formal Boolean contact with specialization into the closure of the boundary. A good rational prime contributes log p once, including at a component intersection. For points off the boundary the set of contacts is finite. Thus the count is exactly the truncated count (after the same log-base normalization), or differs by an additive constant if the models differ at finitely many primes. A conventional Weil height for each required line bundle can be used up to bounded error: write the bundle as the difference of two very ample ones, take the schematic closure over ℤ of the diagonal projective embedding in their product, and restrict the difference of the two hyperplane bundles to that proper model. The induced standard metrics give the corresponding absolute Weil height. In particular the Weil hypotheses are not vacuous. Dividing by log 2 converts to Qiu’s base-two heights. The exceptional set is proper closed and may depend on the fixed geometry, model and tolerance; the additive constant is fixed independently of the rational point. This is precisely hypothesis V, equation (5.1), of Qiu.
3. **Apply Qiu's [Theorem 1.1](https://zenodo.org/records/25202122/files/Qiu-Sum-Product-Vojta-v1.pdf).** It uses only that degree-one instance and gives the displayed assertion for 0<ε<1. For ε≥1 the elementary |A+A|≥|A| suffices. No additional unproved conjecture, AC assumption, height bound on A or restriction on its rank appears in this composition. In particular the requested claim for positive integers follows. ∎

## Verification boundary

The Lean verification is for the external Theorem A. The mathematical identification in step 2 and Qiu's deduction (including his two arithmetic estimates, with the overlap thresholds fixed before the auxiliary size exponents) were checked by reading the statements and arguments, not by formalizing Qiu's proof. The result is a short deduction using those two preprints, not a separately discovered direct proof. See also the [original height-to-AC bridge](dot-ac-round-8-full-ac-height-chain.md), which is not needed for this direct implication. The December 12 comparator discrepancy mentioned in Qiu's notes predates the independent December 15 successful rerun.
