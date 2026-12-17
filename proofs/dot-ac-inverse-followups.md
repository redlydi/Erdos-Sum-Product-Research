# Tests following the inverse popularity lemma

See [the inverse popularity theorem](dot-ac-inverse-popularity.md). These are additional sufficient conditions and obstructions, not an unrestricted solution.

## 1. Three-edge obstruction with unrestricted center heights and ranks

Write \(U\) for the set of all normalized endpoints of an admissible Shifts configuration. For any fixed \(B,\eta>0\), there is \(\kappa(B,\eta)>0\) such that, if \(b\le N^B\) and \(|UU|\le N^\kappa|U|\), the following holds for all sufficiently large \(N\). At each fixed shift, form the covering multigraph and prune vertices of degree below \(N^2/4\). From **every** surviving edge oriented left to right, the number of last edges reachable by two further alternating edges is greater than \(N^{4-\eta}\). In particular there is no such configuration with \(b\le N^{2-\eta}\) and this small normalized-pool doubling.

There are \(bN^2\) edges per shift, so deletion removes at most half and every surviving vertex has degree at least \(N^2/4\), counting multiplicity. Fix the first edge, and let \(w_i\) be the actual arrival endpoint of edge \(i\). There are at least \(N^4/16\) three-edge walks from the first edge. Writing \(r_i\) for the ratio of departure to arrival at junction \(i\), we have \(w_2=r_1w_1-h\), \(w_3=r_2w_2+h\), and hence
\[
 w_1(r_1r_2)-hr_2=w_3-h>0.
\]
At a junction the center cancels, so \(r_i\in U/U\); both \(r_1r_2\) and \(r_2\) lie in \(D=U^2/U^2\). For fixed first and last edges the coefficients after division by \(w_3-h\) are nonzero and fixed. Each solution determines \(r_2\), then \(r_1\), and hence the actual successive departures, which determine edges uniquely because endpoints are disjoint.

Put \(K=|UU|/|U|\). Plünnecke–Ruzsa gives \(|D|\le K^4|U|\) and \(|DD|\le K^8|U|\le K^8|D|\). By [Hanson–Roche-Newton–Zhelezov II, Theorem 1.7](https://arxiv.org/abs/1806.01697), the number of these solutions per last edge is at most \(|D|^\gamma K^{8C(\gamma)}\) for a fixed \(\gamma>0\). Since \(|U|\le2bN^3\le2N^{B+3}\), take \(\gamma=\min(1/4,\eta/[4(B+5)])\) and \(0<\kappa\le\min(1/4,\eta/[32\max(1,C(\gamma))])\). Then \(|D|\le N^{B+5}\) for large \(N\), so the per-edge bound is at most \(N^{\eta/2}\). At most \(N^{4-\eta}\) reachable last edges would give at most \(N^{4-\eta/2}\) walks, contradicting the lower bound. If \(b\le N^{2-\eta}\), there are at most \(bN^2\le N^{4-\eta}\) last edges altogether.

This obstruction uses no hypothesis on product doubling of the actual centers. It does not apply when the normalized pool has large doubling, or when there are sufficiently many reachable last edges.

## 2. Adaptive projective trees with mixed leaf capacities

For Slopes take \(D\) to be all differences \((x-x',y-y',r)\) of distinct points on the same line, **retaining the slope coordinate**. This is the image of a subset of \(S^2\) by the homomorphism taking additive differences and keeping the first multiplicative coordinate, so \(e_m(S)^2\le e_m(D)\). The [linear-form valuation tree](dot-ac-layers-local-directions.md) works on the two additive coordinates of these mixed labels: its torus averaging does not touch the additional multiplicative characters.

At each nonempty leaf \(F\) of depth \(t_F\) use the minimizing law on that leaf; or take a law built on any projection of that leaf and lift it, whose full collision energy is bounded by the projected energy. If \(U_F>0\) is the leaf energy bound, the square norm of the full Fourier sum with leaf masses \(p_F\) is at most \(\sum_F C_m^{t_F} p_F^2 U_F^{1/m}\). Optimize in \(p_F\) by Cauchy–Schwarz and use tensor transfer:
\[
 e_m(S)\le \left(\sum_F C_m^{-t_F} U_F^{-1/m}\right)^{-m/2}.
\]
Thus additive or multiplicative leaf energy and projective separation can be used in the same bound, even if a single-coordinate estimate fails. It remains to force the displayed capacity above \(N^{4\rho}\) for arbitrary line samples.

## 3. Quantifier-correct bounded-box obstruction for Shifts

Suppose there existed infinitely many \(r\) with at least \(\exp(\alpha r)\) distinct positive rational numbers \(u\) such that the two numbers \(u,u+1\) are in a common multiplicative rank-\(r\) group and have exponent vectors in \([-K_0,K_0]^r\) for one set of generators, with \(\alpha>0,K_0\) fixed. Then Shifts (AC) would be false with \(B=1\). This is a sufficient criterion for a counterexample family, not a claim that such numbers exist.

Take \(N=\lfloor\exp(\alpha r/4)\rfloor\), \(b=N\), choose the \(N\) centers and shifts \(h_j=L+j\), and use pairs \((h_j u,h_j(u+1))\). An integer \(L>0\) outside finitely many values avoids endpoint coincidences across shifts. At one shift the conflict graph among pairs has degree at most two, so at least a third can be retained; there are more than \(N^3=bN^2\) disjoint pairs for all sufficiently large \(r\). Truncate to the required size. The \(m\)-fold support of labels is at most
\[
 (m(N-1)+1)(2mK_0+1)^{2r}.
\]
Consequently for any fixed \(m\) satisfying \(2\rho m>1+(8/\alpha)\log(2mK_0+1)\), where the logarithm is natural, every law has collision energy larger than \(N^{-2\rho m}\) along this family for all sufficiently large \(r\). The strict numerical condition holds for **all** sufficiently large fixed \(m\), before the limit in \(r\). This is why the criterion would contradict the original arbitrarily-large-fixed-moment assertion, unlike a counterexample at a single moment.