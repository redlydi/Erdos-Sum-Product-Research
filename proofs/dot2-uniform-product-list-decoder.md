# Dot-2: a decoder with a per-multiplier guarantee

**PROVEN; independent quantitative check.** The previous [restricted valuation-transversal estimate](dot2-restricted-valuation-product-entropy.md) controls a uniform global multiplicity tail. It also gives one simultaneous list decoder with *maximum conditional error per multiplier*, for arbitrarily nonuniform weights. A finite-scale entropy proof yields an explicit list/error tradeoff even close to the sharp density boundary. No claim is made that arbitrary multiplier sets admit an appropriate valuation partition of small conditional entropy.

Throughout, \(A,B\) are nonempty finite positive rational sets, \(n=|A|\ge2\), and the valuations of \(B\) at the same prime are distinct. Logarithms in the proofs are base 2.

## From restricted product growth to a single list assignment

Fix \(|A+A|\le n^{2-\epsilon}\) and \(0<\gamma<\epsilon\). There is \(T=O_{\epsilon,\gamma}(\log(2n))\) and a simultaneous assignment of lists
\[
  L_z\subseteq\{b\in B:z/b\in A\},\qquad |L_z|\le T,
\]
such that for **every** \(b\in B\) at most \(\lceil n^{1-\gamma}\rceil\) of the \(n\) inputs \(a\in A\) have \(b\notin L_{ab}\).

For a subset \(S\subseteq B\), let \(r_S(z)\) be its true product multiplicity with \(A\). Its overloaded graph of edges with \(r_S(z)>T\) has fewer than \(n^{1-\gamma}|S|\) edges: otherwise the previous density theorem gives product support larger than its edge count divided by \(T\), for large enough \(T\). Therefore
\[
 \sum_z\min(T,r_S(z))\ge (n-\lceil n^{1-\gamma}\rceil)|S|.
\]
This holds for **all** \(S\) using the same \(T\). Create the flow network source to \(b\) of capacity \(d=n-\lceil n^{1-\gamma}\rceil\), \(b\to z=ab\) of capacity 1, and \(z\) to sink of capacity \(T\). Given the set \(S\) of columns on a cut's source side, minimizing the cut over its product vertices gives exactly \(d(|B|-|S|)+\sum_z\min(T,r_S(z))\). Each cut thus has capacity at least \(d|B|\). Integral max flow selects \(d\) true inputs per column and at most \(T\) assignments per product, proving the decoder. A random threshold with small *average* bad mass would not by itself establish these cut constraints for all subfamilies.

Under any correlated law \((X,M)\) on \(A\times B\), let \(\omega=\Pr(M\notin L_{XM})\). It is bounded by the \(M\)-weighted average of the largest conditional mass of \(\lceil n^{1-\gamma}\rceil\) inputs in each column. Condition on the success indicator and the output \(Z=XM\). On success there are at most \(T\) possible pairs, on failure at most \(n\), since a fixed \(a\) determines the multiplier. Thus
\[
 H(X,M\mid Z)\le h_2(\omega)+(1-\omega)\log T+\omega\log n.
\]
If \(X\mid M=b\) is uniform for each \(b\), or has atoms bounded by \(n^{-1+\eta}\) uniformly with \(\eta<\gamma\), the estimate is \(\log T+o(1)\). This makes no assumption that multiplier weights are equal or even comparable. It is an output reconstruction claim, not a factorization of the trimmed law and not an iterated-product collision theorem.

## Finite-scale inverse and maximum-error tradeoff

Let \(\ell=\log n\), \(R=|B|\), \(S=|A+A|\), and take an actual edge graph of \(g>0\) edges and product set size \(c\). Define its normalized log excess
\[
 D=\log(gn/(RS))\le\ell .
\]
There are absolute constants such that when \(D\ge C\sqrt{\ell}\),
\[
 \frac c g\ \ge\ \frac{2^{-C'\ell/D}}{C'\ell}.
\]
This avoids hiding the dependence as the fixed exponents of the previous result approach their sharp boundary.

**Tracking the constants.** The [uniform digit-overlap bound](dot2-p-adic-similarity-entropy.md) can be taken with \(\tau_\delta\ge2^{-C_0/\delta}\) for \(0<\delta\le1/8\): take off-modal cutoff \(\eta=2^{-K/\delta}\) with a large absolute constant \(K\), then \(\tau_\delta=\delta h_2(\eta)\); its local proof uses \(1/\log(1/\eta)\) and \(O(\eta)\). Set \(\delta=D/(8\ell)\). Discard columns of degree \(<g/(2R)\), then in a column with a valuation slice of relative mass at least \(\theta=2^{-K'/\delta}\) keep a heaviest such slice, otherwise keep the whole column. Choose the constant \(K'\) so \(h_2(\theta)\le\delta\tau_\delta\). This preserves at least \(\theta g/2\) real edges and a column's additive entropy deficit against independent uniform \(A\) is at least \(D-\log(2/\theta)\ge D/2\) by the square-root hypothesis on \(D\). The profile overlap before splitting by valuation is therefore at least \(\tau_\delta(D/2-2\delta\ell)\). After splitting, its loss is at most \(h_2(\theta)\ell\) by the valuation-digit mutual information estimate in the preceding note (a retained single level has zero loss). In particular the overlap is at least \(\tau_\delta D/8\). Summing over the retained edges and using their common product hosts bounds this total by \(c\ell^2\): in each output valuation distinct multiplier levels give distinct profile depths, and host entropy is at most \(\ell\). Thus \(c/g\ge\theta\tau_\delta D/(16\ell^2)\), which implies the claimed form after absorbing \(\delta\) in the exponential.

For a uniform pair sample from \(A\times B\), set \(z=ab\), actual multiplicity \(r(z)\), and let \(\lambda_t=\Pr(r(z)>t)\). Apply the finite-scale bound to these edges, where \(c/g<1/t\). If \(t>C'\ell\) (increase absolute constants when needed), inversion, including the case \(D<C\sqrt{\ell}\), gives
\[
 \lambda_t\le \min\left\{1,\frac{S}{n^2}\,
 2^{C''(\sqrt{\ell}+\ell/\log(t/(C'\ell)))}\right\}.
\]
The same bound holds on every multiplier subfamily with the *same* constants. Run the above max-flow proof with list size \(T\) and demand \(\max(0,n-\lceil n\cdot\text{tail bound}(T)\rceil)\). In particular \(T=2^{\Theta(\sqrt{\log n})}\) gives maximum per-column error at most \((S/n^2)2^{O(\sqrt{\log n})}+1/n\), with no dependence on \(|B|\). Under a fixed additive deficit \(S\le n^{2-\epsilon}\) this is \(n^{-\epsilon+o(1)}\) for \(0<\epsilon<1\). The earlier interval-plus-progression example has exceptional pair mass of order \(n^{-\epsilon}\) at much higher multiplicity, so the boundary exponent itself cannot generally be crossed. The refined exponent does not by itself exhibit many distinct multiplier valuations inside a hypothetical sum–product counterexample.
