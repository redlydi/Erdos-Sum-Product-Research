# Round XVII: a uniform bounded-degree scarcity lemma for bounded-height units

**PROVEN.** Independent auxiliary estimate for the actual fixed-rank chart specialization. Let \(D\to\infty\), \(d,C\) be fixed positive constants. Let \(K\) be any number field of degree at most \(d\), allowed to vary with \(D\), with no discriminant bound required. Let \(S\) be a finite set of finite prime ideals with
\[
 |S|\le C\log(2D)/\log\log(3D).
\]
The number of nonzero \(S\)-units \(u\in K^\times\) of absolute logarithmic Weil height at most \(C\log(2D)\) is
\[
 \exp\big(O_{d,C}(\log(2D)/\log\log(3D)+\sqrt{\log(2D)}\log\log(3D))\big)=D^{o(1)}.
\]
There are no restrictions on where \(S\) is placed, nor on the field regulator. This is a uniform bounded-order estimate, not a bound for unbounded field degree.

Put \(L=\log(2D)\), \(L_2=\log\log(3D)\). A bounded-height unit has
\[
 \sum_{\mathfrak p\in S}|v_{\mathfrak p}(u)|\log N\mathfrak p\le2d C L
\]
by the height formula and the product formula. Partition the primes into those over rational primes \(p\le \sqrt L\) and the remaining primes. There are at most \(d\sqrt L\) of the former, each with absolute valuation \(O_{d,C}(L)\); hence there are at most \(\exp(O_{d,C}(\sqrt L\log(2L)))\) possible small-prime integer vectors. The latter valuations have total absolute value \(O_{d,C}(L/\log(2L))\). There are \(O_C(L/L_2)\) coordinates in all, so their signed nonnegative-composition count is at most \(\exp(O_{d,C}(L/L_2))\), by the binomial bound for stars and bars. This proves the claimed finite-valuation profile count.

For a fixed profile, choose one occupied unit \(u_0\). The quotients \(u/u_0\) are ordinary global units of height \(O_C(L)\). Their vectors of real logarithms of absolute values over all archimedean embeddings lie in a fixed-dimensional real box of side \(O_{d,C}(L)\). A nonroot-of-unity of bounded degree has height bounded away from zero uniformly in that degree: this is immediate from Northcott finiteness for the bounded-height subset of bounded degree and the characterization of height zero. Thus distinct such log vectors are uniformly separated in the maximum norm, by applying the assertion to the quotient of two units and the usual height formula for global units. The number of vectors is polylogarithmic by elementary grid packing. Equal vectors differ by a root of unity, of which there are only \(O_d(1)\). This yields the advertised estimate without a choice of fundamental units or regulator.

In a specialized true product chart, each quadratic discriminant squareclass puts the associated endpoints in a number field of uniformly bounded degree. Their monic quadratic equations, with S-integral sums and S-unit common product, force them to be S-units. Polynomial heights of the shared chart parameters and product give a common set of \(O(\log D/\log\log D)\) bad rational primes by norms of coefficient ideals and the elementary lower bound for products of distinct primes. Quadratic extensions multiply the number of primes above each by at most two, and quadratic root heights stay \(O(\log D)\). The estimate therefore makes each discriminant squareclass have at most \(D^{o(1)}\) distinct chart indices, including the trivial class. In counting multiplicative relations the finitely many torsion ratios \(x/y\) have uniformly bounded degree and hence uniformly bounded number of values: the identity \((x+y)^2/P=(x/y)+(y/x)+2\) gives only \(O_d(1)\) exceptional distinct sums. This avoids imposing a circular bound on root-of-unity exclusions in the specialization step.

No assumption about the chart's physical height or the maximum original number of primes is introduced; bounded specialized degree and heights must be established separately.
