# Physical projection incidence removes the last quadratic untrimmed exception

**PROVEN.** On the single [Round XIX sparse-bucket law](dot-round-19-slopes-untrimmed-palette-decoding.md), every eligible long arc has **untrimmed jet collision O_m(1/S)** for S=|W|L, even with quadratic common field and equal endpoint gains a=c. The opposite lower bound 1/S is automatic on S equiprobable labels. Thus the raw order-two Rényi and Shannon entropies are both log S−O_m(1) or greater, with no deletion or rank assumptions. The result also holds at the previously specified off-diagonal pins outside the direction support. This last power saving uses the **two physical coordinates and distinct slopes** a second time; the abstract multiplicative divisors alone do not prove this bound.

Use the terminology of the [palette decoding proof](dot-round-19-slopes-untrimmed-palette-decoding.md). In a fixed tested arc with a nonconstant match the common field is fixed before counting labels. Its degree d=2 and a=c≠0 are the only potentially exceptional case. For each fixed palette j divide its labels into two pieces. Let R_j be those for which the endpoint names are distinct points of the same regular fiber. (Removing all such names rather than just unmarked ones is harmless.) For its complement, the no-visible case cannot have two unmarked ends in the same quadratic fiber, so the three counts in the preceding note sum to O_m(|E_j|+H²(Ns²+s⁴)). Squared jet counts for the union are bounded by twice the sum of those for the two pieces separately.

On R_j the two-point endpoint divisor A_e=a[r]+a[u] is itself a pullback. All labels of R_j with a given jet therefore have B in **one coset**, regardless of the actual row pair. There are only O_m(1) such B on the entire single palette by the random full-fiber bound. Let c(z,B) count the R_j labels of jet z and divisor B. Cauchy, then grouping nonnegative counts, gives
$$
 \sum_z\big(\sum_B c(z,B)\big)^2\ \ll_m\
 \sum_B\big(\sum_z c(z,B)\big)^2
 \ \le_m\ C_m\sum_{\mathbf t}\mu(\mathbf t)^2.
$$
Here B specifies the actual scaled vector sum of the two ends from its fixed prefix coordinates (divide by the common gain a), denoted by t. We use μ(t) for the number of ordered-by-row-index physical pairs on *any* of the distinguished same-fiber row pairs with unscaled vector sum t. A fixed t may come from different B, but each actual physical pair contributes at most one label for this palette by construction. Thus after merging all the B with the same t, the sum of their counts is ≤μ(t); this justifies the second inequality, without assuming B↦t is injective or a coset is only one jet.

The regular quadratic row fibers in the direction set are disjoint pairs, with ≤N such pairs total. For each fix the row order r,u once. Write ℓ_r for its actual first affine line. For every one of the H physical points w on the u-line, include the translated line w+ℓ_r. The H translates are distinct because the two physical directions are different. Lines constructed at different row pairs are also distinct since their first directions are distinct. Their total number is M≤NH. Within a fixed pair of directions decomposition of t into two actual points is unique. In particular μ(t)≤N and Σ_t μ(t)≤NH². Each of the μ(t) representations gives a distinct line through t in this single collection.

For completeness the elementary rich-point form of the real planar Szemerédi–Trotter bound gives O(M²/q³+M/q) points on ≥q lines from M distinct lines for q≥2. One proof: for a finite set of P designated rich points, connect consecutive designated points on each line. The simple drawing has ≥qP−M edges and ≤M² crossings (after resolving simultaneous transverse crossings; pairs of distinct lines meet at most once). When the edge count e≥4P, the crossing inequality cr≥c e³/P² follows by independent vertex sampling with inclusion probability 4P/e and the planar bound e'≤3P'+cr' on the induced drawing; nonincident crossing pairs survive with fourth power probability. Otherwise e<4P. Separating qP≤2M and the small bounded q cases (for q=2,...,8, the pairwise line intersection bound suffices) yields the stated rich-point estimate.

With T=⌈√N⌉, points of multiplicity <T contribute at most T·NH². Sum the rich-point bound on dyadic blocks T≤q≤N, weighting by O(q²). The first terms sum to O(M²/T) and the second to O(MN), hence
$$
 \sum_{\mathbf t}\mu(\mathbf t)^2
 \ll N^{3/2}H^2+N^2H.
$$
The whole point-line calculation is for *actual* scaled-sum coincidences in separate real affine rows. It is not a degree bound substituted for point incidence.

As in the decoding note, a jet value over all palettes has O_m(1) possible palette IDs, so its squared count is at most O_m(1) times the sum over its within-palette squared counts. Add the above bounds over J and divide by S². The relative correction in the bound O_m(1/S) is at most
$$
 O_m\big(J[H^2(Ns^2+s^4+N^{3/2})+N^2H]/S\big)
 = O_m(s^4/N+s^6/N^2+s^2/\sqrt N+s^2/H)=o(1),
$$
since S≫_m (NH)²J/s² and H=N². This gives the promised unconditional-in-the-arc raw upper bound in the final case. The result remains an inverse consequence of the hypothetical all-law failure, not a cheap second jet on this law or an independent AC proof.
