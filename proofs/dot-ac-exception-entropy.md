# Entropy of exceptional ratios in the Shifts walk

The [local template obstruction](dot-ac-local-templates.md) assumes that all relevant junction ratios lie in the same iterated ratio pool. This version permits exceptional ratios and uses their entropy rather than their maximum count or support size. It does not impose a local cover, maximum degree, minimum degree, or global bound on the normalized endpoint pool.

## Statement

Fix \(B>0\), \(0<\eta<4\), \(0\le\varepsilon<2\), and constants \(\lambda,\zeta>0\) with \(2-\eta/2<\lambda<2\) and \(\zeta>0\). For all sufficiently large \(N\) the following is impossible if \(\kappa>0\) is sufficiently small in terms of these constants:

- One shift \(h\ne0\) of an admissible Shifts configuration with \(b\le N^B\) has a selected family of \(M\ge b N^{2-\varepsilon}\) pairs. Use the bipartite graph of their assigned left and right center indices.
- There is a common template \(V\subset\mathbb Q_{>0}\), \(|V|\le N^{4-\eta}\), \(|VV|\le N^\kappa |V|\).
- At each color \(c=L,R\), take a uniformly chosen incoming edge, then a uniformly chosen continuation at its incident vertex of color \(c\). Let \(r\) be the actual departure/arrival ratio. Encode this transition by a symbol \(*\) if \(r\in V^{(2)}/V^{(2)}\), and otherwise by the exact value \(r\). Write \(q_c\) for the symbol law, \(\delta_c=1-q_c(*)\). Suppose, with natural logarithms and entropy in the same units, that
\[
 \varepsilon+\lambda+
 \frac{H(q_L)+H(q_R)}{2\log N}
 -\lambda\frac{\delta_L+\delta_R}{2}\le 2-\zeta. \tag{E}
\]

The entropy condition is measured on the entire selected graph. The \(-\lambda\delta_c\) term credits an exceptional symbol for eliminating one unknown in the eventual counting equation.

## Proof

Choose an even fixed \(\ell\ge4\) with \(\zeta\ell>B+2\). Start from a uniformly chosen first edge \(F\), oriented left to right, and choose a uniformly random continuation at each junction, alternating sides over \(\ell\) steps. Write \(P\) for the full edge sequence, \(L\) for the last edge (its parity determines the orientation), and \(W\) for the encoded word. Each step's kernel on edge indices is block-uniform within the sets of edges at a vertex of the corresponding color; it is doubly stochastic, so every edge marginal is uniform. If \(d(v)\) is the degree at a center-side vertex, then at that junction
\[
 \mathbb E[\log d(v)]=\log M-H(v)\ge\log(M/b).
\]
The conditional probability of choosing a continuation is exactly \(1/d(v)\), so by the entropy chain rule
\[
 H(P\mid F)\ge\ell\log(M/b)\ge(2-\varepsilon)\ell\log N. \tag{1}
\]
Also \(H(L\mid F)\le\log M\), and \(H(W\mid F,L)\le \sum_{i=1}^{\ell}H(q_{c_i})\) by stationarity and subadditivity.

Call a path nondegenerate if at every step the expanded expression for the actual arrival value has no nonempty zero subsum. It starts as one positive term. Multiplying the previous terms by the next ratio and adding the new constant \(\pm h\) rules out at most \(2^i\) ratios at junction \(i\) while the previous expansion is nondegenerate: each nonempty old subsum is nonzero and can cancel the new constant for at most one ratio. All available continuations at a junction have distinct ratios, because actual departure endpoints are globally distinct. Under uniform edges \(\mathbb E[1/d(v)]\) is the number of active vertices of that color divided by \(M\), at most \(b/M\). The unconditional chance of any first degenerate step is therefore \(O_\ell(b/M)=o(1)\). No pruning is needed.

Now fix \(F,L,W\). Let \(j\) be the number of exceptional symbols. Set \(A_s=\prod_{i=s}^{\ell} r_i\) for \(1\le s\le \ell\) and \(A_{\ell+1}=1\). The usual recurrence writes the last arrival as
\[
 w_{\ell+1}=w_1 A_1+\sum_{s=2}^{\ell+1}(-1)^{s-1}h A_s.
\]
At an exceptional position \(s\) the exact ratio \(r_s\) is given by the word, so substitute \(A_s=r_s A_{s+1}\). This groups consecutive summands; each of the remaining \(\ell-j\) nonconstant variable terms is the sum of an entire nonempty group. Its coefficient is nonzero on any admissible nondegenerate pattern, since otherwise that group is a zero subsum of the final expanded arrival. Move the constant group to the right; the resulting right-hand side is fixed and is allowed to be zero. Dividing each retained \(A_s\) by the known product of exceptional ratios at or after \(s\), we have an equation in \(\ell-j\) variables in \(D=V^{(2\ell)}/V^{(2\ell)}\) with fixed nonzero coefficients. Exactly as in the [long-walk Fourier bound](dot-ac-short-relations-long-walks.md), orthogonality and Hölder give at most \((\lambda_t(D)|D|)^{(\ell-j)/2}\) solutions, with \(t=\max(2,\lceil\ell/2\rceil)\). The size of \(V\), Plünnecke–Ruzsa, and [Pálvölgyi–Zhelezov, Theorem 1.3](https://arxiv.org/abs/2003.04648) ensure \((\lambda_t(D)|D|)^{1/2}\le N^\lambda\) when the Fourier error parameter and then \(\kappa\) are sufficiently small; here \(\lambda>2-\eta/2\) and \(\ell\) is fixed. With zero variables the bound is 1. Substitute back to recover all \(A_s\), then the ratios, then all actual departures and edges. Thus there are at most \(N^{\lambda(\ell-j)}\) nondegenerate paths for each fixed \(F,L,W\).

Condition additionally on the Boolean degeneracy flag, costing at most \(\log 2\). A degenerate fiber is bounded by \(M^\ell\) possibilities, and degeneracy contributes only \(o(\log N)\) since \(\ell\) is fixed and \(M\le bN^2\). The nondegenerate contribution is bounded by the unrestricted expectation of the nonnegative \(\lambda(\ell-j)\log N\). Hence
\[
 H(P\mid F,L,W)\le\lambda(\ell-\mathbb E j)\log N+o(\log N).
\]
Since \(\mathbb E j=\sum_i\delta_{c_i}\) and \(\ell\) is even, the entropy chain and (E) bound \(H(P\mid F)\) from above by
\[
 \log M + (2-\varepsilon-\zeta)\ell\log N+o(\log N).
\]
With \(\log M\le(B+2)\log N\) this contradicts (1). \(\square\)

## Consequence for sparse exceptions

On the selected graph the exceptional alphabet has size at most \(|U/U|\le(2bN^2)^2\); no doubling assumption on that alphabet is needed. Thus
\[
 H(q_c)\le \log 2+\delta_c\big((2B+4)\log N+\log4\big).
\]
In particular the obstruction holds if \(\delta_L,\delta_R\le\delta\) and \(\varepsilon+\lambda+(2B+4-\lambda)\delta<2\), with a fixed strict margin. Constantly many exceptions per typical path are not required. The entropy estimate also applies when the exceptional fraction is larger but the distribution of the exceptional ratios is concentrated.

Nothing in the inverse-popularity theorem forces (E) for arbitrary failure witnesses. This is a new way to tolerate exceptions, not an unrestricted proof of Shifts or of the conjecture.