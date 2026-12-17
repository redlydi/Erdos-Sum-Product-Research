# Valuation inversion from a dense graph of small signed sums

**PROVEN.** A small signed sum image along a dense bipartite graph gives valuation codes for products along that graph, or even along a different sufficiently dense graph on the same active vertices. This is a restricted-pair extension of the [asymmetric inverse theorem](asymmetric-valuation-inverse.md); it is not an unconditional exponent-two result. Not Lean-verified or peer-reviewed. All logarithms are base two.

Let \(G_0\subseteq A_0\times B_0\) have density \(\rho>0\), where \(A_0,B_0\subset\mathbb Q_{>0}\) are finite. Iteratively remove vertices of degrees less than \(\rho |B_0|/4\) and \(\rho |A_0|/4\) on the respective sides; at most \(|G_0|/2\) edges are removed. Write \(G\subseteq A\times B\) for the resulting graph and \(N=\log(|A||B|)\). In particular all degrees into the opposite side are at least a \(\rho/4\) fraction of its active size. Fix a sign and suppose
\[
 |\{x\pm y:(x,y)\in G_0\}|\le 2^{(1-\delta) N},\qquad 0<\delta<1.
\]
Let \(H\subseteq A\times B\) be any nonempty product graph such that each of its active right vertices \(y\) has at least \(\sigma |A|\) neighbors, with \(0<\sigma\le1\). This allows \(H=G\) (\(\sigma=\rho/4\)) or \(H=A\times B\) (\(\sigma=1\)). Assume for definiteness
\[
 \log(4/\rho)+\log(1/\sigma)\le \delta N/64.
 \tag{1}
\]
For uniform \((X',Y')\in H\), \(Z=X'Y'\), there are subprobabilities \(w_p(z,\cdot)\) such that, for every prime \(p\) and every active \(y\) of \(H\),
\[
 \mathbb E[-\log w_p(Z,v_p(y))\mid Y'=y]
 \ \le\ \log(2+N)+O\big(1/\delta+\log(4/\rho)+\log(1/\sigma)\big).
 \tag{2}
\]
Thus if a valuation query tree of \(Y'\) has expected length \(r\) on the right marginal of \(H\), and leaves \(J\) bits of entropy about \(Y'\), then
\[
 \log|\{xy:(x,y)\in H\}|
 \ \ge\ \log|H|-J-r\big[\log(2+N)+O(1/\delta+\log(4/\rho)+\log(1/\sigma))\big].
 \tag{3}
\]
For integer vertices the same estimate holds with \(r=\mathbb E\omega(Y')\), \(J\) replaced by \(\mathbb E|\operatorname{supp}(X'Y')\cap P_B|\), where \(P_B\) is the union of prime supports of \(B\). For the latter simply encode the support mask inside the indicated product support, then the exponents on the mask. For example, on a graph of density \(n^{-o(1)}\) within two sets of size \(n\), any fixed signed-sum deficit forces \(n^{2-o(1)}\) edge products if
\[
 \max_{a\in A_0\cup B_0}\omega(a)
   =o\!\left(\frac{\log n}{\log\log n+\log(1/\rho)}\right).
\]
Here \(H=G\), \(|G|\ge\rho n^2/2\), and \(N=2\log n-o(\log n)\); almost-quadratic density is needed, but no complete bipartite subgraph is required.

## Graph digit coding

Clear a common denominator for the additive graph. Below \(X,Y\) without primes denote independent uniform reference variables on \(A,B\). For a prime \(p\) use base-\(p\) digits (least significant first); truncate beyond a level distinguishing all the finite supports in use. Set \(e_j^X=H(X_j\mid X_{<j})\), and similarly \(e_j^Y\), under the reference laws. Then \(\sum_j(e_j^X+e_j^Y)=N\). Write \(a,b\) for the reference next-digit entropies at the observed prefixes, \(\alpha,\beta\) for the probabilities of departing from their reference modes. The reference prefix laws are independent. If the observed ordered pair is a uniform edge of any graph \(K\subseteq A\times B\) of density \(\eta\), the expectation of any nonnegative cost on the pair is at most \(\eta^{-1}\) times its reference expectation.

Given the signed sum, decode digits of the two operands in increasing order; both prefixes are known at each step, hence the carry or borrow is known. Each subprobability rule described below, applied along this decoding tree, is a subprobability on preimages of the given sum. Conditional cross-entropy therefore bounds the conditional entropy of the edge by its mean codelength.

* On \(S=\{j:e_j^X\ge\lambda\}\) code the first digit using its reference next-digit law. The other digit is then determined. This charges its actual reference surprisal.
* Off \(S\), if \(\max(a,b)>\tau\), use the reference law of whichever digit has smaller conditional entropy. The reference expected cost is at most \(2 e_j^Xe_j^Y/\tau\): bound \(\min(a,b)\mathbf 1_{\max(a,b)>\tau}\) by \(a\mathbf1_{b>\tau}+b\mathbf1_{a>\tau}\), then use independence and Markov. The total graph cost for these positions is at most \(2\lambda N/(\tau\eta)\).
* Otherwise \(a,b\le\tau<1/4\). First use a Bernoulli reference of parameter \(\alpha\beta\) to record whether both digits leave their modes. If both do, code \(X_j\) using its reference law conditioned on leaving the mode; its expected reference cost, including the probability of the branch, is at most \(\beta a\le\tau a\). The flag's expected reference cost is \(h_2(\alpha\beta)\le C ab\): use \(\alpha\le a\), \(\beta\le b\), and \(h_2(\alpha\beta)\le\beta h_2(\alpha)+\alpha h_2(\beta)+2\alpha\beta\). The conditional nonmodal digit cost is likewise at most \(ab\). Independence of the reference prefixes gives a total reference cost \(O(\lambda N)\) on these off-\(S\) positions. If at most one leaves, the output detects whether one left; use one orientation bit only when exactly one left. The latter cost is at most \(N/\log(1/\tau)\) **on every individual edge**: every such position contains at least one digit with reference mass at most \(\tau\), and the sum of both inputs' reference surprisals is \(N\) on every ordered pair. This avoids paying the graph-density factor for orientation bits.

Define \(D_S(x)=\sum_{j\in S}-\log \Pr[X_j=x_j\mid X_{<j}=x_{<j}]\). The total gives
\[
 H_K(x,y\mid x\pm y)\le \mathbb E_K D_S(x)
   +C\left[\frac{N}{\log(1/\tau)}+\frac{\lambda N}{\tau\eta}\right].
 \tag{4}
\]

## Small sums force a tail on selected surprise

Put \(a_*=\delta N/16\), and let \(2^{-a_*}\le\gamma\le1\). Use
\[
 \tau=2^{-C_1/\delta},\qquad
 \lambda=c\delta\rho\gamma\,\tau
\]
with absolute \(C_1\) sufficiently large and \(c>0\) sufficiently small. We claim \(\Pr_X[D_S(X)<\delta N/4]<\gamma\). Otherwise the set of low-surprise vertices has size at least \(\gamma|A|\). The edges of \(G\) whose first endpoint belongs to that set form \(K\) of density \(\eta\ge\rho\gamma/4\) in \(A\times B\). The small signed image implies
\[
 H_K(x,y\mid x\pm y)\ge\delta N-\log(1/\eta)\ge 7\delta N/8
\]
by (1) and the range of \(\gamma\). But (4) makes it at most \(\delta N/2\), a contradiction. Both \(S\) and the thresholds can depend on \(p,\gamma\), but not on any observed digits of a product.

## Transfer to product edges

Fix \(y\), put \(t=v_p(y)\), and let \(Q_y\) be the input law uniform on its \(H\)-neighbors. A bad set under \(X\) has \(Q_y\)-mass at most \(\sigma^{-1}\) times its original mass. Compare \(Q_y\)-digit probabilities to reference \(X\)-digit probabilities at the positions in \(S\). Under \(X\) the product of the selected \(Q_y/X\) likelihood ratios has mean at most one, by conditional expectation at each digit. On paths that leave the support of \(Q_y\), define later ratios as zero; the same bound holds. Thus under \(Q_y\), except with probability at most \(\sigma^{-1}(\gamma+2^{-a_*})\), the selected \(Q_y\)-surprise is at least \(\delta N/4-a_*\). Multiplying by \(y\) shifts this digit surprise to \(S+t\), as multiplication by the unit part permutes prefix residues. Comparing the digit law of \(yQ_y\) to the unconditional product law of \(Z\), now use the unconditional/conditional likelihood ratios on \(S+t\) under \(yQ_y\). The same mean bound shows a further loss of at most \(a_*\) outside probability \(2^{-a_*}\). Thus the selected unconditional surprise of \(Z\) is at least \(\delta N/8\) except with probability
\[
 \sigma^{-1}\gamma+(\sigma^{-1}+1)2^{-a_*}.
\]

Writing \(s_j(z)\) for the unconditional next-digit surprisal of \(Z\), define
\[
 w_p(z,u)=\frac{\sum_j e_j^X s_{j+u}(z)}{2N^2}
       +\frac{\mathbf 1_{u\in v_p(B)}}{2|B|}.
\]
It sums to at most one over nonnegative \(u\): \(\sum_j e_j^X\le N\) and \(\sum_j s_j(z)\le\log|H|\le N\). On the good event the weight is at least \(\lambda\delta/(16N)\), and on all paths the true weight is at least \(1/(2|B|)\). Substitute \(\gamma=\sigma\,2^{-u}\), valid for \(0\le u\le a_*-\log(1/\sigma)\). The tail probability is at most \(2^{-u}+(\sigma^{-1}+1)2^{-a_*}\), and the good-event codelength is at most
\[
 \log(2+N)+O\!\left(1/\delta+\log(4/\rho)+\log(1/\sigma)\right)+u.
\]
Integrating the tail gives (2): beyond the indicated range, monotonicity and the weight floor bound the residual by \(O((N+1)\sigma^{-1}2^{-a_*})=O(1/\delta)\) by (1). For rationals undo the common scaling, translating valuation labels and product values.

Finally \(H(Z)=\log|H|-H(Y'\mid Z)\), as \((Y',Z)\) determines the first operand. A deterministic valuation query tree follows only \(Y'\), so (2) applies after fixing \(y\) to every query on its path; use its leaf residual entropy bound once the path is known. This proves (3). The support-mask argument is the [same conditional cross-entropy proof as for independent inputs](asymmetric-valuation-inverse.md#count-the-conditional-entropy-of-y).
