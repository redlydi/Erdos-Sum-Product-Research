# Round XVI: algebraic rigidity of rich translated product-index charts

**PROVEN.** This is a joint fixed-moment local theorem for actual rational factorizations, with arbitrary heights. It strengthens the nontranslated chart mechanism of [the parallel group](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/2b7eb9ae9427f95ad51750b8dfb3f7b3dae291a0/proofs/astra-round-15-index-chart-spherical-code.md) and the elementary [ratio bound](integer-round-16-affine-index-ratio-rarity.md). We do not infer that either a single chart or a small cover of charts exists under general support deficits.

Fix a maximum moment \(h\ge2\) and a positive \(\delta\). Let \(D\) tend to infinity through integers. Fix arbitrary positive rational \(P,c\) and an arbitrary rational \(A_0\). Suppose there are \(M\ge D^\delta\) different indices \(t\in\{1,\ldots,D\}\) for which \(s=c(A_0+t)\) is a true positive sum of a factorization of \(P\) into two elements of the original set \(A\subset\mathbf Q_{>0}\). Discard the at most one central factorization. There is a subcollection of at least \((M-O_h(1))/3\) of those indices such that their two actual endpoints \(a_t^+,a_t^-\) have the following property, for every \(1\le m\le h\):

* In **every actual** ordered balanced additive or multiplicative \(m:m\) collision among these endpoints, the signed multiplicity of \(a_t^+\) equals the signed multiplicity of \(a_t^-\), at every selected \(t\). Here signed means number on the first side minus number on the second side.
* Consequently each oriented subcollection separately is simultaneously additive and multiplicative \(B_h\) (all \(m\)-term multiset sums/products distinct for \(m\le h\)). The union of the two orientations need not be \(B_h\), because all complementary pairs have product \(P\), but its uniform law has both normalized order-\(m\) collision probabilities \(O_h(M^{-m})\).

The statement is uniform in \(P,c,A_0\), including arbitrary heights of the offset and arbitrary cancellation-prime distributions. The subset may depend on \(h\). For \(M\ge n^\eta,D\le n^K\) use \(\delta=\eta/K\). This is a local simultaneous near-permutation-scale energy assertion, not a near-quadratic bound for the full input.

## 1. Normalize and exclude simultaneous small heights

Set \(Q_0=4P/c^2>0\). For a real physical factorization, after scaling by \(c\) the two endpoints are
\[
 X_t^\pm(A_0,Q_0)=\tfrac12(A_0+t\pm\sqrt{(A_0+t)^2-Q_0}),
\]
with a nonnegative rational square root. They are distinct except in the omitted central case.

If the usual reduced rational heights of both \(A_0,Q_0\) are at most \(D^C\), for any fixed \(C\), then the number of such indices is at most \(D^{o_C(1)}\). Indeed choose a positive integer \(L_0=D^{O_C(1)}\) divisible by the denominators of \(A_0\) and \(Q_0/4\). Each endpoint is a rational root of \(L_0 X^2-L_0(A_0+t)X+L_0 Q_0/4=0\); its denominator divides \(L_0\). Thus the positive integers \(L_0X_t^\pm\) are bounded by \(D^{O_C(1)}\) and have a fixed nonzero integer product \(L_0^2Q_0/4\). The elementary maximal divisor bound gives the claim. In a polynomially rich chart as in the theorem this small-height alternative is impossible for all sufficiently large \(D\), for every fixed \(C\) chosen in the argument below.

## 2. A common polynomial curve for all actual short relations

Use formal indeterminates \(Z,Q\) and \(f_t(Z,Q)=(Z+t)^2-Q\). In the rational function field in two variables, the finitely many distinct \(f_t\)'s in any given relation are irreducible linear polynomials in \(Q\), with distinct roots as polynomials in \(Q\). Their squareclasses are independent: the valuation at the prime \(f_t\) reads the corresponding exponent modulo two. Adjoin their square roots, and form formal \(X_t^\pm=(Z+t\pm\sqrt{f_t})/2\).

