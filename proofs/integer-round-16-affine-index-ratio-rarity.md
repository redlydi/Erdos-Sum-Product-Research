# Round XVI: multiplicative rarity in actual single-product index charts

**PROVEN.** A height-independent companion to [Astra's true integer-index chart bound](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/2b7eb9ae9427f95ad51750b8dfb3f7b3dae291a0/proofs/astra-round-15-index-chart-spherical-code.md). No small-denominator assumption, arithmetic rank hypothesis, or claim that arbitrary true product bins admit these charts is needed.

For \(P,c>0\) rational, \(D\ge2\) integer, let
\[
 V=\{a\in A:P/a\in A,\ (a+P/a)/c\in\{1,\ldots,D\}\}
\]
be the actual endpoints in one product-index chart, where \(A\subset\mathbf Q_{>0}\) is any finite set. The arguments work as well for an arbitrary subset of such endpoints. For every rational \(r>0,\ r\ne1\),
\[
 r_{V/V}(r)=\#\{a:a,ra\in V\}\le\exp(O(\log(2D)/\log\log(3D))).
\]
In fact either there are at most two such endpoints, or the reduced numerator and denominator of \(r\) are both \(O(D)\). The implied constants are absolute. Consequently the unordered and ordered conventions differ only by constants, and the number of ordered multiplicative energy quadruples of \(V\) is at most \(|V|^2D^{o(1)}\); in particular \(|VV|,|V/V|\ge |V|^2/D^{o(1)}\).

## Exact proof

Write \(X=a/c,\ Y=P/(ca)>0\) and denote the two actual indices by
\[
 t=X+Y,\qquad u=rX+r^{-1}Y,\qquad 1\le t,u\le D.
\]
Eliminating \(X,Y\) gives
\[
 u^2+t^2-(r+r^{-1})ut=(2-r^2-r^{-2})P/c^2.
\]
The right hand side is the same for every representation of the fixed ratio \(r\). The ordered index pair determines \(X,Y\) uniquely because \(r\ne1\). If all occupied pairs have the same product \(ut\), they also have the same sum of squares. Positive values of \(t,u\) therefore form the same unordered pair, and at most two ordered pairs (and hence at most two \(a\)'s) occur.

Otherwise choose two pairs with different products. Subtract their quadratic identities to solve for \(r+r^{-1}\), obtaining a rational number with numerator of absolute value \(O(D^2)\) and denominator of absolute value at most \(D^2\). Write \(r=A_0/B_0\) in lowest positive integer terms. Since \(\gcd(A_0^2+B_0^2,A_0B_0)=1\), the numerator \(A_0^2+B_0^2\) of \(r+r^{-1}\) is \(O(D^2)\), so \(A_0,B_0=O(D)\). Now exactly
\[
 (A_0^2-B_0^2)X=A_0B_0u-B_0^2t,\qquad
 (A_0^2-B_0^2)Y=A_0^2t-A_0B_0u.
\]
The two integers on the right each have absolute value \(O(D^3)\); their product is a fixed nonzero integer \((A_0^2-B_0^2)^2P/c^2\) of absolute value \(O(D^6)\). Its positive divisors, with the fixed signs, determine \(X\) and hence \(a\). The classical elementary maximal divisor bound gives the preceding count.

Finally the ratio 1 contributes \(|V|^2\) to \(E_\times(V)=\sum_r r_{V/V}(r)^2\); the remaining contributions are bounded using \(\sum_r r_{V/V}(r)=|V|^2\) and the uniform nontrivial representation bound. Cauchy–Schwarz gives the two asserted set sizes. If \(D=n^{O(1)}\), all nontrivial ratio repetitions in one chart cost only \(n^{o(1)}\) factors.

**Boundary.** The conclusions concern one fixed true product bin and one supplied chart. In a hypothetical global product deficit there may be many overlapping charts and unrelated \(P,c\). Summing local near-Sidon estimates over them requires a separate incidence argument; no global near-quadratic bound is asserted here.

## Translated index charts (stronger conclusion)

The same nontrivial-ratio bound holds when the actual sums lie in an arbitrary *translated* rational progression \(c(A_0+t)\), \(1\le t\le D\), with \(A_0\in\mathbb Q\) unrestricted and \(c>0\). There is again an absolute multiplicative \(D^{o(1)}\) loss; if a ratio has more than four representations, both the translated offset \(A_0\) and its reduced positive ratio have height \(D^{O(1)}\).

Indeed if both \(a,ra\) are in this chart, let their two indices be \(t,u\). Write \(S_r=r+r^{-1}>2\). The previous calculation with \(t+A_0,u+A_0\) instead of \(t,u\) gives
\[
 u^2+t^2-S_rut+B(u+t)=C,\qquad
 B=A_0(2-S_r),\quad C=(2-r^2-r^{-2})P/c^2-A_0^2(2-S_r).
\]
The conic is nonsingular over the algebraic closure: translate back by \(A_0\); its quadratic form has determinant \(1-S_r^2/4\ne0\) and the right hand side is nonzero since \(P/c^2>0\) and \(r\ne1\). Thus its projective homogenization has full rank three and is irreducible.

If the rows \((ut,u+t,1)\) of the occupied index pairs have rank less than three, all such points lie on a second nonzero polynomial \(\alpha ut+\beta(u+t)+\gamma=0\) of total degree at most two. It cannot be proportional to the nonsingular first conic, because it lacks both pure quadratic terms. Bézout gives at most four distinct index pairs. The two original scalar equations again determine \(a\) uniquely for each pair.

Otherwise select three independent rows. The unknown \(S_r,B,C\) are their unique solution in a rational linear system with integer coefficients of magnitude \(O(D^2)\); the right hand sides are the integers \(t^2+u^2=O(D^2)\), with harmless signs. Cramer's rule gives all three rational heights \(D^{O(1)}\), with absolute exponents. Since \(S_r>2\), the same is true of \(A_0=B/(2-S_r)\), and \(r\) has polynomial height by the reduced numerator-denominator identity \(r+r^{-1}=(A^2+B_0^2)/(AB_0)\) for \(r=A/B_0\). Solve for \(X=a/c,Y=P/(ca)\) as two linear functions of the translated indices, as before. Clearing the two common rational denominators of \(r,A_0\) by a single integer of size \(D^{O(1)}\) yields integers \(X',Y'\) of absolute size \(D^{O(1)}\) having **fixed nonzero integer product**. Again every divisor determines \(a\), so the divisor bound gives \(D^{o(1)}\). This proves the claimed extension and its energy consequences. The offset may depend arbitrarily on the product bin and need not be small in the original problem.

The additional height implication is specific to repeated ratios *within* the translated chart: it is not a height bound on the original endpoints or on the common scale.
