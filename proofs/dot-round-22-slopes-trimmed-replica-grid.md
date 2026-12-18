# Slopes: true conditional replication must be trimmed before amplification

**Scope.** These are original uniform-law reductions and rational counterexamples to a proposed proof strategy. They do not prove unrestricted AC. Fix \(m\ge2,\ N\) rows, \(Q=N^2\) physical points per row, positive rational directions, and actual rational affine rows; all first coordinates, and all second coordinates, are distinct. Write \(\sigma_i=+1\) on the first \(m\) positions and \(-1\) on the second \(m\). All statements are about iid draws from the full uniform law \(U\), or explicitly conditioned replicas of those draws.

## Trim first; then replicate

Let \(R\) denote the independent uniform word of \(2m\) row names, \(B(R)\) the true signed slope-product balance indicator, and \(a(R)\) the conditional probability of the two planar balances on actual points, conditional on \(R\). Thus \(E=E_m(U)=\mathbb E[B a]\). For any predeclared class \(G\) of row words, put \(b_G=\mathbb E[1_G B]\), \(e_G=\mathbb E[1_G B a]\), and \(T_h(G)=\mathbb E[1_G B a^h]\). These correspond to \(h\) conditionally independent true point realizations on the same row word; for \(G\ne\mathrm{all}\) this is a restricted energy, **not** a new iid law on unrestricted labels. Hölder gives
\[
 e_G^h\le b_G^{h-1}T_h(G).
\]
The product factor cannot be dropped if claiming the sharper bound. For \(G=\mathrm{all}\), \(T_h\) is exactly the mixed energy of the one iid record consisting of a row and \(h\) independent actual points of that row; its number of recorded product components need only be one.

Here is a version that survives rare packets. In an arbitrary preselected order of the \(2m\) row names, before seeing each next name allow a menu on at most \(N^{1-\gamma}\) rows, computed from earlier names and independent random bits; \(0<\gamma\le1\) fixed. The unconditional probability of at least \(t\) hits is \(\le\binom{2m}t N^{-\gamma t}\): for specified hit positions use iterated conditional probabilities, leaving all unprescribed positions free. Fix the bits beforehand, or integrate them. Take \(G\) to avoid \(t\) hits in any one of a fixed finite collection of these protocols (with their own orders, thresholds and exponents). If all \(\gamma t>2\rho m+\epsilon\), then under hypothetical failure \(E\ge N^{-2\rho m}\), the original collision word lies in \(G\) with probability \(1-O_m(N^{-\epsilon})\). Since \(b_G\le1/N\) by fixing the other \(2m-1\) independent row names, we get, for each fixed \(h\),
\[
 T_h(G)\ \ge\ (1-O_m(N^{-\epsilon}))^h N^{h-1} E^h. \tag{1}
\]
This holds simultaneously for the collection; high powers of the **untrimmed** energy alone give no control in this direction on a specified trimmed class.

On the same original conditional collision law, except on probability \(N^{-\delta}\), one also has \(a(R)\ge EN^{1-\delta}\) (multiply the threshold by \(\mathbb P(B)\le1/N\) before dividing by \(E\)). Given this \(R\), the actual solution set \(F_R\subset\prod_i X_{r_i}\) of abscissa tuples has size \(Q^{2m}a(R)\), where the two equations use the original intercepts. For \(l\) independent draws uniform on \(F_R\), the probability that the samples fail affine independence is at most \(\sum_{j=2}^l Q^{j-2}/|F_R|\): each previous affine span projects injectively onto at most \(j-2\) coordinate positions, so contains at most \(Q^{j-2}\) tuples of this genuine grid. In particular with any integer \(l\) satisfying \(l-2<2m+(1-\delta-2\rho m)/2\), the rank loss probability tends to zero (if \(E\ge N^{-2\rho m}\)). Thus dense replicas spanning a large actual physical solution flat can be chosen on the SAME unpredictable true-product-balanced word. This furnishes no independence of the *slopes* from this flat and no low-height coefficients in its equations.

## A high-rank family that defeats the untrimmed amplification

We construct a failure of the *upper bound strategy* \(b_\mathrm{all}^{1-1/h}T_h(\mathrm{all})^{1/h}\), not a failure of \(E_m(U)\). Even the variant excluding repeated physical row names has the same obstruction for the replicated energy. In the example \(E_m(U)\ll_m N^{-m}\). The root loss is the issue: very atypical row words can dominate \(T_h\).

Take an even integer \(k\ge2,\ 2m=k^2\), an arbitrarily large sequence of fixed moments. There is one role for each \((i,j)\in\{0,\ldots,k-1\}^2\), with checkerboard signs \((-1)^{i+j}\); each vertex has the same number of incident signs of either kind. Set \(K=2^d,\ N=k^2K\), \(Q=N^2\). Choose \(K\) scale values \(\lambda_s\) to be all squarefree products of subsets of \(d\) distinct odd primes, one value per \(s=1,\ldots,K\). Put \(T=2^L\), with \(L\) arbitrarily large (in particular beyond any prescribed function of \(N\)) and \(T>4mQ(\max_s\lambda_s)^2\). Use slopes
\[
 r_{s,i,j}=\lambda_s T^{ki-j}.
\]
All \(ki-j\) in the role grid are different, so \(v_2\) determines the role, then the actual slope determines \(s\). Each role carries a translated copy of the full multiplicative cube. Every subset of at least \(N^\eta\) row names has affine multiplicative rank at least \(\eta\log_2N-O_m(1)\): one role retains at least \(N^\eta/k^2\) distinct cube vertices, and an affine rank-\(a\) subspace contains at most \(2^a\) Boolean vertices by coordinate projection. Thus just removing polynomial-size, sublogarithmic-rank slices would not discard this family. The scalar moment satisfies
\[
 b_{\rm all}\ge (k^2)^{-2m}\,[4^{-m}\tbinom{2m}m]^d
      \gg_m N^{-\alpha_m},\qquad
 \alpha_m=\log_2(4^m/\tbinom{2m}m)=\tfrac12\log_2m+O(1).
\]
Take all \(2m\) independent records in one fixed role and use exact coordinate-wise equality of two iid binomial counts. No external sum-product theorem is used.

