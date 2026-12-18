# Uniform Slopes beyond the finite incidence ladder

**PROVEN.** In the original Slopes configurations the single uniform law on all physical points has
\[
  E_m\le N^{-c\log m/\log\log m+o_m(1)}
\]
for a fixed absolute \(c>0\) at every sufficiently large fixed \(m\). The previous [growing-moment theorem](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/fced0d38ef1a170fb7d1a21eb3e11cc36e908263/proofs/dot-ac-unrestricted-growing-moment-savings.md) used a selected law for Slopes; its sublinear saving order is not claimed new. The improvement is to this same uniform physical law, including arbitrary abscissae and intercepts. In addition, the arithmetic refinement of [the weighted two-incidence ladder](dot2-night-slopes-weighted-six-exponent.md) proves the AC existence bound through \(m=900022\); the latter numerical claim permits a selected law. Neither is the linear saving at arbitrarily large moments.

## Uniform low-rank slice, then peeling

Take \(M\) original slopes in a rank-\(r\) coset in their rational prime-valuation space, each carrying all \(Q=N^2\) real points (or the same number \(Q\) of chosen true points). Give each row mass \(1/M\) and its points conditional uniform mass. Independently sample **two** points of each drawn row, with replacement. Conditional on the entire row tuple in two order-\(h\) lists, hold the product-balance indicator fixed; the two copies' conditional planar-collision probabilities multiply. Jensen gives probability of joint slope/planar equality in the two copies at least \(E_h(\sigma_{\rm slice})^2\). That event implies joint additive equality of the differences \((x-x',r(x-x'))\). The zero differences are one component of total mass \(1/Q\). On the nonzero ones clear denominators and query both real-coordinate integer valuations at each of at most \(r\) pivot primes separating the slopes. Every leaf identifies at most one row, and its mass is at most \(1/M\), even if there are many leaves per row. The [exact prime splitting \(L^{2h}\) square-norm bound](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/fced0d38ef1a170fb7d1a21eb3e11cc36e908263/proofs/dot-ac-unrestricted-growing-moment-savings.md) gives squared sum of the leaf norms at most \((2h-1)^{2r}/M\); add the zero component using Minkowski. As the Fourier norm is the \(2h\)-th root of the difference collision energy, Jensen yields
\[
 E_h(\sigma_{\rm slice})\le [Q^{-1}+(2h-1)^r M^{-1/2}]^h.
\]
There is no arbitrary relation between the two draws within a row; they were conditionally independent before weighting.

Now on a residual set of \(n\ge N^{1/2}\) rows use The Same slope-only flattening from the older theorem. Write \(J=\lfloor\log_2 m\rfloor-1,\ t=c_0J/\log(2J)\), with \(c_0\) sufficiently small absolute and \(m\) sufficiently large fixed. If the order-\(m\) slope-only uniform collision is at most \(n^{-2t}\), the joint uniform physical law on those rows also has at most that energy. Otherwise flattening supplies a slice of \(M\ge n^{1-O(t/J)-o(1)}\) slopes of rank \(r=O((t/J)\log n+1)\). Take \(h=\lceil9t\rceil\le m\). With a small enough \(c_0\), \(M\ge n^{3/4}\) and \(2 r\log(2h-1)\le (\log n)/4\). The slice estimate above gives \(E_h\le n^{-h/4+o(1)}\le n^{-2t}\) eventually, and the same law at \(m\) has at most that energy. Peel this actual slice and reapply on the residual. Each removed slice or terminal low-energy residual with \(n\ge N^{1/2}\) has \(E_m\le N^{-t+o(1)}\). The residual of fewer than \(N^{1/2}\) rows has mass \(<N^{-1/2}\) in the physical uniform law. Mix using the original row fractions and Minkowski in \(L^{2m}\): the uniform law therefore has \(E_m\le (N^{-t/(2m)+o(1)}+N^{-1/2})^{2m}=N^{-t+o(1)}\). The older flattening theorem is an input, not a proof of an energy exponent linear in \(m\).

## Crossing the exponent-six finite endpoint

Use \(\tau=19/125000=0.000152\) and split by the order-two uniform slope-only energy \(c_2\). If \(c_2\le N^{-1-\tau}\), for \(j\ge4\) the source product marginal satisfies \(\max_u\alpha_u\le\int|\widehat\sigma_{\rm slope}|^j\le c_2\). The original first-incidence cutoff \(D\) in the weighted ladder therefore improves by \(N^{-\tau/2}\), since \(a^3\sum_u M_u^2\le e_j\max_u\alpha_u\) for the selected source mass class \(a\). Also, in the second incidence step at output product \(R=t/u\) its line count is at most \(\sum_t\alpha_{t/R}/w\) for projected weight class \(w\). Squaring and summing over \(R\) gives
\[
 \sum_R (M_R')^2\le N^2 c_{j+1}/w^2\le N^{1-\tau}/w^2,
\]
by Fourier on the signed convolution of the projected \(j\)-word with one uniform slope. Thus the support lower bound gains \(N^{3\tau/4}\) in the nonlinear ST branch (\(N^{\tau/2}\) from the sum of squares and \(N^{\tau/4}\) from the source cutoff). In the \(P\)-linear branch this improved nonlinear bound is still weaker: \(qQD\,N^\tau\ll_m N^{-1/2+\tau}(\log N)^{O_m(1)}\). At \(j=2\) apply only the target gain \(N^{\tau/2}\). The same \(L^{7/4}\) cancellation as before gives the exponent recurrences \(a_m\ge9/2+a_j/4+3\tau/4\) or only plus \(\tau/2\) at the initial \(j=2\). The dyadic density requirements hold on the same ladder \(m=4(j+1)\) if proving exponents \(<7\) (then \(q\gg_m N^{-7/8}/\log N\)); smaller energies are already sufficient. The ninth exponent at \(m=873812\) is \(6+\tau-(1+\tau)/4^9=6.00014818414\ldots\). This strictly beats \(2\rho\cdot900022\), and monotonicity on the full uniform law covers the gap up to that integer.

If \(c_2>N^{-1-\tau}\), apply [Reiher–Schoen, Theorem 1.2](https://arxiv.org/html/2308.10245v2#S1.Thmtheorem1.2) to the genuine slope valuation set with \(K=N^\tau\); it retains \(\gg N^{1-\tau/2}\) slopes with difference doubling \(O(N^{4\tau})\). Plünnecke–Ruzsa gives sum doubling \(O(N^{8\tau})\). The [explicit weak integer PFR constants](https://arxiv.org/html/2311.05762#S1.Thmtheorem1.3) provide a further actual set of \(M\ge N^{1-880.5\tau-o(1)}\) slopes of rank \(r\le(320\tau+o(1))\log_2 N\). Use the actual uniform slice law at \(h=85\) in the pair-difference bound:
\[
  E_{85}\le N^{-\,\frac{85}{2}(1-(880.5+640\log_2(169))\tau)+o(1)}
           \le N^{-6.2137+o(1)}.
\]
The term \(Q^{-1}\) is smaller. This single slice law works for all \(85\le m\le900022\) by monotonicity, and the preceding unrestricted uniform results already cover smaller fixed \(m\). These named source bounds are used quantitatively; no complete sum-product solution is used.

The rank, two-branch energy bookkeeping and strict numerical thresholds were independently audited. Both the finite endpoint and slow-growing uniform exponent fall short of full rational AC.
