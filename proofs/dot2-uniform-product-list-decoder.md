# Dot-2: a decoder with a per-multiplier guarantee

**PROVEN; independent quantitative check.** The previous [restricted valuation-transversal estimate](dot2-restricted-valuation-product-entropy.md) controls a uniform global multiplicity tail. It also gives one simultaneous list decoder with *maximum conditional error per multiplier*, for arbitrarily nonuniform weights. A finite-scale entropy proof yields an explicit list/error tradeoff even close to the sharp density boundary, and an unsmoothed Rényi estimate has a sharp phase transition. The final master bound below removes the preliminary square-root proviso. No claim is made that arbitrary multiplier sets admit an appropriate valuation partition of small conditional entropy.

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

## Sharper master inequality without deleting any input columns

The square-root-scale proviso of the preliminary finite-scale proof is not necessary. Put \(q=|C|/g\) for the actual graph under study, and weight columns \(v\) by their true edge mass \(w_v=|D_v|/g\). Jensen with size-biased weights gives \(\sum_v w_v\log |D_v|\ge\log(g/R)\), so the average true additive deficit with \(Y=\mathrm{Unif}(A)\) is at least \(D\). Put \(p_{vi}=|D_{vi}|/|D_v|\). At each source level \(i\), **every** graph edge in that source level yields a distinct product: distinct \(v\)'s go to distinct \(i+v\), and each individual multiplication is injective. Accordingly \(\sum_v w_vp_{vi}\le q\). The valuation-digit information loss in splitting the source profiles is at most \(\sum_v w_v h_2(p_{vi})\le h_2(q)\) at each depth when \(q\le1/2\), by concavity and monotonicity on this interval. Nothing is deleted. The host bound divides by \(g\) and yields overlap at most \(q\ell^2\); the split loses at most \(h_2(q)\ell\). Thus the exact master bound is
\[
  \tau_\delta(D-2\delta\ell)\le q\ell^2+\ell h_2(q).
\]
For \(0<D\le\ell\), set \(\delta=D/(4\ell)\), using the digit bound with the same exponential control for \(0<\delta\le1/4\). Either \(q\gtrsim\tau_\delta D/\ell^2\), or \(h_2(q)\gtrsim\tau_\delta D/\ell\), which with \(h_2(q)\ll\sqrt q\) gives \(q\ge2^{-O(1/\delta)}\). The case \(q>1/2\) is automatic. In all cases \(q\ge2^{-C\ell/D}/(C\ell)\) for every \(D>0\). Therefore the earlier tail display can omit its \(\sqrt{\ell}\) term. In particular at list capacity \(T=n^\beta\) for any fixed \(\beta>0\), the maximum decoder error is \(O_\beta(S/n^2)+1/n\), with no subpolynomial slack in its proportional part.

## Hidden valuation layers, and an unsmoothed Rényi phase transition

Let \(L\) be any finite vector of valuations, \(\ell_B=L(B)\), and let \(V=v_{p(\ell_B)}(B)\) with one extra prime permitted to depend on the multiplier's layer. For independent uniform \(X\) on \(A\) and any law on \(B\), the fixed-exponent decoder gives
\[
 H(XB)\ge\log n+H(L(X)+L(B))-H(L(X))+H(V\mid L(B))-\log T_0-o(1),
 \qquad T_0=O_\epsilon(\log(2n)).
\]
Here the extra prime is not assumed to be the same across layers. To prove this, sample an independent random table of one conditional representative per value of \((\ell_B,V)\); draw \((\ell_B,V)\) by its real law and set \(B\) to the table entry. Given the table and \(\ell_B\), the available representatives are a transversal and apply the maximum-error decoder to them. The side information \(\ell_B\) costs at most \(H(L(X)\mid L(X)+L(B))\), since the sum vector is observable on the product. The table keeps \(H(X,B\mid\text{table})=\log n+H(\ell_B,V)\); simplify using independence of source and multiplier. This estimate respects the real conditional ambiguity of source layers, rather than automatically paying their entire label count.

For the original single-prime transversal, let \(R=|B|\), \(K=S/n^2\le n^{-\epsilon}\), \(M=\min(R,|v_p(A)|)\), and write \(w\) for any multiplier prior independent of uniform \(X\). For every fixed \(s>1\) the **full, untrimmed** product law obeys
\[
 \sum_z\Pr(XB=z)^s\ll_{\epsilon,s}
   n^{1-s}\big[(\log(2n))^{s-1}+K M^{s-1}\big]\sum_b w_b^s .
\]
Indeed the binary incidence matrix has entries \(1[z/b\in A]\) and row degree at most \(M\), since each source valuation allows at most one multiplier. A submatrix with column degrees at most \(d\) and row degrees at most \(t\) has \(\ell^s\)-operator norm at most \(d^{1/s}t^{1-1/s}\) by Hölder. Decompose the matrix into the edges accepted by the logarithmic decoder, the other edges accepted by the polynomial decoder \(T_1=\lceil n^\beta\rceil\) with \(\beta=\epsilon/(4(s+1))\), and the rest. The first have \(d\le n,t\ll\log n\); the second \(d\ll n^{1-\epsilon/2},t\le T_1\); the remainder \(d\ll_\beta K n,t\le M\) (rounding absorbs into \(Kn\ge1\)). Apply the three norm inequalities, add and divide by \(n\), then take the \(s\)-th power.

