# Local normalization for Shifts: a common template without a small total pool

This extends [the long-walk obstruction](dot-ac-short-relations-long-walks.md). There is no upper bound on the size of the **combined** normalized endpoint pool. The size restriction is on a common template used for local ratios. The unrestricted collision problem remains open.

## 1. A local template theorem

Fix \(B>0\), \(0<\eta<4\), and \(\varepsilon,\gamma\ge0\) with \(\varepsilon+\gamma<\eta/2\). For all sufficiently large \(N\), the following cannot occur in a Shifts configuration with \(b\le N^B\), provided \(\kappa=\kappa(B,\eta,\varepsilon,\gamma)>0\) is sufficiently small:

* at one nonzero shift \(h\) there is a selected subfamily of \(M\ge b N^{2-\varepsilon}\) pairs;
* there is one template \(V\subset\mathbb Q_{>0}\), \(|V|\le N^{4-\eta}\), \(|VV|\le N^\kappa|V|\);
* at each center-side vertex, the normalized endpoints of the selected pairs incident there can be covered by at most \(N^\gamma\) multiplicative translates of \(V/V\).

The translates may depend arbitrarily on the center, the side, and the vertex. No bound on heights, group rank, original center values, or overlap between translates is assumed.

**Proof.** Give each normalized endpoint a fixed eligible translate at its vertex. Split each center-side vertex into its assigned translates. There are at most \(2bN^\gamma\) split vertices; trim vertices of current degree below \(M/(4bN^\gamma)\). At most half the selected edges are removed, leaving a nonempty graph of minimum degree at least \(N^{2-\varepsilon-\gamma}/4\). At each junction of an alternating walk, two raw endpoints have the same original center and the same assigned multiplicative translate. Their ratio therefore lies in \(V^{(2)}/V^{(2)}\), since both scalar factors cancel. Rights to use an edge and its split vertices are fixed by the endpoint assignments, and global endpoint disjointness still holds.

Choose a fixed \(\tau\) with \(\varepsilon+\gamma<\tau<\eta/2\) and fixed \(\ell\ge3\) with \((\tau-\varepsilon-\gamma)\ell>B+2\). From one surviving first edge there are at least \((N^{2-\varepsilon-\gamma}/4)^\ell\) alternating walks of \(\ell+1\) edges. The proof of the companion long-walk theorem applies to each fixed last edge: the \(\ell\) cumulative ratios lie in \(D=V^{(2\ell)}/V^{(2\ell)}\) and satisfy the same linear equation in \(\ell\) variables, with nonzero fixed coefficients. The tuple uniquely determines the walk. The Fourier solution bound is \((\lambda_t(D)|D|)^{\ell/2}\) with \(t=\max(2,\lceil\ell/2\rceil)\). By Plünnecke–Ruzsa, if \(K=|VV|/|V|\), then \(|D|\le K^{4\ell}|V|\) and \(|DD|/|D|\le K^{8\ell}\). [Pálvölgyi–Zhelezov, Theorem 1.3](https://arxiv.org/abs/2003.04648) gives \(\lambda_t(D)\ll_{t,\delta} (|DD|/|D|)^{C_t(\delta)} |D|^\delta\) for any sufficiently small fixed \(\delta>0\), by scaling to integers. With \(\ell,\tau\) fixed, first choose \(\delta\) and then \(\kappa\) small enough so that \((\lambda_t(D)|D|)^{1/2}\le N^{2-\tau}\) for large \(N\); this is possible since the exponent from \(|V|^{1/2}\) is \(2-\eta/2<2-\tau\). There are at most \(bN^2\) terminal raw edges regardless of splitting. The resulting bound is
\[
 (N^{2-\varepsilon-\gamma}/4)^\ell
 \le bN^2 N^{(2-\tau)\ell},
\]
contrary to the strict choice of \(\ell\). \(\square\)

## 2. More general input: only an iterated ratio set and its induced growth

The method above actually needs only a common junction ratio set \(R\) after splitting. For the chosen fixed \(\ell\) replace \(D\) by \(R^{(\ell)}\) (adjoin \(1\) to \(R\) if useful). A sufficient analytic hypothesis is
\[
 |D|\le N^{4-\eta},\qquad \beta_\times(D)\le N^{\kappa'},
\]
with \(\kappa'\) sufficiently small, where \(\beta_\times\) is the induced tripling parameter in Pálvölgyi–Zhelezov, computed after scaling \(D\) to integers. The theorem gives \(\lambda_t(D)\ll_{t,\delta}\beta_\times(D)^{C_t(\delta)} |D|^\delta\); the very same comparison proves the contradiction. In particular a template need not have low ordinary doubling if the specific cumulative ratio set admits such small induced growth. This is an additional hypothesis, not a consequence of the inverse popularity lemma.

## 3. Popularity compresses a ratio cover, but not its doubling

If each of \(M_0\ge1\) distinct positive ratios \(u\) is \(p\)-popular on \(W\subset\mathbb Q_{>0}\), \(n=|W|\), then there exists \(V\subseteq W\) with
\[
 \{u\}\subset V/V,\qquad
 |V|=O(\min(n,\sqrt{n(1+\log M_0)/p})).
\]
For \(u\ne1\), the graph on \(W\) formed by pairs \(w,uw\) has at least \(pn\) edges and maximum degree at most two. Greedy matching retains at least \(pn/3\) edges. Sample each element independently with probability \(q=\min(1,\sqrt{C(1+\log M_0)/(pn)})\) for a sufficiently large absolute constant \(C\). When \(q<1\), missing the matching for any one ratio has probability at most \(\exp(-q^2 pn/3)\). A union bound and Markov's inequality for \(|V|\) show that a sample of size \(O(qn)\) realizes every ratio; the ratio \(1\) only needs a nonempty sample (if it is the only ratio, take a singleton). When \(q=1\), use \(V=W\). This gives a size-only compression. It is not legitimate to infer that \(|VV|/|V|\) is small: subsets of a multiplicative progression can have almost quadratic doubling. Consequently this compression does not unconditionally supply the local template required in §1.

The local theorem was checked independently. What remains is to force an appropriate ratio template or a different walk bound in arbitrary failure witnesses.