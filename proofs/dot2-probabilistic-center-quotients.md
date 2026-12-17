# Dot-2: a conditional right-center quotient distribution, not a rank cutoff

**PROVEN.** A genuine iid Shifts estimate with arbitrary joint-center vertical rank. It measures the part of the actual right quotient law compatible with true left balance. It refines the earlier [vertical-rank certificate](dot2-overlapping-joint-center-minimax.md) and its distinction from scalar marginal tests can occur on a full admissible configuration. No bound of the required size is known on all physical configurations.

Keep that note's low-rank raw \(x\) charts, uniformly of rank \(o(\log N)\), and let \(w_{ej}\) be any latent chart weights with true law \(\mu_e=\sum_j w_{ej}\). For a possible joint collision remove \(k\) opposite equal or reciprocal \(x/h\) pairs, freeze their actual edge values, and fix residual chart indices \(j_1,\ldots,j_{2s}\), \(s=m-k\). Let \(W_i=\sum_e w_{e,j_i}\), and sample the residual independently from the normalized chart laws. Write
\[
  T=\prod_i\left(\max_e w_{e,j_i}/W_i\right)
\]
for the residual product of cap probabilities, omitting zero-mass patterns. By true left balance the signed residual center quotient \(L\) is in a specified translate \(aH\) of a fixed uniform rank-\(o(\log N)\) group from the chosen raw charts and already frozen edges. Write \(R\) for the residual signed right-center quotient. For any auxiliary multiplicative group \(\Gamma\) of rank \(o(\log N)\), let \(p_g=\Pr(L\in aH,\ R\in g\Gamma)\) over its quotient classes. Then
\[
 \Pr(\text{residual genuine joint collision and no residual opposite pairs})
 \le \sum_g \min\{p_g,U_m T\},\qquad U_m=N^{o_m(1)} .
\]
This holds uniformly for the frozen inputs with the asserted rank bounds, even if \(\Gamma\) changes from one fixed pattern to another.

Indeed restricting to a class \(g\Gamma\) costs at most its actual probability \(p_g\). Independently, the residual nonpaired right normalized equation becomes the signed product equality in \(1+x/h\) with quotient in a rank-\(o(\log N)\) group upon adjoining this single class representative and the fixed factors. The [same-sign binomial unit lemma](dot2-asymmetric-binomial-centers.md) supplies at most \(U_m\) nonpaired tuples, with a bound independent of the actual representative height, and each true ordered tuple has mass at most \(T\). Physical raw uniqueness in a row is necessary for this counting step. This proof has not introduced a separate probability law for the left and right balances: the joint probability is computed on the same actual residual tuple. In particular any \(K\) compatible cosets capture all but their actual tail \(\eta\) at cost at most \(\eta+U_m K T\).

Sum the bounds over frozen choices, pairing patterns and latent slots, using Cauchy–Schwarz to pay at most \(2\|\mu\|_2^2\) per removed opposite pair as in the earlier note and multiplying by \(\prod_i W_i\) for residual chart weights. This gives one upper bound on the same mixed iid energy. In a uniform \(M\)-edge chart, a uniform cap by \(K_s\) classes with tail \(\eta_s\) over all residual patterns gives
\[
 E_m\ll_m M^{-m}
       +\sum_{k<m} M^{-k}(\eta_{m-k}+U_m K_{m-k} M^{-2(m-k)}).
\]
A further weighted specialization: if for each pattern \(\sum_g p_g^\theta\le A^{2s}\), \(0<\theta<1\), \(A\ge1\), then \(\min(p,U T)\le p^\theta(UT)^{1-\theta}\) and Hölder on the chart weights give
\[
 E_m\ll_m N^{o_m(1)}\max(\|\mu\|_2,A B^{1-\theta})^{2m},
 \qquad B=\sum_j \max_e w_{ej}.
\]
Indeed \(\sum_j W_j(\max_e w_{ej}/W_j)^{1-\theta}\le B^{1-\theta}\). The hypothesis may depend on the weights; it is not asserted as an unconditional minimax bound.

