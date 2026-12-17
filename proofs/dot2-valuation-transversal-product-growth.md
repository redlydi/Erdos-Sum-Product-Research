# Dot-2: a small sumset forces product expansion for valuation transversals

**PROVEN.** Fix \(\epsilon>0\). For all finite nonempty positive rational sets \(A,B\), \(n=|A|\), and every prime \(p\),
\[
 |A+A|\le n^{2-\epsilon}
 \quad\Longrightarrow\quad
 |AB|\gg_\epsilon \frac{n\,|\{v_p(b):b\in B\}|}{\log(2n)} .
\]
Neither heights nor \(|B|\) enter the constant. In particular any multiplier transversal with distinct \(p\)-adic valuations expands \(A\) almost disjointly on average, with only logarithmic loss. For \(B=A\) under simultaneous fixed \(\delta\) deficits, each place has \(|v_p(A)|\ll_\delta n^{1-\delta}\log(2n)\). This yields near-quadratic growth whenever one place has \(n^{1-o(1)}\) distinct valuations, not a way of forcing such a place.

## Host profile and all product shells

Use base-2 Shannon entropy and the local digit inequality of [the similarity entropy note](dot2-p-adic-similarity-entropy.md). For random \(Z\), write \(e_Z(k)\) for its mean entropy at depth \(k\) given its own lower \(p\)-adic prefix, extended by zeros whenever necessary. If a p-adic similarity of shift \(d\) embeds a uniform finite \(A_i\) into a uniform host shell \(C\) of size \(c\), then conditioning on membership in the image in each prefix gives
\[
 |A_i| e_{A_i}(k)\le c\,e_C(k+d).
\]
The shifted conditioning is valid because a similarity translates the whole prefix partition. No simultaneous injection or disjoint images are required.

Write \(V=v_p(B)\) and choose one multiplier \(b_v\) in each of its \(R\) levels. If one valuation slice of \(A\) has at least \(n/2\) elements, its \(R\) dilates land in distinct valuation shells, giving the conclusion immediately. Otherwise cut between valuation levels into a lower part of size \(M\ge n/4\) and a strictly higher part of size \(H\ge n/4\). Let \(A_i\) be the lower slices (\(i=v_p(a)\), \(n_i=|A_i|\)). Let \(Y\) be uniform on the high part. For each integer \(t\), take
\[
 C_t=\bigcup_{i:t-i\in V} b_{t-i}A_i\subset (AB)_t,\qquad c_t=|C_t|.
\]
These hosts have \(c_t\le M\le n\), and \(\sum_t c_t\le |AB|\). For \(t=i+v\), the map \(a\mapsto b_v a\) is a similarity of shift \(v\). Define the averaged lower profile \(Q(k)=M^{-1}\sum_i n_i e_{A_i}(k)\). Sum the host inequality over \(v\) and \(i\), then group by \(t\):
\[
 Q(k)\le \frac{1}{MR}\sum_t c_t\sum_{i:t-i\in V} e_{C_t}(k+t-i)
 \le \frac{\sum_t c_t\log c_t}{MR}
 \le \frac{|AB|\log n}{MR}.
\]
Within a host the depths \(k+t-i\) are different, so their entropies sum to no more than \(\log c_t\). The argument is valid even when every individual slice, or a majority of product hosts, is tiny.

## Additive deficit forces a large profile

Choose \(X\) uniformly from the low part independently of \(Y\) and \(I=v_p(X)\). The sum \(X+Y\) determines \(I\) since the two valuations differ. By the conditional digit inequality with parameter \(\eta>0\),
\[
 \log(MH)-H(X+Y)
 \le \eta(\log M+\log H)+\tau_\eta^{-1}\sum_k Q(k)e_Y(k)
 \le \eta(\log M+\log H)+\tau_\eta^{-1}\|Q\|_\infty\log H .
\]
Here the mixture entropy of \(I\) is transmitted losslessly and \(\sum_k e_Y(k)=\log H\). Meanwhile \(H(X+Y)\le\log|A+A|\). Set \(\eta=\epsilon/8\); for sufficiently large \(n\), the first display forces \(\|Q\|_\infty\gg_\epsilon1\), proving the claim. Small \(n\) can be absorbed in the constant since a fixed \(a\in A\) already gives \(R\) distinct valuations in \(aB\).

A fractional version may use nonnegative \(\gamma_t\) such that \(\sum_{v\in V}\gamma_{i+v}\ge1\) for each lower \(i\): the same proof at the diagnostic depth gives \(\sum_t\gamma_t c_t\log c_t\gg_\epsilon n\). This is not a reduction to a few prespecified primes.

## A sharp logarithmic loss for separate multiplier sets

Let \(U\) be all positive odd integers below \(2^d\), \(L=\lfloor d/2\rfloor\), \(A=\bigcup_{j=0}^{L-1}2^j U\), \(B=\{2^j:0\le j<L\}\). Then \(n=L2^{d-1}\), \(v_2(B)\) has \(L\asymp\log n\) elements, and
\[
 |AB|=(2L-1)2^{d-1}<2n,\qquad |A+A|\le2^{d+L+1}\le n^{3/2}
\]
for large \(d\). Thus the logarithmic loss cannot uniformly be made \(o(\log n)\) in the cross-set theorem, even though A has a polynomial additive deficit. No matching lower-bound claim is made for the same-set \(B=A\) case. The remaining unrestricted issue is to extract valuation-transversal or other useful structure from simultaneous deficits, rather than assuming it.
