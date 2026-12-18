# Arbitrary-height Shifts: escape from bounded-degree rational sheets

**PROVEN.** Use the original uniform physical Shifts law \(\mu\) (retain all physical multiplicities) and its escort distributions \(P_j=(\mu^{*j})^2/E_j\), \(E_j=\|\mu^{*j}\|_2^2\), \(\gamma_j=E_j/E_{j-1}\). Put \(\alpha=N^{-3}\) and \(R=\sup_{h,r}\mu(h,u/v=r)\). Then
\[
 R\le \min(N^{-1},bN^{-3}).
\]
Fix a degree bound \(d\) and nonzero real rational functions \(D,C,G\) of degree at most \(d\) (maximal numerator/denominator degree). On the common regular domain of the coefficients, consider the surface \(S\) given by
\[
 D(H)U+C(H)V=G(H).
\]
If one of \(G/D,G/C\) is nonconstant, the part where all three coefficients are nonzero satisfies, for \(j\ge3\),
\[
 \gamma_jP_j(S_{\rm reg})\ll_d (N\alpha T_j)^{1/3}+N\alpha+T_j,\qquad
 T_j=\frac{(\alpha^2/\gamma_{j-2})^{1/3}+\alpha+\alpha/\gamma_{j-2}}{\gamma_{j-1}} .
 \tag{1}
\]
The locus \(G(H)=0,\ D(H)C(H)\ne0\) contributes \(O_d(R)\) to the left-hand side. Points where just one of \(D,C\) vanishes contribute \(O_d(\alpha)\). Points where both vanish and \(G=0\) are explicit entire height sheets and cost \(O_d(1/N)\); poles are outside the stated domain. If both ratios are constant, the regular estimate can be replaced by \(O((\alpha^2/\gamma_{j-1})^{1/3}+\alpha+\alpha/\gamma_{j-1})\). Constants are independent of coefficient heights, b, and N.

In particular under all-law failure at moment \(m\), with \(j=m\ge4\), the regular parts have mass \(O_d(N^{-4/3+5\rho})\); the dominant term actually has loss \(2\rho+2\rho m/(3(m-1))+2\rho m/(9(m-2))<5\rho\). The statement with \(O_d(N^{-4/3+5\rho})\) also holds when both ratios are constant. If \(H=t+d_1U+d_2V\) with both coefficients nonzero, no entire-height exceptions occur and the sheet mass is \(O(N^{-4/3+5\rho}+N^{2\rho}\min(N^{-1},bN^{-3}))\). All affine sheets with a nonzero H coefficient have \(O(N^{-1+5\rho})\) mass for arbitrary b, improving the earlier \(N^{-1/2+O(\rho)}\) atlas obstruction.

## Same-law weighted incidence

