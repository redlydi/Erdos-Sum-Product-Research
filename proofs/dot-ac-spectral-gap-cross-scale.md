# A genuine spectral gap in admissible Shifts, and a cross-scale rescue

In the [canonical spectral model](dot-ac-canonical-spectral-minimax.md) write \(\alpha_m(S)=\min_\nu\|K_\nu\|\), with domains \(A_m=(m-1)(S-S)\), \(B_m=A_m+S\). Although \(\alpha_m(S)\ge e_m(S)^{1/(2m)}\), there is no comparable upper bound at the **same** moment even for admissible configurations. A cross-scale inequality gives a precise substitute.

## 1. Polynomial separation in actual Shifts geometry

For each sufficiently large \(N\) let \(n=12N^3\), \(X=Q=[n]\), \(Y=[n]+[n]\), and use the explicit [reverse Shifts construction](dot-ac-reverse-tests.md) with \(h_j=L+j\), \(1\le j\le N\), and centers \(h_j(M+t)\), \(t\in X\cup Y=[2n]\). Here \(L,M\) are generic sufficiently large positive integers so that the required pairwise disjointness holds, as in that proof. There are exactly \(b=2Nn\le N^5\) centers for large \(N\). For each \(q\), take a greedy disjoint subfamily among \(a\in[n]\) of size at least \(n/3\), the same choice for every shift. Since \(n^2/3\ge bN^2\ge n\), we may choose identical counts per \(q\) across shifts, positive for every \(q\) and summing to \(bN^2\). The raw endpoints are distinct across \((j,q)\), and on each chosen pair the assigned normalized endpoints are both \(1/q\). Thus the set of distinct labels is exactly a Cartesian product
\[
 S=H\times P,\qquad
 H=\{L+1,\ldots,L+N\},\quad P=\{(1/q,1/q):q\in[n]\}.
\]
Repeated identical labels, if viewed as individually indexed, do not affect either optimization: their probabilities simply combine at their common group element.

The canonical domains factor for such a Cartesian product. The spectral optimum tensorizes: for the upper inequality use a product optimizing law and the norm of the tensor product of its partial translation matrices; for the lower inequality use product dual measures in the [rectangular minimax](dot-ac-canonical-spectral-minimax.md), for which the affinity factors on each \((h,p)\). The collision optimum tensorizes by the standard first-variation argument in the [valuation tree note](dot-ac-valuation-trees.md).

On the interval \(H\), the canonical test using uniform measures on \(A_m(H)\) and \(B_m(H)\) gives \(\alpha_m(H)\ge\sqrt{|A_m(H)|/|B_m(H)|}\ge c_m>0\) for any fixed \(m\ge2\); the ratio tends to \((2m-2)/(2m-1)\) before taking the square root. But \(e_m(H)\le1/N\): the uniform law has squared \(L^2\) norm \(1/N\), and convolution with probability laws does not increase that norm. For \(P\), the spectral-to-moment-root ratio is at least 1 by the canonical identity. Hence for these admissible Shifts configurations
\[
 \frac{\alpha_m(S)}{e_m(S)^{1/(2m)}}\ \ge\ c_m N^{1/(2m)}.
\]
This is a genuine polynomial gap on the exact geometry, not an actual counterexample to (AC). It rules out claiming that the canonical spectral norm captures the collision minimum sharply at the same moment.

## 2. Compare a fixed spectral radius to a larger moment

For any positive integer \(k\) and law \(\nu\), the alternating closed-walk count on the **fixed** radius-\(m\) canonical domains gives
\[
 \|K_\nu\|^{2k}\le \operatorname{tr}((K_\nu^\ast K_\nu)^k)
                      \le |A_m| E_k(\nu).
\]
The right inequality requires only that closure forces a collision and, for each fixed sequence of labels, at most \(|A_m|\) starting positions contribute. In particular it holds when \(k\ne m\), without claiming equality of the trace with the collision count. Optimize with a minimizing law for \(e_k\):
\[
 \alpha_m(S)\le |S|^{(m-1)/k}\,e_k(S)^{1/(2k)}. \tag{R}
\]

Consequently, if unrestricted (AC) holds with exponent \(\rho\), then for every desired fixed \(m\) and every \(0<\rho'<\rho\) its admissible configurations satisfy \(\alpha_m(S)<N^{-\rho'}\) for large \(N\). Indeed \(|S|\le N^{B+3}\) in Shifts and \(|S|\le N^3\) in Slopes. Fix \(B,m,\rho'\), then choose one guaranteed good fixed collision moment \(k\) large enough for \((B+3)(m-1)/k<\rho-\rho'\). Apply (R) for sufficiently large \(N\). Conversely, a bound \(\alpha_m(S)\le N^{-\rho}\) on arbitrarily large fixed spectral radii gives (AC) with any smaller positive exponent, by the exact diagonal identity. Thus at the level of existence of some positive exponent **and the correct order of quantifiers**, there is a spectral formulation despite the same-moment gap.

The construction, both tensorizations and the trace comparison were checked independently. This does not supply the desired spectral upper bound.