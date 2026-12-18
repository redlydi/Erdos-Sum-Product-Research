# Three-role sampling and incidence bound for full rational Slopes

**PROVEN.** With the original Slopes hypotheses, \(\rho=1/300000\), and no absolute-height, slope-profile or rank restrictions, the required AC conclusion holds for every fixed integer \(2\le m\le824987\), for all sufficiently large \(N\) depending on \(m\). More generally the explicit strict inequality is \(2\rho m<11/2-24\rho\) for the stated small fixed \(\rho\). This improves the previously checked unconditional finite moment range. It is not the arbitrarily-large-fixed-m statement and is not full Slopes AC.

Under hypothetical all-law failure, a thin empirical source restriction plus actual \(N^2\)-point target rows forces \(\gg N^{11/2-24\rho-o(1)}\) distinct true heavy values of one common signed \(2m-4\)-role prefix. This is stronger than the two-role [geometric transport alternative](dot2-night-slopes-prefix-decoding.md) and does not assume a context-free third-role ratio or an intercept bound.

## A uniform thin subset of every actual row

Write \(Q=N^2\), and sample \(n_0=\lceil\log N\rceil\) actual points uniformly without replacement in each row, independently across rows. The third-role ambiguity is measured in the following genuine group coordinates. For a signed source triple \(a,b,d\) with distinct source rows, write its aggregate \(S=(u,\Delta X,\Delta Y)\), the product and signed coordinate sums. For any target slope \(t\) outside these rows, define the bin \( (u,t,c)\) with \(c=\Delta Y-t\Delta X\). All signs and orders are fixed in the argument; at most a fixed number need be considered.

For a fixed bin, there are at most \(N^2\) ordered row triples: the product \(u\) fixes the third slope given two. For each there are at most \(Q^2\) physical triples: the third abscissa is determined by the planar equation of slope \(t\), with nonzero coefficient its own slope minus \(t\). Hence if \(k\) sampled triples in this bin are pairwise row-disjoint, the expected number of possibilities is at most \((N^2 Q^2(n_0/Q)^3)^k/k!=(n_0^3)^k/k!\). Taking \(k=\lceil 10e n_0^3\rceil\) gives probability \(\exp(-\Omega(n_0^3))\). There are at most \(N(NQ)^3=N^{10}\) bins, as one true triple and a target slope determine each. Independently of this bound, fix one source atom and its role. At most \(NQ\) physical pairs extend it in a specified bin (choose a partner row and abscissa, the third row and abscissa are determined). The probability of twenty pairwise row-disjoint extensions of this atom after sampling is at most \((NQ(n_0/Q)^2)^{20}/20!=(n_0^2/N)^{20}/20!\), even without requiring the distinguished atom itself to be sampled. Union over all original atoms, roles, and bins costs \(O(N^{13})\). Both bad events can therefore be excluded simultaneously.

For three lists with one actual atom per row, all rows distinct across lists, the extension pairs of a fixed atom within one bin form a matching: the prescribed product determines each other slope bijectively from its partner slope, and the two lists are disjoint. After the preceding uniform event the sampled bin hypergraph on three such lists has maximum degree below twenty and matching number \(<k\). Greedily extracting row-disjoint triples bounds its full size by \(60k=\operatorname{polylog}N\). These estimates are simultaneous over all later choices of lists, not an independence assumption about the minimizer.

Require a second uniform event for the same row sample. For any three lists of length \(L=O_m(N^{1-12\rho})\) built from original labels, target row set \(\mathcal R\) of size \(T\ge N/2\), and signed \(2m-4\)-term prefix law \(\kappa\) obtained from empirical lists of length \(O_m(N^{7\rho})\) each (including multiplicities), consider the scalar function on the \(TQ\) actual roots
\[
 f(g)=L^{-3}\sum_{a,b,d}\kappa(g-S(a,b,d)).
\]
Keep only descriptions of this form. There are at most \(2^N(NQ)^{O_m(L+N^{7\rho})}\) possibilities; real thresholds yield at most \(NQ+1\) different sublevel sets for each such function. If a sublevel set occupies at least half the target roots, the probability the thin sample misses it on all its target rows is at most \(\exp(-Tn_0/2)\), by independent row sampling without replacement. This dominates the logarithm of the number of possibilities, \(O_m(N+N^{1-12\rho}\log N+N^{7\rho}\log N)=O_m(N)\) for sufficiently large \(N\). Choose a realization with this property and the bin cap. The return to all \(Q\) roots below is a uniform hitting argument, not a stationarity assertion for unsampled roots.