Use \(w\star (h,u,v)=(w_H+h,w_Uu,w_Vv)\) only. Exact endpoint disjointness implies \(\mu(u=u_0),\mu(v=v_0)\le\alpha\): for each prescribed center at most one original endpoint. Each shift has \(bN^2\) original IDs; given a shift, a normalized ray and a center pair, \(v=su\) and \(c_j v-c_i u=h\ne0\) yield at most one pair. This proves the claimed \(R\) cap. Jensen on the original convolution gives
\[
 \gamma_jP_j(A)\le\sum_w P_{j-1}(w)\,\mu\{x:w\star x\in A\}.
 \tag{2}
\]
It also bounds max predecessor atoms and either normalized multiplicative coordinate atom by \(\alpha/\gamma_{j-1}\). Weighted Szemerédi–Trotter / two-degrees-of-freedom point–curve incidence for probability laws with at most \(a_0,b_0\) per point/curve gives incident mass \(O_d((a_0b_0)^{1/3}+a_0+b_0)\): independently keep every point with probability weight divided by \(a_0\), every curve similarly with \(b_0\), and take expectations (concavity and independence). For a finite family of graphs with bounded pair intersections and bounded through-two-point multiplicity **on the tested points**, this version follows by drawing edges between consecutive tested points along each connected graph branch. The multigraph multiplicity is bounded by the through-two-point cap. It has at least \(I-O_d(\#\text{curves})\) edges and admits a drawing with \(O_d(\#\text{curves}^2)\) crossings, after local perturbation and omitting intersections at common vertices. Keep one edge per pair and apply the crossing lemma, with the linear case for few edges. See [Pach–Sharir](https://math.nyu.edu/~pach/publications/incidences.pdf) for the corresponding point–curve theorem.

## Rational coefficient fibres

Set \(r_1=G/D,\ r_2=G/C\); suppose at least one is nonconstant. Each true fibre curve belongs to
\[
 \Gamma(s,a,c):\quad U=a\,r_1(H+s),\quad V=c\,r_2(H+s),\qquad ac\ne0 ,
\]
using only the branches where its entries are defined and nonzero. Its pullback under \(w\star x\) replaces \((s,a,c)\) by \((s+w_H,a/w_U,c/w_V)\). These are distinct rational graphs for distinct \(w\). Indeed, a nonconstant rational \(r\) has no identity \(r(X+t)=\lambda r(X)\) with \(t\ne0\): the limit of their quotient at infinity is 1, any finite complex pole would then have infinitely many translates, and a nonconstant polynomial cannot be periodic by its top nonconstant difference coefficient. With \(t=0\), equality of either nonzero profile forces equality of its coefficient separately.

Two distinct points on such a graph have distinct H coordinates. If both have nonzero U,V, use the ratio along a nonconstant profile: the equation \(r(H_1+s)/r(H_2+s)=q\) is a nonidentity, with \(O_d(1)\) roots for s after clearing denominators. Each root fixes both coefficients. Points with a zero required coordinate are unused. Distinct curve graphs have \(O_d(1)\) intersections by the same polynomial root count. For a finite choice of points and curves, project to \((H,\lambda U+\kappa V)\) with generic \((\lambda,\kappa)\), excluding the finitely many linear conditions for any coalescence of points, coincidence of entire rational graphs, or a new incidence at any tested H. The last condition is imposed separately for each tested point and curve whose projected graph is defined there; one can keep the original curve domains even if a pole cancels in projection. Thus translated curves admit the above point–curve inequality with degree-bounded constants. Apply (2) at length \(j-1\) and use the predecessor atom bound to obtain \(P_{j-1}(\Gamma)\ll_d T_j\).

Now condition the last one-letter law on \(h\) (mass \(p_h=1/N\)). A fixed predecessor \(w\) gives the true planar line
\[
 [w_U/r_1(h+w_H)]u+[w_V/r_2(h+w_H)]v=1 .
\]
Each fibre over one normalized line is a subfamily of a true curve \(\Gamma\), so its \(P_{j-1}\)-mass is \(O_d(T_j)\). Conditional one-letter point masses in the plane are at most \(\alpha/p_h\). Apply weighted ordinary point–line ST to these projections at fixed h, then sum with weights \(p_h\), using \(\sum_h p_h^{2/3}\le N^{1/3}\). This gives (1). When both profiles are constant, use weighted planar incidences directly with predecessor points \((w_U,w_V)\), weights bounded by the normalized coordinate cap \(\alpha/\gamma_{j-1}\), and distinct lines parametrized by the one-letter \((u,v)\). No fixed height partition is needed on this regular part. At exceptional coefficient heights, fix w and count at most \(O_d(1)\) possible h once the height root is given. If only \(G\) vanishes, the condition prescribes a ray at that h and costs R. If only one of \(D,C\) vanishes, the equation either has no positive solution or fixes U or V and costs \(\alpha\); if both vanish, either no solution or a whole height. One-coefficient affine planes \(H=t+d_1 U\), \(d_1\ne0\), also have the planar ST bound, now with projected predecessor \((w_H,w_U)\) and distinct lines from one-letter \((h,u)\). Pure height costs \(1/(N\gamma_j)\); every affine plane not writable as a graph over \((U,V)\) becomes a planar line in \((U,V)\). A non-origin such line has the planar ST bound when both coefficients are nonzero, or the \(\alpha/\gamma_j\) cap if it fixes just one coordinate. An origin ray costs \(\sup_r\mu(u/v=r)/\gamma_j\), not the preceding height-ray cap: it is **excluded** from any unrestricted \(N^{-1}\)-mass claim. In applications to the named atlas use the tested graph sheets \(H=t+d_1 U+d_2 V\), as in the actual frame.

Fourier log-convexity gives \(\gamma_i\ge N^{-2\rho m/i}\) under failure (taking the same original physical \(\mu\)). For \(m\ge4\), substituting into the dominant term yields the loss above, and all linear terms decay faster. Thus the usual degree cap \(\Delta=N^3\) and lift mass \(\gtrsim bN^3\gamma_m\) force \(\gtrsim N^{1-7\rho}\) prescribed graph sheets per name if they carry a fixed fraction of that mass, or \(\gtrsim N^{4/3-7\rho}\) for nondegenerate graph sheets with \(b\le N^{5/3}\). The rational sheets have an analogous conclusion when the explicit exceptional heights are not charged to the regular part. No implication yet forces a small atlas of either type in a failing configuration. No Lean certificate.


## What the zero levels actually give

The estimate at a height root is an average over genuine one-letter \((h,u/v)\) atoms. A single affine graph sheet with \(d_1d_2\ne0\) whose occupancy is \(p\) must, if \(\gamma_m p\) exceeds the generic upper term, give at least one original atom of mass at least the excess (with the absolute constant in that term). The atom consists of a simple graph of **actual center pairs** on one shift row: each occupied pair has \(u=h/(c_j/r-c_i)\) and \(v=u/r\). This reduces that atom to multiplicative spread of selected genuine nonzero center differences; no control of that spread is assumed here.

The \(N^{-1}\)-scale graph-sheet obstruction for large b is real without the failure hypothesis. Take \(b=4N^2\), split the centers into two disjoint pools \(C_i,D_j\) of size \(b/2\), all near 1, and for each \(h=1,\ldots,N\) and pair \(i,j\) use \(u=h/(2D_j-C_i)\), \(v=2u\), raw \(x=C_i u,\ y=D_jv=x+h\). There are exactly \(bN^2\) edges per original shift. All endpoints are positive and can be made distinct by generic rational specialization: for different pairs the denominators are distinct prime linear polynomials, uncancelled by any numerator, and at a fixed pair the scaled left/right numerators are either distinct multiples of the same variable or different variables. Avoid the finitely many equality hypersurfaces in the open box. The escort of every law is supported on \(V=2^m U\) and on integer heights between \(m\) and \(mN\); it can be covered by at most \(mN\) fixed graph sheets \(H=t+d_1U-(d_1/2^m)V\), with one of mass at least \(1/(mN)\). This is not a failure of AC: for fixed \(m\), specialization can also avoid every nonidentity product equality among the distinct denominator linear polynomials at \(h=1\), which by unique factorization leaves only multiset equalities. Uniform law on that row gives \(E_m\le m!/(bN^2)^m\).
