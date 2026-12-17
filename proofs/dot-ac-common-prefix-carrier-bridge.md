# Common prefix: a carrier bridge and a tensor bottleneck

The [checked common-prefix inverse](dot-ac-slopes-weighted-projected-prefix.md) fixes earlier lines before extracting many current directions. This note identifies a sufficient model on those earlier paired generators, and a distinct rank constraint in a full shared-digit table. Neither hypothesis is automatic from low relative rank.

## 1. A common model only on the prefix steps suffices

Fix \(m,\rho\) and a weighted indexed Slopes setup as in the common-prefix inverse, with slope min-entropy exponent \(\beta>3\rho\) and projected point exponent \(\eta_I>\rho\). Suppose every possible ordered earlier prefix of at most \(2m-1\) selected lines has the following model. All its paired physical step coordinates \(g_{r,j}\) and \(r g_{r,j}\) are evaluations, in one common tuple \(t\in\mathbb Q^n\) with \(n\) fixed, of numerators of degree at most \(D\) and integer norms at most \(B_0\) over a single shared nonvanishing denominator. The model may depend on the prefix. With \(d\) index dimensions per line and index bound \(H\), assume
\[
  D^n\bigl(D+\log(2B_0)+\log(2Hd)\bigr)=O(\log N).
\]
No model of the intercepts or of all the points across all lines at once is required.

If the original weighted law has small additive energy it already gives (AC). Otherwise apply common-prefix extraction with \(2\rho<\beta'<\beta-\rho\) and \(0<\eta'<\eta_I-\rho\). Keep at least \(N^{\beta'}\) current slopes. For each such \(r\), choose one actual nonzero difference vector \((w,rw)\) from its successful continuation. Subtracting the base collision expresses it as a bounded integer combination of paired step vectors of the **fixed earlier prefix**. Its coefficients have magnitude at most \(2H\), with at most \(2md\) terms. The common denominator of the prefix model cancels in
\[
 r=\frac{\sum_j a_j P_j^{(y)}(t)}{\sum_j a_j P_j^{(x)}(t)}.
\]
The evaluated denominator is nonzero because \(w\ne0\); the degree is unchanged, and the coefficient norm is \(O_m(HdB_0)\). Hence all these slopes lie on the single [fixed-parameter growing-degree carrier](dot-ac-fixed-parameter-growing-degree.md), whose multiplicative energy for a uniform law is \(N^{o(1)}|U|^{-m}\). Lift that new law to actual labels to prove (AC).

This does not require bounding the individual compressed ranks \(p_r\) of the current lines. It does require a single parameter tuple and a shared denominator on the actual prefix; unrelated models on individual lines cannot be plugged in without rechecking the joint degree budget. Indeed concatenating unrelated parameter lists can render a growing-degree budget vacuous for rich fibers. The [powers-of-two obstruction](dot-ac-slopes-weighted-projected-prefix.md#3-exact-obstruction-to-deriving-a-common-slope-carrier-from-rank-alone) shows why even rank one on the current lines does not force the above common slope carrier.

## 2. A full shared-digit tensor table cannot have arbitrarily many directions

Let \(S\) be \(M\) slopes. Suppose their common physical transport prefix consists of \(J\) generators with integer index bound \(H_0\), meaning every vector of the form \(r w_\ell\) for \(r\in S\) and \(1\le\ell\le p\) is representable as an integer combination of those generators with coefficients of magnitude at most \(H_0\). Suppose the \(M^p\) numbers
\[
 \sum_{\ell=1}^p r_\ell w_\ell,\qquad (r_1,\ldots,r_p)\in S^p,
\]
are all distinct. For instance this can hold in a faithful formal tensor model where the local digit directions are independent and evaluation does not identify these sums. These \(p\)-fold sums lie in the prefix progression with index bounds \(pH_0\), so
\[
 M^p\le (2pH_0+1)^J.
\]
More generally, if their largest multiplicity is \(M^{(1-\sigma)p}\) or less, then \(M^{\sigma p}\le(2pH_0+1)^J\). In particular \(M\ge N^\beta,\ J=O(\log N)\) and fixed \(\sigma>0\) force \(p=O_{\beta,\sigma}(\log(2H_0))\) with a constant also depending on the bound on \(J/\log N\). For a binary prefix \(H_0=1\) this gives a genuinely bounded dimension, not just small relative rank.

The same estimate applies to an incomplete table if the \(\ell\)-th digit is transported on its own \(S_\ell\) and the product of those cardinalities, rather than \(M^p\), is used. There is also a dual bound allowing unrelated local spaces, in a faithful formal tensor model. Suppose the slope coefficient vectors \(u_r\) span rank \(k\); for each line there are at least \(N^\eta\) vectors \(w\) in its own local set \(W_r\) whose tensors \(u_r\otimes w\) are transported by the common prefix. Choose \(k\) independent \(u_r\)'s. Their tensor subspaces are a direct sum regardless of how the \(W_r\)'s differ, so picking one element per line gives at least \(N^{\eta k}\) distinct formal sums. If those sums remain distinct numerically, the same count \(N^{\eta k}\le(2kH_0+1)^J\) forces \(k=O(\log(2H_0))\) for \(J=O(\log N)\). Thus in this version it is the slope coefficient span that must be small. Numerical injectivity here concerns sums over \(k\) lines, not merely a fixed collision moment.

The full shared table and its summed-product injectivity are essential extra hypotheses. Astra's extracted point differences vary with the destination line; numerical rational dependencies can also lower the number of sums. The inequality is a quantitative obstruction to having both a short binary prefix and a rich faithful shared-digit table, not a way to infer those hypotheses from arbitrary rational input.
