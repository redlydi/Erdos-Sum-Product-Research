# Rational-map collision energies, local Shifts, and determinant Slopes

Continuation of [the low-rank shifted-product estimate](dot-ac-shifted-products-low-rank.md). No unrestricted rational (AC) is claimed.

## 1. Arbitrary bounded-degree nonmonomial maps

Let \(S_j\subset\Gamma\subset\mathbb Q_{>0}\), \(1\le j\le 2m\), with \(\Gamma\) of rank \(D\) and \(|S_j|\ge M\). For each slot fix a rational function \(F_j=P_j/Q_j\) of degree at most \(k\) in numerator and denominator, with no zeros or poles on \(S_j\). Assume each \(F_j\) is **not** of the form \(cX^\ell\) for \(c\ne0\) and \(\ell\in\mathbb Z\). For independent uniform \(x_j\in S_j\), the probability that
\[
 q=\prod_{j\le m} F_j(x_j)\big/\prod_{j>m} F_j(x_j)\ \in\Gamma
\]
is at most \(\exp(C_{m,k}(D+1))M^{-m}\). For absolute values use both signs on the right, with a factor of at most two.

**Proof.** Cross-multiply, expand the bounded number of indexed monomial terms, and partition into minimal zero-sum blocks, exactly as in the previous note. Each term is an ordinary monomial in the positive inputs and possibly \(q\), with a fixed rational coefficient. Within each block, ratios relative to a pivot are nondegenerate solutions in a Cartesian power of \(\Gamma\). [Evertse–Schlickewei–Schmidt](https://arxiv.org/abs/math/0409604) bounds the number of patterns and ratio vectors by \(\exp(C_{m,k}(D+1))\), regardless of the coefficient heights. Fix one of these systems and use its integer exponent differences to get a homogeneous logarithm kernel \(V\). On any realizing positive tuple, introduce row vectors \(w_j,w_q\) of an integer basis of \(V\). Block sums retain their common variable exponent, giving the identity
\[
 \prod_{j\le m}F_j(x_jT^{w_j})\big/\prod_{j>m}F_j(x_jT^{w_j})=qT^{w_q}
\]
in the fraction field of the Laurent polynomial ring over \(\mathbb C\).

For every \(w_j\ne0\), the factor belonging to slot \(j\) has at least one nonunit irreducible divisor or pole in the primitive direction of \(w_j\). Indeed, take \(P_j,Q_j\) coprime. A nonmonomial rational function has a zero or pole at some nonzero complex number. Its pullback at a nonzero exponent factors into binomials in the primitive Laurent monomial; the pullbacks of distinct nonzero roots or poles have disjoint factors in that slot. Factors in different primitive directions are nonassociate by the supports of their binomials. Thus no direction can occur in just one slot, since the right side is a Laurent unit. There are at most \(m\) directions. The \(w_j\) span \(w_q\), since a direction annihilating the \(w_j\) in the identity also annihilates \(w_q\). Hence at most \(m\) input slots fix all logarithms on that affine fiber. Uniform sampling gives at most \(M^{-m}\) probability per pattern. \(\square\)

Allowing bounded multiplicative rank only on the input is substantive: the rational-map images and their heights may have arbitrarily large complexity. The nonmonomial condition is necessary for this general statement; multiplicative progressions under a monomial map have high energy at large moments.

## 2. Slopes via two determinants, without the tensorization loss

Choose one nonzero difference vector \(u_r=(d_r,r d_r)\) for each of \(M\) selected slopes. Let \(a,b\) be independent rational anchors with both coordinates nonzero. Set \(X_r=[u_r,b]/[a,b]\), \(Y_r=[a,u_r]/[a,b]\), the coordinates of \(u_r\) in that basis. Suppose both determinant coordinates are nonzero and their absolute values lie in multiplicative cosets with rank sum \(d\). Keep a sign of \(X_r/Y_r\); the loss is at most a factor two. Its absolute value lies in a low-rank coset, whose scalar can be absorbed into the map's coefficients. Since
\[
 r=\frac{a_y(X_r/Y_r)+b_y}{a_x(X_r/Y_r)+b_x},
\]
the slope is an injective Möbius map of that parameter, with no selected pole or zero. The map is nonmonomial because both linear polynomials are true binomials and are not proportional. Section 1 shows that multiplicative slope energy alone is at most \(\exp(C_m(d+1))M^{-m}\), changing the constant for the sign split. Lift to one actual label per slope; joint collisions imply slope-product collisions. Thus \(M\ge N^\beta\) and \(\beta>2\rho\) suffice for all fixed moments if \(d=o(\log N)\). There is **no difference-to-label square-root loss** and no low-rank hypothesis on the slopes themselves.

A graph formulation: choose one such difference per slope and regard each as a possible anchor. If each of \(N\) anchors has at least \(N^{1-\gamma}\) distinct neighbors whose nonzero determinant against that anchor lies, in absolute value, in one anchor-specific low-rank coset, then some two distinct anchors have \(\gg N^{1-2\gamma}\) common neighbors when \(\gamma<1/2\), by counting ordered pairs of anchors per neighbor. Distinct slope anchors are independent, with both coordinates nonzero. Section 2 then suffices when \(1-2\gamma>2\rho\) and the ranks are \(o(\log N)\). This pins down a concrete determinant inverse target; the graph hypothesis is not proved from joint failure.

## 3. Shifts: variable shifts inside classes, weighted atoms, and arbitrary right centers

A class may now contain edges at **different shifts** of one sign. In it put \(r=x/|h|\) and \(c=c_R/|h|\), so the normalized right endpoint is \((r+\operatorname{sgn} h)/c\). Assume the \(r\)'s and the \(c\)'s in each class lie in their own low-rank multiplicative cosets, with total rank at most \(d\) per class. These groups may be entirely incompatible. Let \(p_J\) be the largest atom of \(r\) under the conditional law in class \(J\), allowing multiple edges with the same \(r\). Select class \(J\) with probability \(\pi_J\) and use that conditional law for each independent draw. Then
\[
 E_m(\text{joint})\le \exp(C_m(d+1))\Big(\sum_J\pi_J p_J\Big)^m .
\]
Indeed condition on the \(2m\) classes. The group needed for that tuple consists only of their rank-bounded groups and finitely many of their coset bases. On each fixed block-ratio pattern at most \(m\) independent \(r\) slots determine the rest, by §1 for affine factors. The conditional probability is at most the product of the other slots' atom bounds. This is at most \(\sum_{I:|I|=m}\prod_{i\in I}p_{J_i}\), since \(p_{J_i}\le1\). Averaging independent class choices yields the assertion. This argument uses only the normalized-right collision and imposes no rank condition on shift magnitudes themselves.

A useful fixed-shift consequence requires **no rank hypothesis on the centers**. If at least \(bN^\beta\) raw edges have their left endpoints in one multiplicative coset of rank \(o(\log N)\), choose a largest right-center star. It has at least \(N^\beta\) such edges and its right covering factor is constant, so the preceding condition holds with \(p_J\le N^{-\beta}\). More generally if each right-center star has a cover of its selected raw left endpoints by at most \(N^\gamma\) low-rank cosets and there are \(bN^\beta\) selected edges, a largest class has size at least \(N^{\beta-\gamma}\). Either bound proves all fixed moments when its size exponent exceeds \(2\rho\). The symmetric version uses left-center stars.

## 4. Refinement for a common binomial: most free coordinates must match

For the common factor \(F(x)=1+x\) or \(1-x\), with selected positive \(x\)'s strictly on one side of 1, any nonpermutation collision modulo the multiplier group has log-fiber dimension at most \(m-1\). In fact within each primitive direction of the Laurent identity, orient all exponents positively, absorbing the monomial unit when a factor is reversed. Products of binomials with the same sign then determine the multiset of pairs \((\text{positive exponent},\text{coefficient})\). To see this, take the largest exponent \(k\); for \(1-a Z^k\) use the roots on the ray of angle \(2\pi/k\) (for \(k=1\) use the positive ray); for \(1+a Z^k\) use angle \(\pi/k\). No smaller exponent has a root on that ray. The moduli determine the positive coefficients, and after peeling the largest degree repeat. Reversal replaced \(x\) by \(1/x\), so the common side-of-1 assumption makes a reversed-vs-unreversed match impossible. Nonconstant slots therefore match across the two sides in both parameters and direction. A nonpermutation collision must use at least one constant-exponent slot on each side, leaving at most \(m-1\) directions.

If one also imposes the raw product equality \(\prod x_i=\prod x'_i\), nonpermutation collisions require at least two constant slots per side, since one slot would be determined by the product. If in addition the shifted products agree exactly (multiplier \(q=1\)), two remaining constants per side are determined as an unordered pair by their ordinary product and shifted product: these determine their sum. Thus in this last case nonpermutation collisions have dimension at most \(m-3\) (and are impossible for \(m\le2\)). These extra equalities can be added as logarithm constraint rows, leaving the same block pattern count. For a common \(M\)-element set the uniform energy bounds, including the permutation term, are respectively
\[
 m!M^{-m}+\exp(C_m(D+1))M^{-m-j},
 \qquad j=1,2,3
\]
in the three cases, with the indicated small-\(m\) exceptions. This controls the nontrivial part more tightly but does not force any multiplicative rank bound.

**Remaining gap.** The one-sided star and determinant criteria reduce the rank burden and apply for every fixed moment. They do not prove that arbitrary joint failure forces a large structured star or determinant neighborhood. The complement remains the main unresolved arithmetic step.
