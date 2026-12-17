# Pairs that are popular for both sums and products

**PROVEN.** The [graph digit code](graph-valuation-inverse.md#graph-digit-coding) applies to popular fibers even if the full sumset has no cardinality deficit. It also gives an additive-energy bound in terms of maximal digit entropy. Not Lean-verified or peer-reviewed. No priority is claimed.

## Replace small additive image by large additive fibers

Suppose \(G_0\subseteq A_0\times B_0\) has density \(\rho\), and every occupied signed-sum fiber has at least \(T\) edges *in \(G_0\)*. Use the same degree pruning and active \(A,B,N\) as in the graph inverse theorem. One may replace its sum-image hypothesis by \(\log_2 T\ge\delta N\) (for \(\delta N\) larger than an absolute constant). To see this, for any nonempty \(K\subseteq G_0\) put \(r_K(s)=|\{(x,y)\in K:x\pm y=s\}|\). Averaging over the color \(s\) of a uniform edge in \(K\), Jensen gives
\[
 \mathbb E_K\log_2\frac{r_{G_0}(s)}{r_K(s)}
 \le \log_2\frac{|G_0|}{|K|}.
\]
It follows that \(H_K(x,y\mid x\pm y)=\mathbb E_K\log_2 r_K(s)\ge \log_2 T-\log_2(|G_0|/|K|)\). On the subgraph \(K\) of low-surprise left vertices used in the inverse proof, \(|K|\ge\rho\gamma |A||B|/4\) and \(|G_0|\le2|A||B|\), so the loss is at most \(\log_2(8/(\rho\gamma))\). The contradiction with the digit code and the rest of the transfer are unchanged. This argument does not require the edge-restricted fibers to remain pointwise popular after pruning.

## Simultaneous popularity is rare for sparse integers

Let \(A\subset\mathbb Z_{>0}\), \(n=|A|\), and suppose \(\omega(a)\le k\) for all \(a\in A\). Fix \(\epsilon>0\), and write \(r_+(s)=|\{(x,y)\in A^2:x+y=s\}|\), \(r_\times(z)=|\{(x,y)\in A^2:xy=z\}|\). If \(k=o(\log n/\log\log n)\), then for all sufficiently large \(n\),
\[
 \Pr_{x,y\in A}\{r_+(x+y)\ge n^\epsilon,\ r_\times(xy)\ge n^\epsilon\}
 \ \le\ n^{-c\epsilon/(k+1)}
\]
for a sufficiently small absolute \(c>0\). The result also holds with the difference in place of the sum.

More explicitly, let \(J\) be the graph of pairs popular at thresholds \(T,U\) respectively, of density \(\eta>0\). Iteratively prune low left and right degrees below \(\eta n/8\) and low signed-sum and product fiber sizes below \(\eta T/8,\eta U/8\), respectively. The total loss is at most \(|J|/2\): each vertex family costs at most \(\eta n^2/8\); there are at most \(n^2/T\) and \(n^2/U\) possible colors, so each color family costs at most the same. Apply the graph inverse theorem with this graph as \(G_0\) (density \(\rho\in[\eta/2,\eta]\)), and with \(H\) the graph after its subsequent degree pruning, which retains at least half the edges. This \(H\) has \(\sigma\ge \rho/4\), and \(N\ge2\log_2 n-\log_2(4/\eta)\).

By the same Jensen argument for products, \(H_H(x,y\mid xy)\ge\log_2(\eta U/8)-1\). On the other hand conditional product entropy equals \(H_H(y\mid xy)\), and the code (2) bounds it by
\[
 k\big[\log_2(2+N)+O(1/\delta+\log_2(16/\eta))\big],
\]
including the mask (at most \(2k\) bits). This applies whenever (1) holds and \(\log_2(\eta T/8)\ge\delta N\). For \(T,U\ge n^\epsilon\), assume \(\eta>n^{-c\epsilon/(k+1)}\); otherwise the assertion is already established. With \(c\) small and \(n\) large this meets the hypotheses with \(\delta=\epsilon/4\) for \(0<\epsilon\le1\). The lower entropy bound is at least \((1-c)\epsilon\log_2 n-O(1)\). The upper bound is \(o(\log n)+O(c\epsilon\log n)\) since \(k=o(\log n/\log\log n)\) and \(\epsilon\) is fixed. Choosing \(c\) sufficiently small relative to the absolute implicit constant gives a contradiction. Thresholds \(\epsilon>1\) yield no pairs for \(n>1\).

## Additive-energy upper bound from a flat digit profile

For any finite integer set \(A\) let \(n=|A|\ge2\), and suppose for some prime the uniform base-\(p\) digit profile satisfies \(e_j\le\lambda\) for every \(j\) (after a translation if necessary). For either sign let \(r(s)\) be the ordered number of representations and \(E_\pm(A)=\sum_s r(s)^2\). Then
\[
 E_\pm(A)\ll n^2\exp(C\sqrt{\ln n})+\lambda n^3 .
 \tag{1}
\]
If \(\lambda\le n^{-\epsilon}\) for fixed \(\epsilon>0\), this improves to \(E_\pm(A)\ll_\epsilon n^2+\lambda n^3\).

For \(T>1\) take the full fiber union \(K_T=\{(x,y):r(x\pm y)\ge T\}\), of density \(\eta_T\); its conditional pair entropy given the output is at least \(\log T\). Use (4) with empty selected set (a cutoff \(2\lambda\) suffices), and choose \(\tau=\exp(-C_1 N/\ln T)\) for \(N=2\ln n\), absorbing the unit change into the constant. This gives
\[
 \eta_T\le \min\left(1,\frac{C_2\lambda N}{\ln T}\exp(C_1N/\ln T)\right).
\]
Since \(E_\pm(A)=n^2\int_0^n\eta_T\,dT\), bound the integral below \(\exp(C_3\sqrt N)\) by its length. For the upper range put \(u=\ln T\). The logarithmic derivative of \((N/u)e^{u+C_1N/u}\) is \(1-C_1N/u^2-1/u\ge1/2\) for \(u\ge C_3\sqrt N\) with \(C_3\) sufficiently large. Integrating is therefore bounded by twice its value at \(u=\ln n\), which is \(O(n)\). This proves (1), including the case the upper range is empty. If \(\lambda\le n^{-\epsilon}\), below \(\exp(4C_1/\epsilon+1)\) use the length, and in the remaining range up to \(\exp(C_3\sqrt N)\) use \(\lambda\exp(C_1 N/u)\le n^{-\epsilon/2}\). The integral over that range is \(o_\epsilon(1)\), and the upper range is treated as before.

In particular the profile estimate of the [dense multiplier block theorem](dense-multiplier-blocks.md) gives \(\lambda\ll \log n_0/(\gamma d)\), applicable to dense subsets with completely arbitrary placement inside the rational multiplier blocks after clearing denominators. For polynomial block length and subpolynomial density loss, \(E_\pm(A)\ll_\epsilon n^2+n^3\log n_0/(\gamma d)\). This estimate concerns arbitrary dense subsets as in that theorem; sharpness of the energy bound is not asserted.
