# Affine collision test: multiscale growth certificates

This checkpoint strengthens the [weighted tree](dot-ac-valuation-trees.md) and [center-product](dot-ac-center-products.md) criteria. It permits large ordinary multiplicative doubling: what matters is a plateau somewhere on a fixed sequence of product scales. No implication from unrestricted AC failure to the necessary plateau is claimed.

## 1. Slopes: a plateau implies (AC)

For every fixed integer \(m\ge1\) and fixed \(D\ge1\), there is a fixed integer \(\ell=\ell(m,D)\) such that, if the set \(R\) of \(N\) slopes satisfies
\[
 |R^{(2^\ell)}|\le N^D,
\]
then (AC) holds for the full Slopes configuration. Here \(R^{(k)}\) is the set of products of exactly \(k\) members, allowing repetitions. This assumption does not impose a rank, sparsity, height or intercept condition.

Proof. Translate the integer valuation set by the valuation of one slope, obtaining \(A\ni0\), \(|A|=N\), \(|2^\ell A|\le N^D\). The sets at dyadic scales are nested. The successive doubling ratios telescope, so there is \(P=2^jA\) with \(0\le j<\ell\) and doubling \(K=|P+P|/|P|\le N^{D/\ell}\). By [Pálvölgyi–Zhelezov, Theorem 1.1](https://arxiv.org/abs/2003.04648), there is \(U\subset P\) of size at least \(|P|K^{-4/\epsilon}\) and query depth at most \(\epsilon\log_2 |P|\) (the bound with \(4/\epsilon\) suffices for both source versions). The largest fiber of \(A+U\) has at least \(N|U|/|P+P|\ge NK^{-1-4/\epsilon}\) pairs. Its first coordinates are in \(A\cap(z-U)\), for a fixed \(z\), and are distinct. Such a set inherits the query tree of \(U\) by translating and negating answers; translating back to the original valuations also only relabels answers. Use
\[
 C_m=4^m,\quad \epsilon=\min\{1/4,(8D\log_2 C_m)^{-1}\},\quad
 \ell\ge 4D(1+4/\epsilon).
\]
The resulting \(N^{3/4}\) or more slopes have query depth at most \(\epsilon D\log_2 N\). The weighted leaf sum is at least \(N^{3/4-2\epsilon D\log_2 C_m}\ge N^{1/2}\), yielding (AC). In particular a failure witness at moment \(m\) must exceed \(N^D\) in product size by this explicit fixed scale, for each fixed \(D\). The inverse assertion is about the slope marginal's product **support**, not about the energy of an arbitrary law on it.

The Fourier splitting constant can also be taken as \(8m\) rather than \(4^m\) if this improves the chosen bound. In the proof of the companion tree inequality, write \(x=D'/A\) when \(A>0\). For \(x\ge1/m\), the triangle inequality and \((1+x)^2\le1+(2m+1)x^2\) suffice. For \(0\le x<1/m\), integrated cancellation removes the linear term as before, and the remaining relative contribution is at most \(\sum_{j\ge2}(2mx)^j/j!\le (e^2-3)m^2x^2\), which is at most the increase in \((1+8m x^2)^m\). The case \(A=0\) is direct. Thus the growth scale parameter \(\ell\) can be taken \(O(D^2\log(m+1))\) by using the better splitting constant.

## 2. Shifts: a raw-endpoint plateau with tag control implies (AC)

Fix \(m\ge2\), \(D\ge1\), and take the \(L=bN^2\) raw first endpoints \(A\) at any one nonzero shift \(h\) of the configuration. Let \(J_m\) be the number of ordered center-tag products as in the companion note. Suppose for this \(A\) that
\[
 |A^{(2^\ell)}|\le L^D,\qquad J_m\le L^{m/4},
\]
where \(\ell\) is a sufficiently large integer depending only on \(m,D\). Then the uniform law on this shift's original labels has energy at most \(L^{-m/2}\), proving (AC).

Proof. Choose \(a_0\in A\), normalize by \(a_0\), and telescope the nested dyadic scales of \(A/a_0\). For some \(j<\ell\), the set \(P=a_0 (A/a_0)^{(2^j)}\) contains \(A\), has \(|P|\le L^D\), and its multiplicative doubling satisfies \(K_P\le L^{D/\ell}\). Apply [Hanson–Roche-Newton–Zhelezov II, Theorem 3.6](https://arxiv.org/abs/1806.01697) to \(P\) with shift \(h\), with weights \(L^{-1/2}\) on \(A\) and zero off \(A\). With \(\gamma=1/(8D)\) and \(\ell\ge8D\,C(\gamma,m)\), its weighted norm bound is \(K_P^{C(\gamma,m)}|P|^\gamma\le L^{1/4}\). Rescaling to uniform probability weights on \(A\) gives raw energy at most \(L^{-3m/4}\). Multiply by \(J_m\) using the center-product loss lemma, and \(L^{-m/2}\le N^{-m}<N^{-2\rho m}\). The shift is not rescaled in this application: \(P\) is the restored set of actual rationals.

## 3. What the certificates do not do

These implications and constants were checked independently. They give a disjunction for future work: rule out fast multiplicative product growth in a failure witness, or convert such growth into low collision energy while retaining both geometrical coordinates. Product growth alone is not an upper bound on the collision energy of any given distribution. For example, the full binary valuation cube can have large iterated support and nevertheless obstruct any approach using the slope marginal alone at sufficiently large fixed \(m\). The plateaux verified here do not cover that regime, and the general (AC) and the original conjecture remain open.