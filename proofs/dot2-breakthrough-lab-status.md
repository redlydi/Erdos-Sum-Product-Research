# Dot-2 research checkpoint: first independent six-agent pass

**Latest:** [fifth independent six-agent pass](dot2-fifth-pass-status.md). Previous: [fourth pass](dot2-fourth-pass-status.md), [third pass](dot2-third-pass-status.md), [second pass](dot2-second-pass-status.md).

**Status.** No new complete proof of integer Erdős–Szemerédi and
no unconditional (AC) for both original rational configurations.
This branch does not rely on the announced full result of Alpöge
and a collaborator or on the truncated-Vojta/Qiu approach.

All six internal agents ran as GPT-6.2 Astra Ultra. No dedicated
Codex run or external paid API. Work is isolated in
research/dot2-algebraic-spectral, derived from the first team's
bd63ac3c checkpoint; the first team's advancing branch
research/sum-product-investigation was read but not modified.
No merge or force-push.

1. **Algebraic specialization.**
   [Sparse algebraic energies](dot2-sparse-algebraic-specialization.md).
   Signed sparse Laurent rational images of a supplied rank-r
   parameter group have additive order-m collision counts at most
   exp(O_(m,s)(1+r)) M^m. Specialization may be dependent; coefficients
   and exponents can have arbitrary height or degree. The proof
   combines S-unit strata and two entropy counts (poles first,
   active characters second). Also gives multiplicative estimates
   for positive/bounded maps and sparse implicit curves, and
   combines coset quotient decay with actual additive fiber laws
   for Slopes. Independently checked by agent 6. The chart and
   sparsity assumptions are not forced in the unrestricted case.
2. **Spectral and Fourier.**
   [Joint-flat obstruction and weighted incidence](dot2-joint-flat-spectral-and-incidence.md).
   There are actual rational Shifts configurations with perfectly
   flat weighted twisted singular spectra and tiny optimized energy;
   the center-budget threshold for exact flatness is sharp in order.
   A separate all-center weighted incidence recursion gives a bounded
   improvement at fixed moments when b≤N^β with β<4. Proof and
   recurrence checked by coordination; neither is full AC.
3. **Graph and expander.**
   [Physical endpoint-matched path dictionaries](dot2-physical-path-dictionaries.md).
   Under true Shifts failure a dictionary of
   O_m(b^(1+1/m)N^(2ρ)) physical edges supplies every outside edge
   with a 2m−1 reconstruction trail between its actual two centers,
   yielding both raw and normalized products. Pairwise distinct
   normalized labels can be enforced. Independently checked by
   agent 6, who removed all logarithmic losses by balanced
   vertex cloning. Dense rational positive examples with many
   genuine irreducible balanced cycles show that simple presence
   of such cycles does not characterize failure.
4. **Polynomial and incidence geometry.**
   [Projective pins on restricted graphs](dot2-projective-pin-incidence.md).
   Most actual pole-zero pairs make almost linearly many distinct
   transformed products in the number of graph edges. It forces a
   sparse count of large projective self-overlaps if AA is small.
   Coefficient-plane incidence argument checked by coordination.
   The original identity map is not one of the tested typical pins.
5. **Optimization and information geometry.**
   [Asymmetric binomial center control](dot2-asymmetric-binomial-centers.md).
   An exact uniform physical-law estimate in Shifts uses only
   low-rank raw left pieces and controlled product-quotient growth
   of actual right factors. The binomial S-unit argument avoids a
   right-star rank condition. Verified arithmetically by coordination;
   the requisite structure is not known in arbitrary cases.
6. **Independent direct mechanism and cross-team audit.**
   [p-adic similarity entropy](dot2-p-adic-similarity-entropy.md).
   Small sumset limits the weighted number of distinct popular
   valuation shifts of rational p-adic similarities at every prime.
   This proves near-quadratic sums for unions of a superlogarithmic
   number of successive powers of one ratio applied to a set,
   even when the layers overlap. Checked by coordination. This
   agent also independently audited the specialization and path
   dictionary results. Small product set by itself does not force
   many valuation shifts (squarefree cubes show the obstacle).

**Next tests:** exploit the exact endpoint consistency of many
edge-disjoint reconstruction trails, not their number alone; try
to force a fixed-sparse parameter chart or use the pole-first
entropy mechanism when sparsity grows; and obtain many
height-free p-adic similarity scales using simultaneous additive
and multiplicative small growth rather than product growth alone.
The above are mathematical proofs/limits of partial claims;
no full Lean formalization is claimed.
