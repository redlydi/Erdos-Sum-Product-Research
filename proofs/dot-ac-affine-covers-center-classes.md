# Two geometric certificates: affine covers for Slopes and center classes for Shifts

These are independent sufficient conditions advancing different halves of (AC). They do not follow from the inverse-popularity theorem without additional structure.

## 1. Slopes with affine covers and arbitrary-height scales

Suppose the actual first and second coordinate pools of an admissible Slopes configuration are covered by \(K_X\) and \(K_Y\) sets of the forms
\[
 a_i+u_i H_i,\qquad b_j+v_j H'_j,\qquad K_XK_Y<N^2.
\]
Scales \(u_i,v_j\) are nonzero rationals and offsets are arbitrary rationals. Each member of \(H_i,H'_j\) has numerator and denominator of absolute value at most \(N^D\) in lowest terms, for a fixed \(D>0\). Suppose the prime-valuation vectors of all relevant step ratios \(v_j/u_i\) lie in one translate \(w+L\) of a rational subspace of dimension \(t\), with \(t\le c_m\log N\) for sufficiently small \(c_m>0\) at the fixed moment \(m\). Then (AC) holds. In particular \(t=o(\log N)\) suffices for every fixed moment.

Assign each coordinate one eligible cover component. Among the \(N^2\) points on any one slope there are two with the same ordered pair of cover components. They have distinct coordinates. Subtract them to obtain
\[
 r=(v_j/u_i)\,q,\qquad q=(h_y-h'_y)/(h_x-h'_x),
\]
where the numerator and denominator of \(q\) in lowest terms have absolute values at most \(2N^{4D}\). Neither offsets nor heights of scales occur in this bound.

Choose \(t\) actual prime coordinate rows \(P\) on which \(L\) projects bijectively to \(\mathbb Q^t\). There are only \(N^{o(1)}\) possible valuation patterns of those rows in \(q\). In fact their patterns are determined by the two \(P\)-parts of integers of size at most \(2N^{4D}\). The number of such smooth integers up to \(X=2N^{4D}\) is at most \(X^\sigma\prod_{p\in P}(1-p^{-\sigma})^{-1}\) for \(\sigma=(\log\log N)^{-1/2}\). The \(\log\) of this bound is \(o(\log N)\): \(\sigma\log X=o(\log N)\), and ordering these primes using \(p_j\ge j+1\) bounds the logarithm of the Euler product by
\[
 O\left((1-2^{-\sigma})^{-1}\sum_{j=1}^t(j+1)^{-\sigma}\right)
   =O\left(\sigma^{-1}t^{1-\sigma}\right)=o(\log N).
\]
The case \(t=0\) has only one pattern. Thus a subfamily of \(N^{1-o(1)}\) slopes has a common pivot pattern. Subtract the common center \(w\) plus the vector carrying this pivot pattern on the actual prime axes. A basis of \(L\) together with the nonpivot prime axes is a basis on a finite ambient space containing the relevant vectors. In it the slope valuations are supported on at most \(t+O_D(\log N/\log\log N)\) coordinates: the second term follows because a numerator or denominator of polynomial size has at most that many distinct prime divisors. Absolute values may be used for the prime valuations of the rational factors, since the total slope is positive. For small enough \(c_m\), apply [Astra's Slopes sparse theorem](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/49b2a83833b4fff0481165cdec04f0bc37db64c9/proofs/affine-energy-sparse.md).

For example, the result applies when additive popularity witnesses on the two sides are unions of bounded-length arithmetic progressions, all sharing a common step within each respective side, with the product of their numbers of components less than \(N\). Indeed their difference sets give at most the squares of the respective numbers of components, and their step-ratio rank is zero. This argument makes no assumption on the actual offsets or step heights.

## 2. Shifts: amalgamate center classes and endpoint templates

Fix \(D>0\) and \(\tau>0\). Select \(M\) pairs at one fixed nonzero shift. On either side, suppose the actual centers that are used are covered by arbitrary scalar dilates of one positive rational template for that side. Also suppose the corresponding normalized endpoints on the two sides are in fixed scalar dilates of respective positive rational templates. For each of these four nonempty templates require size at most \(N^D\) and multiplicative doubling at most \(N^\kappa\), for \(\kappa=\kappa(D,\tau)>0\) sufficiently small. Assign each used center one cover label and let \(J\) be the number of ordered pairs of left/right center labels that occur among the selected edges. Then
\[
 M<J N^\tau
\]
for sufficiently large \(N\). There is no assumption on the multiplicity or efficiency of the four covers, the total number of centers, or on \(|U|<N^4\).

For each template \(T\), normalize by a fixed member and let \(H_T=T^{(2)}/T^{(2)}\). If its doubling constant is \(K_T\), then \(|H_T|\le K_T^4 |T|\). Ruzsa covering applied to \(A=T\), \(B=H_T^{(2)}\) gives \(H_T^{(2)}\subset X_T H_T\) with \(|X_T|\le K_T^9\): indeed \(|T H_T^{(2)}|=|T^{(5)}/T^{(4)}|\le K_T^9|T|\). Let \(F\) be the product of the four sets \(H_T\). Then \(F F\subset(\prod_T X_T)F\), so its doubling is at most \(N^{36\kappa}\), without dividing by any covering multiplicity. Its size is at most \(N^{4D+16\kappa}\).

For a fixed ordered center-class pair the actual endpoints on each side lie in fixed scalar dilates of \(F\), since a normalized template is contained in its \(H_T\) and \(1\) belongs to each unused factor. After dividing the two coordinates by their respective constants, the shift equation has two fixed nonzero coefficients and nonzero right side, and can be normalized to right side \(1\). [Hanson–Roche-Newton–Zhelezov II, Theorem 1.7](https://arxiv.org/abs/1806.01697) bounds the number of pairs from \(F\) solving it by \(|F|^\gamma N^{36\kappa C(\gamma)}\). Distinct raw edges in this class have distinct resulting ordered pairs. Choose \(\gamma>0\) small in terms of \(D,\tau\), then \(\kappa>0\) small in terms of \(C(\gamma)\), so the bound is at most \(N^{\tau/2}\). Sum over the \(J\) occupied class pairs.

The two proofs were checked independently. The major remaining Shifts question here is whether the centers inherit any such structure from the normalized endpoint labels: the centers are external to those labels, and small doubling of a witness does not by itself control them.