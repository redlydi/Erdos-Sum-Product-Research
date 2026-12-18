# Common logarithmic additive-defect rank on disjoint Slopes dictionaries

**PROVEN necessary condition at an unrestricted failed fixed moment.** This is a weighted strengthening of [the relative defect subgroup](dot-round-23-slopes-relative-defect-subgroup.md): not only must actual nonformal additive packets exist, but the ratio groups of MANY disjoint palettes necessarily have a common subgroup of logarithmically growing rank. This is not a full Slopes proof.

Throughout \(m\ge2\) is fixed before \(N\to\infty\), \(H=N^2\), \(C=2m-1\), \(\rho=1/300000\), and \(U\) is uniform on the original \(N^3\) physical records. Suppose \(E_m(U)\ge N^{-2\rho m}\). Norms below are Fourier \(L^{2m}\) on probability Haar in the mixed abelian group. We use \(\|\hat U\|_{2m}=E_m(U)^{1/(2m)}\).

## 1. One common residual and the actual ratio groups

Peel disjoint physical \(B_m\) groups of exactly \(K=\lceil16(m!)^{1/m}N^{2\rho}\rceil\) labels until no such group remains. The norm of their uniform original submeasure is at most \((m!)^{1/(2m)}K^{-1/2}\le N^{-\rho}/4\), by Minkowski and the permutation count on every group. The residual norm is at least \(3N^{-\rho}/4\). Remove its rows with fewer than \(Q_0=N^{2-2\rho}\) records, costing total original mass at most \(N^{-2\rho}\) and therefore \(o(N^{-\rho})\) norm. Denote the retained unnormalized original submeasure by \(\mu_*\), so \(\|\widehat{\mu_*}\|_{2m}\ge N^{-\rho}/2\) for large \(N\). Every occupied row has at least \(Q_0\) genuine records. No assertion that its normalized law is itself a failure at the identical threshold is needed.

Let \(P\) be a maximal physical \(B_m\) palette on the retained labels; \(s=|P|<K\). The maximal conflict gives a short exact mixed word for each record, with denominator \(k\le m\) and numerator norm \(\le2m-1\), as in XXI–XXII. The [XXII thinning theorem](dot-round-22-slopes-disjoint-thinned-directions.md) partitions this same palette into \(J\gg_m Q_0^{1/(2m-1)}/\log N\) disjoint blocks, each of size \(b_j=O_m(s/J+\log N)\). For each occupied row and block one actual nonvertical secant word \(w_i\in\mathbb Z^{b_j}\) of bounded norm gives the physical ratio \(r_i=Y(w_i)/X(w_i)\), with \(X(w_i)\ne0\). Fix one such choice for each row and block. Neither the word nor its endpoints need agree between blocks.

Write \(\Gamma=\langle r_i:\ i\text{ occupied in }\mu_*\rangle\subset\mathbb Q_{>0}\), a finitely generated free abelian group in full rational prime-exponent coordinates. For each block form \(M_i=(-r_i w_i^T,w_i^T)\) as rows of a matrix \(M\). Let \(h=\operatorname{rank}M\) over \(\mathbb Q\). Expand every \((h+1)\)-minor (if there are none the condition below is vacuous). Collect equal positive numerical products of distinct slope names, with their signed integer coefficients; discard zero coefficients. Each nonempty exact zero sum splits into disjoint minimal zero packets (choose any such splitting, fix it). Generate \(H_j\) by all ratios \(z/z'\) of products in the same packet, then saturate within \(\Gamma\): include \(g\in\Gamma\) whenever \(g^k\) is in the generated subgroup for some positive integer \(k\). Empty collected sums require no generators. These are ratios from actual additive dependences, not ratios manufactured by uncancelled multiplicative tautologies.

For completeness every occupied slope lies in at most \(b_j^2\) distinct cosets of \(H_j\). Pick a homomorphism \(\lambda:\Gamma/H_j\to\mathbb Z\) separating the finitely many distinct cosets, possible because saturation makes the quotient torsion-free; compose with the quotient map. Make \(r_i(t)=r_i t^{\lambda(r_i)}\) over \(\mathbb Q((t))\). Each collected zero packet in each rank-\((h+1)\) minor has one common \(\lambda\) weight, so every such minor still vanishes. An actual nonzero rank-\(h\) minor stays nonzero as its specialization at \(t=1\) is nonzero. Thus rank remains exactly \(h\) (the empty-minor case poses no problem). For each guard row \(g_i=(w_i^T,0)\), appending it increases rank at \(t=1\) by one since the actual physical kernel vector satisfies the guard. The corresponding nonzero augmented minor survives, so the guard is not identically zero on the deformed kernel. A finite union of proper linear subspaces does not fill a vector space over the infinite field \(\mathbb Q((t))\); choose one deformed kernel vector satisfying all guards. Its two linear maps on rational word coefficients each span at most \(b_j\) distinct finite Laurent orders (elements of distinct orders are linearly independent over the constant field \(\mathbb Q\)). The slope orders \(\lambda(r_i)\) are pairwise differences of these levels, hence at most \(b_j^2\). This proves the claimed coset count, including the case of repeated slopes in different physical records, since only occupied row names were used.

## 2. A weighted low-rank coset bound on the ORIGINAL submeasure

Let a submeasure \(\mu\) of the original uniform law consist of any collections of actual retained records on some rows, with every nonempty row of this submeasure having \(q_r\ge Q_0\) points. Suppose the slopes lie in \(L\) cosets of a saturated rank-\(r\) subgroup \(H'\) of \(\Gamma\) (or any subgroup whose rational valuation span has dimension \(r\)). Then
$$
 \|\widehat\mu\|_{2m}
 \ \le Q_0^{-1/2}
    + C^{r/2} Q_0^{-1/(4m)} (L/N)^\theta,\qquad
 \theta={1\over4}+{1\over4m}.                                      \tag{1}
$$
This is deliberately not a bound for uniformly selected row names after discarding an arbitrary fraction of each row. It preserves the original physical-record weights.

Proof: fix one occupied coset of original mass \(\alpha>0\), normalize its physical submeasure to a probability \(V\), and write \(\nu\) for its row marginal with weights \(w_i\), \(w_{\max}=\max_i w_i\le1/(N\alpha)\) since at most \(N^2\) physical records occupy any row. Take a secant law \(D\) by choosing one row with marginal \(\nu\), then two independent uniformly chosen points on that very retained row, recording \((x-x',r(x-x'),r)\). At a fixed signed row list the true product indicator is \(b\in\{0,1\}\) and the original planar collision probability is \(a\). By Cauchy and independent conditional copies of the physical points,
$$ E_m(V)^2\le E_m(\nu)\,E_m(D). $$
Both original planar collisions imply the signed difference collision, with the same product. The zero-difference portion \(D_0\) has row masses \(w_i/q_i\le w_i/Q_0\). Positivity in the collision expansion implies \(\|\widehat D_0\|_{2m}\le Q_0^{-1} E_m(\nu)^{1/(2m)}\).

On \(D_+=D-D_0\), choose at most \(r\) pivot rational prime coordinates injecting the difference valuation span of the coset. The two additive depths \(v_p(x-x')\) and \(v_p(r(x-x'))\) at each such prime determine every pivot coordinate of the slope and hence its full numeric value within the coset. By the [XXI prime-shell martingale bound](dot-round-21-slopes-sparse-prediction.md) the squared norm of \(D_+\) is bounded by \(C^{2r}\) times the sum of the squared norms of the resulting leaves. Each leaf \(D_l\) has mass \(u_l\le w_{\max}\) and largest atom at most \(w_{\max}/Q_0\): on a fixed row a first point and its difference specify at most one second point. Freezing all but one draw gives \(E_m(D_l)\le (w_{\max}/Q_0)u_l^{2m-1}\), valid for unnormalized weights. Thus
$$
 \sum_l\|\widehat D_l\|_{2m}^2\le
 (w_{\max}/Q_0)^{1/m}\sum_l u_l^{2-1/m}
 \le w_{\max}Q_0^{-1/m}.
