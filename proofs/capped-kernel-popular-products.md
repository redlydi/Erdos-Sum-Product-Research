# Additive deficit forces bounded-width product fibers with small capped energy

**PROVEN.** A small additive image yields an almost-full graph whose multiplicative collisions have controlled weighted energy even when large displacement at a few prime coordinates is charged only a fixed cap. The proof combines simultaneous valuation lists with positive kernels and does not use a rank or sparsity assumption. This strengthens the near-diagonal obstruction, not the general sum–product exponent.

Let \(A\subset\mathbb Q_{>0}\), \(n=|A|\), \(N=\log_2 n\), and \(\min(|A+A|,|A-A|)\le n^{2-\delta}\), with \(\delta>0\) fixed. Order the finitely many prime valuations on \(A\). There is \(G\subseteq A^2\) of density \(1-O_\delta(1/N)\) with the following property. At a fixed product \(z\) and fixed earlier valuation prefixes of the two operands, the number of possible next exponent values of the second factor is at most \(W=O_\delta(N^4)\). Indeed predict that exponent from its earlier prefix using a conditional mode in uniform \(A\). If its prediction fails, require the true exponent to lie in the [valuation list at product \(z\)](few-prime-factors.md). That list has size \(O_\delta(N^4)\), fails with probability at most \(N^{-2}+2^{-c\delta N}\) when averaging over the first factor for **each** fixed second factor, and can be translated after clearing denominators. The expected number of prediction errors in the second factor is at most \(N\) by the entropy chain rule. Union bound averaged over the second factor proves the density; at each stage there is a single default plus the list.

Let \(b=\lceil\log_2 W\rceil+1\). For any injective integer indexing \(t_p(v)\) of the \(p\)-values of the second factor (e.g. actual values or ordinal ranks), put
\[
 d_b(y,y')=\sum_p\min\{b,\log_2(1+|t_p(v_p(y))-t_p(v_p(y'))|)\}.