For completeness \(|v_p(A)|\ll K n\log(2n)\) independently of a product estimate. Choose one \(a_i\) per valuation. Their exponential characters are dissociated because the lowest valuation cannot cancel in a signed word with exponents \(0,\pm1\). Their uniform Fourier sum \(F\) satisfies \(\|F\|_{2k}^2\ll k|v_p(A)|\). One elementary proof uses the Riesz product \(\prod_i(1+t\operatorname{Re}\chi(a_i))\), of integral one by dissociation, and the bound \(\exp(tu)\le (1+tu)\exp(Ct^2)\) for \(|u|\le1,|t|\le1/2\). This gives subgaussian tails up to the trivial maximum and works for both real and imaginary parts. Hölder against the Fourier sum of \(A\), interpolating between its \(L^2\) norm and maximum, gives cross-additive energy \(O(k n^{1+1/k}|v_p(A)|)\). Cauchy–Schwarz against at most \(S\) actual sums and \(k\asymp\log(2n)\) yields the claim.

Thus the Rényi loss \(\Delta_s=H_s(X)+H_s(B)-H_s(XB)\) satisfies
\[
 \Delta_s\le
 \max\left(0,\frac{s(1-\epsilon)-1}{s-1}\right)\log n
 +\log\log(2n)+O_{\epsilon,s}(1).
\]
The polynomial coefficient is sharp. In the previous interval-plus-powers example take \(B\) uniform on \(d\asymp n^{1-\epsilon}\) powers: \(\Omega(d)\) product values receive mass \(\gtrsim1/n\), so the power-sum ratio to the independent input is \(\gtrsim_s d^s/n\). Below and at \(s=1/(1-\epsilon)\), even the \(\log\log n\) loss is necessary along the earlier ladder family: \(B\) has order \(\log n\) disjoint valuations but \(|AB|<2n\), while its sumset meets the same fixed deficit with a suitable ladder length. This is a sharp phase transition for a **one-product law** with a restricted kind of multiplier set, not an all-moment mixed AC theorem.

## Removing the extra logarithmic loss above the transition

A hereditary additive graph bound gives \(|v_p(A)|\ll_\epsilon n^{1-\epsilon}\) under the same sumset hypothesis. Let \(Y\) have distinct \(p\)-valuations, and take any \(g\) distinct edges \(a\to a+y\) on \(A\) and a sum set \(C\), with \(g/n\ge n^\kappa\) for fixed \(\kappa>0\). Keep a parity class of the valuations of the colors \(y\) with \(g'\ge g/2\) edges. These colors are 2-dissociated: a relation with integer coefficients of magnitude at most 2 has a unique term of least valuation, since consecutive retained valuations differ by at least 2 and \(v_p(2)\le1\). Trim vertices with degree below \(g'/(4n)\) on the left or \(g'/(4|C|)\) on the right, deleting at most \(g'/2\) edges. Fix an integer \(s>1/\kappa\). If the right average is larger than a fixed constant depending on \(s\), greedily form alternating paths of length \(2s\) with distinct colors from one surviving left vertex. At each step each forbidden color costs at most one edge. The path count is \(\gg_s(g'/n)^s> (s!)^2 n\) for large \(n\), a contradiction: the endpoint determines the signed color sets by 2-dissociation, with at most \((s!)^2\) orders. Thus \(|C|\gg_\kappa g\). Apply this with one representative of \(A\) per valuation, using \(\kappa=(1-\epsilon)/2\); smaller representative sets already obey the claimed bound. In the previous power-sum estimate use \(K=|A+A|/n^2\) and \(M\le |v_p(A)|\ll_\epsilon n^{1-\epsilon}\). The loss is at most
\[
 \frac{1}{s-1}\log\big((\log(2n))^{s-1}+n^{s(1-\epsilon)-1}\big)+O_{\epsilon,s}(1).
\]
Together with the two examples above this gives the worst-case loss, to an additive constant: \(\log\log n+O_{\epsilon,s}(1)\) below and at the critical order, and \([s(1-\epsilon)-1]\log n/(s-1)+O_{\epsilon,s}(1)\) above it.
