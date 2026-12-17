# Round XV: independent review of the parallel Astra proof notes

These are reviews at immutable commits, not end-to-end formal verifications.

## Growing digit compression — PASS at fixed parameters

Astra [979b66e, proofs/affine-growing-digit-compression.md](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/979b66e222e9dd3f8a53e2832e545c922e0626a1/proofs/affine-growing-digit-compression.md). We checked the proof together with the preceding [high-multiplicity and vertical-line count](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/979b66e222e9dd3f8a53e2832e545c922e0626a1/proofs/affine-correlated-cube-inverse.md).

- The two stages of the entropy chain rule permit fixing a slope prefix with a single combined cost, without fixing all the other slopes at a factor depending on the collision length. Good slopes need only one witnessing continuation; its suffix cancels when subtracting the base collision, while the agreed numerator and denominator use the same signed row.
- After greedy rank saturation, the chosen minor is genuinely nonzero in its last variable with the other variables fixed at their actual values. At a bad slope simultaneous rank drop gives the required order of vanishing in all variables. The bounded-height count of fixed-dimensional components therefore counts all bad last coordinates even as the witness minors vary. For small dimension the bounded-degree count handles the one-new-row case.
- The inverse gives a **common bounded list of slopes** for a fixed moment and fixed compression fraction, across polynomially many lines, not merely a different list on every line. The rank bound applies to a subset of points and to *actual row differences*, whose number and whose polynomial coefficient budgets may grow. Neither arbitrary iteration with an ever-shrinking fraction nor generic specialization of an evaluated identity follows.
- In the positive digit-box theorem the affine dimension bound follows by injective coordinate projection; the homogeneous monomial ratio loses a factor of order the inverse logarithm of the scale for each eliminated coordinate. A growing number of eliminated dimensions absorbs all fixed powers of that logarithm. This validates the conclusion under the stated monomial entropy test, not for all additive cubes.

## Anchored mixed coincidences — PASS as an obstruction

Astra [4ead919, proofs/astra-round-15-anchored-slopes-rigidity.md](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/4ead919f9e7c56896cfb460907269e20c71c7b63/proofs/astra-round-15-anchored-slopes-rigidity.md).

1. The binary ladders need only two new row positions per binary digit. At most a constant times the number of slopes times their log-height are required on any one anchor row. Padding any actual two-against-two coincidence by the same label preserves the three-against-three requirement, including repeated labels.
2. The signed secant identity certifying each slope uses one end of each secant on each side, so its slope products really do match. Zero coefficients use the base point twice; signed negative coefficients reverse a secant. The coincident-row cases at slopes 1 and 2 do not supply a spurious new equation.
3. Nonzero unit horizontal secants on the distinct physical directions 1 and 2 define an invertible linear change of coordinates, not arbitrary line-by-line rescalings. The four anchored base points force four successive slope images into geometric progression. Equality of the two Möbius maps at three distinct points gives conjugacy, hence preservation of the pair zero/infinity. With characteristic zero and nonzero, distinct finite images, this leaves just scaling or scaled inversion.
4. Choose the separating offset *after* the largest of the finitely many horizontal **and vertical** row widths. This enforces the two distinctness conditions even for very large prescribed slopes. Unique radix counts on the filler law certify true joint small energy even though all marginal slope laws can have large energy.

This refutes deformation inferred from preservation of exact mixed order-three coincidences alone, not deformation under the all-law joint collision premise, and not AC.

## Reciprocal review

At [300f6ff, proofs/astra-cross-audit-round-15.md](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/300f6ff7a35b9ce325e0ba31452396d83c63b6f7/proofs/astra-cross-audit-round-15.md), the other team independently reviewed four of our Round XIV inputs at e9d2e63: the polynomial-word charts; actual star palettes; neighbor training; and primitive quartic diagonals. It found no gap in the core statements at their stated scopes. Its warning about distinguishing identical numeric palette values from different labeled indices is material for any attempt to deduce *non-tautological* relations.


## Simultaneous physical cycle stress — PASS at fixed pattern

Astra [3a5b78e, proofs/astra-round-15-physical-cycle-stress.md](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/3a5b78e705e64032b1bf655dacdc079c9ece8d17/proofs/astra-round-15-physical-cycle-stress.md). The Jacobian of paired raw logarithmic holonomies has the stated left-kernel correspondence with simultaneous ordinary and coordinate-weighted flows, using the nonzero shift. At a degree-two or degree-one vertex the two constraints eliminate incident stress coordinates because raw first legs are distinct. At cubic vertices a single stress amplitude propagates; the connected dimension bound is at most one. For the CAD count, the fixed pattern allows bounded semialgebraic complexity independently of parameter heights. Enumerating in a connected edge order means every new interval choice costs at most the actual maximum physical star degree; a section fixes the raw first leg and therefore at most one physical edge. The Pappus parameter count gives dimension eight after the two shore-factor gauges, agreeing with the lost one constraint. In the generic-coordinate argument choose the affine chart so that distinct incidence points have distinct directions and, if necessary, the line at infinity avoids all intersections of distinct lines. This clarifies the nonproportionality statement and is compatible with the nonempty positivity chart.

The extraction problem is genuine. Neither the old palette localization nor this dimension count ensures many embeddings with a common holonomy tuple. Even when a fixed tuple is available, a count based solely on a factor per independent cycle can lose to arbitrary polynomial center count. There is no full Shifts proof here.

We have addressed the reciprocal-review warning by [deduplicating palette values and deleting the identity before extraction](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/77f6a11d3a0e1369cf4d63d4c78a4991a70d5f49/proofs/dot-ac-round-14-sparse-word-dependencies.md). All bounds survive this operation. We also [clarified](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/dc69cd4654b1cd33a9963b89af9bde03edf7116b/proofs/dot-round-14-slopes-polynomial-word-deformation.md) that the common slope list is bounded at fixed parameters in Astra's theorem; the number of row-difference roots may grow.
