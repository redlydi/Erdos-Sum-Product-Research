# One posterior-weighted distribution of true bases dominates every joint gauge

**Corollary of the ordinary cofactor transfer, not full Slopes.** On the rank-balanced stopping core \(I'\) of [the cofactor note](dot-round-25-slopes-ordinary-cofactor-ternary-transfer.md), let \(\mu_i\) be the original one-slot collision probabilities (not renormalized after this trimming). For fixed selected blocks with total initial rank \(d>0\), total omitted posterior probability was at most \(2m\eta+o_m(1)\). For each block of retained matrix rank \(h\) there is one probability law on ACTUAL numerical target row bases \(B\) such that simultaneously for every \(i\in I'\),
\[
                       \mathbb P(i\in B)\le (d/\eta)\mu_i.
\]
It does not depend on any chosen arithmetic norm, modulus, gauge, center, or projective transformation.

Indeed for any subset \(S\) of the core, \(h-\operatorname{rk}M_S\le(d/\eta)\mu(I'\setminus S)\) by the balanced deletion rule for all the selected ranks. For any nonnegative row costs \(v_i\), the minimum cost of a basis is \(\int_0^\infty (h-\operatorname{rk}\{M_i:v_i\le t\})\,dt\) by the increasing-cost greedy basis algorithm. It is at most \((d/\eta)\sum_i\mu_i v_i\). Hence the vector \((d/\eta)(\mu_i)\) lies in the sum of the convex hull of all true basis indicators and the nonnegative orthant: otherwise strict separation from this closed convex set would provide a nonnegative separating cost vector contradicting that minimum. A convex combination gives the law. This is a joint statement about all marginal inclusion costs, not independent samples of basis rows.

Let \(\Phi:\Gamma/H_0\to K\) be any homomorphism to an abelian group, for the current ordinary raw group. Let \(\ell:K\to[0,\infty)\) have \(\ell(1)=0,\ \ell(g^{-1})=\ell(g)\), and \(\ell(gg')\le\ell(g)+\ell(g')\). For EVERY \(c\in K\) and every \(i\in I'\), the exact signed ternary representation from every basis gives
\[
 \ell(\Phi([r_i])/c)
       \le\sum_{a\in B}\ell(\Phi([r_a])/c)
       \quad\xrightarrow{\text{take expectation of the upper bound}}\quad
          {d\over\eta}\sum_{a\in I'}\mu_a\,\ell(\Phi([r_a])/c).
\]
Here the final deterministic upper bound follows by taking expectation of the middle quantity, NOT by asserting every basis has cost below its mean. The common center cancels because the ternary coefficients sum to one. In particular \(K\) may be a product of arbitrarily many composite cyclic or metric groups, \(c\) can be a tuple of incompatible marginal modes NOT attained by any actual row, and \(\ell\) can be any genuine joint subadditive gauge (e.g. maximum of scaled coordinate distances, weighted Hamming distance, or word distance). Arbitrary coordinate marginals need not be independent, nor does the argument rely on different favorable target laws at different places. The homomorphism must factor through the *ordinary group quotient*; it would be incorrect to apply an arbitrary rational-prime valuation which does not annihilate that group.

Likewise the every-basis projective height inequality gives simultaneously
\[
 h_{\rm ar}(T(r_i))\le h\log(2W)+\log W
             +{d\over\eta}\sum_{a\in I'}\mu_a h_{\rm ar}(T(r_a)),
 \qquad T\in\mathrm{PGL}_2(\mathbb Q).
\]
These arithmetic statements are uniform over all probes because the basis law was obtained from true ranks and the genuine posterior only. The coefficient \(d/\eta\) can be polynomial in \(N\); no universally cheap separating gauge has been established.