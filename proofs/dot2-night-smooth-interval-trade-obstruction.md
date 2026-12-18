# Same-integer obstruction to local moment and short-cycle arguments

**PROVEN.** For any fixed \(0<\eta<1\) and \(\varepsilon>0\), on the actual positive integers \(A=[N,(1+\eta)N]\cap\mathbb Z\) and large N, there is a trade with weights \(0,\pm1\) supported on at least \(1-\varepsilon\) of all real unordered pairs. Its nonzero edges decompose into genuine signed **public four-cycles**, so exact sum and product marginals balance. Moreover in every prescribed operand partner bin, the red and blue partners balance their actual counts, sums, products, products of \(a+b\) and rational resolvent sums involving \(a+b\), even with polynomially many rank weights. Here \(a\) is the very same actual operand, not an independent scale or a preselected finite list of shifts. This matches the form of very strong local necessary identities without a power product deficit, so it is an obstruction to arguments relying on these tests alone, not an Erdős–Szemerédi counterexample.

## Near-complete genuine C4 scaffold

Let \(n=|A|\asymp_\eta N\) and put \(Y=(4N)^\alpha\) for a fixed \(\alpha<1\) chosen close enough to 1 after \(\varepsilon\). Keep edge \(\{a,b\}\) only if a,b and a+b are all Y-smooth. For any interval of length \(\eta N+O(1)\) inside \([1,4N]\) the number of nonsmooth terms is at most
\[
  (\eta N+O(1))\sum_{Y<p\le4N}\frac1p+\pi(4N)
       =(\eta N+O(1))\log(1/\alpha)+o(N)
\]
by the elementary interval count of multiples, Mertens for primes and the prime number theorem. Apply this bound before and after the shift by each actual a. With \(\alpha\) sufficiently close to 1, fewer than \(\varepsilon/2\) of the real pairs are lost. Their simple true public graph (one edge per unordered pair, determined by its actual sum and product) has \(S=O(n)\) sums and \(P=o(n^2)\) products, by [Ford's multiplication-table bound](https://annals.math.princeton.edu/2008/168-2/p01), Corollary 3, since all operands are \(\le2N\) and \(\eta\) is fixed. Greedily pack edge-disjoint four-cycles. A remaining \(C_4\)-free graph has \(\sum_{\text{product}} \binom{d_p}{2}\le\binom S2\), whence \(O(P+S\sqrt P)=o(n^2)\) edges. The scaffold of true C4s therefore covers at least \(1-\varepsilon/2-o(1)\) of the pairs. Each alternating orientation of one cycle already balances the genuine sum and product margins; it is **not** necessarily balanced at each operand.

## Exact moving-operand tests with affordable bits

Use the [weighted Boolean signature lemma](dot2-night-integral-true-trades.md#boolean-signature-lemma-with-actual-numerical-refinements) on those cycles, one Boolean input per whole default oriented cycle. The sum of squared block sizes is \(O(n^2)\). At each actual operand a split the partners b into at most \(n^\beta\) bins in any chosen order, and let r denote the integer ordinal \(1,\ldots,n\) in that order. In each bin record signed sums of each of the following actual functions:
\[
   r^j,\quad r^j b,\quad r^j v_p(b),\quad r^j v_p(a+b),\quad
   \frac{r^j}{(a+b)^\ell},
   \quad 0\le j<n^\kappa,\quad 1\le\ell<n^\lambda,\quad p\le Y.
\]
Only the valuations need the p index. Define the common integer \(D_0=\prod_{p\le Y}p^{\lceil\log_p(4N)\rceil}\), with \(\log D_0=O(Y\log N)\). For every physically retained a+b, \(D_0\) is divisible by it. Multiply the last coordinate for each \(\ell\) by \(D_0^\ell\) to record actual integers, with the equality test unchanged. The coefficient bit costs per coordinate are \(O(j\log N+\log N)\) for the other tests, and \(O(j\log N+\ell Y\log N+\log N)\) for a resolvent. Thus total bits are \(o(n^2)\) whenever the three exponents are small fixed positives with
\[
   \beta+2\kappa<1-\alpha,\qquad
   \beta+\kappa+2\lambda<1-\alpha,\qquad
   \beta+\lambda+2\kappa<1.
\]
For example with \(\alpha>1/2\) choose all three equal to \((1-\alpha)/10\). Matching signatures and taking the difference of two near-complementary Boolean subsets orients the retained cycles with unit weights, losing only \(O(n\sqrt{o(n^2)})=o(n^2)\) more edges. All displayed local numerical sums match exactly, and by prime factorization the valuation tests give equality of the actual products of \(b^{r^j}\) and \((a+b)^{r^j}\). Public equalities hold since each chosen block is a true cycle. Both signs are counted on the same integer set; no two-list substitution or approximate geometry was used. \(A\) is sum-free because \(\eta<1\).

The product support of A nevertheless has size \(n^{2-o(1)}\): each integer product up to \(4N^2\) is represented by at most \(N^{o(1)}\) real pairs by the ordinary divisor bound. For the same reason the example cannot match power-depth **independent** rank-moment tests on each individual product fibre: each such fibre has only \(N^{o(1)}\) edges, so enough moments force every signed coefficient zero by Vandermonde. Ordinary public counts are matched, and one can add subpower slowly growing public moments if their total bit cost remains \(o(n^2)\), but no power-depth product-fibre balance is asserted.

## Simpler uniformly smooth version and fixed shifted products

One may instead choose A to be the \(\sqrt{2N}\)-smooth integers of the same narrow interval. There are \(\gg_\eta N\) of these by the same reciprocal-prime estimate (\(\log2<1\)). Now every true raw b already has only primes \(\le\sqrt{2N}\), so using the cycle/signature construction on all true pairs suffices for exact counts, sums and partner products inside \(n^{1/8}\) prescribed bins and for \(j<n^{1/8}\) weighted rank powers (\(O(n^{15/8}\log n)\) bits). It gives coverage \(1-o(1)\). For any fixed finite list of integer shifts H, choose instead \(\alpha<1\) close enough to 1 that \((|H|+1)\log(1/\alpha)<1\), and retain only a's for which every \(a+h\), \(h\in H\cup\{0\}\), is \(O(N)^\alpha\)-smooth. The same interval union bound leaves positive density; weighted products of every \(b+h\) can be encoded in the same bit budget at smaller positive exponents. The moving-sum construction above is stronger for the actual shift \(h=a\). Neither model is a power-deficit sequence or closes the independent full conjecture.

No Lean certificate.
