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
