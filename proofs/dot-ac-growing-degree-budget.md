# A uniform degree budget for the height-free multiplicative bound

This quantifies the scope of [bounded-dimensional specialization](dot-ac-bounded-dimensional-specialization.md). It allows the degree or parameter count to grow slowly. It cannot cover the [real counterexamples](dot-ac-real-slopes-barrier.md), whose ambient degree grows on the order of \(\log N\).

Write \(L=\log N\), \(L_2=\log L\), \(L_3=\log L_2\), for large \(N\). Let \(K\) be a varying number field of degree \(d\), and \(U\subset K^\times\) a finite set of distinct elements with logarithmic Weil height at most \(C L\), where \(C\ge0\) may vary. Put \(A=d\max(1,C)\). If
\[
 A=o(L_2/L_3),
\]
then for each fixed \(m\),
\[
 E_m^\times(\operatorname{unif}U)\le N^{o(1)}|U|^{-m}. \tag{1}
\]
The estimates are uniform along families satisfying the displayed degree-height budget.

The numerator and denominator ideal norm budget (multiply the two norms) is \(\exp(O(AL))\). There are at most \(d\) prime ideals above a rational prime, so the \(i\)-th ordered norm is at least \(i/d\) and also at least 2. A support of size \(s\) forces log-norm at least \(s\log(s/(ed))\); consequently \(s=O(AL/L_2)=o(L)\). For a fixed support, Rankin with \(\sigma=3L_3/L_2\) costs \(O(\sigma A L)=o(L)\) in the logarithm from the norm budget. The signed Euler factors have log sum at most \(O(\sigma^{-1}d^\sigma s^{1-\sigma})=o(L)\): indeed \(d\le L_2\) eventually, \(d^\sigma=1+o(1)\), and \(s^{1-\sigma}=O(L/L_2^3)\). Thus a support carries \(N^{o(1)}\) signed valuation patterns uniformly.

For an effective uniform unit separation, the number of degree-at-most-\(d\) algebraic numbers of height at most \(1\) is at most \(\exp(O(d^2))\). This follows by bounding coefficients of their primitive minimal polynomials by \(2^d e^d\), then counting polynomials and their roots. For a nontorsion algebraic element of degree at most \(d\), its distinct positive powers have degree at most \(d\) and heights equal to their exponents times its height. The count just given forces height at least \(\exp(-O(d^2))\) for such an element. It also bounds the number of roots of unity of degree at most \(d\). Within one valuation pattern the ratios are units of height \(O(CL)\). Their archimedean log vectors lie in a dimension-at-most-\(d\) box of side \(O(AL)\) and are separated, modulo torsion, by \(\exp(-O(d^2))\) in sup norm, by the height formula for units. Packing and the torsion bound cost at most \(\exp(O(d^3+d\log(AL+2)))=N^{o(1)}\). Thus each support class still has subpower multiplicity. The collision support count applies because its pattern overhead is \(\exp(O_m(s))=N^{o(1)}\). This proves (1).

## Slowly growing number of rational parameters

In the [rational-function specialization theorem](dot-ac-bounded-dimensional-specialization.md), keep the numerator/denominator degree bound \(r\), collision moment \(m\), and polynomial coefficient exponent fixed, but let the number of parameters be \(j\). The same proof works for
\[
 j\le c_{r,m}\log\log\log N
\]
with a sufficiently small fixed positive \(c_{r,m}\). To make the dependence explicit, let \(K_0>1\) bound the homogeneous degree of the collision equations (depending only on \(r,m\)). There are only \(j\) possible proper dimension drops before the final slicing, so degree throughout is at most \(K_0^j\). The height recurrence in [D'Andrea–Krick–Sombra, Corollary 2.61](https://arxiv.org/abs/1103.4561) is
\(\widehat h(\text{cut})\le\deg(f)\widehat h(\text{old})+\deg(\text{old})\log\|f\|_{\sup}\);
the preceding height is multiplied only by the polynomial degree, not by an extra ambient-dimension factor. Polynomial coefficient counts and the number of monomials give log sup norms \(O(\log N+\log(j+1))\) for the equation cuts. The number of values is at most \(N^{O((j+1)^r)}\) by counting numerator/denominator coefficient lists. Thus the hyperplane grid in the slicing argument can be chosen with coefficient logs \(O((j+1)^r\log N+j)\), since the counts of relevant geometric components are bounded by the degree bound times the number of forbidden sections. Linear slicing does not increase degree. The specialized field degree and the coefficient of \(\log N\) in the specialized heights are therefore bounded by \(K_0^{O(j)}\operatorname{poly}(j+1)\), with a fixed base (enlarged if needed). For sufficiently small \(c_{r,m}\) their product is \(O((\log\log N)^{1/2})=o(L_2/L_3)\). Apply (1), and use the fact that original collisions survive specialization and distinctness is preserved.

This is still far from arbitrary rational configurations, where there need not be a slowly growing bounded-coefficient parameter model. The uniform degree arithmetic and the uniform canonical height recurrence were checked independently.