## Mixed roles on the thin copy, incidence on the original rows

All-law failure descends to these genuine labels. Use [the same mixed-gradient plateau](dot2-night-common-positive-bins.md) on the thin restriction with \(\eta=N^{-5\rho}\), leaving \(T\ge N/2\) untouched rows and optimum \(e\ge N^{-2\rho m}\). The plateau support argument uses the number of rows and actual labels alone, not the number of labels in a row. Its \(L\asymp_m N^{1-12\rho}\) row-disjoint palettes can be distributed into three disjoint pools of length \(L\) up to constants, plus \(2m-4\) fixed prefix roles. Each empirical law has at most \(O_m(N^{7\rho})\) sample addresses. As in the previous plateau estimate, every sampled target has repair coefficient at least \(d=(1-o_m(1))e\) for any prescribed source-role laws. The prefix satisfies the Fourier Hölder bound \(H=\|\kappa\|_\infty\le((1+O_m(\eta))e)^{1-2/m}\) (use a point mass for the empty prefix when \(m=2\)). Consequently \(d/H\gg_m e^{2/m}\ge N^{-4\rho}\).

Independently choose one sample atom from each of the \(3L\) palettes. For a sampled target, \(f(g)\) has expectation at least \(d\), and changing one chosen atom moves it by at most \(H/L\). Bounded differences gives failure probability \(\exp(-c L(d/H)^2)\) for \(f(g)<d/2\); union over at most \(N^3\) actual roots fixes one choice where every sampled untouched root passes. By the uniform hitting property at least half of *all* \(TQ\) untouched roots pass with the same lists and prefix. For each passing root a \(\gg d/H\) proportion of its source triples has \(\kappa(g-S)\ge d/4\). Thus at least \(\gg(d/H)TQL^3\) actual root/triple incidences have heavy prefixes.

Let \(P_R\) count distinct heavy prefix points in the product-coordinate slice \(R=t/u\), and \(M_R\) count its distinct affine lines from actual source triples and target slopes. Here a line has actual planar slope \(t\) and actual intercept \(b_t-c\); for fixed \(R\) this identifies its bin \((u,t,c)\) because \(u=t/R\). The uniform multiplicity bound applies to each line. For each source triple and product slice at most one \(t\) is possible. Thus \(M_R\le L^3\), \(\sum_R M_R\le TL^3\). A true source triple and target root contributing to that line and point are uniquely paired once the triple and heavy point are fixed. The incidence lower bound without multiplicity is therefore
\[
  I\gg_m (d/H) TQL^3/\operatorname{polylog}N.
\]
Use [Szemerédi–Trotter](https://trotter.math.gatech.edu/papers/38.pdf) in each actual real plane, and Hölder across slices, writing \(P=\sum_R P_R\):
\[
 I\ll P^{2/3}(TL^6)^{1/3}+P+TL^3 .
\]
The term \(TL^3\) is negligible against the lower bound. If \(P\) alone controls \(I\) its lower bound is stronger than needed at the stated \(\rho\). Otherwise
\[
 P\gg_m (d/H)^{3/2}T Q^{3/2} L^{3/2}/\operatorname{polylog}N
      \ge N^{11/2-24\rho-o(1)} .
\]
Every such prefix has mass at least \(d/4\), hence \(P\le4/d=O_m(e^{-1})\). This contradicts \(e\ge N^{-2\rho m}\) whenever the displayed strict exponent criterion holds. In the numerical case it is \(m<824988\). Every chosen source law is supported on original physical labels. For larger \(m\), this proof supplies a necessary heavy-prefix count but no unconditional large-m amplification. No Lean certificate.
