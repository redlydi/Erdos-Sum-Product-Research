# Multivariate divisor directions and a dense one-sided Shifts obstruction

Continuation of [the univariate rational-map criterion](dot-ac-rational-maps-and-local-stars.md). These results identify a stronger sufficient criterion and a genuine failure of a proposed inverse; neither settles unrestricted rational (AC).

## 1. Multivariate divisor directions: a weighted collision estimate

In slot \(i\), choose one representative parameter tuple in \(\Gamma^{d_i}\) for each of finitely many distinct outputs of a fixed rational Laurent map \(F_i\), nonzero and defined at the chosen tuples, with independent laws \(\mu_i\) on the outputs. The multiplicative group \(\Gamma\subset\mathbb Q_{>0}\) has rank \(D\). Fix \(m\), the parameter dimensions, and the number of input Laurent terms in the numerators and denominators. Consider product collisions of the \(2m\) outputs modulo a multiplier \(q\in\Gamma\), with the first \(m\) on one side.

Cross-multiply and run the [ESS block decomposition](dot-ac-shifted-products-low-rank.md) on the indexed signed monomials, including the multiplier when present. There are \(\exp(C(D+1))\) possible patterns of within-block ratios, uniformly in the heights and in the coefficients. For a realizable pattern, fix a positive realizing tuple and parametrize its log-affine solution space by an integer basis of its rational kernel. Each pulled-back output \(F_i(T)\) is a rational Laurent function. Factor it in the Laurent UFD as
\[
 c_i T^{a_i}\prod_{D'} D'(T)^{e_{i,D'}} ,
\]
where \(D'\) indexes distinct nonunit irreducible factors, chosen canonically up to units. Normalize each \(D'\) to have a support exponent \(0\) by a Laurent monomial translation. Let \(W_{D'}\) be the rational span of its support differences. A factor is active in slot \(i\) when \(e_{i,D'}\ne0\).

**Criterion.** Suppose for every realizable pattern and every slot the exponent \(a_i\) lies in the sum of spans \(W_{D'}\) of its active divisors. Then the product-collision probability is at most
\[
 \exp(C(D+1))\prod_{i=1}^{2m}\|\mu_i\|_2 ,
\]
with \(C\) depending on the fixed parameters above. For a single uniform output set of size \(M\), this is \(\exp(C(D+1))M^{-m}\). For absolute products split the overall sign into two cases.

**Proof of the per-pattern estimate.** Every active irreducible factor occurs in at least two distinct slots, since the total product identity has a Laurent unit on the other side. Its support-difference span is contained in the span of the input exponent rows of every slot where it occurs. To see the containment, each expanded numerator or denominator has support in an affine translate of that slot span. Newton polytopes add under products; widths in directions annihilating the slot span are zero for the product, hence zero for every factor. Internal common factors do not affect the argument.

Write the logarithmic Laurent parameters as \(z\). For each active divisor store the restriction of \(z\) to \(W_{D'}\). The restrictions incident to a slot determine its output by the criterion, and the selected unique input representative of that output in turn determines those restrictions by the span containment. Thus the tuple of restrictions and the tuple of realized outputs determine each other (the auxiliary \(q\) is fixed by the outputs). For any law \(\Pi\) on the finite set of realizing tuples, Shearer's inequality gives
\[
 H(\Pi)\le \tfrac12\sum_i H(\Pi_i),
\]
since every stored restriction is incident to at least two slots. The Gibbs variational formula for the sum of \(\prod_i\mu_i\) over that pattern gives a logarithmic upper bound
\(\sum_i\max_\nu[\tfrac12H(\nu)+\sum_x\nu(x)\log\mu_i(x)]=\sum_i\log\|\mu_i\|_2\).
This gives the claim after summing patterns. The independence assumption is across slots, not within the parameter tuple representing a slot's output.

**Useful checks of the criterion.**

* Positive-coefficient Laurent polynomials with a constant term: after pullback coincident terms add with no cancellation, and the Newton polytope contains \(0\). Its projection modulo the active divisor directions is one point, the residual monomial exponent. The point must therefore be \(0\) in the quotient. More generally, a Laurent monomial times such a map must be checked separately for the extra exponent.
* Positive-coefficient numerator and denominator with the same Newton polytope: the pullback Newton polytopes are equal, being the corresponding linear images. Project modulo the active divisor directions. Common factors give the same projected summand on both sides, active factors contribute points after normalization, and the residual monomial gives a translation. A nonempty compact polytope cannot be invariant under a nonzero translation, so the residual exponent projects to zero. The same proof works when the two polytopes are centrally symmetric about the same point: projected common-factor summands agree, so after subtracting their support functions the remaining translation must preserve the shared center. For example, the equal-polytope hypothesis permits ratios of two positive bilinear polynomials with the same four monomials, on any correlated positive parameter set.
* Nonmonomiality alone is **not** enough in several variables: \(F(x,y)=x+y\) on \(y=x\) is effectively monomial, and a multiplicative progression has slow collision decay.

The same conditioning works over incompatible local parameter groups: only the \(2m\) groups and coset representatives of the drawn types enter the rank budget. A mixture with type weights \(\pi_J\) and local output laws \(\mu_J\) has upper bound \(\exp(C_m(d+1))(\sum_J\pi_J\|\mu_J\|_2)^{2m}\), provided dimensions, term counts, ranks and the criterion are controlled. In the univariate Laurent theorem the same weighted improvement holds directly by grouping nonzero exponent directions: each direction occurs in at least two slots, its variable maps injectively to each incident input, and Hölder in that direction costs at most the product of those input \(\ell^2\) norms. Constants cost at most one \(\ell^2\) norm per slot.

## 2. Bounded same-sign sums in both determinant coordinates suffice for Slopes

Choose two independent rational anchors \(a,b\) with positive coordinates, and orient the selected difference vectors on \(M\) slopes with positive first coordinate. Write their anchor-basis coordinates as \(X,Y\), so the slope is
\[
 F=\frac{a_yX+b_yY}{a_xX+b_xY}.
\]
Suppose each anchor coordinate is a sum of a bounded number of terms of the same sign, with term magnitudes in fixed low-rank multiplicative cosets and a fixed finite rational coefficient dictionary. After choosing one representation per slope and passing to a largest fixed pair of term templates, \(X,Y\) are each of fixed nonzero sign on the whole positive parameter torus, even when their signs are opposite. The loss is only a constant if the dictionary and term bound are fixed. Each actual selected slope is positive and its parameter tuple is fixed once and for all.

The multivariate criterion applies without requiring the slope to lie between the anchor directions. Along a log-parameter direction annihilating all active divisor spans of a Laurent pullback, the rational output varies as a positive constant times a real monomial \(e^{ct}\). Both \(X,Y\) stay nonzero throughout this path; the numerator and denominator cannot vanish together because the anchor determinant is nonzero. The Laurent identity along the path makes the output finite, so the denominator cannot vanish alone either. A slope equal to the anchor slope \(a_y/a_x>0\) would force \(Y=0\). Thus the positive monomial cannot be nonconstant, since it would attain every positive value. Consequently the residual monomial exponent lies in the active divisor span. Section 1 applies directly to the **slope product coordinate**. In particular with \(M\ge N^\beta\), \(\beta>2\rho\), and the combined term-group ranks \(o(\log N)\), this proves (AC) for every fixed moment. No height restriction or tensorization loss is used.

Equivalently one can formulate the assumptions on the two determinant values themselves, since the common nonzero anchor determinant is a fixed scalar. A dense graph of anchor-specific eligible determinant neighborhoods gives two anchors with many common neighbors by the double-counting argument of [the preceding determinant criterion](dot-ac-rational-maps-and-local-stars.md). It is not shown that joint failure forces those neighborhoods.

## 3. Dense rational Shifts: the right marginal cannot force low-rank raw left stars

This example addresses an inverse one might try after the localized low-rank star theorem. It is an exact Shifts configuration with \(b=1\), all \(N\) rows and \(N^2\) edges per row. Every law has high **right-only** multiplicative energy at all sufficiently large fixed moments, yet no row has a large affine low-rank piece on its raw left side.

Let \(d=\lceil 2\log_2N\rceil\) and take \(N^2\) distinct binary words \(\epsilon=(\epsilon_0,\ldots,\epsilon_{d-1})\), whose encodings \(n(\epsilon)=\sum_i2^i\epsilon_i\) are distinct. Choose for each word a distinct odd prime \(P_\epsilon>2^d\), and a primitive root \(g_\epsilon\bmod P_\epsilon\). By CRT choose positive integers \(A,q_i\) with
\[
 A\equiv g_\epsilon^{-n(\epsilon)},\qquad q_i\equiv g_\epsilon^{2^i}\pmod{P_\epsilon}
\]
for each word; take \(A\) even and large enough that all \(y_\epsilon=A\prod_i q_i^{\epsilon_i}>1\). Put \(x_\epsilon=y_\epsilon-1\). Each \(P_\epsilon\) divides \(x_\epsilon\) and divides no other \(x_{\epsilon'}\), since the encodings differ by less than \(P_\epsilon-1\). The right endpoints are distinct (the same congruences distinguish them); left endpoints are odd and right endpoints even. Thus the base shift 1 has all endpoints distinct.

Take an odd prime \(Q\) outside the designated primes and scale the rows by \(h_j=Q^{Kj}\), \(1\le j\le N\), for large enough fixed-in-this-configuration \(K\) that the intervals of scaled endpoints are disjoint. Use the single covering factor 1 and take the normalized set to be all endpoints. In every row the raw left valuation vectors are linearly independent on the designated prime coordinates, so an affine flat of rank at most \(k\) contains at most \(k+1\) row values. On the other hand the support of an \(m\)-fold product of all right endpoints has size at most
\[
 [m(N-1)+1](m+1)^d ,
\]
by recording the sum of the row indices and the sums of bit coordinates. Cauchy–Schwarz bounds the right-only collision probability below by the reciprocal for **any** law. For every fixed \(m\) with \(2\rho m>1+2\log_2(m+1)\), this exceeds \(N^{-2\rho m}\) for sufficiently large \(N\). Such \(m\) include all sufficiently large fixed moments. Nevertheless the actual joint (AC) holds on this configuration: restrict uniformly to one row and use the private left primes to recover the full multiset in a joint collision, so the energy is at most \(m!N^{-2m}\).

Consequently even full-density high marginal energy, uniformly over laws and at arbitrarily large fixed moments, cannot force the opposite raw stars of small rank. This is not a counterexample to rational (AC). The next inverse must use **joint** cross-coordinate relations rather than a single endpoint's collision statistic.
