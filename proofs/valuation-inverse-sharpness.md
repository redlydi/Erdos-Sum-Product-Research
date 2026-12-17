# Sharpness of the logarithmic valuation code in the sparse regime

**PROVEN.** A family of positive integers has genuinely small signed sumsets and simultaneously loses order \(k\log\log n\) bits in its product set, for \(k\) distinct prime factors per element, over a wide range of \(k\). This is a lower bound on the loss in the [few-prime product estimate](few-prime-factors.md#6-quantitative-sharpening-using-average-prime-support), not a counterexample to the sum–product conjecture. The proof is not Lean-verified and no priority is claimed.

Fix \(0<\eta<1\). With a parameter \(T\to\infty\), take the first \(r\ge1\) primes \(p_1,\ldots,p_r\), where \(p_r<e^{T/2}\). Put \(L=\sum_{i=1}^{r}\ln p_i\) and \(d=1+\lfloor\eta T/(2L)\rfloor\). Let \(B\) be the primes in \((e^{T/2},e^T]\), \(m=|B|\), and take
\[
 G=\{\prod_{i=1}^r p_i^{e_i}:0\le e_i<d\},\qquad A=BG,\qquad n=md^r .
\]
Each element has a unique representation by prime factorization and at most \(k=r+1\) prime factors. Also \(\max G\le e^{\eta T/2}\), so
\[
 \max(|A+A|,|A-A|)\le 2e^{(1+\eta/2)T}+1\le n^{1+\eta}
\]
for all sufficiently large \(T\). The last inequality uses \(m\gg e^T/T\), by Chebyshev's prime-counting bounds; subtracting \(\pi(e^{T/2})\le e^{T/2}\) does not affect that lower bound. (Only the elementary order-of-magnitude lower bound on \(m\) is needed.) Also \(d^r=|G|\le\max G\) and \(m\le e^T\), so \(\ln n\asymp T\).

## Exact product count and entropy

Products uniquely specify an unordered pair of primes of \(B\), with repetition, and an independent vector of exponent sums from \(\{0,\ldots,2d-2\}^r\). Conversely, all those choices occur. Hence
\[
 |AA|=\binom{m+1}{2}(2d-1)^r,\qquad
 \log_2\frac{n^2}{|AA|}
 = \log_2\frac{2m}{m+1}+r\log_2\frac{d^2}{2d-1}.
\]
In particular the loss is between \(r(\log_2 d-1)\) and \(1+r\log_2 d\).

For independent uniform \(X,Y\in A\), let \(Z=XY\). The exponent vectors of \(X,Y\) and the two large prime labels are mutually independent before conditioning. Conditioning on \(Z\) means conditioning on the separate coordinate sums and the unordered pair of large primes. These observations concern disjoint independent blocks, so the resulting posterior splits over the blocks. If \(U,V\) are iid uniform on \(\{0,\ldots,d-1\}\), then
\[
 H(Y\mid Z)=1-1/m+r\,H(U\mid U+V),\qquad
 \log_2 d-1\le H(U\mid U+V)\le\log_2 d.
\]
Indeed the label costs exactly one bit when the two large primes differ, and \(H(U\mid U+V)=2\log_2 d-H(U+V)\). Thus even a *joint* code, not just independent codes for each prime, must pay this order on these examples.

In particular, for any fixed \(0<\varepsilon<1\), if \(1\le r\le T^{1-\varepsilon}\), the standard estimate \(p_r=O(r\ln(2r))\) gives \(L=O(r\ln(2r))\) and \(\log d\gg_{\eta,\varepsilon}\log T\) uniformly as \(T\to\infty\). It follows that
\[
 \log_2(n^2/|AA|)=\Theta_{\eta,\varepsilon}(k\log\log n),
 \qquad
 H(Y\mid Z)=\Theta_{\eta,\varepsilon}(k\log\log n).
\]
Already the case \(r=1\) proves that neither the single-coordinate \(O_\delta(\log\log n)\) entropy bound nor the factor \((C_\delta\log n)^k\) up to constants in its exponent can in general be replaced by a bounded cost per prime. The order can still conceivably improve in the transition regime \(r\) comparable to \(T/\ln T\): here the multiplier length \(d\) need not tend to infinity. These examples do not show the threshold \(k=o(\log n/\log\log n)\) is necessary for exponent two.
