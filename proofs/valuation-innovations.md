# Conditional valuation innovations in sum–product

**PROVEN below, not peer-reviewed or Lean-verified.** This strengthens the [valuation-weight estimate](few-prime-factors.md#6-quantitative-sharpening-using-average-prime-support). No restriction on the heights or the multiplicative rank is used. All logarithms are base two.

Let \(A\subset\mathbb Q_{>0}\), \(n=|A|\ge2\), \(N=\log_2 n\), and \(X,Y\) be independent uniform elements. Order the finite set of primes occurring in \(A\). For each prime \(p\) allow an arbitrary deterministic prediction \(m_p(y_{<p})\) of \(v_p(y)\) from the earlier valuations \(y_{<p}\). Set
\[
 \eta_p=\Pr\{v_p(Y)\ne m_p(Y_{<p})\},\qquad \rho=\sum_p\eta_p .
\]
This is an expected count of prediction errors, not the expected number of nonzero valuations. Choosing a conditional mode minimizes each error for the specified order. If \(\min(|A+A|,|A-A|)\le n^{2-\delta}\), \(0<\delta<1\), then
\[
 \boxed{\quad \log_2 |AA|\ge 2N-\rho\bigl(\log_2 N+O(1/\delta)\bigr).\quad} \tag{1}
\]
In particular \(\rho=o(\log n/\log\log n)\) gives the conjectured exponent even for arbitrary positive rationals. A constant predictor gives the mean Hamming distance from an arbitrary fixed prime-exponent vector, with no restriction on the support of that vector and no need to color primes to preclude cancellation. The zero predictor recovers the corresponding average support bound. Varying \(\delta\) as in the one-support theorem gives unconditional logarithmic loss \(O(\rho\log_2(2+N)+\sqrt{\rho N})\) below the quadratic bound for \(\max\{\min(|A+A|,|A-A|),|AA|\}\).

## Proof

Let \(Z=XY\). The weighted inverse theorem for integers supplies, for each prime \(p\) and each \(z\), a nonnegative subprobability \(w_p(z,\cdot)\) on exponents with
\[
 \mathbb E_X[-\log_2 w_p(Xy,v_p(y))]\le \log_2 N+O(1/\delta)
 \tag{2}
\]
uniformly for each fixed \(y\in A\). This is the fixed-factor part of that proof, before it counts supports. For rationals choose a common denominator \(c\), apply the integer statement to \(cA\), and transport the weight by \(w_p(z,u)=w^{\,cA}_p(c^2 z,u+v_p(c))\), interpreted as zero outside its exponents. The hypothesis on either signed sumset is invariant under scaling, so this gives (2) with signed valuations and requires no restriction on cancellation.

Write \(E_p(Y)\in\{0,1\}\) for the prediction error indicator, and likewise for \(X\). Given \(Z\) and \(Y_{<p}\), one knows \(X_{<p}\) since \(v_q(X)=v_q(Z)-v_q(Y)\) for earlier primes \(q\). In particular one can test the event
\[
 F_p=\{v_p(Z)\ne m_p(X_{<p})+m_p(Y_{<p})\}.
\]
It implies at least one error, so \(\Pr(F_p)\le2\eta_p\). On its complement, if \(E_p(Y)=1\) then \(E_p(X)=1\), because the two deviations sum to zero. Since both errors are functions of separate independent inputs, \(\Pr(F_p^c,E_p(Y)=1)\le\eta_p^2\). Conditional on \(Z,Y_{<p}\) we can therefore encode the binary flag using average entropy at most \(2\eta_p+h_2(\Pr(F_p^c,E_p(Y)=1))=O(\eta_p)\). More formally the first contribution is bounded by \(\Pr(F_p)\), and on the complement use the entropy of \(\mathbf 1_{F_p^c}E_p(Y)\) to upper bound the contribution. The last estimate uses \(h_2(t)=O(\eta)\) uniformly for \(0\le t\le\eta^2\), \(0\le\eta\le1\).

If \(E_p(Y)=0\), the actual exponent is already determined by the prediction. Otherwise the conditional cross-entropy against \(w_p(Z,\cdot)\), a subprobability, bounds the remaining conditional entropy. Take the average over \(X\) first at each fixed \(y\) with \(E_p(y)=1\); this event depends only on \(y\), not on \(X\), so (2) gives an expected cost at most \(\eta_p(\log_2 N+O(1/\delta))\). Alternatively this remaining cost is at most \(\eta_p H(v_p(Y)\mid Y_{<p},E_p(Y)=1)\) by dropping the conditioning on \(Z\). This proves the more finely truncated estimate
\[
 H(Y\mid Z)\le O(\rho)+\sum_p\eta_p
 \min\bigl\{\log_2 N+O(1/\delta),\
        H(v_p(Y)\mid Y_{<p},E_p(Y)=1)\bigr\},
\]
where a summand is zero if \(\eta_p=0\). The chain rule sums over the ordered primes, whose joint valuation vector determines the rational. Finally \(H(Z)=2N-H(Y\mid Z)\), giving (1).

## Why conditioning on earlier valuations matters

Let \(A\) have one element for each \(u\in\{0,1\}^r\), namely \(a_u=q_u\prod_{j=1}^r p_j^{u_j}\), where the \(q_u\)'s and the \(p_j\)'s are all distinct primes. The mean support is \(1+r/2\), and even the optimum fixed center has mean Hamming error \(1+r/2\). The group rank is \(2^r\), because the private prime \(q_u\) occurs only in \(a_u\). Order the private primes first: predicting all their valuations to be zero costs exactly one error, while the actual private valuations determine \(u\), so every later valuation is predicted exactly. Thus \(\rho\le1\). This example separates the conditions, not the actual difficulty of its product bound: the private primes already make the product set large. The criterion remains nontrivial in general because \(\rho\) need not be small; for independent uniform binary valuations on \(r\) distinct prime coordinates every order has \(\rho=r/2\).
