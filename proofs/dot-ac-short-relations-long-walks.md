# Short relations for popular moves and a long-walk obstruction for Shifts

Continuation of [inverse popularity](dot-ac-inverse-popularity.md) and [the three-edge argument](dot-ac-inverse-followups.md). The statements below are unconditional within their hypotheses; unrestricted (AC) is open.

## 1. Short relation inverse for any finite popular-move set

Let \(W\) be a nonempty finite subset of a torsion-free abelian group, \(n=|W|\). Let \(T=\{t_1,\dots,t_d\}\) be nonzero moves distinct up to sign. Write
\[
 \sigma=\frac1n\sum_{i=1}^d |W\cap(W+t_i)|.
\]
If there is no nonzero integer relation \(\sum_i a_i t_i=0\) of total coefficient size \(\sum_i|a_i|\le2k\), for an integer \(k\ge1\), then
\[
 \sigma\le 2(k-1)+(k! n)^{1/k}. \tag{1}
\]
In particular, allowing the popularity of individual moves to vary, a family with no relation of length \(2\max(1,\lceil\log n\rceil)\) has total fractional popularity \(O(1+\log n)\). Here \(\log\) in the choice of \(k\) is natural. This is a finite **bounded relation length** result; it applies even to rational moves of rational rank one where unrestricted linear independence is not useful.

Proof. Join two elements of \(W\) if their difference is one of the directions \(\pm t_i\), and record the direction index on the edge. For each \(i\) its edge count is exactly \(|W\cap(W+t_i)|\), and these edge classes are disjoint. Thus the graph has \(n\sigma\) edges. If \(\sigma>0\), repeatedly remove vertices of current degree strictly smaller than \(\sigma\); deleting all \(n\) vertices would account for strictly fewer than \(n\sigma\) edges, so a nonempty subgraph of minimum degree at least \(\sigma\) remains. Choose an initial vertex there and take walks of length \(k\) without reusing a direction index. At every step at most \(2(k-1)\) incident edges are forbidden, because a direction accounts for at most two neighbors. When \(\sigma>2(k-1)\) this gives at least \((\sigma-2(k-1))^k\) walks. Two of these walks with the same endpoint give a relation of coefficient size at most \(2k\), so their signed direction counts agree. Since no direction is repeated, they have the same set of signed steps. There are at most \(k!\) orders of those steps, each determining the walk from the chosen start. At most \(k!n\) walks can occur, proving (1); the case \(\sigma\le2(k-1)\) is immediate.

**Sparse generators for an entire popular set.** If \(U\) is a finite family of moves each with popularity at least \(p>0\) on \(W\), take a maximal subset of its nonzero sign classes that admits no relation of coefficient size at most \(2k\), and choose one representative from each class. Its size is at most \(p^{-1}(2(k-1)+(k!n)^{1/k})\). Every other move is a rational combination of these generators described by an integer relation of coefficient size at most \(2k\) with nonzero coefficient at that move. This follows by adding the move to the maximal subset; a relation confined to the old subset was excluded. Opposite signs and zero are immediate. For \(n\le N^D,\ p\ge N^{-u}\), the generator count is \(O_k(N^{u+D/k})\). Thus given \(u,D,\epsilon>0\), selecting a fixed \(k>D/\epsilon\) yields generators of cardinality \(O_k(N^{u+\epsilon})\) and fixed relation length, with no bound on heights. The same conclusion applies to mixed witnesses, with sums interpreted in the mixed abelian group. This halves the leading popularity exponent compared with the direct distinct-sums estimate obtained by applying the closed-walk collision lower bound to such a family (which gives a factor \(p^{-2}\) in that cardinality estimate).

It is not legitimate to treat the resulting generators as linearly independent: the assertion forbids only relations up to a fixed length. In particular it does not let us apply the older sparse-coordinate theorem in arbitrary rational bases.

## 2. Arbitrarily many centers: long walks versus a small ambient ratio pool