$$
The final sum uses \(\sum_lu_l\le1\); no independent primes assumption. Since \(E_m(\nu)\le w_{\max}\) by freezing one slope, the two-copy inequality and Minkowski now give
$$
 \|\widehat V\|_{2m}
 \le Q_0^{-1/2}+C^{r/2}Q_0^{-1/(4m)}w_{\max}^{\theta}.
$$
Multiply by \(\alpha\) and sum over occupied cosets. \(\sum\alpha\le1\) and \(\sum\alpha^{1-\theta}\le L^\theta\) by Hölder. This proves (1).

## 3. Shared defect rank, not just individual rank

Fix ANY \(t\) distinct palette blocks, \(t\) independent of \(N\), and let \(H_*=\bigcap_{j=1}^t H_j\). It is saturated in \(\Gamma\). Distinct cosets of \(H_*\) inject into the product of the quotient cosets for the individual \(H_j\), so the occupied slopes of the very same \(\mu_*\) lie in at most \(L_*=\prod_{j=1}^t b_j^2\) cosets. This is a deterministic statement, not an independence assumption about the choices of witnesses. In particular with just \(b_j\le K=O_m(N^{2\rho})\), \(\log_N L_*\le4t\rho+o(1)\). A slightly better bound follows from the actual thinned block sizes.

Apply (1) with \(r_*=\operatorname{rank}H_*\) and \(Q_0=N^{2-2\rho}\) to the unchanged \(\mu_*\), whose norm is at least \(N^{-\rho}/2\). The \(Q_0^{-1/2}\) term is negligible, so for every fixed \(t\le1/(8\rho)\)
$$
 {r_*\over\log N}\ \ge\
 {2\{(1-4t\rho)\theta+(2-2\rho)/(4m)-\rho\}\over \log(2m-1)}
       -o_m(1).                                                      \tag{2}
$$
In particular this is a positive logarithmic lower bound, uniform over the chosen \(t\) blocks and the arbitrary choices of zero-sum packet partitions used to define their groups. This is substantially stronger than deducing just a constant number of independent exceptional ratios from separate prime-level counts. Large common rank is imposed by the weighted true mixed law and inherited residual, not by freely choosing a different subconfiguration for each block.

**Open boundary:** (2) is not a rank lower bound for the intersection of ALL polynomially many blocks; the coset cost \(\prod b_j^2\) can be huge when \(t\) grows with \(N\). Nor does it assert that witness ratios from distinct blocks are independent. High-rank families of actual nondegenerate additive relations in rationals are possible. What is required for full Slopes is an upper bound or a new contradiction for this common exceptional rank from the actual short neutral dictionaries, or a mechanism to reduce the required rank on the same collision-weighted residual. No independent full proof or Lean claim.
