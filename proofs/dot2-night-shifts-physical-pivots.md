# Physical Shifts pivot bounds on recursive repair trees

**PROVEN.** A genuine Shifts analogue of the Slopes random-transversal determinant test. Normalize with the actual covering indices. Let \(T=bN^2\) real edges per shift, \(C\) the numerical center palette, and let \(m\ge2\) be fixed. Set
\[
 \beta=\min\left\{T^{-1}b,\ \frac{2|C C|^2}{T^2},\
       \frac{|C/C|^2}{T^2},\ C_0(T^{-1}+b^2T^{-3/2})\right\},
\]
where \(C_0\) is an absolute constant from the physical incidence bound below. Under original all-law failure at \(N^{-2\rho m}\), let \(d=O_m(N^{2\rho})\) be the weak rainbow independence bound and \(h'=2m-1\). If the peeling parameter \(K\) leaves \(H_0=N-[h'(K-1)+1]d>0\), then for every integer \(I\) with \(1+h'I<K/2\), the actual shifts must admit at least
\[
 \frac{H_0}{2}\left(\frac{K}{2\beta}\right)^I
\]
node-injective signed **shift-only** repair trees with \(I\) internal nodes, signed child-count sum 1 and exact shift equations. In the case \(b=1\) this gives a genuine \(N^{-4}\) physical pivot cost per internal node. For general centers the unconditional cost is at most \(N^{-2}\), improving on that in significant intermediate regimes. This is a necessary multiplicity of additive shift patterns, not an upper bound on all possible shift trees.

## Exact conditions on the pivot legs

Sample one uniform actual edge independently per shift. The normalized shape \(x/h\) is injective within each shift, even when \(h<0\), so with probability at least \(1-N(N-1)/(2T)\ge1/2\) every selected pair of rows has different shapes. For a fixed signed shift-only tree, each internal node has at least three source rows after canceling, with at least two positive signs and one negative sign. Freeze the parent and all children except two pivot edges with raw abscissae \(x,y\) and nonzero shifts \(h,k\).

* Two positive children: the true equations prescribe \(xy=A cd\) and \((x+h)(y+k)=B c'd'\), with \(A,B>0\) determined by the frozen normalized legs, and \(c,d,c',d'\) actual centers. There are at most \(|CC|^2\) numerical right-hand pairs \((a,b')\). For each, substitute \(xy=a\) into \(kx+hy=b'-a-hk\); the quadratic has at most two ordered raw solutions since \(k\ne0\) and \(a>0\).
* Opposite signs: prescribe \(x/y=A c/d\) and \((x+h)/(y+k)=B c'/d'\). For at most \(|C/C|^2\) numerical right-hand pairs this is a linear system. Equal right-hand ratios can be soluble only if they equal \(h/k\), giving equal physical shapes, excluded on the considered event. Otherwise there is at most one ordered solution. The center labels represent actual fixed cover choices and each raw \(x\) identifies its edge; no extra multiplicity of center INDEX assignments is counted.
* For any frozen first pivot, the other normalized first coordinate is fixed. It occurs at most \(b\) times in its shift row, since \(x=c\,u\) gives one possible raw endpoint per numerical center.

For the last claimed bound, each distinct normalized pair \((u,v)\) on shift \(h\) defines a distinct line \(-uC_i+vC_j=h\) in the grid \(C^2\). Its physical multiplicity \(n_{uv}\) is at most \(b\), since a fixed numerical left center gives one raw left point. The [Szemerédi–Trotter bound](https://trotter.math.gatech.edu/papers/38.pdf) gives \(O(b^4/j^3)\) such lines of multiplicity at least \(j\ge2\) (the second term \(b^2/j\) is absorbed for \(j\le b\)). Truncate the squared multiplicity sum at \(J\asymp b^2/\sqrt T\), using \(J=1\) if smaller and the trivial bound if larger than \(b\); this yields \(\sum n_{uv}^2\ll T+b^2\sqrt T\). Cauchy–Schwarz bounds the two-pivot normalized product or quotient atom by the product of \(\ell^2\) norms of the two normalized-pair count laws: fixing one pair determines the other by a multiplicative inverse or translate. This gives the last bound.

## Tree averaging

Choose the best of these pivot methods allowed by the fixed signed tree. Reveal all nonpivot atoms and then process internal nodes in parent-before-child order. The pivot pairs belong to distinct rows and are mutually disjoint. Requirements involving a prepared parent and its current variables can only constrain that node's two free pivots. For the opposite-sign choice use the local pivot shape inequalities, never condition the independent product measure on the global good event. It follows that the probability of the entire fixed tree being realized AND all shapes distinct is at most \(\beta^I\). By [the rainbow peeling core](dot2-rainbow-dictionaries-and-local-circuits.md) every realization under failure has at least \(H_0(K/2)^I\) physical trees, by avoiding previously used rows at each expansion. Average just on the distinct-shape event of probability \(\ge1/2\) and divide by \(\beta^I\).

## A uniform collision-law deletion of all repeated shapes

For the uniform full law each raw shape \(x/h\) has mass at most \(1/T\), since there is at most one raw edge of that shape per shift. Conditioning on any two slots having equal shape and exposing their edges, the remaining signed-word hit at its prescribed exact normalized group value is at most \(\int|\widehat\mu|^{2m-2}=E_{m-1}\), independently of the signs of those slots. Consequently
\[
 \Pr[\text{true collision and a repeated shape}]
 \le \binom{2m}{2}T^{-1} E_{m-1}.
\]
Relative to a failing uniform collision probability this is at most \(\binom{2m}{2}N^{2\rho}/T\) by Hölder. Thus all raw four-slot identities based on equality of the two shape multisets (possibly at different shifts and with different centers) may be removed simultaneously with negligible relative loss. The remaining nonidentity four-slot traces and unbounded center interactions are not controlled by this deletion.

The opposite-sign pivot, shape deletion and cyclic rank analogue were independently checked. No implication of full AC is claimed.

## Arithmetic-progression centers: an arithmetic improvement and a full-moment subcase

**PROVEN.** Suppose numerical covering centers lie in \(\gamma+\delta[1,b]_{\mathbb Z}\) with \(\delta\ne0\) (holes allowed) and arbitrary rational parameters. For any two different nonzero physical shifts and their uniform \(T=bN^2\) rows, the same-positive normalized pivot pair at a prescribed bin has probability at most
\[
  \frac{2T+b^{2+o(1)}}{T^2}.
\]
The bound is independent of the heights of the progression, shifts and target bin. Indeed for any normalized label \((u,v)\) of multiplicity \(\ge2\) write \(u/v=a/c\) in primitive positive integers. The center-index equation is \(cj-ai=d\in\mathbb Z\), with \(t=\gamma/\delta\) and
\[
 (u,v)=\frac{h}{\delta}\frac{(a,c)}{d+(c-a)t}.
\]
If its multiplicity is \(\ell\), then \(a,c\le b/(\ell-1)\) since grid solutions differ by integral multiples of \((c,a)\). Also \(|d|\le2b^2\). Its candidate product mate in the other shift is fixed by the target normalized pair, and its primitive direction \((a',c')\) is uniquely determined by the first direction and vice versa. For two fixed such directions the two bounded integer parameters satisfy a shifted hyperbola
\[
 (d+(c-a)t)(d'+(c'-a')t)=K,\quad K\ne0.
\]
There are \(b^{o(1)}\) such integer pairs uniformly in \(t,K\). If at most two this is immediate; otherwise three noncollinear points determine the coefficients \(U,V,W\) of \(dd'+Ud+Vd'+W=0\) by Cramer's rule, bounding their reduced heights by \(b^{O(1)}\). Noncollinearity holds because the hyperbola is irreducible. Clearing denominators now makes a fixed nonzero integer product of size \(b^{O(1)}\), with a subpower number of divisors. For dyadic multiplicities \(\ell,\ell'\ge2\), the direction bijection yields \(O(\min((b/\ell)^2,(b/\ell')^2))\) pairs of directions; multiply by the subpower hyperbola count and \(O(\ell\ell')\). Sum over logarithmically many dyadic choices. Multiplicity one on either side costs at most \(2T\) by the same matched-label bijection. This improves the generic point-line pivot bound on this structured center class.

Moreover for *all* fixed \(m\), if a single such shift row has at least \(b N^{2\rho+\epsilon}\) raw edges belonging to repeated normalized-pair bins, then AC holds for large \(N\). Choose at least \(N^{2\rho+\epsilon}\) distinct normalized first coordinates among them, since each first coordinate has at most \(b\) raw occurrences. The above representations, after common scaling, have one common rational parameter \(t\), fixed degrees and polynomial-size bounded integer coefficients. The [bounded-dimensional specialization theorem](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/research/sum-product-investigation/proofs/dot-ac-bounded-dimensional-specialization.md) supplies a multiplicative energy \(N^{o(1)}M^{-m}\) on \(M\) representatives. The true joint energy is no larger. Thus original failure would force almost all bins to be physically injective in every AP-center row.

A related fixed-dimensional-center criterion also sees some singleton bins. On any fixed rational line in the normalized output plane, every normalized pair coming from a **noncoincident** center line \(-c_i u+c_j v=h\) lies at its unique intersection with that test line. By Cramer's rule the coordinates are rational functions of bounded degree with polynomial-sized integer coefficients in the common fixed-dimensional center parameters, the test-line coefficients and \(h\) (the actual parameter heights are unrestricted). On a nonvertical test line the first coordinate is injective, on a vertical line the second. Hence \(N^{2\rho+\epsilon}\) such points in one row suffice by the same specialization estimate. A large single coincident center cell is not ruled out.
