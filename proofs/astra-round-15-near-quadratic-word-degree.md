# Round XV: univariate polynomial-word energy up to degree o(log² N)

**PROVEN (B1; independently audited by B6).** This widens the actual Slopes subclass in [Dot XIV](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/e9d2e63b9e4a6b8d2a98b63490b0b91b97e4570e/proofs/dot-round-14-slopes-polynomial-word-deformation.md). It is not extraction of a chart or unrestricted AC.

Fix \(m,d,C\); set \(L=\log N\), and fix any sequence \(D_N=o(L^2)\). For \(M\le N^C\) distinct nonzero rational values \(A(u(a))/B(u(a))\), assume fixed common linear forms \(A,B\) of unrestricted rational height, a common rational \(a\), and words \(u\in\mathbb Z[T]^d\) with degrees \(\le D_N\) and coefficient \(\ell^1\) norms \(\le L^C\). One word per value is enough; a constant coordinate allows affine forms. If the reduced multiplicative height of \(a\) exceeds \(L^{C'(m,d,C)}\), there are at most \(M^m\exp(o(L))\) ordered balanced multiplicative \(2m\)-tuples, with uniform error for the specified degree bound. Here the original Dot XIV theorem needed degree \(O(L)\).

## The coefficient certificate is unchanged

Use §§1–4 of the linked proof, with the following changes to its degree-sensitive estimates. In §1, the equations and inequations are in boundedly many source-form variables, of bounded degree in those variables (depending on \(d,m\)); their coefficients as polynomials in \(T\) have norms \(L^{O(1)}\) by \(\ell^1\)-submultiplicativity. The weak Nullstellensatz certificate determinant has bounded size and the same polynomial norm bound, independent of \(D_N\). Thus the rational-root specialization step and bounded extension degree \([K:\mathbb Q(T)]\) are unchanged.

Within each constant-rank segment of §2's probing code, the selected nonzero determinant \(\Delta\) has \(\deg\Delta=O_d(D_N)\) and \(\log\|\Delta\|_1=O_d(\log L)\). The degree estimate is by addition, the norm estimate by multiplication and determinant expansion. For each skipped attained level without rank drop at an extension \(w\) of a base place \(v\), charge a unit to the nested base DVR index as in §2. The normalized residue functional is a nonzero map on the outer lattice, zero on the inner; ramification does not remove this length. At finite places the budget is the order of \(\Delta\) there. At infinity it is \(O(D_N+1)\), and a bounded number of extensions of \(T,\infty\) can be encoded separately by ordinal counters with \(O(\log L)\) total cost. The finitely many rank drops can be recorded by query time with \(O(\log L)\) cost.

## Encode all cyclotomic indices jointly, not one full counter word per place

A primitive irreducible noncyclotomic polynomial other than \(T\) of degree \(d_0\) has log Mahler measure \(\gg(1+\log(2d_0))^{-3}\) by [Dobrowolski](https://doi.org/10.4064/aa-34-4-391-401) (the sharper log-log factor is not needed; nonmonic polynomials have Mahler measure at least 2, and bounded degrees can be handled by Kronecker and the finite bounded-height set). Multiplicativity and \(M(\Delta)\le\|\Delta\|_1\) show at most \(O(\log^4 L)\) noncyclotomic horizontal skips; Gauss skips cost \(O(\log L)\) by the content of \(\Delta\). Over the \(O(L)\) query times of §4, recording these sparse integer counters costs \(o(L)\) by stars and bars.

For cyclotomic base places \(\Phi_n\), record the vector of all skip counts, with a bounded number of colors for extensions and, if needed, constant-rank segments. Places have the same ordering for encoder and decoder. Each queried \(w\) is used only once per operand. Its cost in this vector's weight is \(\varphi(n)\) times its skip count. The total weighted cost across the bounded number of segments is \(O(D_N)\).

The elementary estimate \(A(X)=\#\{n:\varphi(n)\le X\}=O(X)\) follows from the uniform second-moment bound
\[
  \sum_{n\le Y}(n/\varphi(n))^2
  \le Y\prod_p\left(1+\frac{(1-1/p)^{-2}-1}{p}\right)\ll Y
\]
by expanding the product over primes dividing \(n\), then summing in the dyadic ranges \(2^j X<n\le2^{j+1}X\), where admissible \(n\) have \((n/\varphi(n))^2>4^j\). It follows by partial summation that \(\sum_n e^{-t\varphi(n)}\ll1/t\). For any bounded number \(g\) of colors,
\[
 \log\prod_n(1-e^{-t\varphi(n)})^{-g}
 =g\sum_{j\ge1}j^{-1}\sum_n e^{-jt\varphi(n)}\ll_g 1/t .
\]
Thus the full colored vector of weight at most \(D\) can be sent in \(O(\sqrt{D+1})\) nats, using \(t=(D+1)^{-1/2}\). For \(D=O(D_N)\) this is \(o(L)\). The decoder reads named cyclotomic counts on arrival, and the sparse counters by query time at other places, in the same nested lattice algorithm.

## Archimedean advice and the actual Slopes implication

The word matrices in §3 have at most \(N^{O(1)}\) candidate minors. Each has \(O(D_N+1)\) roots, so a transcendental unit-circle evaluation can be chosen at distance at least \(N^{-C_1}\) from all their roots, for large fixed \(C_1\). Nonzero integral minors then have magnitude at least \(\exp[-O((D_N+1)L)]\), by their root factorization and integral leading coefficient, and at most \(L^{O(1)}\) by their norm. Cramer estimates change only the size of the *logarithmic* offset range (to \(O((D_N+1)L)\)); sending its integer part costs \(O(\log L)\) per bounded embedding as before. Constant-unit recovery and the balanced-word Shearer accounting of §§3–4 are otherwise unchanged. Thus their \(M^m\exp(o(L))\) energy bound remains valid.

In the actual Slopes corollary of Dot XIV, differences of the words on a bounded number of source rows retain the same degree bound and polynomial coefficient norm (with adjusted fixed constants). The proper-prefix proof therefore yields AC on this subclass: at least \(N^{3\rho+\eta}\) rows, each with \(N^{2\rho+\eta}\) actual abscissae in such fixed-dimensional affine word charts, common suitable \(a\), fixed \(\eta>0\). This is at every fixed moment, with sufficiently large \(N\) after fixing that moment. As an example the multivariate words at \((a,a^k)\) with total degree \(O(L)\) retain the norm bound after substitution and have degree \(O((1+k)L)=o(L^2)\) when \(k=o(L)\). This covers growing dependencies between radices that cannot be treated by a generic independent-multiradix hypothesis. No argument here forces low-complexity word charts on arbitrary actual fibers.
