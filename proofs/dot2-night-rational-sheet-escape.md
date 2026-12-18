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

The \(N^{-1}\)-scale graph-sheet obstruction for large b is real without the failure hypothesis. Take \(b=4N^2\) (allowed already for fixed \(B=3\) for large N), split the centers into two disjoint pools \(C_i,D_j\) of size \(b/2\), all near 1, and for each \(h=1,\ldots,N\) and pair \(i,j\) use \(u=h/(2D_j-C_i)\), \(v=2u\), raw \(x=C_i u,\ y=D_jv=x+h\). There are exactly \(bN^2\) edges per original shift. All endpoints are positive and can be made distinct by generic rational specialization: for different pairs the denominators are distinct prime linear polynomials, uncancelled by any numerator, and at a fixed pair the scaled left/right numerators are either distinct multiples of the same variable or different variables. Avoid the finitely many equality hypersurfaces in the open box. The escort of every law is supported on \(V=2^m U\) and on integer heights between \(m\) and \(mN\); it can be covered by at most \(mN\) fixed graph sheets \(H=t+d_1U-(d_1/2^m)V\), with one of mass at least \(1/(mN)\). This is not a failure of AC: for fixed \(m\), specialization can also avoid every nonidentity product equality among the distinct denominator linear polynomials at \(h=1\), which by unique factorization leaves only multiset equalities. Uniform law on that row gives \(E_m\le m!/(bN^2)^m\).


## Fixed-rank mass cap inside a heavy ray

