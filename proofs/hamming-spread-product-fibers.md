# Universal Hamming spread of multiplicative fibers under an additive deficit

**PROVEN.** Under small signed sumsets, the multiplicative representations of a product cannot retain much ambiguity inside a cluster of small valuation diameter. This holds for arbitrary finite positive rational sets, without bounding their rank, heights, or prime supports. It is not a full sum–product bound.

Let \(A\subset\mathbb Q_{>0}\), \(n=|A|\ge2\), \(N=\log_2 n\), and \(X,Y\) independently uniform on \(A\), \(Z=XY\). For rationals use the finite Hamming metric
\[
 d(x,x')=|\{p:v_p(x)\ne v_p(x')\}|.
\]
Let \(F\) be any deterministic partition label within each product fiber into sets of diameter at most \(T\) in the first factor. The same diameter then holds in the second factor since \(Y=Z/X\). If \(\min(|A+A|,|A-A|)\le n^{2-\delta}\), \(0<\delta<1\), then for every integer \(L\ge\max(1,T)\),
\[
 H(X,Y\mid Z,F)
 \ll L\bigl[\log_2(2+N)+1/\delta\bigr]+TN/L .
 \tag{1}
\]
The right side is independent of the number and construction of the clusters.

## Side information from noisy centers

Independently choose radii \(R_X,R_Y\) uniformly from the integers in \([L,2L]\). Given an operand and its radius, choose a uniform center from the closed ball in \(A\); call the centers \(C,D\) respectively, with all sampling independent across the two operands. Write \(B(x,R)=\{a\in A:d(x,a)\le R\}\) and \(b_x(R)=|B(x,R)|\).

Condition on a product and a cluster label, and choose a representative pair \((x_*,y_*)\) of that cluster. For the information in the two centers conditional on the radii, compare each actual center law to the uniform law on \(B(x_*,R_X+T)\), respectively \(B(y_*,R_Y+T)\), using their product as a reference. Since \(d(x,x_*)\le T\), we have \(B(x,R_X)\subseteq B(x_*,R_X+T)\subseteq B(x,R_X+2T)\). The relative entropy from the actual first center law to the reference is at most \(\log b_x(R_X+2T)-\log b_x(R_X)\), and similarly for the second. Averaged over the uniform integer radius, a telescoping sum bounds each by \(2TN/(L+1)\), since \(\log b_x\) is nondecreasing between zero and \(N\). Nonintegral \(T\) may be rounded down, since distances are integers. The mutual information to any observation is at most the mean relative entropy to such a reference law, by the chain rule for relative entropy. Finally the radii themselves are independent of \((X,Y,Z,F)\). Hence
\[
 I(X,Y;C,D,R_X,R_Y\mid Z,F)\le 4TN/(L+1).
\]

## Decode conditional on the centers

Encode the valuations of \(Y\) prime by prime, knowing \(Z\), the centers and radii (and possibly \(F\)). Guess \(v_p(C),v_p(D)\) for \(X,Y\), respectively. Given only the centers and radii, \(X,Y\) are independent, because each center was drawn using only its own operand. If \(a_p,b_p\) are their conditional departure probabilities, encode the flag that both depart using the reference probability \(a_pb_p\). Its expected cost is at most \(O(a_p+b_p)\): for \(s,t\in[0,1]\), \(h_2(st)\le t h_2(s)+s h_2(t)+2st\), and \(h_2\le1\). If not both depart, compare \(v_p(Z)\) to the sum of the guesses; equality means no departure, and otherwise one orientation bit suffices. The sum of flags and orientation costs in expectation is \(O(L)\), since each operand differs from its center at at most \(2L\) primes. Using reference laws that ignore the product and cluster is legitimate for conditional cross-entropy.

