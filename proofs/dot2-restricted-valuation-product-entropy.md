# Dot-2: restricted valuation-transversal products and a multiplicity tail

**PROVEN; independent host-shell proof by the auditor.** Fix \(0<\epsilon<1\) and \(0<\gamma<\epsilon\) (the sharper argument appears below). Let \(A,B\) be finite positive rational sets, \(n=|A|\), and let \(B\) have distinct valuations at a fixed prime \(p\). If \(|A+A|\le n^{2-\epsilon}\), every actual product graph \(G\subseteq A\times B\) with \(|G|\ge n^{1-\gamma}|B|\) satisfies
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

## Sharp exponent: the whole range \(\gamma<\epsilon\)

The initial cut proof loses two copies of \(\gamma\). The following refinement by the independent auditor loses only one, so the stated restricted-product and multiplicity results hold for every fixed \(0<\gamma<\epsilon\). The loss at the endpoint \(\gamma=\epsilon\) cannot be removed.

On a uniform finite \(D\), put \(I=v_p(X)\), \(p_i=\Pr(I=i)\). After padding the common valuation origin appropriately, the digit \(d_k\) at level \(k\) satisfies
\[
 0\le e_D(k)-\sum_i p_i e_{D_i}(k)
 = I(d_k;I\mid d_{<k})\le h_2(p_k).
\]
Indeed if the lower prefix is nonzero, \(I\) is already known. On the zero prefix a nonzero digit is exactly \(I=k\); if \(I>k\) the digit is always zero, and if \(I=k\) the value of \(I\) is already specified. Thus the conditional information about \(I\) is at most that of its level-\(k\) indicator, whose mean conditional entropy is at most \(h_2(p_k)\).

Discard columns of degree \(<g/(2R)\), losing at most half the graph. Fix a small constant \(\theta<1/2\) depending on \(\epsilon-\gamma\). In each surviving column retain just a heaviest source slice if it has relative mass at least \(\theta\); otherwise keep the entire column. Denote the resulting domains by \(D'_v\). This preserves at least \(\theta g/2\) edges and \(|D'_v|\ge\theta n^{1-\gamma}/2\) in each used column. Now use \(Y=\mathrm{Unif}(A)\) without a valuation cut. The true additive entropy deficit \(\log(|D'_v|\,n)-H(X_v+Y)\) is at least \((\epsilon-\gamma)\log n-O_\theta(1)\). Hence the conditional digit inequality with small fixed \(\eta\) yields \(\sum_k e_{D'_v}(k)e_A(k)\ge c_{\epsilon-\gamma}\log n\). Replacing \(e_{D'_v}\) by its weighted slice profiles costs at most \(h_2(\theta)\log n\), or zero for a single retained slice. Choose \(\theta\) sufficiently small. The earlier product-host summation over \(i+v=t\) now applies unchanged to the retained domains; dividing by the \((\log n)^2\) overlap upper bound gives \(|C|\gg_{\epsilon,\gamma}g/\log(2n)\). This proof needs no valuation order comparable on all columns.

For sharpness let \(d=\lceil n^{1-\epsilon}\rceil\), \(D=\{2^j:0\le j<d\}\), and enlarge \(D\) by an initial interval \([m]\) until \(A\) has exactly \(n\) elements. This is possible by unit-size increments and \(m\ge n-d\). At least four elements of \(D\) are in the interval for large \(n\), so
\[
 |A+A|\le 2n+(d-4)n\le n^{2-\epsilon}.
\]
Take \(B=D\) and restrict to the true graph \(D\times B\). It has \(d^2\ge n^{1-\epsilon}|B|\) edges, but only \(2d-1\) products, below its edge count even after a logarithmic loss. A constant fraction of these edges has product multiplicity at least \(d/2\) already in the restricted graph, so their mass among uniform pairs in \(A\times B\) is \(\gg n^{-\epsilon}\). Thus the fixed-exponent multiplicity tail cannot extend beyond \(\epsilon\) with a logarithmic threshold.

## A disjoint-fiber multiprime corollary

For any finite valuation coordinate list \(L(a)=(v_{p_1}(a),\ldots,v_{p_s}(a))\), let \(d_i=|\{a\in A:L(a)=i\}|\) and put \(d_i=0\) when it is below \(n^{1-\gamma}\). For each output vector \(t\), and any additional prime \(q\), choose at each \(u\in v_q(B)\) one multiplier \(b\) which maximizes \(d_{t-L(b)}\) within that \(u\), skipping zero choices. Its actual domain is the whole \(A\)-fiber \(L=t-L(b)\), and its products lie in \(L=t\). The proved q-transversal restricted bound applies there; output fibers are disjoint, so
\[
 |AB|\gg_{\epsilon,\gamma} \frac1{\log(2n)}
 \sum_t\max_q \sum_{u\in v_q(B)}\max_{b\in B:\ v_q(b)=u} d_{t-L(b)} .
\]
An empty family contributes zero, and the extra \(q\) may even vary with \(t\). If one \(L\)-fiber alone has \(M\ge n^{1-\gamma}\) elements, this in particular gives \(M\) times the number of distinct joint \((L(b),v_q(b))\), up to a logarithm. This avoids treating a vector of valuations as a single nonarchimedean place. General high-dimensional fibers need not be large enough for the bound to be useful.
