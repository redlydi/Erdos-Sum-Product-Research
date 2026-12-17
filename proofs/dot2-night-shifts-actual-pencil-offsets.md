# Actual Shifts pencils: scalar obstruction, offset budget, crossed charts

**PROVEN.** In exact lifted Shifts slices, large genuine common links reduce to scalar affine-shift tests, uniformly in the centers and in the height. All rich numerical offsets obey one global arithmetic budget. In a sufficiently saturated crossed pencil the bounded-dimensional chart assumption follows from the actual height sets. This does not force saturation, or rule out large spread on both shores.

## Normal form and two-pin codegree

Use a left state \(z=(z_H,z_U,z_V)\) with assigned left center \(c_i\), and a right state \(w=(w_H,w_U,w_V)\) with assigned right center \(c_j\). An edge has \(w=z\star(h,x/c_i,y/c_j)\). Put
\[
  (A,B,H)=(c_i/z_U,1/z_V,z_H),\qquad (U,V,W)=(w_U,c_jw_V,w_H).
\]
Its exact equation and physical endpoints are
\[
 W=H+BV-AU,\qquad x=AU,\quad y=BV.
\]
Every statement below only counts actual lifted edges with their actual centers.

Two different left geometric ratios \(A/B\) give a common-neighbor line in right coordinates. Along the line \(U,V\) are affine functions of \(W\). At the first left pivot there is at most one actual right neighbor for a fixed \(W\), since the equation then fixes \(U,V\) and its raw \(x\) (physical endpoint injectivity also excludes aliases of lifted states). Moreover \(h=W-H\). If the affine function \(U(W)\) is constant, the whole link has at most one edge. Otherwise the projection of that first pivot's genuine link to \((h,x/c_i)\) is precisely a scalar graph of the form \((h,\lambda(h+\theta))\), on distinct original shifts. At a fixed right vertex and fixed left ratio \(A/B\), all neighbors have the same physical \(x/y\) and therefore the same shape \(x/h\), yielding at most \(N\) actual edges, one per shift. The mirror right-left construction uses \(V\) and the other normalized leg.

Let \(L_m(H_{\rm sh})\ge1\) be the largest size of a subset of the original set of shifts with a scalar graph of that form, positive normalized coordinate, on which **every** law has \(m\)-energy at least \(N^{-2\rho m}\). If original AC fails at moment \(m\), every nonconstant common link projects to such a graph: equality on all original coordinates implies equality on its projection; any successful projected law lifts to one iid law on the actual link. Thus it has size at most \(L_m\). Double-count actual incident pairs at each right vertex with distinct left ratios. For any one slice of left/right vertex counts \(n_L,n_R\) and edges \(I\) this gives
\[
 \sum_{\rm right} d(d-N)\le L_m n_L^2,\qquad
 I\le N n_R+\sqrt{L_m}\,n_L\sqrt{n_R}.
\]
The bound is symmetric. This is a geometric spread vs **one genuine scalar failed link** dichotomy, not an assertion that the optimizer must have a large common link. For weighted mixtures of slices the second term integrates by Cauchy, with no change to the actual edge sets. If all shifts are covered by \(K\) fixed-dimensional rational GAPs of polynomial side, the [bounded-dimensional specialization theorem](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/fced0d38ef1a170fb7d1a21eb3e11cc36e908263/proofs/dot-ac-bounded-dimensional-specialization.md) gives \(L_m\le K N^{2\rho+o(1)}\): retain the largest chart part of a putative failed link and use a single uniform law on its distinct normalized values, all bounded-index affine functions of finitely many parameters.

## Global numerical offsets

