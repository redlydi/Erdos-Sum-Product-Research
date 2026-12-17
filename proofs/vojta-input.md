# Arithmetic dependency of the cube argument

**Reading date 17 December 2026.** This note distinguishes a proof using preprint statements from a machine verification of the full deduction. It accompanies the [graph reduction](astra-cube-graph.md). There is no claim of priority for the ordinary integer conjecture.

## The exact external results

1. [Xihe Qiu, *The integer sum–product conjecture from the truncated Vojta inequality*, v1, 15 December 2026](https://zenodo.org/records/25202122/files/Qiu-Sum-Product-Vojta-v1.pdf) ([DOI](https://doi.org/10.5281/zenodo.25202122)). Theorem 1.1 is explicitly conditional. The two inputs used here are the arithmetic estimates (2.3) and (2.4), proved there under (5.1). We use neither Theorem 1.1 itself nor a conjectured uniform version over number fields.
2. [OpenAI, *Vojta’s conjecture and strong Bombieri–Lang*, Theorem A and the counting conventions](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/build/main.tex#L225-L298). This is the external result that supplies (5.1) at the level of the stated mathematical theorems.
3. [Andrew Sutherland, MIT, 15 December 2026 verification report](https://math.mit.edu/~drew/vojta/) and [the challenge file as checked](https://math.mit.edu/~drew/vojta/logs/TruncatedVojta.lean). The rerun on openai/math at d8a83e95f278 supersedes the earlier comparator issue. It reports a successful check of the formal statements, including the bounded degree truncated height inequality. No sum–product deduction is part of that verification.

## From Theorem A to the exact input

Take a smooth projective integral variety $X$ over $\mathbb Q$, a reduced simple normal crossings divisor $D$, and a big line bundle $A$. Projectivity gives properness, and simple normal crossings suffice for geometric normal crossings. Work over $K=\mathbb Q$ with degree bound one. For each rational point the minimal field $F$ is $\mathbb Q$ and $|\mathrm{Disc}(F)|=1$. The normalized logarithmic discriminant therefore vanishes.

Choose the prescribed model outside a finite set, enlarging the exclusion set for spreading out if necessary. At a good prime properness gives the reduction, and the contribution from contact with the support is $\log p$ exactly once, including at a crossing. Modifying the finitely many other tests changes the sum by at most a fixed sum of logarithms. Projective height presentations exist by expressing a bundle as the difference of two very ample ones (twist by a high power of a fixed ample bundle). Converting both heights and the prime sum from natural to binary logarithms and absorbing bounded changes gives, for fixed rational $\tau>0$,

$$
 h_{K_X+D}(x)\le
 \sum_{p\notin S,\ x\bmod p\in D}\log_2 p+
 \tau h_A(x)+O(1)
$$

off a proper closed subset containing $D$. This is precisely (5.1). No effectivity or uniformity over varying varieties is invoked. In particular a separate fixed variety for each fixed fiber power is allowed. The exceptional set need not be independent of that power.

The formal statement to compare is **truncated_height_inequality**. Relevant definitions are Big, HasNormalCrossings, FieldOfDefinition, CountingModel, Hit, count and Weil. In degree one the bottom intermediate field gives the rational point's minimal field. The model tests the closure of the support and uses a single contribution per prime. In comparing with a projective height, one can take the closure of the graph of the two very ample maps over the integers and the tensor quotient of the two pulled-back hyperplane line bundles, with the quotient of the usual supremum metrics. The product formula cancels rescaling of the coordinates. These are mathematical comparisons with the definitions. They do not constitute a Lean translation of Qiu's geometric or combinatorial argument.

## Checks of the intermediate implications

The following records the critical uniformity requirements encountered in reading the preprint. The full proofs of the arithmetic estimates remain external. The text extraction of the PDF has garbled symbols in places, so the equation numbers refer to the original PDF.

* **Fixed difference, §§5–7.** In the relative determinant argument the successive orders of prefix wedges are nondecreasing. Their increments sum to at most the order of the final logarithmic volume form. This allows the multiplier $2r^2$ to be chosen independently of the fiber power. The boundary on the base must likewise be fixed first. In avoiding the exceptional locus, selecting the minimum available height controls the additional base parameters if the discarded bad fibers become unbounded. The entropy estimate must allow dependent auxiliary factors. In the two-color walk for a fixed difference, new vanishing subsums rule out only boundedly many choices at each step. The final summand is handled by complementation. The per-endpoint exponent is $2(m-1)\theta+\zeta$, which is beaten by $(m-1)a/2-1$ for $m>1+4/a$, $\theta<a/16$ and small enough $\zeta$.
* **Congruences, §§8–9.** The count in (9.2) needs exponent $2t\theta$ independent of the success fraction and the height constant. Cancellation uses the same product for the two height inequalities. Success requires units and the prescribed congruence only on the successful primes. The target is an arbitrary rational and may be zero. Support and height requirements refer to normalized multipliers, not to the witnesses themselves.
* **Sampling, §§10–12.** The simultaneous conclusion (10.5) holds for a prescribed polynomial-size family of tests. A rule must determine the tested subset before the sampled coordinate of that row is exposed. It is not a bound for unrestricted retrospective tests. The row widths can depend on the earlier history. One fixes a public realization before freezing the auxiliary answers.
* **Intersection, §§13–14.** The bound on valuation alphabets is chosen before the actual list of sampled primes. The predictor uses the true previous responses and a nearest feasible exponent, so it need not put the reference label in the current prefix. The test family in §14.3 includes potential reference labels and tuples before sampling. The two normalizations in §14.5 both give $y_r/A_*=g_r z_r/z_{r_*}$, so (9.1) is required only on the tested primes. With $a$ now the local parameter of §14, $\eta+2\theta\le0.012a$ leaves a gap of $0.488a$ per tuple entry against the square-root count. The tuple length can be chosen after the size exponent $J$ is known. This order matters for the very large noise sets in the graph argument.

## Scope of the conclusion

Taking Theorem A and Qiu's implications from (5.1) as valid external results gives both arithmetic estimates and hence (1) of the graph note. The complete graph recovers the integer conjecture without any extra condition on the set. This chain is not an independent proof of the arithmetic estimates. If reliance on the new preprints is withheld, the unconditional output of the graph note is the simultaneous smoothing lemma and the two-witness reduction in §5. A full formal verification would have to establish the arithmetic implications and the graph argument, including all the quantifiers for auxiliary sets.

The local script uses Z3 only for the scalar inequalities of the graph reduction. The finite tests cover equality (5), the face entropy inequality, cube homomorphism counts and exact lifts on small instances. No Lean check of the sum–product theorem is claimed.
