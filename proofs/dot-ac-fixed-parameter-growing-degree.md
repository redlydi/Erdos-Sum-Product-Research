# Growing-degree specialization in any fixed number of rational parameters

This extends the [two-parameter bound](dot-ac-one-and-two-radix-models.md) to any fixed number of rational parameters, with a degree-dependent budget. It does not derive such a carrier from arbitrary Slopes or Shifts.

## Theorem

Fix an integer \(n\ge1\). Let \(U\) consist of distinct nonzero values \(P_i(t)/Q_i(t)\) at a common rational tuple \(t\in\mathbb Q^n\), with nonzero evaluated numerators and denominators. Assume the integral polynomials \(P_i,Q_i\) have total degree at most \(D\ge1\) and coefficient \(\ell^1\)-norm at most \(B_0\ge1\), where
\[
 D^n\bigl(D+\log(2B_0)\bigr)=O(\log N).
\]
Then at every fixed moment \(m\),
\[
 E_m^\times(\operatorname{unif}U)\le N^{o(1)}|U|^{-m}.
\]
There is no height restriction on \(t\), and all actual numerical collisions are retained, not just formal identities. For \(n=1\), the earlier univariate theorem has the better budget \(D\log(2B_0)=O(\log N)\). For \(n\ge2\) this method avoids resultants and absolute irreducibility requirements.

## A variety carrying all actual collisions

It suffices to treat sequences with \(D\to\infty\); on every bounded-\(D\) subsequence the [fixed-degree specialization theorem](dot-ac-bounded-dimensional-specialization.md) applies. Fix \(m\) before \(N\) grows. Consider every homogeneous cross-product polynomial encoding an actual \(m\)-fold product collision at \([1:t]\). Use usual homogenizations, restricting to \(X_0\ne0\); their degrees are \(O_m(D)\) and log norms \(O_m(\log(2B_0))\). If all are identically zero, use formal UFD: polynomial factor count is \(O(D)=o(\log N)\), rational prime-content support is \(o(\log N)\) by the factorial bound on the product of distinct primes, and on each support the signed exponent options are subpower by stars-and-bars. The same support count described below finishes this case.

Otherwise start from projective \(n\)-space. While an actual collision polynomial does not vanish identically on the current rational irreducible variety, cut by that polynomial and follow an irreducible component over \(\mathbb Q\) containing \([1:t]\). After at most \(n\) proper cuts, all actual collision polynomials vanish on the retained variety \(Y\). If \(c\) is its codimension, ordinary and [arithmetic Bézout](https://arxiv.org/abs/1103.4561) give
\[
 \deg Y=O_{n,m}(D^c),\qquad \widehat h(Y)=O_{n,m}(D^{c-1}(D+\log(2B_0))).
\]
Indeed each proper cut multiplies the degree bound by \(O_m(D)\); in the height recurrence the added term is previous degree times \(O_m(D+\log(2B_0))\). Canonical height is nonnegative and additive on effective cycles, so keeping a component cannot increase the upper bounds.

If \(c=n\), the variety is the rational point already chosen, and all values in \(U\) have log height \(O_{n,m}(D^n(D+\log(2B_0)))=O(\log N)\). Sparse rational prime support gives the bound as in the one-radix theorem. This handles isolated intersections without constructing elimination polynomials.

## Divisors when the retained variety is positive-dimensional

Suppose \(c\le n-1\). Use the projective normalization \(X\) of \(Y\), with the pullback \(H_X\) of the hyperplane class. Each primitive Weil divisor on \(X\) has positive integer degree against \(H_X\) in the appropriate dimension: the morphism is finite and the projection formula reduces this to positive degree of the pushforward on \(Y\). For each \(f_i=P_i/Q_i\) as a rational function on \(Y\), homogenized numerator and denominator are nonzero sections of the same \(\mathcal O_Y(D)\). On \(X\) their zero divisors both have degree \(D\deg Y\). Consequently the total absolute sum of orders in \(\operatorname{div}(f_i)\) is at most \(2D\deg Y=O(D^{c+1})=o(\log N)\). Distinct numerical values stay distinct as functions (an equality of functions would hold at the original point), and every actual collision remains an identity of functions.

If \(f_i,f_j\) have the same divisor, their ratio \(c_{ij}\) is a global unit on the normal projective variety, hence an algebraic constant. We do **not** need \(Y\) to be geometrically integral: the original ratio is regular and nonzero at the original rational point of \(Y\), even if that point is singular or has no rational lift to \(X\). Evaluating its minimal polynomial in the residue field \(\mathbb Q\) shows \(c_{ij}\in\mathbb Q^\times\).

For each such pair separately, take a linear section of \(Y\) down to a nonempty zero-cycle avoiding infinity and the zeros of \(P_iQ_j,P_jQ_i\). These sections are not identically zero on \(Y\), by their value at the original point. At each step choose an integer hyperplane avoiding all current components and components of those forbidden intersections. There are only \(O_{n,m}(D^{c+1})\) conditions by ordinary Bézout; a coefficient grid polynomial in \(D\) suffices. Proper slicing decreases the forbidden dimensions until they disappear, with logarithmic coefficient norms \(O_{n,m}(\log(2D))\). The resulting cycle has canonical height at most
\[
 O_{n,m}\bigl(D^{c-1}(D+\log(2B_0))+D^c\log(2D)\bigr).
\]
A closed point of the slice has absolute projective log height at most this bound up to the standard \(O_n(\deg)\) normalization. Evaluate \(P_iQ_j/(P_jQ_i)\) there. This yields
\[
 \log\mathrm H(c_{ij})
 \le O_{n,m}\bigl(D^c(D+\log(2B_0))+D^{c+1}\log(2D)\bigr)
 =o(\log N).
\]
The last step uses \(c\le n-1\), \(D\to\infty\), and the degree budget. Unlike a single slice preserving every element of \(U\), this slice has only a bounded number of forbidden sections; the resulting height does not grow with \(|U|\).

Finally a fixed support of divisors has \(\exp(o(\log N))\) possible signed order patterns by the total exponent bound. For each full divisor, choose a reference function in its class; the rational ratios just bounded give \(N^{o(1)}\) functions per full divisor. In any actual collision every divisor variable occurs in at least two slots, since the functions multiply equally. Recording incidence patterns costs \(\exp(o(\log N))\); for each pattern Shearer gives at most \(|U|^m\) support assignments. This bounds the number of ordered collisions by \(N^{o(1)}|U|^m\), as desired.

For Slopes this proves (AC) whenever a carrier of this type supplies \(N^{2\rho+\epsilon}\) slopes for fixed \(\epsilon>0\). For Shifts one can use a common carrier of that type on a large raw endpoint set in a fixed center star, as in the one- and two-radix result. The unresolved step is to force any such common, bounded-parameter carrier from the relative-rank inverse or from the original full-density labels.
