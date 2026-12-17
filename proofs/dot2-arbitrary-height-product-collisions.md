# Arbitrary-height product collisions: local-height exclusion

**PROVEN.** Let \(A\subset\mathbf Q_{>0}\), \(|A|=n\), and \(h(u)\) be the maximum of the reduced numerator and denominator. For fixed \(C>0\) and \(1<H\le n^C\), put \(r_H(p)=|\{(a,b)\in A^2:ab=p,\ h(a/b)\le H\}|\). Then
\[
 \sum_p r_H(p)^2\le |AA|\,n^{o_C(1)},\qquad
 \sum_{u:h(u)\le H}r_{A/A}(u)^2\le n^{2+o_C(1)}.
\]
There is no bound on the height of the points of \(A\). All \(o(1)\) terms here are uniform in \(A,H\) as \(n\to\infty\).

## Ball packing and bounded-height input

Use \(d(x,y)=\log h(x/y)/\log H\), a multiplication-invariant metric with \(d(x^j,y^j)=j\,d(x,y)\) for positive integers \(j\). Choose a fixed integer \(L\). For each \(a\in A\), telescoping successive cardinality ratios gives \(r_a\in\{1,3,\ldots,3^{L-1}\}\) with
\[
 |A\cap B(a,3r_a)|\le n^{1/L}|A\cap B(a,r_a)|.
\]
Greedily choose centers \(x\) in order of decreasing radius among those remaining, and discard \(y\) when \(d(x,y)\le r_x+r_y\). Assign each point to the center that removed or chose it; assigned points lie in \(B(x,2r_x)\). Write \(V_x=A\cap B(x,r_x)\), \(U_x=A\cap B(x,3r_x)\). The sets \(V_xV_x\) are disjoint: a common product would give \(d(x^2,y^2)\le 2r_x+2r_y\). The sets \(V_x\) are also disjoint. After dividing by \(x\) both sets have height at most \(n^{C3^L}\). By [Shteinikov's bounded-height energy theorem](https://www.mathnet.ru/php/archive.phtml?jrnid=tm&option_lang=eng&paperid=3770&wshow=paper) (also see the [author's theorem slide](https://fourier2017.ttk.pte.hu/files/slides/Shteinikov.pdf#page=13)), both their product and quotient energies are at most the square of their size times \(n^{o_{C,L}(1)}\). Thus Cauchy–Schwarz and disjointness give \(\sum_x |V_x|^2\le |AA|n^{o_{C,L}(1)}\).

## Collisions

Assign each product with a low-height pair to the center of the first factor of one such representation \(ab=p\). For any other low-height factorization \(cd=p\), \(h(a/c),h(a/d)\le H\), because \((a/c)^2=(a/b)(d/c)\) and \((a/d)^2=(a/b)(c/d)\). All these factors lie in \(U_x\). Therefore \(\sum_p r_H(p)^2\le\sum_x E_\times(U_x)\le |AA|n^{2/L+o_{C,L}(1)}\). For ratios, assign each ordered low-height pair to the center of its first point. Both members lie in \(U_x\). The triangle inequality in \(\ell^2\) bounds the norm of the restricted ratio count by \(\sum_x \sqrt{E_\times(U_x)}\le n^{1/L+o_{C,L}(1)}\sum_x|V_x|\le n^{1+1/L+o_{C,L}(1)}\). Choose \(L\) large for each requested exponent error. The case \(H=1\) consists of equal factors and is immediate.

In particular, suppose \(|AA|\le n^{2-\delta}\) for fixed \(\delta>0\). Among ordered true collisions \(ab=cd\), at most a fraction \(n^{-\delta+o_{C,\delta}(1)}\) have **any** of the six pairwise ratios among the four operands of height at most \(n^C\). Indeed \(E_\times(A)\ge n^4/|AA|\); the fraction with one low within-pair ratio is bounded by \(\sqrt{\sum r_H^2/E_\times(A)}\le n^{-\delta+o(1)}\). A low cross ratio, such as \(a/c=d/b\), costs at most the restricted ratio energy divided by \(E_\times(A)\). Union bound over all six.

**OPEN.** This does not exclude the remaining collisions, whose every pair of operands has superpolynomial relative height. It is not a sum–product theorem or a general AC proof.