## A finite-order inverse under failure

In a single uniform chart of size \(M\), suppose actual joint energy is at least \(\tau=N^{-2\rho m}\). Over finitely many pairing patterns there is one \(k\) and a frozen set of removed pairs carrying residual conditional collision probability \(\gg_m \tau M^k\). This follows because each pattern's matching event has probability \(O_m(M^{-k})\), then average over its frozen values. The witness is chosen by genuine collision mass, independent of any proposed \(\Gamma\) or coset list. For that same witness, outside any \(K\) low-rank right cosets,
\[
 \Pr(L\in aH,\ R\text{ outside list})\ge c_m \tau M^k-U_m K M^{-2(m-k)} .
\]
For \(M\gg_m N^{2\rho}\), one can take \(k<m\). In particular true failure at a large low-rank chart forces high **finite-order conditional** right quotient complexity, not simply positive vertical rank or large unconditional center support. The missing step is to exclude this high-complexity alternative in arbitrary actual rows.

## Separation on a full legal configuration

Take \(N\) a power of two, \(d=2\log_2N\), \(I=2^d=N^2\), \(b=2I\), and \(Q=2N\). For each shift \(h_s=2s-1\), \(1\le s\le N\), choose \(b\) distinct primes \(p_{sj}>Q\) private to that row and column; choose also a distinct \(q\nmid Q\) and \(d\) other distinct primes \(t_\ell\nmid Q\), separate from all these. For every \(j\le b\) and \(\varepsilon\in\{0,1\}^d\), use the actual pair
\[
 x= Qp_{sj}^{1+\sum_\ell 2^\ell\varepsilon_\ell},\quad y=x+h_s,\qquad
 c_L=q^{\sum_\ell T^\ell\varepsilon_\ell},\quad
 c_R=\prod_\ell t_\ell^{\varepsilon_\ell},\qquad T=N+2 .
\]
There are exactly \(bN^2\) edges per row. Modulo \(Q\) the left raw endpoints all have residue zero, and right endpoints of different shifts have distinct positive residues. Within a row the raw \(x\)'s are all distinct, and hence so are its \(y\)'s. The union of the two center dictionaries has at most \(2I=b\) elements, and the common covering set is the union of normalized endpoints, as required.

In any one fixed \((s,j)\)-chart, left normalized equality at \(q\) forces equality of the vector of digit counts at each sufficiently large \(N\) for the fixed \(m\), since \(T>2m\) and there is no carry. It therefore forces \(R=1\) even though the vertical kernel of the center group has rank \(d-1\). The raw \(x/h_s>1\) lie in a bounded-rank coset; no reciprocal pairs are possible. The fixed-quotient binomial bound applies with rank bounded only in terms of \(m\), giving joint energy \(O_m(I^{-m})\) for the uniform actual chart law. Each conditionally residual quotient remains fixed after removing equal pairs. Meanwhile the left coordinate alone has product support at most \((m+1)^d\), by the same digit linearity; every iid law in that chart has left energy at least \((m+1)^{-d}\), insufficient for all large fixed moments.

No eligible chart of the earlier *vertical-rank* certificate can have polynomial size anywhere on a row of this configuration. If its raw rank is \(r\), project to the private primes \(p_{sj}\); one vector from each represented \(j\) is on a different positive coordinate axis and they are affinely independent. Thus at most \(r+1\) different \(j\)'s occur. If its vertical defect is \(v\), the rank of the left center projection is at most 1, so the affine dimension of its represented binary right exponent vectors is at most \(v+1\). A coordinate projection injective on their affine hull bounds their number by \(2^{v+1}\). The chart therefore has at most \((r+1)2^{v+1}=N^{o(1)}\) edges for \(r,v=o(\log N)\), and the previous exact cover dual cannot certify any such family. This separates these two sufficient criteria; it does not assert failure of other old certificates (the right marginal here is itself a Boolean cube), and it is not a counterexample to AC.