At a simultaneous departure use the [valuation weights](few-prime-factors.md#6-quantitative-sharpening-using-average-prime-support) for \(v_p(Y)\) given \(Z\), translating the labels after a common denominator scaling if needed. Average the cost after fixing \(Y=y,D=d,R_Y=s\). Dropping the requirement that \(X\) departs can only increase the charged cost, and \(X\) is independent of the fixed triple. For each of the at most \(2L\) coordinates where \(y\) departs, the expected codelength is at most \(\log(2+N)+O(1/\delta)\), by the uniform-in-\(y\) weight bound. Thus
\[
 H(X,Y\mid Z,F,C,D,R_X,R_Y)\ll L[\log(2+N)+1/\delta].
\]
The sum of the two bounds proves (1).

## Necessary structure of any simultaneous counterexample

Fix \(\delta>0\). Suppose in addition \(|AA|\le n^{2-\delta}\). Then \(H(X,Y\mid Z)\ge\delta N\). For any \(T=o(N/\log(2+N))\) use \(L\) of order \(1+\sqrt{TN/(\log(2+N)+1/\delta)}\), with \(L\ge T\). Equation (1) gives \(H(X,Y\mid Z,F)=o(N)\), hence every such partition label must carry \(H(F\mid Z)\ge\delta N-o(N)\).

There is also a typical-fiber packing conclusion. In each product fiber, take a maximal set of first coordinates of pairwise distance greater than \(T/2\), and assign the others to covering balls of radius \(T/2\) about these centers. Thus cluster diameter is at most \(T\). Conditional on a product and its label, the pair is uniform on the cluster. Consequently \(H(X,Y\mid Z,F)=\mathbb E\log(\text{cluster size})=o(N)\) implies by Markov that all but \(o(1)\) of the pair mass lies in clusters of size \(n^{o(1)}\), for some vanishing exponent. All but \(o(1)\) of the pair mass also lies in fibers in which at least half the edges belong to these small clusters; otherwise at least half that exceptional mass would lie in large clusters. Finally all but at most \(n^{-\delta/2}\) of the pairs have product multiplicity at least \(n^{\delta/2}\) by counting the smaller fibers. Therefore for almost every pair its product fiber contains at least \(n^{\delta/2-o(1)}\) alternatives whose valuation vectors are pairwise \(T/2\)-separated.

The remaining gap is to exclude this **spread** multiplicative ambiguity when the full additive image is small. A single template or a small number of bounded-diameter clusters cannot by themselves explain a counterexample.


## A stronger ordinal-rank metric

Write \(j_p(v)\) for the order index of \(v\) among the finitely many values of \(v_p(A)\), and let \(B_0=\log_2(2+N)+C/\delta\), with \(C\) large enough for the inversion code. Define
\[
 d_*(x,u)=\sum_p\min\left(B_0,\log_2(1+|j_p(v_p(x))-j_p(v_p(u))|)\right).
\]
This is a metric on \(A\): each summand obeys the triangle inequality by \(1+a+b\le(1+a)(1+b)\), and truncation preserves the inequality. It is not necessarily invariant under complementing a factor in a given product. Use the maximum of the two operand distances as the metric on pairs. If \(F\) now has clusters of diameter at most \(T\) in **both** coordinates, the stronger bound is
\[
 H(X,Y\mid Z,F)\ll L+TN/L \qquad (L\ge\max(1,\lceil T\rceil)).
 \tag{2}
\]
When rounding real \(T\) for the radius telescope the right-hand side can use \(\lceil T\rceil\) in place of \(T\).

The noisy centers and information estimate work as before with \(d_*\). There are at most \(2L\) departures in each operand, because each nonzero coordinate costs at least one unit of distance, so flags and orientations cost \(O(L)\). At a simultaneous departure send a bit indicating whether the \(Y\) offset reached the cap \(B_0\). For uncapped coordinates, encode the signed ordinal displacement from the center with a prefix code of length \(O(\log_2(1+|\text{offset}|))\) (binary length in unary followed by sign and digits suffices). The total for all such offsets is \(O(L)\) pointwise. On capped coordinates use the uniform-in-\(y\) inverse weights; fixing \(y\) and its private center makes the set of capped coordinates deterministic, of size at most \(2L/B_0\). Dropping the requirement of a concurrent departure of \(X\) again bounds the mean cost by \(O(L)\). This proves (2).

In particular for fixed \(\delta>0\), if both output support deficits are at least \(\delta N\), choose \(T=c\delta^2N\) and \(L\) a sufficiently small fixed multiple of \(\delta N\), with \(c>0\) smaller still. The constant in (2) then gives \(H(X,Y\mid Z,F)\le\delta N/16\) uniformly in \(F\) for all sufficiently large \(n\). This already implies a positive pair-mass of product fibers having \(n^{\Omega(\delta)}\) alternatives separated at this \(\Theta_\delta(N)\) scale: use maximal \(T/2\)-separated nets of pairs, and bound the mass in clusters of size exceeding \(n^{\delta/4}\) by \(1/4\) via Markov. Outside a further set of pair-mass at most \(1/2\), at least half the pairs of a fiber are in small clusters. The product popularity lower bound \(n^{\delta/2}\) fails on only \(n^{-\delta/2}\) of pairs. For those fibers, at least \(n^{\delta/4}/2\) centers are needed. Thus this constraint is not only about the count of coordinate changes: it forbids confining product ambiguity to a modest number of neighborhoods of small *joint ordinal displacement*.


## Hereditary form: almost every product fiber must be spread

The ordinal result extends to a uniform edge of any graph \(E\subseteq A^2\) of density \(\eta\ge 1/N\), under the same small *global* signed-sum hypothesis. Use \(B_0=C_\delta\log_2(2+N)\), with \(C_\delta\) sufficiently large, and \(n\) sufficiently large depending on \(\delta\). Then (2) holds for the conditional entropy of this edge law, with an absolute constant. The same noisy-center information estimate works because it is pointwise in the input pair and does not require independent operands. Here is the replacement for independence in the decode:

* Let \(J\) comprise the two centers and their radii, and \(W\) be the intersection of the departure sets of the two operands. Any variables obey \(H(W\mid J)\le I(X;Y\mid J)+H(W\mid X,J)+H(W\mid Y,J)\), by the chain rule. The last two terms are at most \(2L\) each since \(W\) is a subset of either departure set. Separate noisy channels satisfy \(I(X;Y\mid J)\le I(X;Y)\), by applying the chain rule first with the first channel, then the second. For uniform edges \(I(X;Y)\le\log(1/\eta)\le\log N\). Encode the set \(W\) itself by its conditional law at this cost instead of the independent flags. When establishing the result at \(T\asymp_\delta N\) we have \(L\ge\log N\); in general add \(\log N\) to (2), or assume \(L\ge\log N\).
* Outside \(W\), compare the product exponent to the sum of the guesses. A nonzero residual indicates exactly one departure; one bit locates it. In \(W\), use the same ordinal code and inverse weights as before. For fixed \(y\) with marginal probability positive, its neighbor fraction is \(\beta_y\). The uniform-in-\(y\) unconditional weight tail gives the conditional mean bound
\[
 B+\log(1/\beta_y)+O\big(1+(N+1)2^{-a}/\beta_y\big),\quad
 B=\log(2+N)+O(1/\delta),\quad a=\delta N/12 .
\]
This follows by integrating the tail divided by \(\beta_y\), capped at one, and then using the weight floor; it is valid also when \(\beta_y<2^{-a}\), since the integral up to \(a\) then costs no more than \(\log(1/\beta_y)\). The right marginal of \(E\) gives \(\mathbb E_y(1/\beta_y)\le1/\eta\) and thus \(\mathbb E_y\log(1/\beta_y)\le\log(1/\eta)\). At fixed \(y\) the choice of its private center is independent of the first factor, and at most \(2L/B_0\) coordinates are capped. Consequently the mean weight cost is still \(O(L)\).

Now assume both support deficits with parameter \(\delta\), and take \(T=c\delta^2N\) with an absolute sufficiently small \(c>0\). Make a maximal \(T/2\)-separated net (in the two-coordinate max ordinal metric) in each product fiber, and assign each edge to one covering center. Every resulting class has diameter at most \(T\). The union of classes of size at least \(n^{\delta/4}\) has density less than \(1/N\): otherwise apply (2) on precisely this graph, with \(L\) of order \(\sqrt{TN}\). The entropy conditional on product and class would be at least \(\delta N/4\) by uniformity, but (2) is smaller by the choice of \(c\). On products with fewer than \(n^{\delta/4}\) net centers, the light classes in total contain at most \(|AA|n^{\delta/2}\le n^{2-\delta/2}\) edges. Therefore all but a fraction \(1/N+n^{-\delta/2}\) of the original ordered pairs lie on a fiber with at least \(n^{\delta/4}\) pairwise \(c\delta^2N/2\)-separated representations.