At left pivot \(i\), for the common link to a second pivot \(j\) with \(B_j\ne B_i\), exact linear elimination gives
\[
 \theta=\frac{B_i(H_j-H_i)}{B_j-B_i}.
\]
When \(B_j=B_i\), differing ratios force \(U\) constant and the link trivial. For each distinct numerical pole choose the largest one of its actual links (over all considered slices and pivots), of size \(k_\theta\); count the pole once. Let \(R_+(H_{\rm sh})\) be the number of ordered additive-balanced \(m:m\) words on the original shifts. For \(m\ge2\) one has the unconditional budget **under all-law failure**
\[
 \sum_\theta\left(N^{-2\rho m}k_\theta^{2m}-m!k_\theta^m\right)_+
 \ \le\ (m-2)R_+(H_{\rm sh}).
\]
For each size \(k_\theta\) the uniform link law must have at least the displayed collision count before subtracting the multinomial diagonals. A nontrivial balanced \(m:m\) word gives the nonzero polynomial
\[
 \prod_{i=1}^{m}(X+h_i)-\prod_{i=1}^{m}(X+h'_i),
\]
of degree at most \(m-2\). Leading and second-leading coefficients cancel by the additive equality, and equality of monic polynomials would make the two shift multisets equal. Hence this actual word charges at most \(m-2\) different poles. No center count, height, or number of slices is charged. Likewise for a fixed pivot and given \(\theta\), physically distinct slope lines of the form \(u=\lambda(h+\theta)\) are disjoint on the positive normalized coordinate locus. Thus at most \(d_i/K\) of those geometric lines are \(K\)-rich in one pivot star of size \(d_i\), even if unboundedly many second pivots happen to name one and the same pencil.

A finite reservoir version is useful when there are polynomially many inspected exact slices/pairs. Write \(A_0=N^{2\rho}\). If a minimum size \(K\gg_m A_0\log N\) is imposed, sample one common subset of original shifts of size \(O_{B,m}(A_0 N\log N/K)\) (or all shifts when this exceeds \(N\)). A hypergeometric concentration bound and union bound give more than \({2m\choose2}A_0\) reservoir shifts in every such link. Their genuine subfamily has an ID-distinct collision: otherwise fixing a repeated ID pair in a uniform collision gives \(E_m\le {2m\choose2}|S|^{-1} E_{m-1}\), impossible in view of \(E_{m-1}\le E_m^{(m-1)/m}\) and all-law failure. Each rich pole is therefore reconstructed as a root by a word on this one reservoir; finitely many disjoint reservoirs yield independent-in-ID root witnesses by the same union bound, if total reservoir requirements allow it. This is not a claim that the resulting rational roots have bounded height.

## Complete crossed pencils and automatic chart extraction

In a genuine completed pencil rectangle with at least two distinct \(H_i\) and \(W_j\), and witnessed nonparallel pairs on each shore, the common intersections make \(A,B\) affine in \(H\), and \(U,V\) affine in \(W\). Physical distinct endpoints at each pinned vertex force all four affine factors nonconstant. Consequently one can write \(x=\lambda(H-a)(W-b)\), \(y=\mu(H-c)(W-d)\). Equating the four coefficients of \(y-x=W-H\) is legitimate on a \(2\times2\) grid with distinct coordinates. It gives \(\mu=\lambda\), \(c=b,\ d=a,\ \lambda=1/(a-b)\), and \(a\ne b\). In particular
\[
 x_{ij}=\frac{(H_i-a)(W_j-b)}{a-b},\qquad
 y_{ij}=\frac{(H_i-b)(W_j-a)}{a-b}.
\]
The same factors describe any genuine selected subgraph in this already identified pencil.

For a **full** rectangle \(\mathcal J-\mathcal I\subset H_{\rm sh}\) on the height sets \(\mathcal I,\mathcal J\). If \(|\mathcal J-\mathcal I|\le C\sqrt{|\mathcal I||\mathcal J|}\) with fixed \(C\), Ruzsa triangle bounds the two difference sets by \(C^2\) times their own sizes, giving bounded doubling. [Green–Ruzsa](https://arxiv.org/abs/math/0505198) supplies fixed-dimensional polynomial-side GAP covers in the rational additive group. If either shore has \(\ge N^{2\rho+\varepsilon}\) heights, freeze one genuine opposite vertex and project to its nonconstant affine normalized leg. The scalar specialization theorem supplies the desired original iid law for each fixed moment and sufficiently large \(N\). Thus in this saturated case one **derives**, rather than assumes, an effective chart with the needed mass. No conclusion that an arbitrary failure contains a sufficiently dense saturated pencil is implicit.

## Replace the shift ambiguity factor in actual exterior frames

The two-leg pins in [the true two-pin theorem](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/fced0d38ef1a170fb7d1a21eb3e11cc36e908263/proofs/dot-round-18-shifts-two-pin-cyclic-frames.md) are exactly common links of two fixed opposite-shore leaves. Their required shape difference is the nonparallel condition on those two leaves (or use the mirror parametrization). In the unprojected slice the reconstruction cost is at most \(L_m(H_{\rm sh})\), not \(N\). This substitution does not change construction of the cores, the physical-ID and shape exclusions, or the tree/cycle embeddings before reconstruction. Thus if \(a=N^3\gamma\) with \(\gamma=E_m/E_{m-1}\), the original integrated tree lower count becomes \(\gg_k(a^2/L_m)^k\) and the original cyclic-frame lower count becomes \(\gg_{v,\eta}a^{2v-\eta(v-1)}/L_m^v\), in the same normalization \(1/b\). The identical-shape elimination cost is still \(O(N)\) and harmless in that theorem's dense core; do not replace it by \(L_m\). This improvement applies only while pins reconstruct actual links in the unprojected finite optimizer slice, so no independence of projected labels is presumed.

For example, with the original right-rooted two-center tree, one gets lower count \(\gg (a^2/L_m)^2\). Against [the true optimized escort upper bound](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/fced0d38ef1a170fb7d1a21eb3e11cc36e908263/proofs/dot-round-19-shifts-optimized-escort-frames.md) this forces
\[
 b^{-1}\sum_{v\ {\rm right}}\mathbf E_\mu c_v(X)^3
 \gg_m \frac{a^4}{N^3L_m^2}.
\]
Thus on a fixed bounded-rank shift GAP (or a bounded union) where \(L_m\le N^{2\rho+o(1)}\), failure gives a moment lower bound \(N^{9-12\rho-o(1)}\), since \(a\ge N^{3-2\rho}\). In particular any admissible nonnegative probe assignment for which the actual optimizer has \(c_v(X)\le N^{3-\kappa}\) uniformly in the names almost surely, with \(\kappa>4\rho\), yields a contradiction, using at most \(2b\) right names. That congestion condition is **not** known on unrestricted centers; this is a stronger quantitative target for the still-missing register extraction.
