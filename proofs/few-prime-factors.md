# A valuation-list inverse theorem and the few-prime sum–product bound

**PROVEN below, as a mathematical argument; not Lean-verified or peer-reviewed.** All logarithms in the proof are base two. No bibliographic priority is claimed.

Let \(A\subset\mathbb Z_{>0}\), \(n=|A|\), and let \(k=\max_{a\in A}\omega(a)\), where \(\omega\) counts distinct prime factors. Then
\[
  k=o(\log n/\log\log n)
  \quad\Longrightarrow\quad
  \max\{\min(|A+A|,|A-A|),|AA|\}\ge n^{2-o(1)}.
\]
There are no restrictions on prime sizes, exponents, the total set of primes, or the rank. In particular this gives the Erdős–Szemerédi exponent for positive integers with a bounded number of distinct prime factors per element. This covers the hypothesis of [Agrawal–Bloom–Petridis, arXiv:2512.04931v2](https://arxiv.org/abs/2512.04931v2), which reports exponent \(12/7-o(1)\) for the corresponding two-fold sum–product bound. This comparison is to that version, not a claim about all literature.

The main input is an inverse statement for **arbitrary** \(A\). Write \(N=\log_2 n\), fix \(0<\delta<1\), let \(X,Y\) be independent uniform elements of \(A\), and put \(Z=XY\). If at least one signed sumset has size at most \(n^{2-\delta}\), then for every prime \(p\) and each \(z\in AA\) there is a list \(L_p(z)\) of at most \(8N^4/\delta\) nonnegative integer exponents such that, for every fixed \(y\in A\),
\[
 \Pr_X\bigl[v_p(y)\notin L_p(yX)\bigr]\le N^{-2}+2^{-\delta N/12}.
 \tag{1}
\]
This holds for all sufficiently large \(n\) depending only on \(\delta\), uniformly in \(p,y\), and the sizes of the elements of \(A\). The quantifier "for every fixed \(y\)" is important for taking a union bound over the primes dividing that \(y\).

## 1. Small signed sumsets force large surprise on a short list of digit positions

Use the notation of [the digit-entropy argument](entropy-multipliers.md). For completeness, if independent digits \(U,V\) modulo \(p\) have entropies \(a,b\), the loss \(a+b-H(U\pm V)\) is at most \(\min(a,b)\); if \(a,b\le\tau<1/4\) it is at most \(C(a+b)/\log(1/\tau)\) with an absolute constant. The latter follows by centering at the modes and revealing whether both digits leave their modes. If both do not, the output detects whether one changed and one bit identifies which. If both do, the conditional loss is at most the smaller entropy of the independently conditioned digits. In detail the cost is bounded by \(h_2(\alpha\beta)+\alpha+\beta+\min(\beta a,\alpha b)\) for departure probabilities \(\alpha,\beta\le\tau\); use \(h_2(\alpha)\ge\alpha\log(1/\alpha)\) and \(h_2(u)\le u\log(1/u)+2u\). This estimate is independent of \(p\).

For an input law \(U\) of finite support with digit profile \(e_j(U)=H(U_j\mid U_{<j})\), the entropy of \(U\pm U'\) for an independent copy is at least \(2H(U)\) minus the sum of expected digit losses. Indeed condition each output digit on both input prefixes, which determine its carry or borrow and its lower output digits. The conditional digits are independent. If the two conditional entropy variables at \(j\) are \(a,b\), they are iid with mean \(e_j(U)\). Their expected loss is bounded both by \(e_j(U)\) and by
\[
  2C e_j(U)/\log(1/\tau)+2e_j(U)^2/\tau .
 \tag{2}
\]
For the latter bound, use the small-entropy estimate where both are at most \(\tau\); elsewhere bound the loss by \(a\,\mathbf 1_{b>\tau}+b\,\mathbf 1_{a>\tau}\) and use independence and Markov. All digit chains may be truncated once the finite supports in question are distinguished.

For the uniform \(X\) on \(A\), set \(S_p=\{j:e_j(X)\ge N^{-3}\}\), so \(|S_p|\le N^4\). Define its selected surprisal
\[
 D_p(x)=\sum_{j\in S_p}-\log\Pr(X_j=x_j\mid X_{<j}=x_{<j}).
\]
We claim that \(\Pr(D_p(X)<\delta N/3)<N^{-2}\). Otherwise take the subset \(C_0\) of such \(x\), of density \(\gamma\ge N^{-2}\), and let \(U\) be uniform on it. Conditional entropy decreases upon learning membership in \(C_0\), hence \(\gamma e_j(U)\le e_j(X)\); in particular \(e_j(U)\le N^{-1}\) off \(S_p\). At each prefix of \(U\) the entropy of its next-digit law is at most its cross-entropy against the corresponding next-digit law of \(X\), by nonnegative relative entropy. Therefore
\[
 \sum_{j\in S_p}e_j(U)\le\mathbb E D_p(U)<\delta N/3 .
\]
Apply (2) with \(\tau=N^{-1/2}\) off \(S_p\) and the trivial bound \(e_j(U)\) on \(S_p\). Because \(H(U)\le N\), the total loss is at most \(\delta N/3+O(N/\log N+\sqrt N)\), with absolute implied constants. But \(H(U)\ge N-2\log N\), so for the chosen small sign \(|A\pm A|\ge |C_0\pm C_0|\ge 2^{H(U\pm U')}>n^{2-\delta}\) for all sufficiently large \(n\), a contradiction.

## 2. Transfer the selected surprise through multiplication

Fix \(p,y\), write \(t=v_p(y)\), and let \(Z_y=yX\). Let \(P_j(\cdot\mid z_{<j})\) be the next-digit law of \(Z\), and \(Q_j(\cdot\mid z_{<j})\) that of \(Z_y\). On the support of \(Z_y\), both laws assign positive probability to the observed digit. Multiplication by the \(p\)-unit part of \(y\) permutes each \(p\)-power residue space compatibly with truncation, and multiplication by \(p^t\) shifts digits by \(t\). Hence for every \(x\in A\) the sum of the \(Q_j\)-surprisals along \(yx\) over \(j\in S_p+t\) equals \(D_p(x)\).

Along the law \(Z_y\), consider the product \(M\) of \(P_j(z_j\mid z_{<j})/Q_j(z_j\mid z_{<j})\) over these selected positions. Each selected ratio has conditional mean \(\sum_{r:Q_j(r\mid z_{<j})>0} P_j(r\mid z_{<j})\le1\), and the factors at unselected positions are 1. Iterated conditioning gives \(\mathbb E_{Z_y} M\le1\). Since the selected positions are fixed given \(p,y\), there is no data-dependent selection of future digits. By Markov, outside a set of probability at most \(2^{-\delta N/12}\), the sum of the \(P_j\)-surprisals on the selected positions is at least the sum of the \(Q_j\)-surprisals minus \(\delta N/12\). Section 1 shows that, except with probability at most \(N^{-2}+2^{-\delta N/12}\), the former sum is at least \(\delta N/4\).

For \(z\in AA\), let \(L_p(z)\) be the nonnegative shifts of \(S_p\) with \(P_j\)-surprisal sum at least \(\delta N/4\) along \(z\). The total digit surprisal along \(z\) is \(-\log\Pr(Z=z)\le 2N\). Each digit is covered at most \(|S_p|\) times among all the shifts. Thus there are at most \(8|S_p|/\delta\) shifts in the list, proving (1). For simplicity use infinitely padded digits: every position beyond a fixed finite length has zero conditional surprise. No such positions add to the lists.

## 3. Count products with sparse factorization

Call a pair \((x,y)\) good if all exponents of primes dividing \(y\) are in their lists determined by \(xy\). For each \(y\), (1) and the union bound lose at most \(k(N^{-2}+2^{-\delta N/12})\) of the \(x\)'s. A fixed value \(z=xy\) has at most \(2k\) distinct primes. For a good pair, each exponent of \(y\) at such a prime is zero or one of the at most \(8N^4/\delta\) listed choices. These exponents determine \(y\), after which \(x\) is determined. Therefore
\[
  |AA|\ge
  \frac{(1-k(N^{-2}+2^{-\delta N/12}))\,n^2}
       {(1+8N^4/\delta)^{2k}}
\]
whenever the numerator is positive. For \(k=o(N/\log N)\) and every fixed \(\delta>0\), this gives \(|AA|\ge n^{2-o(1)}\) under the small signed sumset hypothesis. Otherwise both signed sumsets exceed \(n^{2-\delta}\). Taking arbitrary \(\delta\) proves the stated exponent.

The proof also gives an explicit dichotomy for sufficiently large \(n\): either both signed sumsets have size at least \(n^2\,2^{-C N/\log N}\), or the displayed product bound holds with \(\delta=C/\log N\), for a sufficiently large absolute \(C\). Indeed the only lower bound needed on \(\delta N\) in Section 1 is to dominate the error \(O(N/\log N+\sqrt N+\log N)\), while the transfer and counting steps are unchanged.

## 4. A separate valuation-coordinate corollary

For a fixed \(p\), (1) yields \(H(v_p(Y)\mid Z)=O_\delta(\log\log n)\): reveal whether the exponent lies on its list, use the list size on success and the at most \(n\) possible exponents on failure. Thus if there is a set \(P\) of \(o(\log n/\log\log n)\) primes such that \(H(Y\mid(v_p(Y))_{p\in P})=o(\log n)\), then under the small signed sumset hypothesis,
\[
 H(Y\mid XY)\le \sum_{p\in P}H(v_p(Y)\mid XY)+H(Y\mid(v_p(Y))_{p\in P})=o(\log n).
\]
Since \(XY\) and \(Y\) determine \(X\), this implies \(H(XY)=2\log n-o(\log n)\). This condition does not require that the selected primes be all the primes occurring in \(A\) or that \(A\) have small multiplicative rank.

## Limit

The inverse theorem holds for arbitrary \(A\), but lists of polylogarithmic size per prime do not control the number of factors of a product when its support is large. Thus this does not prove the conjecture for all positive integers or the unrestricted exponent-two statement for full squarefree divisor cubes.

## 5. Rationals and fixed higher-fold sum–product

The same near-quadratic conclusion holds for positive rationals with at most \(k=o(\log n/\log\log n)\) distinct primes across each reduced numerator and denominator combined. Independently color the finitely many occurring primes red or blue; keep elements with numerator primes red and denominator primes blue. Each element survives with probability at least \(2^{-k}\), so retain a subset of size \(n'\ge n2^{-k}=n^{1-o(1)}\). Products within this subset cannot cancel any prime, so each factor's support lies in the product support. Clear a common denominator by a multiplier \(c\) to apply the inverse theorem to the resulting integers, **not** to use the integer sparsity bound after scaling. For the original product \(z\), translate the valuation lists for \(c^2z\) by \(-v_p(c)\); they now recover the possibly negative valuations of the rational factors. In counting use the original product support, of size at most \(2k\), and use zero or a list choice for each exponent. The same count then applies with \(n'\) in place of \(n\), and signed sumsets and product sets of the subset are contained in those of the original set.

For every fixed \(m\ge2\) and fixed signs \(\sigma_i\in\{\pm1\}\), the integer and rational classes above satisfy
\[
 \max\bigl\{|\sigma_1 A+\cdots+\sigma_m A|,\ |A^{(m)}|\bigr\}\ge n^{m-o(1)},\qquad
 A^{(m)}=\{a_1\cdots a_m:a_i\in A\}.
\]
Here is the extension of the inverse argument. If the signed sumset has size at most \(n^{m-\delta}\), keep the same digit positions \(S_p\). Off \(S_p\) the aggregate loss on a subset of density at least \(N^{-2}\) is still \(O_m(N/\log N+\sqrt N)\), by [the fixed signed-sum entropy lemma](entropy-multipliers.md#fixed-signed-sums-and-an-obstruction-to-near-uniqueness). On \(S_p\) the loss is at most \((m-1)\sum_{j\in S_p}e_j(U)\): at each step the entropy of the conditional signed sum is at least that of any one of the independent digits. Thus the same cross-entropy contradiction shows \(D_p(X)\ge\delta N/(3m)\) except on a set of density \(<N^{-2}\).

Put \(Z=\prod_{i=1}^m X_i\), with iid uniform factors. For each fixed product \(y\) of the other \(m-1\) factors, the same \(p\)-unit digit transfer and likelihood argument applies to \(yX_i\), now with error \(N^{-2}+2^{-\delta N/(12m)}\). The total product surprisal is at most \(mN\), so the shift lists have size \(O_m(N^4/\delta)\). For each \(i\) use the union bound conditional on the other factors over primes dividing their product, at most \((m-1)k\). Then for all but \(o(1)\) of the ordered tuples, each complementary valuation is either zero or is on the corresponding list. For a fixed \(z\), choosing these complementary valuations at the at most \(mk\) primes dividing \(z\) determines the first \(m-1\) factors by subtraction from \(v_p(z)\), hence determines all factors. The count per product is at most \((1+O_m(N^4/\delta))^{m(m-1)k}=n^{o(1)}\). This proves the claimed exponent. For rationals use the same coloring and denominator translation (now probe \(c^m z\), shifting complementary exponents by \(-(m-1)v_p(c)\)); the original signed supports are again contained in the product support.

## 6. Quantitative sharpening using average prime support

In the integer case write \(\bar k=\mathbb E\,\omega(Y)\), with \(Y\) uniform on \(A\). Under the same small signed sumset hypothesis, a stronger product bound is
\[
  \log_2 |AA|\ge 2N-\bar k\bigl(\log_2 N+O(1/\delta)\bigr).
 \tag{3}
\]
Thus only the average number of distinct prime factors has to be \(o(N/\log N)\). For fixed \(\delta\) and maximum support size \(k\), (3) gives \( |AA|\ge n^2/(\,C_\delta\log_2 n\,)^k\).

To prove this, fix a prime and abbreviate \(s_j(z)=-\log\Pr(Z_j=z_j\mid Z_{<j}=z_{<j})\). For \(z\in AA\) define the following nonnegative mass on candidate valuations \(t\ge0\):
\[
 w_p(z,t)=\frac{\sum_{j\ge0}e_j(X)s_{j+t}(z)}{4N^2}
         +\frac{\mathbf 1_{t\in v_p(A)}}{2n}.
\]
It sums to at most one: the first term sums to at most \(N\cdot 2N/(4N^2)=1/2\), and the second to at most \(1/2\). Every actual valuation of an input has weight at least \(1/(2n)\).

For a parameter \(2^{-\delta N/12}\le\gamma\le1\), redo Section 1 with \(S_p(\gamma)=\{j:e_j(X)\ge \gamma \tau_\delta\}\), where \(\tau_\delta=2^{-C/\delta}\) for a sufficiently large absolute constant \(C\). If the low-surprisal subset has density at least \(\gamma\), its off-set profile is at most \(\tau_\delta\), and (2) with \(\tau=\sqrt{\tau_\delta}\) bounds its off-set loss by at most \(\delta N/12\) by choosing \(C\) large. Its entropy is at least \(N+\log\gamma\ge N-\delta N/12\). The same contradiction works, since the total entropy loss is at most \(\delta N/3+\delta N/12\). The low-surprisal probability is therefore less than \(\gamma\). Section 2 then forces \(\sum_{j\in S_p(\gamma)}s_{j+t}(yX)\ge\delta N/4\), for each fixed \(y\in A\), \(t=v_p(y)\), except with probability at most \(\gamma+2^{-\delta N/12}\). On this event the weight is at least \(\gamma\tau_\delta\delta/(16N)\).

Taking \(\gamma=2^{-u}\), the upper tail of \(-\log w_p(yX,t)\) above \(B=\log_2(16N/(\tau_\delta\delta))\) is at most \(2^{-u}+2^{-\delta N/12}\) for \(0\le u\le\delta N/12\). Beyond that interval the tail is at most \(2\cdot2^{-\delta N/12}\) and ends at \(N+1\) by the weight floor. Integrating gives \(\mathbb E_X[-\log w_p(yX,v_p(y))]\le \log_2 N+O(1/\delta)\), uniformly in \(p,y\), since \(N\,2^{-\delta N/12}=O(1/\delta)\).

For a fixed \(z\), put subprobability
\[
 Q_z(y)=2^{-\omega(z)}\prod_{p\mid y} w_p(z,v_p(y))
\]
on positive divisors \(y\mid z\). To sum it, first choose the support of \(y\) from the primes dividing \(z\); for that support the sum over exponent choices is at most one by the normalization of each weight. There are \(2^{\omega(z)}\) supports. The conditional cross-entropy bound (also valid for a subprobability) gives
\[
 H(Y\mid Z)\le \mathbb E[-\log Q_Z(Y)]
 \le 2\bar k+\bar k\bigl(\log_2 N+O(1/\delta)\bigr),
\]
since \(\omega(XY)\le\omega(X)+\omega(Y)\). Take the expectation over \(X\) for each fixed \(Y=y\) before summing the primes dividing \(y\). Finally \(H(Z)=2N-H(Y\mid Z)\le\log|AA|\), proving (3).

Equivalently, writing \(M=\max\{\min(|A+A|,|A-A|),|AA|\}\) and \(L=\log_2(n^2/M)\), one obtains the unconditional estimate
\[
 L=O\bigl(\bar k\log_2(2+N)+\sqrt{\bar k N}\bigr).
\]
If \(L>0\), use (3) with \(\delta=L/(2N)\) and solve \(L\le \bar k\log_2 N+O(\bar k N/L)\); \(L=0\) is immediate. The finite [valuation-likelihood audit](../experiments/valuation-likelihood.js) checks residue-shift compatibility and the conditional likelihood normalization with exact rational arithmetic. It is not a formalization of this proof.
