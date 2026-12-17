# Where field-independent or bounded-prime attacks on Slopes fail

The rational test in [the source statement](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/49b2a83833b4fff0481165cdec04f0bc37db64c9/proofs/affine-collision-test.md) is not resolved here. The real extension is false, and no search over a bounded range of primes can uniformly preserve many projectively distinct slopes at arbitrary rational heights.

## 1. Counterexample over the reals, even with zero intercept

Use the totally real bounded-root-discriminant tower and the lattice boxes from [Bloom–Sawin–Schildkraut–Zhelezov, §3](https://arxiv.org/abs/2605.28781). Their number-field and box bounds give totally real fields \(K\) of arbitrarily large degrees \(d\) with \(\Delta_K\le C^d\), \(R_K\le\Delta_K\) (increase \(C>1\) if necessary), and, for \(X,Y\ge1\),
\[
 X^d/\sqrt{\Delta_K}\le |B^+(X)|\le(2X+1)^d,\qquad
 Y^{d-1}/(\sqrt d\,R_K)\le |B^\times(Y)|\le 10(5Y+1)^{d-1}.
\]
Here \(B^+\) consists of integers of \(K\) with all real conjugates of absolute value at most \(X\) (the superscript indicates the additive operation, not positivity). The unit box consists of units with all logarithmic absolute conjugates between \(-Y\) and \(Y\).

Take \(N=2^d\), \(Y=4C\), \(X=16\sqrt C\), and fix one real embedding. For all sufficiently large \(d\), the positive half of the unit box contains at least \(N\) choices of slopes, since \((4C)^{d-1}/(2\sqrt d C^d)\ge 2^d\). Pick \(N\) of them. The positive half of the additive box has at least \((16^d-1)/2\) elements. On each line \(y=r x\) choose \(N^2\) pairs from that positive \(x\)-box, avoiding every previously used \(x\) and every preimage of a previously used \(y\) under multiplication by the current slope. At any choice fewer than \(2N^3\) box elements are forbidden, so this succeeds. The real configuration has globally distinct coordinates as required, with positive endpoints and zero intercepts. Also \(y\in B^+(Xe^Y)\).

For any law on these labels the \(m\)-fold support is contained in
\(B^+(mX)\times B^+(mXe^Y)\times B^\times(mY)\), so its size is at most
\[
 10[(2mX+1)(2mXe^Y+1)(5mY+1)]^d.
\]
At every sufficiently large **fixed** \(m\) (depending on \(\rho\)) the logarithm to base 2 of the bracket is \(O(\log m)<2\rho m\). The collision probability of every law is at least the reciprocal support size, strictly greater than \(N^{-2\rho m}\) for all sufficiently large \(d\) in the tower. Thus the real Slopes extension is false at every sufficiently large fixed moment, in the necessary quantifier order. The proof uses field degree tending to infinity. It neither supplies rational coordinates nor refutes rational Slopes. In particular a proof of unrestricted rational Slopes cannot use only statements and deductions that remain valid for these real algebraic configurations.

## 2. Bounded-prime compression can fail even in rational Slopes

For any prescribed finite cutoff \(K_0\), take a positive integer \(P\) divisible by every prime up to it, and slopes \(r_i=1+P^i\), \(1\le i\le N\). For any prime \(p\le K_0\) and any four indices \(i<j<k<l\), the cross ratio
\[
 \frac{(r_i-r_j)(r_k-r_l)}{(r_i-r_k)(r_j-r_l)}
\]
has \(p\)-valuation \((k-j)v_p(P)>0\). Cross ratios are invariant under \(\operatorname{PGL}_2(\mathbb Q_p)\). If four transformed points reduced to four distinct elements of \(\mathbb P^1(\mathbb F_p)\), the determinant formula on primitive coordinate representatives would make each determinant occurring in the cross ratio a unit. That would give valuation zero, a contradiction. Thus **every** projective normalization at such a prime preserves at most three distinct slope reductions. The rational slopes can be placed on admissible lines by greedily choosing rational pairs. This only rules out such bounded-prime locally injective reductions; for example the original slope valuation tree can easily detect this family by translating slopes by \(1\) and querying valuations.

There is a complementary height-sensitive fact. For \(L\) mixed rational labels of rational heights at most \(H\), clear bad primes dividing coordinate denominators or required nonzero numerators. For each pair of \(m\)-tuples whose mixed result is distinct in characteristic zero, choose one nonzero coordinate difference. Its reduced numerator has \(O(m\log(2H)+\log m)\) bits, whether it comes from equal-length ordinary sums or products. Exclude its prime divisors. There are at most \(L^{2m}\) comparisons, so outside this finite exceptional set the entire polynomial giving collision probability as a function of the original label weights is preserved. In particular its minimum is preserved. If \(H\le \exp(N^C)\) and \(L\) is polynomial in \(N\), a good prime of polynomial size follows from the elementary quantitative prime-count bound (with fixed \(m,C\)). Nothing supplies such a uniform size bound at unrestricted heights.

## 3. A falsifiable rational consequence with zero intercept

Suppose \(A\subset\mathbb Q_{>0}\), \(|A|=n\), \(|AA|\le n^{2-\delta}\) for a fixed \(0<\delta<1\). Its multiplicative ratio energy is at least \(n^{2+\delta}\) by Cauchy–Schwarz on the product representations (product and ratio energies agree). Ratios with fewer than \(n^\delta/2\) representations contribute at most \(n^{2+\delta}/2\) to ratio energy, so at least \(n^\delta/2\) distinct ratios have at least \(n^\delta/2\) pairs. For \(N=\lfloor n^{\delta/4}\rfloor\), choose \(N\) such ratios and greedily choose \(N^2\) pairs in \(A\times A\) on each corresponding line, using distinct first and second coordinates as above. The available representation count eventually exceeds \(2N^3\).

For every distribution the mixed \(m\)-fold support is contained in
\(mA\times mA\times(A^{(m)}/A^{(m)})\). A good fixed moment of rational Slopes (AC) would therefore force
\[
 \max(|mA|,|A^{(m)}|)>N^{\rho m/2}
      =n^{\delta\rho m/8+o(1)}
\]
for all sufficiently large such \(n\). This is a linear-in-\(m\) power exponent under a fixed multiplicative saving. An iterated sum-product theorem of the form “for every prescribed exponent there exists a sufficiently large moment” does not by itself imply this linear dependence. No rational family violating this necessary inequality at the required moments is supplied here.

The real counterexample and the reductions have been checked separately. They do not prove or disprove rational (AC).