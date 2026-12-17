# Adaptive valuation queries and product entropy

**PROVEN.** An adaptive decision tree, not a preselected list of primes, can be used to turn the [fixed-factor inverse weight](few-prime-factors.md#6-quantitative-sharpening-using-average-prime-support) into a product bound. Positive rationals are allowed, with no bound on heights, rank or prime support. Not peer-reviewed or Lean-verified.

Let \(A\subset\mathbb Q_{>0}\), with \(n=|A|\ge2\) and \(N=\log_2 n\). A finite tree queries a prime \(p\) at each nonleaf node \(u\). Its answer may be the full valuation of the input or a specified function of that valuation. Both the queried prime and the answer function are fixed by the node. Let \(L\) denote the terminal node for uniform \(Y\in A\), let \(d(Y)\) count its queries, and let \(h_u\) be the entropy of the answer conditional on visiting \(u\). If at least one signed sumset has size at most \(n^{2-\delta}\), \(0<\delta<1\), then
\[
 \log_2|AA|\ \ge\ 2N-H(Y\mid L)
  -\mathbb E_Y\!\left[\sum_{u\text{ visited}}\min\{h_u,\log_2 N+O(1/\delta)\}\right].
 \tag{1}
\]
In particular, if \(H(Y\mid L)=o(N)\) and \(\mathbb E d(Y)=o(N/\log N)\), the sum–product exponent \(2-o(1)\) follows. The tree is independent of the product; a prime chosen in response to the product is not covered by this argument.

## Proof

Take independent uniform \(X,Y\), write \(Z=XY\). The inverse weight \(w_p(z,\cdot)\) is a subprobability on valuations satisfying \(\mathbb E_X[-\log w_p(Xy,v_p(y))]\le B_\delta=\log_2 N+O(1/\delta)\) for every fixed \(y\). For rationals use the denominator translation in [the innovation theorem](valuation-innovations.md). Pushing \(w_p(z,\cdot)\) forward by any node's deterministic answer function yields a subprobability assigning to the observed answer at least the mass of its exact valuation.

The transcript entropy \(H(L\mid Z)\) is the sum, over nonleaf nodes, of the visit probabilities multiplied by the entropy of their answer conditional on \(Z\) and the visit. This follows by the chain rule, padding completed paths with fixed terminal symbols. In particular a node's entropy is bounded by \(h_u\). It is also bounded by its average cross-entropy against the corresponding pushforward weight. Condition on \(Y=y\) before averaging this cross-entropy over \(X\): visiting \(u\) and the answer function depend only on \(y\), so the inverse bound is uniformly \(B_\delta\) on this event. Therefore \(H(L\mid Z)\le\mathbb E_Y\sum_{u\text{ visited}}\min(h_u,B_\delta)\). As \(L\) is a deterministic function of \(Y\), \(H(Y\mid Z)\le H(L\mid Z)+H(Y\mid L)\). Use \(H(Z)=2N-H(Y\mid Z)\) to conclude.

## Strict separation from fixed coordinates and fixed-order prediction

Let \(r\to\infty\), \(m=2^r\). Partition indices \(1,\ldots,m\) as evenly as possible among \(r\) nonempty groups, and write \(g(j)\in\{1,\ldots,r\}\) for the group of \(j\). Choose distinct primes \(p_0,q_1,\ldots,q_m\). For each \(i\in[1,m]\) and \(b\in\{0,1\}^r\), take one element with valuation at \(p_0\) equal to \(i\), valuation at \(q_i\) equal to \(2+\operatorname{index}(b)\) (binary index, starting at zero), and at all \(q_j\) with \(j\ne i\) equal to \(b_{g(j)}\). Thus \(n=m^2\). Two queries, first \(p_0\), then \(q_i\), determine the element. In the small signed sumset case, (1) gives \(|AA|\ge n^2/(C_\delta\log n)^2\).

In contrast, fixing \(s=o(r)\) coordinates in advance cannot recover \(b\) for most branches \(i\): even if \(i\) is revealed for free, its dedicated \(q_i\) is queried on only \(s/m\) of the branches, and otherwise only \(s\) binary digits can be learned. This leaves Shannon entropy at least \((1-s/m)(r-s)\). The mean nonzero support is \(\Theta(m)\).

Even the fixed-order innovation bound need not apply to this example. For a lower bound give the branch \(i\) to the predictor for free. Order the \(q_j\)'s arbitrarily and rank the groups by their first appearance in that order. Before the dedicated \(q_i\) is queried, at least the groups of smaller rank than \(g(i)\) have appeared, and at their first appearance each reveals a fresh independent fair bit of \(b\). Each such first observation costs error probability \(1/2\) even for an optimal conditional predictor. Averaging over the approximately balanced groups forces \(\Omega(r)\) errors for every fixed order. The example separates the criteria; it is not asserted to require this theorem for a direct estimate of the product set.