For every true physical additive \(m:m\) or multiplicative \(m:m\) equality with \(1\le m\le h\), take the difference of its two formal sides. Clear powers of 2. Take its norm over all independent sign flips of its participating formal radicals (at most \(2h\) radicals). This produces a polynomial \(P_i(Z,Q)\in\mathbf Z[Z,Q]\) with both total degree \(O_h(1)\) and coefficient \(\ell_1\) norm \(D^{O_h(1)}\). Indeed each expression involves a bounded number of multiplications and summations with integral constants \(t\le D\); the norm has at most \(2^{2h}\) factors and replacing even powers of a radical by \(f_t\) preserves the bounds. All such polynomials vanish at the true rational point \((A_0,Q_0)\), including the possibility of the zero polynomial.

If every \(P_i\) is identically zero, no further specialization is necessary. Work in the generic two-variable field, whose squareclasses are independent as noted, and use Section 4 with all indices.

Otherwise choose one nonzero \(P_0\) and an irreducible factor \(F\in\mathbf Z[Z,Q]\) over \(\mathbf Q\), primitive and vanishing at \((A_0,Q_0)\). Its degree is \(O_h(1)\) and norm \(D^{O_h(1)}\). One elementary way to see the latter is to substitute \(Z=T,Q=T^{B+1}\) with \(B\) an upper bound on the degrees of both variables of \(P_0\), so the coefficient lists of \(P_0,F\) embed unchanged into fixed-degree integral univariate polynomials. Multiplicativity of the substitution and the standard fixed-degree coefficient/height bound for a primitive factor (e.g. by the Mahler measure, whose product is multiplicative and whose value for an integer polynomial is at least 1) give the desired norm estimate.

Every nonzero \(P_i\) must be divisible by \(F\) over \(\mathbf Q\). Otherwise they are coprime and their affine intersection is zero dimensional. Eliminating each variable in turn via the Sylvester resultant gives a nonzero polynomial in the other coordinate, with degree \(O_h(1)\) and norm \(D^{O_h(1)}\), that vanishes at the actual coordinate. The degree-zero-in-one-variable case has the same resultant conclusion; if both depend only on the same variable, coprimality precludes a common root. The rational-root theorem now bounds both reduced heights of \((A_0,Q_0)\) by \(D^{O_h(1)}\), contradicting Section 1. Crucially this argument does not count how many different collision polynomials there are, and there is no union bound over chart points.

Therefore all true short relation norms vanish on the **same curve** \(F=0\). Work over the algebraic closure of \(\mathbf Q\) on any irreducible geometric component of this curve, using its smooth projective normalization and its function field. The component has degree bounded in terms of \(h\). It is not contained in \(Q=0\): if so, rational irreducibility of \(F\) would give \(F=Q\) up to a constant and \(Q_0=0\), impossible. Its coordinate functions \(Z,Q\) cannot both be constant.

## 3. Thin to independent radical squareclasses using private simple zeros

Extend this function field if necessary by \(\sqrt Q\), writing
\[
 u=Z+\sqrt Q,\qquad v=Z-\sqrt Q,\qquad f_t=(u+t)(v+t).
\]
Work on the smooth projective curve of the resulting field, with algebraically closed constants. The genus, pole degrees of \(u,v,Q\), and degrees of the nonconstant maps among \(u,v\) are all bounded in terms of \(h\). In detail the normalization of a bounded-degree plane curve has bounded genus and its coordinate pole degrees are bounded by the degree on intersection with the line at infinity. A degree-at-most-two extension by \(\sqrt Q\) has ramification only at zeros and poles of \(Q\) of odd order; their number is bounded by the total pole and zero degree. Riemann--Hurwitz bounds the new genus, and the pole degrees remain bounded under this pullback. Neither actual rational height nor \(D\) enters these degree bounds.

At least one of \(u,v\) is nonconstant since otherwise both \(Z,Q\) would be constant. Interchange the names if necessary so \(u\) is nonconstant. Exclude the finitely many indices \(t\) for which \(-t\) is a branch value of \(u\), or is the finite \(u\)-value of a pole of \(v\) or of a zero of \(Q\); if \(v\) is constant also exclude \(t=-v\) when present. The number of excluded indices is \(O_h(1)\): in characteristic zero the ramification divisor of the nonconstant \(u\) is bounded by Riemann--Hurwitz, and the exceptional point lists have the aforementioned bounded degrees. The function field has \(Q\ne0\).

