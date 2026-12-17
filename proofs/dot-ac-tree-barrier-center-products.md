# Rational (AC): scope of adaptive trees and a center-product estimate

This continues [the weighted-tree checkpoint](dot-ac-weighted-trees-one-sided-obstruction.md). Neither result resolves general (AC).

## Slopes: freedom to choose the differences does not force the tree certificate

Take \(N=2^d\), slopes \(r=\prod_{j=1}^d p_j^{\varepsilon_j}\) over all binary strings, with distinct primes \(p_j\). Write \(C_m=4^m\) as in the previous checkpoint. For each slope take the \(N^2\) points \((A_r+j,B_r+rj)\), \(1\le j\le N^2\), with translations making all first and all second coordinates globally distinct. Every permitted difference has \(0<|u|<N^2\) integral in the first coordinate and \(v=ru\) in the second coordinate. The valuations are unaltered in their splitting power by common scaling, which only adds a constant to each tested valuation.

For **any** permitted differences and adaptive tree of exact valuations in the two coordinates, charge each path at the first test of a prime \(p\). If testing the first coordinate, or if \(p\) is outside the cube, charge the revealed valuation times \(\log p\). Otherwise the first test is of the second coordinate at a cube prime; charge \(\max(0,v_p(v)-1)\log p\). Subsequent tests of the same prime have zero charge. The total path charge is at most \(\sum_p v_p(u)\log p = \log|u|<2\log N\).

At a first test, the sum of \(\exp(-s\,\mathrm{charge})\) across children is at most \(2/(1-2^{-s})\) for \(s>0\). There is at most one possible child per exact valuation. An ordinarily charged test has a geometric series; for the second-coordinate test at a cube prime, the minimum-compatible first-coordinate valuations are \(0,0,1,2,\ldots\). A subsequent test of the same prime has at most two children, because the two coordinate valuations differ by an element of \(\{0,1\}\) there, and agree outside the cube. Take
\[
 s=-\log(1-2/C_m)/\log 2.
\]
At every internal node the sum of \(C_m^{-1}\exp(-s\,\mathrm{charge})\) over children is at most 1. Induction therefore bounds the sum of the product path weights by 1. Removing the path discounts costs at most \(N^{2s}\), giving \(\sum_r C_m^{-\mathrm{depth}(r)}\le N^{2s}\) for **every** tree and **every** allowed choice of differences. At large fixed \(m\), \(2s<4\rho\), so the certificate cannot close this configuration. The slope-only marginal also fails at these sufficiently large fixed \(m\) by the earlier binary-cube count.

The actual Slopes configuration can nonetheless satisfy joint (AC) easily. For example take \(A_r=(N^3)^i\) for distinct indices \(i=1,\ldots,N\); choose \(B_r\) separately to separate the second coordinates. Put the uniform law on only the \(j=1\) label for each slope. For \(m<N^3\), equal first-coordinate sums imply identical multisets by uniqueness of the base-\(N^3\) expansion after cancelling the \(m\) copies of 1. So the joint collision probability is at most \(m!N^{-m}\). This isolates a limitation of the particular tree certificate, not a counterexample to (AC).

## Shifts: two remaining draws with jointly constrained products of covering factors

For each shift \(h\) select a nonempty subfamily \(F_h\); write \(M_h=|F_h|\). Give shifts probabilities \(\pi_h\) and select an edge uniformly in its \(F_h\). For any ordered shifts \(h,k\), let \(D_{h,k}\) be the set of possible pairs of left and right center products of one selected edge from each row. Explicitly it consists of
\[
 (c_{j(x_e)}c_{j(x_f)},\,c_{j(y_e)}c_{j(y_f)})\qquad (e\in F_h,\ f\in F_k).
\]
Then for every \(m\ge2\),
\[
 E_m\le\max_H\sum_{h+k=H}\frac{2\pi_h\pi_k|D_{h,k}|}{M_hM_k}.
\]
Indeed, condition on the first list and all except two draws on the second list. The additive-coordinate equality fixes \(H\); the multiplicative equalities fix the two required normalized products. At specified \(h,k\) and a specified center-product pair, these prescribe both raw products \(uv=P\) and \((u+h)(v+k)=Q\). Thus \(ku+hv=Q-P-hk\). Substituting \(v=P/u\) gives a nonzero quadratic since \(k\ne0\), so there are at most two ordered raw endpoint pairs, each identifying at most one ordered edge pair. Sum the conditional masses. Pushforward from edges to labels preserves the collision event, even when some normalized labels coincide.

For all rows in the original configuration, \(M_h=bN^2\) and \(\pi_h=1/N\). There are at most \(N\) ordered representations of any \(H\). If the set \(U\) of used center factors satisfies \(|UU|\le Kb\), then \(|D_{h,k}|\le(Kb)^2\) and \(E_m\le2K^2N^{-5}\), independent of \(b\). More generally use the actual number of ordered representations instead of \(N\) and the displayed pair-dependent bound. Uniform sampling of all edges also gives \(E_m\le N^{-3}\) for \(m\ge1\): condition on all but the last draw and its shift and normalized left endpoint are prescribed by equality, so there are at most \(b\) compatible raw left endpoints out of \(bN^3\) total edges. For \(b=1\) the two-slot estimate extends the all-shift range to \(2\le m<750000\). If \(K\le N^\alpha\), the two-slot result suffices whenever \(2\rho m<5-2\alpha\). This fixed power does not establish arbitrarily large moments.

**Next gap.** A Slopes argument needs information beyond the exact prime-valuation splitting cost for single differences. For Shifts, the joint two-slot bound shows how to remove center multiplicity when center products are few, but recovering more than two unknown edges at once would require a new constraint or inverse argument.

## Addendum: mixed splitting and the full additive shift energy

**A split by frequency magnitude.** In an integral additive frequency coordinate one may also split into finitely many ordered bands, such that in every band after the first the smallest absolute frequency exceeds \((2m-1)\) times the largest absolute frequency of all preceding bands. The mixed terms that are linear in the new band in the integrated expansion of \(|G+H|^{2m}\) vanish by orthogonality: one signed new frequency cannot cancel a sum of \(2m-1\) preceding ones. The same Hölder bound from the prime split now gives \(\|\sum H_j\|_{2m}^2\le C_m\sum\|H_j\|_{2m}^2\). At each node one may first translate the frequency origin by one character, which preserves all norms there. Thus valuation and magnitude nodes can be mixed; the weighted recursion and its choice of weights are unchanged. Applied directly to original labels (using the product group Fourier transform, after clearing rational additive denominators), singleton-leaf capacity \(Z>N^{2\rho}\) now suffices without tensorization. In the base-\(N^3\) translated example, one point per slope gives a single magnitude split of full degree for fixed \(m\) and large \(N\). No universal mixed-tree capacity is proved.

**Retain the additive collision bound.** Condition first on the entire list of \(2m\) shifts drawn independently from \(\pi\). If their two sums already differ there is no collision. If they agree, then condition on all raw edges except the last two on one side and apply the same conditional argument from above. In particular with uniform shifts and all \(bN^2\) edges per row,
\[
 E_m\le\frac{2\max_{s,t}|D_{s,t}|}{b^2N^4}E_m^+(\operatorname{Unif}X),
\]
where \(E_m^+\) is the collision probability of the two shift sums. The one-slot argument in the same conditioning order also gives \(E_m\le N^{-2}E_m^+(\operatorname{Unif}X)\) for \(m\ge1\). These inequalities may be used alongside the estimates above; in particular shift laws with low additive energy improve the joint bound without changing the edge distribution mid-sample.