Fix an actual atom \((h,r)\), \(r=u/v\), and a multiplicative coset \(\lambda\Gamma\) of rank \(q\) in its \(u\)-coordinate. The number of original edges in this coset and this atom is
\[
 O\!\left(b^{3/2}2^{8q+8}+b\right).
\]
Indeed use the simple bipartite graph on distinct left center values \(a=c_i\) and right center values \(z=c_j/r\). Repeated numerical centers may be merged: a pair of numerical values now specifies both raw endpoints uniquely and thus at most one original ID. Every retained edge has nonzero difference \(z-a=h/u\in (h/\lambda)\Gamma\). For two distinct left centers \(a,a'\), a common neighbor gives
\[
 \frac{z-a}{a'-a}-\frac{z-a'}{a'-a}=1.
\]
With the sign absorbed in the second coordinate, the two nonzero variables lie in a subgroup of \((\mathbb Q^*)^2\) generated by \(\Gamma\times\Gamma\) and one fixed scalar pair; it has rank at most \(2q+1\). [Beukers–Schlickewei, Theorem 1.1](https://www.impan.pl/en/publishing-house/journals-and-series/acta-arithmetica/all/78/2/109078/the-equation-x-plusy-1-in-finitely-generated-groups) bounds the common neighborhood by \(2^{16q+16}\). Sum the binomial two-neighbor counts over the right vertices and apply convexity to obtain the displayed edge bound. Under the physical uniform law the mass bound is \(O((\sqrt b\,2^{8q+8}+1)N^{-3})\). Thus a sheet forcing a \((h,r)\) atom of mass \(\tau\) yields either many cosets to cover that atom, or large rank: if a coset carries a fixed fraction and \(\tau N^3\gg\sqrt b\), then \(q\ge(\log_2(\tau N^3/\sqrt b)-O(1))/8\). This is only a constraint on the heavy atom, not a way to select an AC law on it.


For every fixed integer \(k\ge2\) one also has an alternative bound \(O_k(b[2^k+b^{1/k}\exp(O_k(q+1))])\), removing the restriction on the polynomial size of b when \(q=o(\log N)\). In the same simple graph (left and scaled right center copies kept separate), peel to minimum degree at least \(e/(2b)\) if the initial edge count is \(e>0\). Start anywhere in the nonempty survivor. Each walk step of length \(i+1\) excludes at most \(2^i\) numeric increments, the negatives of sums of subsets of previous signed increments; a specified increment has at most one neighboring center of the required shore. Thus at least \((e/(2b)-2^k)^k\) walks of k steps exist if the base is positive, with no vanishing nonempty subsum. Some one of at most b eligible endpoints receives at least \(1/b\) of them. The displacement is nonzero and the words yield distinct nondegenerate additive solutions, because the start and successive increments determine the shore and exact numerical path. All signed increments belong to the same scalar coset of \(\langle\Gamma,-1\rangle\). After dividing by the fixed nonzero displacement, [Evertse–Schlickewei–Schmidt](https://arxiv.org/abs/math/0409604) bounds the number by \(\exp((6k)^{3k}(kq+1))\), since the equation's common scalar is placed in its coefficients and the k-fold group has rank at most \(kq\). This proves the alternative bound. In particular with any fixed original \(B\) and \(b\le N^B\), a union of \(N^{o(1)}\) arbitrary cosets of rank \(o(\log N)\) captures at most \(bN^\epsilon\) edges, for sufficiently large N and every fixed \(\epsilon>0\) (choose \(k>2B/\epsilon\)). Thus an atom of polynomial excess over b cannot have such a cover, independently of b's original polynomial exponent.

## A fully nonlinear example with no exceptional ray

For \(S=\{V=U^k+U+H\}\), \(k\ge2\) fixed, condition on last-letter h. A predecessor makes the genuine planar graph
\[
 v=A u^k+B u+C,\quad A=w_U^k/w_V,\;B=w_U/w_V,\; C=(w_H+h)/w_V .
\]
Distinct predecessors yield distinct coefficient triples: \(w_U=(A/B)^{1/(k-1)}\) positively, then recover \(w_V,w_H\). Any three tested points on the same positive-u graph have distinct u's and determine at most one triple, because a nonzero \(Au^k+Bu+C\) cannot have three positive roots by Rolle (its derivative has at most one). Two graphs cross at most twice. The weighted three-degrees-of-freedom Pach–Sharir estimate (same random subsampling as above) with maximum point/curve weights a,c is \(O_k(a^{2/5}c^{1/5}+a+c)\). Indeed the unweighted main term is \(P^{3/5}L^{4/5}\). With \(a=\alpha/p_h,c=\alpha/\gamma_{m-1}\), Jensen over h gives
\[
 \gamma_mP_m(S)\ll_k (N\alpha)^{2/5}(\alpha/\gamma_{m-1})^{1/5}+N\alpha+\alpha/\gamma_{m-1}.
\]
Under failure this gives \(O_k(N^{-7/5+3\rho})\) for \(m\ge2\) (the actual leading loss is \({2\rho+2\rho m/(5(m-1))}\)). There is no exceptional-height, ray or b term in this argument. This particular surface does not classify the full possible exact sheets in the reduction.


## Two-step escape: the section can change arbitrarily with terminal height

At each numerical terminal H, choose up to K entirely arbitrary planar affine lines in the two multiplicative coordinates, each with a nonzero constant term (the coefficients may otherwise depend freely on H). Let \(S\) be their union over H in the terminal group. In fact any \(O_d(1)\)-degree geometrically irreducible planar algebraic curves with trivial stabilizer under positive rational torus multiplication can replace those lines, provided the stabilizer condition holds separately on every section. For \(j\ge2\),
\[
 \gamma_j\gamma_{j-1}P_j(S)\ll_d K N^{-4/3}.
\]
Indeed apply (2) twice with independent original letters \(X_1,X_2\) and predecessor \(w\sim P_{j-2}\), and fix \(w,h_1,h_2\). The terminal additive height is now known exactly, **before** the two normalized pairs are drawn. For a line \(aU+bV=c\), \(abc\ne0\), the \((u_1,v_1)\) pair specifies an injective line in \((u_2,v_2)\) because its right-hand side is nonzero and both coefficients enter separately. Apply weighted ST with conditional atom caps \(\alpha/p_{h_1},\alpha/p_{h_2}\) and sum over the heights; the main term is \((N\alpha)^{2/3}\), the two linear terms \(O(N\alpha)\). If one coefficient vanishes, use the normalized coordinate cap \(\alpha/p_h\) to get \(N\alpha\) directly. For curves, the translates of the fixed section by the inverse first pair (and fixed w) are again distinct degree-bounded curves, because of the stabilizer condition. Two points lie on \(O_d(1)\) such translates: the possible translating torus elements lie in the intersection of two distinct translates of the inverted curve, of degree \(O_d(1)\) after clearing denominators. Bézout in the torus gives the bound, and likewise bounds intersections between two distinct translates. Use the same weighted two-degrees-of-freedom estimate. No relation at all between the sections at different heights is used.

Moreover for \(m\ge3\) the exact integrated overlap itself cannot be covered by only a few such charts **per actual physical edge**, even with unrestricted dependence on that edge. For each original ID e its integrand is \(\min(P_{m-1}(w),P_m(w\star X_e))\le P_{m-1}(w)\); pull back e's chosen atlas by \(X_e^{-1}\). Torus multiplication and shift translation preserve the section hypotheses. The restricted integrated mass divided by the number of physical edges is at most \(O_d(K N^{-4/3}/(\gamma_{m-1}\gamma_{m-2}))\). Hence if carrying a fixed fraction of the dense physical lift, it needs \(K\gg_d N^{4/3-2\rho-2\rho m/(m-1)-2\rho m/(m-2)}\) such sections per height per actual ID under failure at m. This allows dependence on both gauge names, the actual shape and the shift, but not freely on the predecessor w except through the numerical terminal height.

The nonhomogeneous (or trivial stabilizer) condition matters. In the actual large-b construction above replace 2 by \(q_h=2^h\) in each row, and choose again generic rational gauges near 1. The raw formula is \(u=h/(q_h D_j-C_i)\), \(v=q_hu\). Distinct \((h,i,j)\) have nonassociate denominator linear polynomials unless they share \(i,j,q_h\); here \(q_h\) is injective, so the same generic argument applies. The entire escort of any law is on the moving ray \(V/U=2^H\), even though at any fixed h the generic one-row law still satisfies AC. Arbitrary through-origin lines at each terminal height cannot be included in this theorem.


For the independent two-step transition event the same inequality also permits fixing one actual gauge name of each letter along with its shift, and letting the selected curve depend freely on these two keys and on w. Indeed there are \(O(bN)\) classes, the mass of one exact projected pair in a class of total mass \(p\) is at most \(1/(bN^3p)\), and \(\sum p^{2/3}\le O((bN)^{1/3})\). Thus the weighted point–curve estimate per independent occurrence retains the same \(N^{-4/3}\) power. This only directly implies the escort endpoint bound when the event descends to endpoint membership. For a history-dependent event \(B\), there is nonetheless a canonical bound: condition two iid physical j-step walks on equality of their endpoints, use the first walk's last two physical IDs and its predecessor w. The marginal density on these variables is proportional to \(\mu(X_1)\mu(X_2)f_{j-2}(w)f_j(wX_1X_2)\). Cauchy–Schwarz bounds the probability of B by
\[
 \left(\frac{\Pr_{P_{j-2}\otimes\mu^{\otimes2}}(B)}{\gamma_j\gamma_{j-1}}\right)^{1/2},
\]
because the unweighted sum over \(w\) of each translated \(f_j^2\) is \(E_j\). Hence such freely history-keyed sections still give a canonical bridge bound \(O_d(K^{1/2}N^{-2/3}/\sqrt{\gamma_j\gamma_{j-1}})\), not \(N^{-4/3}\) along arbitrary histories. No identification of optimizer blocks with these canonical histories is implied.