Fix \(B>0\) and \(0<\eta<4\). For sufficiently small fixed \(\kappa=\kappa(B,\eta)>0\) and all sufficiently large \(N\), the following cannot occur in an admissible Shifts configuration with \(b\le N^B\):
\[
 U\subset V/V,\qquad
 |V|\le N^{4-\eta},\qquad |VV|\le N^\kappa |V|, \tag{2}
\]
where \(U\) is the union of the actually assigned normalized endpoints \(x/c_{j(x)},y/c_{j(y)}\) and \(V\subset\mathbb Q_{>0}\). There is **no** restriction on the number of short-reachable edges, center ranks, or center heights. In particular \(V\) may be a scalar popularity witness, since every move popular on \(V\) belongs to \(V/V\). If the pool \(U\) itself meets the size and doubling conditions, a multiplicative rescaling of \(U\) by a member of \(U\) makes it a suitable \(V\) with \(U\) replaced in the walk bound by the ratios \(U/U\); one can equivalently run the proof directly with \(D=U^{(\ell)}/U^{(\ell)}\) in that case.

Proof. Let \(\ell\ge3\) be a fixed integer with \(\eta\ell/4>B+2\). At one fixed nonzero shift \(h\) prune center-side vertices of degree below \(N^2/4\). At most half the \(bN^2\) edges are removed. Fix one surviving first edge, oriented left to right. There are at least \((N^2/4)^\ell\) alternating walks of \(\ell+1\) edges from it. Repetitions are allowed. At junction \(i\) let \(r_i\) be the ratio of the actual departure to the actual arrival \(w_i\). Both endpoints at the junction have the same assigned center, so \(r_i\in U/U\subset V^{(2)}/V^{(2)}\). Write \(P_j=r_j\cdots r_\ell\) for \(1\le j\le\ell\). Then \(P_j\in D=V^{(2\ell)}/V^{(2\ell)}\), by padding numerator and denominator if needed. The arrival recurrence gives
\[
 w_1P_1+\sum_{j=2}^{\ell}(-1)^{j-1}hP_j
 =w_{\ell+1}-(-1)^\ell h.
\]
At fixed last edge, every coefficient and the right-hand side are fixed, and the coefficients are nonzero. The right-hand side is the actual departure endpoint of that edge and hence positive. Any tuple fixes all ratios and the actual departures, so it fixes the walk. **No nondegeneracy truncation is needed**: we bound even the solutions that do not encode valid walks.

Put \(t=\max(2,\lceil\ell/2\rceil)\). By Fourier orthogonality the number of solutions of the displayed equation in \(D^\ell\) is at most \((\lambda_t(D)|D|)^{\ell/2}\). In this convention \(\lambda_t\) is the supremum of the **squared** \(L^{2t}\) norm of the Fourier sum with coefficients of squared sum \(1\). To see the estimate, clear a common denominator of \(D\) and also clear all rational coefficients and the right-hand side. On the probability torus a nonzero integer dilation of the argument preserves the norm of the Fourier sum, and Hölder with \(\ell\le2t\) bounds the integral. The bound then follows by taking all unnormalized coefficients equal to 1.

Write \(K=|VV|/|V|\), \(K_D=|DD|/|D|\). Plünnecke–Ruzsa gives \(|D|\le K^{4\ell}|V|\) and \(K_D\le K^{8\ell}\), using \(|D|\ge|V|\) by a fixed dilation copy. [Pálvölgyi–Zhelezov, Theorem 1.3](https://arxiv.org/abs/2003.04648), applied to the integer scaling of \(D\) with induced parameter at most \(K_D^2\), gives
\[
 \lambda_t(D)\le C_0 K_D^{C_t(\delta)} |D|^\delta
\]
for each fixed \(\delta>0\) used here (choose the theorem's \(\epsilon\) small in terms of \(t,\delta\)). Use \(\delta=\eta/64\), then choose \(\kappa\) so \(4\ell\kappa\le\eta/8\) and \(8\ell C_t(\delta)\kappa\le\eta/16\). We get \(|D|\le N^{4-7\eta/8}\) and \(\lambda_t(D)\le C_0 N^{\eta/8}\). In particular \((\lambda_t(D)|D|)^{1/2}\le N^{2-\eta/4}\) for large \(N\). There are at most \(bN^2\) possibilities for the last edge. Hence
\[
 (N^2/4)^\ell \le bN^2 N^{(2-\eta/4)\ell},
\]
contradicting the strict choice \(\eta\ell/4>B+2\) for large \(N\). The short-walk argument in the companion note instead bounds each final edge with a much smaller loss but requires the short-reachability restriction. Here longer walks and the small size of \(V\) absorb even \(b=N^B\).

## Limits

Both proofs and their constants were reviewed independently. They give necessary structure of common popular-move witnesses and exclude a particular size/doubling regime of such witnesses. An arbitrary witness from inverse popularity can have much larger support or doubling. No implication that forces (2) from the inverse lemma alone has been shown. There is no Lean verification.