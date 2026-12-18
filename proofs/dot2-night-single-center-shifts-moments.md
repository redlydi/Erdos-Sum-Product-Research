# Finite-m Shifts bound from a single center pair per row

**PROVEN.** For the original rational Shifts configuration with \(b=1\) and \(\rho=1/300000\), the required collision bound holds for every fixed \(2\le m\le1049999\) at sufficiently large \(N\). More generally if every original shift row has an actual cell of size at least \(M\) with one fixed pair of assigned centers, there is one iid law on the actual configuration giving
\[
  E_m\ll_m N^{-1}M^{-3+2^{\,2-m}}\qquad(m\ge2).
\]
In particular one can take \(M\ge N^2/b\) when this is at least one, by pigeonhole across the at most \(b^2\) center pairs in each \(bN^2\)-edge row. This is not a uniform estimate for unrestricted polynomially many centers.

Fix an original nonzero shift \(h\) and such an actual cell. In the two tested multiplicative coordinates its raw uniform measure \(\mu_h\) lies on
\[
  (X,Y)=\left(\frac{x}{c_i},\frac{x+h}{c_j}\right),\qquad
  Y=(c_i/c_j)X+h/c_j .
\]
Distinct translates by \((a,b)\) in the multiplicative group \(\mathbf Q_{>0}^2\) lie on distinct geometric lines: the intercept is \(bh/c_j\) and the slope is \(bc_i/(ac_j)\), from which \(a,b\) are recovered. Each point belongs to at most \(M_h\) translates of the \(M_h\)-element actual cell, since a chosen original point uniquely specifies the translate reaching it. Thus the [weighted line-incidence convolution bound](dot2-night-ledger-incidence-moments.md) applies unchanged (it uses only these two geometric facts, not the underlying group law). Its \(L^2\) energy after two steps is \(O(M_h^{-2})\): equality \((xy,(x+h)(y+h))\) determines both \(xy\) and \(x+y\) since \(h\ne0\), hence the unordered pair. Iterating the weighted estimate with \(|\operatorname{supp}(\mu_h^{*j})|\le M_h^j\) gives
\[
 \|\mu_h^{*m}\|_2^2\ll_m M_h^{-3+2^{\,2-m}}.
\]
This construction has no restriction on the magnitudes or signs of the shifts apart from actual positive endpoints and \(h\ne0\).

Now choose the row uniformly among the \(N\) original shifts, then an actual physical point according to its chosen cell law. The probability of additive shift balance in two independent \(m\)-lists is at most \(1/N\), by conditioning on any other \(2m-1\) shifts. At every fixed balanced shift word, Fourier Hölder on the multiplicative group gives the conditional equality probability at most the product of the row \(m\)-energies to power \(1/(2m)\). Hence it is bounded by the maximum row \(m\)-energy, uniformly even for different rows at every role. This is one original iid law, and gives the displayed bound.

At \(b=1\), \(M=N^2\) and the exponent is \(7-2^{3-m}\). For every integer \(30\le m\le1049999\), \(2\rho m\le1049999/150000<7-2^{-27}\), and smaller fixed \(m\ge2\) are covered by the same estimate with exponent at least 5. The constants for these fixed moments are absorbed by the strict inequality as \(N\) grows. No proof for arbitrary fixed moments or for general Shifts, and no Lean certificate.