For each row use \(u=1,\ldots,Q\) and actual points
\[
 x=D_1 B^s+D_2 z_{ij}+T^j u,\qquad
 y=D_3(k^2s+z_{ij})+\lambda_s T^{ki}u,\qquad z_{ij}=ki+j.
\]
Use any integer \(B>2m\). Choose \(D_2>4mQT^{k-1}\), \(D_1>4m(D_2 k^2+QT^{k-1})\), and \(D_3>4mQ(\max_s\lambda_s)T^{k(k-1)}\). These separate all input and output coordinates. Equality of two \(m\)-sums of \(x\)'s forces equality of the sums of \(B^s\): the lower terms cannot create the needed gap, so base expansion recovers the unordered scale names with multiplicities. The actual row slope is exactly \(r_{s,i,j}\); intercepts are translations already allowed in the original problem. The original full uniform law therefore has \(E_m(U)\le m!K^{-m}\). This does not rely on an auxiliary law on differences.

Nevertheless, for each \(s\), use all \(k^2\) different rows of this scale, in a fixed order of the roles on their prescribed signs. This class has iid row probability \(K N^{-2m}\gg_m N^{1-2m}\). Product equality is exact because each column and each row has equal signed counts; the offsets also balance exactly (the tag \(ki+j\) is a sum of row/column terms). For any two roles in this word the ratio has absolute real logarithm at least \(\log T\) and absolute \(2\)-valuation at least \(L\), hence rational height at least \(T\). The offending tuples thus survive deleting every repeated row name and even demanding pairwise real and 2-adic separation exceeding arbitrarily prescribed cutoffs.

The remaining two planar equations hold exactly when the signed sums of the \(u\)'s at every grid column and at every grid row vanish. Indeed the column coefficients are \(T^j\), the row coefficients are \(\lambda_s T^{ki}\), and \(T>4mQ\) excludes a carry by reducing at the first nonzero coefficient. These integer equations have rank \(2k-1\): the signed column-incidence matrix of the connected complete bipartite graph has that rank, by one bipartition dependence and spanning-tree leaf elimination. Thus
\[
 a(R)\asymp_m Q^{-(2k-1)}
\]
on each such word. The upper estimate fixes the coordinates complementary to a pivot minor. For the lower, start at all \(u\)'s equal to \(\lfloor Q/2\rfloor\) (both signs have equal marginals), choose a fixed integer basis of the rational nullspace, and add independent integer multiples of each basis vector of magnitude \(\le c_m Q\). Choosing \(c_m>0\) small keeps all coordinates inside the original interval and supplies \(\gg_m Q^{k^2-(2k-1)}\) distinct solutions.

It follows on this class alone that \(T_h(\mathrm{all})\gg_{m,h} N^{1-2m}Q^{-h(2k-1)}\), also for the restricted replica sum keeping only distinct, separated words. Consequently the **untrimmed** Hölder right-hand side after taking its \(h\)th root cannot be smaller than
\[
 c_{m,h} N^{-\,2(2k-1)-(1-1/h)\alpha_m-(2m-1)/h}. \tag{2}
\]
The exponent in (2) is \(O(\sqrt m+\log m)+2m/h\). For any choice \(h(m)\to\infty\), or any fixed \(h>1/\rho\), at all sufficiently large moments on this sequence it is below \(2\rho m\). Thus even a *sharp* untrimmed tensor energy bound put through this Hölder transport cannot prove the desired estimate by that choice. This example does not bar small fixed replica orders. The same obstruction in fact holds for the restricted Hölder right-hand side keeping only all-distinct rows of pairwise absolute real log distance at least \(\tfrac12\log T\) and absolute 2-adic valuation difference at least \(L\). To bound its own product mass from below, prescribe all distinct checkerboard roles exactly as before, but now let all the scale indices be independent. Their products balance with the same cube probability \([4^{-m}\binom{2m}m]^d\), because the role exponents balance identically and the scale values are odd. The prescribed roles ensure the 2-depth separation. The real ratio between two different roles is at least \(T/\max_s\lambda_s>\sqrt T\) or at most its reciprocal, uniformly in the chosen independent scales. The fixed-role event has probability \((k^2)^{-2m}\), so the explicit lower bound on \(b_{\rm all}\) above also lower-bounds this restricted product mass. Its replica sum retains the common-scale packets, establishing (2) for this particular trimmed class too.

A very small predictable menu DOES eliminate these particular packets: after the first row reveals \(s\), all the other rows in the packet belong to its \(k^2\)-element role set. This explains why (1) retains information absent from (2). In an arbitrary input we have not bounded the replicated energy on the trimmed unpredictable class. That step, not the formal existence of many independent physical copies or high-rank same-word solutions, is still open. No unrestricted proof, Lean check, branch change or external complete theorem is claimed.
