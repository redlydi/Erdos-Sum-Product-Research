# Why ordinary adele boxes over the rationals do not reproduce the field counterexamples

The [real field construction](dot-ac-real-slopes-barrier.md) uses increasingly high-dimensional Minkowski boxes. Replacing its embeddings by finitely many rational \(p\)-adic coordinates plus an archimedean interval does not directly replicate that mechanism.

## 1. Rational adelic boxes are one-dimensional lattices

For each prime \(p\) take a ball \(v_p(x-a_p)\ge k_p\) with \(a_p\in\mathbb Q_p\), \(k_p\in\mathbb Z\), and assume \(k_p=0\) and \(a_p\in\mathbb Z_p\) for all but finitely many \(p\). If a rational \(x_0\) meets the finite-place conditions, then their rational intersection is
\[
 x_0+q\mathbb Z,\qquad q=\prod_p p^{k_p}\in\mathbb Q_{>0}.
\]
Indeed by the ultrametric inequality the local ball containing \(x_0\) is the same ball centered at \(x_0\); their common difference group is exactly the set of rational \(z\) with \(v_p(z)\ge k_p\) for all \(p\). The latter equals \(q\mathbb Z\), since a rational integral at every prime is an integer. Intersecting with one bounded real interval therefore gives a single finite rational arithmetic progression (or the empty set). Arbitrary local offsets and scale heights are permitted. The integrality condition at the other primes is essential to this formulation.

If the two additive Slopes coordinate pools lie in polynomial-length boxes of this form, write their resulting progression steps as \(q_x,q_y\). Two points on any line show its slope divided by \(q_y/q_x\) is the ratio of two integers of polynomial magnitude. Thus the original sparse Slopes result applies, or one can use the more general [affine-cover theorem](dot-ac-affine-covers-center-classes.md). In particular large heights of the boxes do not defeat this argument.

## 2. Direct multiplicative energy for a rational progression

Let \(U\) be any set of nonzero rationals taken from a rational arithmetic progression of length at most \(N^D\), for fixed \(D>0\). For every fixed \(m\),
\[
 E_m^\times(\operatorname{unif}U)\le N^{o(1)}|U|^{-m}
\]
uniformly in the offset and step. If the step is zero the statement is immediate. Otherwise scale by the step, which does not change equal-length product collisions, and write entries as \(R+i\), \(0\le i<L\le N^D\), \(R\in\mathbb Q\). For any product equality, the polynomial
\[
 P(X)=\prod_{\ell=1}^m(X+i_\ell)-\prod_{\ell=1}^m(X+j_\ell)
\]
has \(R\) as a root, and all its coefficients are bounded by \(2^{m+1}(1+L)^m\). If all such polynomials are identically zero, every equality is a multiset permutation, giving the estimate directly. Otherwise, when \(R\ne0\), remove an initial power of \(X\) from a nonzero such polynomial. Its constant and leading coefficients are nonzero and of the same polynomial size. The rational root theorem bounds the numerator and denominator of \(R\) in lowest terms by this size. When \(R=0\) they are bounded already.

Now scale by the common denominator of \(R\). All occupied entries are nonzero integers of magnitude \(N^{O_{m,D}(1)}\), so any \(m\)-fold product has absolute value \(N^{O_{m,D}(1)}\). The divisor bound gives at most \(N^{o(1)}\) ordered factorizations into \(m\) nonzero integers, counting also signs. For instance one can choose the absolute value of each of the first \(m-1\) factors among the divisors of the product and then its sign. Summing its squared representation count with the total number \(|U|^m\) proves the stated energy bound.

Consequently, a polynomial-size progression containing a subfamily of \(N^{2\rho+\epsilon}\) distinct slopes or normalized endpoints certifies (AC), regardless of the scale's height. For covers, pigeonhole a progression: the full Slopes slope pool has size \(N\), and any one Shifts normalized side has at least \(N^3\) distinct values by endpoint disjointness. Hence at most \(N^{1-2\rho-\epsilon}\) progression parts for the former, or \(N^{3-2\rho-\epsilon}\) parts for the latter, suffice.

Ordinary adelic boxes and their sufficiently short covers are not counterexample templates. Arbitrary label pools need not have this structure, so rational (AC) is not resolved. The progression bound and the local-to-rational lattice calculation were checked separately.