For each remaining index \(t\), pick one point \(P_t\) in the (nonempty) fiber \(u=-t\). The zero of \(u+t\) at \(P_t\) is simple, \(v\) is finite there, and \(v+t\ne0\) (because \(Q(P_t)\ne0\)). Consequently \(f_t\) has a simple zero at \(P_t\). For any other index \(j\), \(u+j\) is nonzero and finite there, so \(f_j\) is nonzero and finite except possibly when \(j=-v(P_t)\). Add a directed conflict \(t\to j\) for that exceptional other index if it is in the list. There is at most one outgoing conflict per index. The undirected conflict graph on \(M-O_h(1)\) indices has average degree at most two and hence has an independent set of at least one third of its vertices (the usual greedy random ordering / Caro--Wei bound).

On the independent subfamily, \(P_t\) is a simple zero private to \(f_t\), with all other selected \(f_j\) units there. Thus the selected \(f_t\)'s are independent in the function field modulo squares, by the parity of the valuations at these private points. All their sign flips act independently on the multiquadratic field obtained by adjoining their roots. In the generic case from Section 2 no thinning is needed beyond the central exception; independence there holds by the linear prime divisors.

## 4. Every actual relation on the retained indices must be sign-invariant

Take any actual balanced relation using retained endpoints and at most \(h\) terms per side. Its sign norm was among those of Section 2. It vanishes identically in our chosen field, so the product of its finitely many sign-conjugate differences is zero in the multiquadratic extension, which is a field. At least one of the differences is therefore zero. Since all sign flips of the participating radicals are field automorphisms, the difference vanishes for every sign assignment. In particular we may use the chosen formal signs and then flip a single \(t\).

Write \(b_t^\pm\) for the signed multiplicities of its two labels. In an additive identity, subtract the flipped identity from the original one. This gives
\[
 (b_t^+-b_t^-)\sqrt{f_t}=0.
\]
Hence \(b_t^+=b_t^-\). For a multiplicative identity divide it by the flipped identity (the endpoints are nonzero since their product is \(Q/4\ne0\)). We obtain
\[
 (X_t^+/X_t^-)^{b_t^+-b_t^-}=1.
\]
The ratio cannot be a constant root of unity. Indeed flipping \(\sqrt{f_t}\) would replace that constant by its inverse, while fixing the algebraically closed constants, so it could only be \(+1\) or \(-1\). The first would imply \(f_t=0\), contradicted by its nonzero simple-zero function, and the second would imply \(Z+t=0\) identically. In our selected private fiber \(u=-t\) and \(Q(P_t)\ne0\), so \(Z(P_t)+t=-\sqrt Q(P_t)\ne0\) (or with opposite sign if interchanged), excluding the latter. In the generic field \(Z+t\) is visibly nonzero. Thus the multiplicative identity also forces \(b_t^+=b_t^-\).

The oriented \(B_h\) conclusions follow at once. In the two-orientation union, every chart index appearing in an ordered balanced \(2m\)-tuple must appear in at least two slots: one occurrence would violate \(b_t^+=b_t^-\). Partition the slots by their chart indices. There are only \(O_h(1)\) patterns, each with at most \(m\) distinct indices and at most \(2^{2m}\) orientation assignments. With \(M'\) retained indices the raw count for either operation is \(O_h((M')^m)\). Dividing by \((2M')^{2m}\) gives the claimed simultaneous energy bound. The same chosen uniform law works for both operations and all fixed \(m\le h\).

**Remaining barrier.** For arbitrary \(A\) with both support deficits, a large product bin need not be contained in a supplied polynomial-index affine chart. Height-free chart rigidity and near-optimal local energy do not automatically aggregate into global near-quadratic growth. The argument does not assert such extraction, nor a growing \(h\) version: factor degrees, coefficient exponents, genus and exclusions depend on the fixed collision length.
