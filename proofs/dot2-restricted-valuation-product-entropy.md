# Dot-2: restricted valuation-transversal products and a multiplicity tail

**PROVEN; independent host-shell proof by the auditor.** Fix \(0<\epsilon<1\) and \(0<\gamma<\epsilon/2\). Let \(A,B\) be finite positive rational sets, \(n=|A|\), and let \(B\) have distinct valuations at a fixed prime \(p\). If \(|A+A|\le n^{2-\epsilon}\), every actual product graph \(G\subseteq A\times B\) with \(|G|\ge n^{1-\gamma}|B|\) satisfies
\[
  |\{ab:(a,b)\in G\}|\gg_{\epsilon,\gamma}|G|/\log(2n).
\]
The graph may depend arbitrarily on the operands and the outputs, with no row-regularity assumption or restriction on \(|B|\). In particular all except an \(n^{-\gamma}\) fraction of the actual pairs in \(A\times B\) have product multiplicity \(O_{\epsilon,\gamma}(\log(2n))\). This strictly strengthens the earlier full-graph support estimate, not the general Erdős–Szemerédi statement.

## Cut and group by genuine output levels

Write \(g=|G|\), \(R=|B|\), \(C=\{ab:(a,b)\in G\}\). If a single source valuation shell carries at least \(g/8\) edges, these edges already have distinct products: different multipliers produce different output valuations, and each individual multiplication is injective. Otherwise put \(K=g/(8R)\). For sufficiently large \(n\), \(K\ge1\). Choose the top valuation cutoff \(i_0\) for which the upper tail \(H=\{a\in A:v_p(a)\ge i_0\}\) has at least \(K\) elements, but fewer than \(K\) are strictly above \(i_0\). Delete the edges at or above \(i_0\); their count is \(<g/4\) by the choice of cutoff and the no-heavy-shell case. Delete also any remaining multiplier column with fewer than \(K\) edges, costing at most \(g/8\). The surviving graph has \(g'\gg g\) edges. Its column at valuation \(v\) has domain \(D_v\subseteq\{a:v_p(a)<i_0\}\), \(|D_v|\ge K\), with unique multiplier \(b_v\). Let \(D_{vi}\) be its \(i\)-slice.

Let \(C_t\) be the actual product set of this pruned graph at valuation \(t\), and \(c_t=|C_t|\). For fixed \(t\) and a source element \(a\), there is at most one possible multiplier valuation \(t-v_p(a)\), hence one multiplier. Thus \(c_t\le n\), even if \(R\) is arbitrarily large, and \(\sum_t c_t\le |C|\).

## Genuine local entropy loss on every surviving column

Choose \(Y\) uniformly from \(H\), and for each surviving column choose \(X_v\) uniformly from \(D_v\), independently. The sum \(X_v+Y\) recovers \(i=v_p(X_v)\); its conditional entropy given \(i\) is that of a uniform variable on \(D_{vi}\) added to \(Y\). The [local digit bound](dot2-p-adic-similarity-entropy.md) therefore implies
\[
 \log(|D_v||H|)-H(X_v+Y)
 \le \eta(\log |D_v|+\log|H|)
 + \frac{1}{\tau_\eta |D_v|}\sum_i |D_{vi}|\sum_k e_{D_{vi}}(k)e_Y(k).
\]
The left side is at least \((\epsilon-2\gamma)\log n-O(1)\), since both sizes are at least \(n^{1-\gamma}/8\) and \(X_v+Y\) lies in the true \(A+A\). Fix \(\eta<(\epsilon-2\gamma)/8\), then sum with weights \(|D_v|\) to see that the aggregate overlap on the right, before its normalization, is \(\gg_{\epsilon,\gamma}g\log n\).

On the other hand, \(b_vD_{vi}\subseteq C_{i+v}\) is a \(p\)-adic similarity of shift \(v\). By domination of a subset's entropy increments by host increments, \(|D_{vi}|e_{D_{vi}}(k)\le c_{i+v} e_{C_{i+v}}(k+v)\). For a fixed \(t=i+v\), the levels \(k+v\) are distinct, so at each \(k\)
\[
 \sum_{v,i}|D_{vi}|e_{D_{vi}}(k)\le\sum_t c_t\log c_t\le |C|\log n.
\]
Sum with weights \(e_Y(k)\), whose total is \(\log|H|\le\log n\). Comparing bounds yields the asserted support inequality. Bounded \(n\) can be absorbed in constants since a fixed product has at most \(n\) graph preimages.

## Consequences for real product fibers

For the uniform full pair sample, let \(r(z)\) be the true product multiplicity and \(T=C_{\epsilon,\gamma}\log(2n)\) a sufficiently large threshold. Use the complete collection of actual pairs with \(r(ab)>T\) as the graph \(G\). If its edge mass fraction were at least \(n^{-\gamma}\), its support would be both \(\gg_{\epsilon,\gamma}|G|/\log(2n)\) and \(<|G|/T\), contradiction. This proves the claimed tail. In particular
\[
 H(UV)\ge \log(nR)-\log T-n^{-\gamma}\log n
\]
for independent uniform \(U\in A,V\in B\), by the identity \(H(UV)=\log(nR)-\mathbb E\log r(UV)\) and \(r\le n\). After removing the exceptional pairs and normalizing, the single-product output law has max atom \(O_{\epsilon,\gamma}(\log n/(nR))\) and hence corresponding finite Rényi bounds. This restricted law need not factor as independent choices of its two operands; neither statement is an all-moment collision estimate for iterated products. The earlier disjoint-scale fixture shows why the log loss cannot generally be removed in the separate-multiplier setting.

One can also choose the most populated multiplier separately in each distinct valuation level of a larger \(B\) before applying the estimate. The missing general step remains obtaining useful valuation-transversal richness under arbitrary simultaneous deficits, or a mechanism that does not require the separation by one place.
