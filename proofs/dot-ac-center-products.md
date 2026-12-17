# Affine collision test: center-product transfer and local-rank obstruction

This is a second checkpoint for the [affine collision problem](
https://github.com/redlydi/Erdos-Sum-Product-Research/blob/49b2a83833b4fff0481165cdec04f0bc37db64c9/proofs/affine-collision-test.md). See the [companion certificates](dot-ac-valuation-trees.md). Unrestricted (AC) is OPEN. In all positive results the measure is on the original labels and the target exponent uses the original fixed \(\rho=1/300000\).

## 1. Center-product loss, with no bound on the number of centers beyond \(b\le N^B\)

Fix one shift \(h\ne0\) and select any nonempty family of \(L\) of its pairs. Write each raw label \(Z=(x,x+h)\) and its tag \(T=(c_{j(x)},c_{j(x+h)})\), considered in the positive rational product group with coordinatewise multiplication. The normalized multiplicative label is \(Z/T\). Let \(J_m\) be the number of different \(m\)-fold products of the allowed tags. For any law on this family,
\[
 E_m(Z/T)\le J_m E_m(Z). \tag{1}
\]
To see this, write \(f_t(z)\) for the joint probability that the products of raw labels and tags after \(m\) independent draws equal \(z\) and \(t\), respectively. The normalized product has mass \(\sum_t f_t(ut)\) at \(u\). Cauchy–Schwarz, invariance of counting under translation by \(t\), and nonnegativity in order give
\[
 \sum_u\big(\sum_t f_t(ut)\big)^2
 \le J_m\sum_t\|f_t\|_2^2
 \le J_m\|\sum_t f_t\|_2^2.
\]
There is no independence assumption between \(Z\) and \(T\). The additive coordinate in the original collision test is constant on this fiber and does not change the calculation.

Let \(A\) be the set of raw first endpoints; endpoint disjointness implies \(|A|=L\). Suppose \(|AA|\le K L\). For any fixed \(m\ge2\) and \(0<\gamma<1/2\), the uniform law on the selected pairs has
\[
 E_m(\text{original normalized labels})
 \le J_m\big(K^{C(\gamma,m)} L^{\gamma-1}\big)^m. \tag{2}
\]
Indeed [Hanson–Roche-Newton–Zhelezov II, Theorem 3.6](https://arxiv.org/abs/1806.01697) bounds the mixed energy of \((a,a+h)\) to the power \(1/m\) by \(K^{C(\gamma,m)}L^\gamma\) for weights with sum of squares 1. Scale those uniform weights by \(L^{-1/2}\) to get probability weights; then apply (1).

In particular, suppose the **entire** fixed-shift set of \(L=bN^2\) raw first endpoints has doubling \(N^{o(1)}\), and the actual centers are in a multiplicative generalized progression of bounded rank \(d\) with exponent intervals of length at most \(N^D\), for fixed \(d,D\). Then (AC) in Shifts holds for every sufficiently large fixed \(m\), then all sufficiently large \(N\), without an upper restriction \(b\le N^{2-\delta}\). Indeed each \(m\)-fold center product has at most \((mN^D+1)^d\) possibilities, so for fixed \(m\), \(J_m\le N^{2dD+o(1)}\). With \(\gamma=1/8\), (2) is at most \(N^{2dD-7m/4+o(1)}\), which is strictly below \(N^{-2\rho m}\) whenever \((7/4-2\rho)m>2dD\). The argument does not bound the multiplicative rank of the raw endpoints or require their prime coordinates to be sparse. More generally the estimate only needs that the actual tag-product support in (2) be small; it need not have a progression model.

## 2. Local-rank obstruction for Shifts

Fix \(B\ge1\), \(0\le \alpha<2\), and \(0<\sigma<2-\alpha\). For a single nonzero shift \(h\), a subfamily of \(M\ge b N^{2-\alpha}\) edges cannot have **both** of the following properties for all sufficiently large \(N\), when \(b\le N^B\):

- The underlying simple bipartite graph of ordered covering indices on the subfamily has maximum degree \(\Delta\le N^{2-\alpha-\sigma}\). Parallel edges are allowed in the original graph.
- Each center-side vertex has its **own** affine flat of valuation vectors containing the incident normalized endpoints, of dimension \(r\le c\log N\), for a sufficiently small \(c=c(B,\alpha,\sigma)>0\). There is no common flat and no bound on dimension of the union.

Proof. Prune vertices of degree below \(d_0=M/(4b)\) counting multiplicity; at most \(2b d_0=M/2\) edges are removed. In the surviving graph fix a first edge traversed left to right. At each subsequent step pick an edge at the current vertex and traverse it in the alternate direction. If \(w_i\) is the arrival endpoint of edge \(i\), then \(w_{i+1}=r_i w_i+(-1)^i h\), where \(r_i\) is the ratio of departure to arrival at this vertex. Since both are at the same center, this ratio is a ratio of normalized endpoints, in a group \(\Gamma_{v_i}\) of rank at most \(r\). Distinct choices give distinct ratios because endpoints are disjoint.

Start the expansion at \(w_1>0\). Maintain that no nonempty subsum is zero. At each step scale all old terms by \(r_i\) and adjoin the constant \((-1)^i h\); at most \(2^i\) choices are forbidden since a nonempty old subsum is nonzero and can cancel the new constant for at most one ratio. For fixed integer \(k\ge3\), large \(N\) permits at least \((d_0/2)^{k-1}\) surviving \(k\)-edge walks.

Fix a last edge and the sequence \(v_1,\ldots,v_{k-1}\) of junction vertices. Writing \(P_j=\prod_{i=j}^{k-1}r_i\) and \(P_k=1\), every surviving walk satisfies
\[
 w_1P_1+\sum_{j=2}^k(-1)^{j-1}hP_j-w_k=0.
\]
The full relation has no nonempty proper zero subsum: those not containing \(-w_k\) are excluded by construction, and for those containing it take a complementary subsum. Move the final constant \((-1)^{k-1}h\) to the right and divide by its negative. This is a nondegenerate unit equation with \(k\) terms, one of the variables equal to \(1\), and all coefficients fixed and nonzero. Its variable tuples lie in the cumulative-product image of \(\prod_{i=1}^{k-1}\Gamma_{v_i}\), hence have rank at most \((k-1)r\). By [Evertse–Schlickewei–Schmidt, Theorem 1.1](https://arxiv.org/abs/math/0409604), at most \(\exp((6k)^{3k}((k-1)r+1))\) walks contribute for this pattern: consecutive ratios determine departures and hence all edges.

The first and last edges fix \(v_1,v_{k-1}\). There are at most \(\Delta^{k-3}\) intermediate sequences for each last edge and at most \(bN^2\) last edges. Thus
\[
 (N^{2-\alpha}/8)^{k-1}
 \le bN^2\,\Delta^{k-3}\exp((6k)^{3k}((k-1)r+1)).
\]
Choose fixed \(k\) so \(g=2-2\alpha-B+\sigma(k-3)>0\), then choose \(c<g/[2(6k)^{3k}(k-1)]\). The inequality is impossible for all sufficiently large \(N\). This only rules out this particular structural regime and is not an energy estimate for the remaining Shifts configurations.

## 3. Sparse quotients rather than sparse vectors

A further extension of the [checked sparse theorem](
https://github.com/redlydi/Erdos-Sum-Product-Research/blob/49b2a83833b4fff0481165cdec04f0bc37db64c9/proofs/affine-energy-sparse.md) permits a rational-linear projection \(\pi\) on the finite-dimensional valuation space with kernel dimension \(d\). Impose its original sparse subset cardinalities in the quotient, allowing arbitrary errors in the kernel, with \(s+d\le c(B,m)\log N\) where \(s\) is the quotient support bound. For Slopes count original slopes even when their projections coincide. For Shifts use the same projection on both sides. If there are at least \(N^{1/10}\) quotient supports, the original many-support entropy argument applies because a collision before projection implies a collision after projection. Otherwise a single support contains at least \(N^{2/5}\) slopes or \(bN^{7/5}\) edges, respectively. The preimage of the coordinate span of that support has dimension at most \(s+d\). For Slopes, the original Fourier argument needs at most this many actual prime coordinates separating the selected slopes. For Shifts, the group of relative valuations of all same-side endpoints, about a single pair of lifts of the centers, has rank at most \(s+d\), so the original unit-equation walk contradiction applies. Thus the original constant for combined dimension suffices. The many-support argument separately works with direct-sum blocks of arbitrary dimension, since a block occurring in exactly one draw cannot cancel; no low-dimensional conclusion follows in the few-support case for unrestricted blocks.

## Status register

- Checked independently: exact tensorization, weighted valuation trees and low-doubling applications, center-product transfer, local-rank walk count; no Lean verification.
- Proved with explicit additional hypotheses: the certificates here and in the companion note.
- Open: unrestricted Slopes and Shifts, and in particular how to force a useful certificate or low collision energy when multiplicative doubling, center-product spread and local rank are all uncontrolled. The binary-cube example in the companion note only obstructs a marginal-only method. No counterexample to the full test is asserted.
- Not claimed: a complete audit of the earlier cube graph proof or a solution of the sum–product conjecture.