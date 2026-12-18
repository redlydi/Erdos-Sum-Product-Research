# Robust chart pruning of the half-revealed Slopes menu

**Conditional on the uniform rational-chart moment bound stated below; elementary deduction.** Use the exact physical setup, d probes, cloud predictor, π, k, K, E, H, n and signed-word conventions of [the live-menu theorem](dot-round-21-slopes-live-footprint-terminals.md). There is no transfer of the conflict-edge law into this collision law. Let j be an integer with 1≤j<k. In addition to its allowed height boxes, the predictor can prune from its menu a union of
```
 L ≤ N^{1−2ρ−2ρm/j−ε}
```
possibly *reveal-dependent* sets from any class of scalar slope charts with the following uniform property. For every chart C, every subset D of its intersection with the N actual slopes, and the unnormalized subprobability U_D of the original full physical law restricted to its rows, require
```
 ||hat U_D||_{2m} ≤ N^{o(1)} sqrt(|D|)/N,
```
uniformly over the allowed choices. It suffices to have the analogous scalar slope bound for complex weights of magnitude ≤1/N: freeze the two physical planar phases and collect row coefficients; affine points are not changed. The chart moment bound must be proved for the specific chosen class; bounded degree or low rank alone in an unspecified parameter model is not a proof.

The live-menu conclusion, with all the same height separations and genuine multiplicity payment, holds after both kinds of pruning with k' = k−j+1 ≥2 in place of k. For example d=1 and large m give k approximately m/16, so j≈k/2 permits removing N^{1−(66+o(1))ρ−ε} charts and retains on the order of m/32 targets.

Indeed assign covered rows to their first chart and use the disjoint pieces D_i. The Fourier L^{2m} norm of the union subprobability V is at most
```
 N^{o(1)} N^{-1} sum_i sqrt(|D_i|) ≤ N^{o(1)} sqrt(L/N).
```
This pays sqrt(L) rather than L per slot even if the charts overlap dramatically. Fix the revealed half and its independent random bits; V is now fixed prior to the remaining hidden draws in the unconditioned model. For any j specified hidden positions, the probability of their joint location in the chart union **and** of the whole signed collision, conditional on that revealed half and its coins, is at most
```
 integral |hat V|^j |hat U|^{m−j}
 ≤ ||hat V||_{2m}^j ||hat U||_{2m}^{m−j}.
```
The residual terminal prescribed by the reveal contributes only a unit phase in the inversion integral; the other signs give conjugates. Hölder here uses also a constant on probability Haar measure. Since the inequalities are uniform in the reveal, averaging and then dividing by E gives the conditional collision probability bound
```
 N^{o(1)} (L/N)^{j/2} E^{−(m+j)/(2m)}
 ≤ N^{−εj/2+o(1)}.
```
Sum over binom(m,j). On all but o(1) collision probability fewer than j hidden slots are in the chart cover; by the earlier live-menu prediction at least k targets hit after height-box pruning with constant probability. Thus at least k' hit after both prunings. The same complement-conditioning, small-multiplicity exclusion, and nonparallel inversion from the live-menu proof apply verbatim with k'. Witnesses consumed to set the residual are still not free inputs to the predictor.

This does not show the actual surviving menu has a small rational-chart cover. The private-prime fixture for height boxes is not claimed to obstruct every rational-chart version. No AC proof, external full theorem, or Lean claim.