\]
For \(u\) above an absolute constant,
\[
 \sum_z\ \sum_{(x,y),(x',y')\in G:\ xy=x'y'=z}2^{-u d_b(y,y')}
 \le n^{2+C2^{-u}} .
 \tag{1}
\]
In particular the unweighted count restricted to \(d_b\le T\) is at most \(n^2\,2^{O(T\log_2(2+N/T))}\) for \(T>0\). The metric is on the second factor, so (1) does not require ordinal indexing to preserve the complement operation in each fiber.

## Proof of the bounded-width inequality

We prove the abstract version on two finite sets of integer vectors of sizes \(a,a'\), with an edge graph and product replaced by coordinatewise sum. Assume width at most \(W\) for each sum and earlier-prefix pair. The bound is \((aa')^{1+\alpha}\) with \(\alpha=C'2^{-u}\le1\) for sufficiently large absolute \(C'\) and \(u\).

The scalar kernel for an index displacement \(j\) is
\[
 k(j)=\max\{(1+|j|)^{-u},2^{-bu}\}.
\]
It is positive semidefinite on integer indices: subtract the positive constant \(2^{-bu}\); the remaining sequence has finite support, leading coefficient \(1-2^{-bu}\), and off-zero absolute sum \(O(2^{-u})\), hence positive Fourier density for sufficiently large \(u\). The constant kernel is positive semidefinite too. Restricting to any injective indexing and taking products over all tail coordinates preserves positive semidefiniteness. Among at most \(W\) distinct indices the off-diagonal row sum is
\[
 \le 2\sum_{j\ge1}(1+j)^{-u}+W2^{-bu}\ll 2^{-u}.
 \tag{2}
\]

Split the inputs by their first coordinates \(i,j\), with fractions \(p_i,q_j\). Write \(F_{ij,z}\) for the tail self-energy of the edges with these two coordinates and the given full sum \(z\). In each pair of slices the tail graph inherits the width property from fixed earlier prefixes, so induction gives \(\sum_z F_{ij,z}\le(aa'p_iq_j)^{1+\alpha}\). In dimension zero the graph has at most one pair. Positive semidefiniteness and Cauchy–Schwarz bound any tail cross term at the same \(z\) by \(\sqrt{F_{ij,z}F_{i'j',z}}\). The diagonal contribution, divided by \((aa')^{1+\alpha}\), is at most
\[
 (\sum_i p_i^{1+\alpha})(\sum_j q_j^{1+\alpha})
 \le 1-\tfrac{\alpha}{2}\big[(1-p_*)+(1-q_*)\big],
\]
where \(p_*,q_*\) denote largest atoms. Use \(t^\alpha\le1-\alpha(1-t)\), \(\sum p_i^2\le p_*\), and that the product of two factors in \([0,1]\) is at most their mean.

For the off-diagonal terms exclude first the distinguished maximal slice \((i_*,j_*)\) from both sides. By (2) and \(2\sqrt{FG}\le F+G\), their normalized cost is \(O(2^{-u})(1-p_*q_*)\), using induction over the other slices. The distinguished slice interacts at the same sum only with slices satisfying \(i+j=i_*+j_*\) and \(i\ne i_*,j\ne j_*\). There each off-diagonal scalar weight is at most \(2^{-u}\). Sum the tail cross bounds over \(z\) by Cauchy–Schwarz and use induction. The normalized cost is at most
\[
 2\cdot2^{-u}\sum_{i+j=i_*+j_*,\ i\ne i_*}\sqrt{p_i q_j}
 \le 2\cdot2^{-u}\sqrt{(1-p_*)(1-q_*)}.
\]
The two off-diagonal costs are absorbed by the diagonal saving with \(C'\) large enough, completing induction. For the unweighted bound optimize \(2^{uT}\) times (1), exactly as for [the uncapped kernel](positive-kernel-short-energy.md).

## Typical implication under both deficits

If also \(|AA|\le n^{2-\delta}\), all but \(O_\delta(1/N)+n^{-\delta/2}\) of the full pair mass belongs to \(G\) and lies in product fibers with at least \(n^{\delta/2}\) edges of \(G\). Choose \(T=c\delta N/\log_2(2+1/\delta)\) with \(c\) an absolute small constant. Markov and (1) show that, except for another \(n^{-\delta/8}\) of pair mass, at most \(n^{\delta/4}\) of those edges are within capped distance \(T\) of the given edge. The restriction to other edges of \(G\) is essential in this sharper estimate. Compare the earlier [noisy-center theorem](hamming-spread-product-fibers.md), which treats neighborhoods without first deleting exceptional edges at the cost of a smaller guaranteed scale.


## A barrier to arbitrary predictor menus inside each product

The same induction permits a cluster label \(F\) chosen independently in every product fiber, and compares only pairs with the same \((z,F)\). It also permits the integer index of the next \(Y\)-valuation to depend on \(z,F\) and its **earlier \(Y\)-valuations**: at any such prefix it must be injective in the next value. To verify this, use the direct sum of the tail kernel spaces over \(F\), which makes distinct labels orthogonal, and for fixed \(z,F\) take the tensor positive kernel on the full word's recoded indices. A cross term between two different earlier branches remains an inner product in this same space (evaluate each word using its own prefixes). At the currently split coordinate the prefix is still common to the parent slice; within each \(z,F\) the off-diagonal row count and spacing in (2) are unchanged. Bound the self-energy of each slice by induction, summing over \(z,F\) as part of the index. This proves the claimed extension.

As a result, under simultaneous deficits, almost all pairs evade any menu of at most \(n^{\delta/4}\) sequential predictors per product allowing up to \(c_\delta N/\log(2+N)\) wrong coordinates, for a sufficiently small \(c_\delta>0\). The predictor at each stage may depend adversarially on that product and all previous valuations, without restriction. Indeed assign each covered edge of \(G\) a successful menu label and map the guessed valuation to index zero at every prefix (reserve zero unused if the guess cannot occur). Two covered representations with the same label have distance at most \(2rb\) if their respective error counts are at most \(r\). The weight bound and optimization in (1), with \(c_\delta\) sufficiently small, give total within-label collision count at most \(n^{2+\delta/4}\). There are at most \(|AA|n^{\delta/4}\le n^{2-3\delta/4}\) occupied labels. Cauchy–Schwarz bounds the number of covered good pairs by \(n^{2-\delta/4}\); excluded bad pairs outside \(G\) have fraction \(O_\delta(1/N)\). This is a joint obstruction even to product-dependent predictors and error locations. The missing step is to show that small addition supplies such a menu, or find some different global use of additive structure.
