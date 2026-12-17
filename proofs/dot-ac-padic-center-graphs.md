# A p-adic short-cycle obstruction for Shifts

The following gives a direct graph proof in structured local multiplicative regimes, without the unit-equation estimate or Fourier bounds on an auxiliary witness. It applies to a single nonzero shift. It does not impose these structural hypotheses on arbitrary configurations.

## 1. Cyclic local templates: a logarithmic edge bound

Fix a nonzero shift \(h\) and a selected family of pairs from Shifts. If the normalized endpoints at every center-side vertex are covered by at most \(J\) scalar cosets of \(g^{\mathbb Z}\), for one rational \(g>0,\ g\ne1\), then the selected family has at most
\[
 2bJ\big(1+\log_2(2bJ)\big)
\]
edges. Coset scalars may be different at every vertex, and \(b\) need not be polynomial for this estimate.

Assign each endpoint a covering coset and split the center-side vertices accordingly; there are \(v\le2bJ\) split vertices. At a split vertex the raw endpoints have the form \(C_vg^i\), with distinct exponents per vertex by endpoint disjointness. Replace \(g\) by its inverse if needed so that \(d=v_p(g)>0\) at some prime \(p\). At each vertex at most one raw endpoint has valuation \(v_p(h)\), so remove at most \(v\) edges with such an endpoint. Every remaining edge has equal \(p\)-valuation \(l<v_p(h)\) at both ends by the ultrametric inequality. Use \(l\) as edge color. Because the exponents are different at each split vertex, every color is a matching.

In a connected component, the valuations \(v_p(C_v)\) are congruent modulo \(d\), by their equality modulo \(d\) at the ends of each edge. Fix a representative \(l_0\) and put \(z_v=C_vg^{-(v_p(C_v)-l_0)/d}\). On an edge of level \(l\) the relation \(y-x=h\) now reads
\[
 z_R-z_L=h g^{-(l-l_0)/d}.
\]
A cycle with a unique largest level would give a signed sum of the right-hand sides equal to zero with a unique term of smallest \(p\)-valuation. This is impossible. The argument includes two-edge cycles from parallel edges.

Process the colors in increasing order. Each edge of a new color joins different components of the strictly earlier-color graph, since otherwise it closes a cycle with a unique largest level. Charge the edge to a vertex at its endpoint in the smaller of those components, breaking ties arbitrarily. Since the color is a matching a vertex is charged at most once in this batch. After the whole batch its component is at least twice as large as before whenever it was charged. Thus at most \(v\log_2 v\) charges occur, proving the bound with the removed edges included. In particular a Shifts configuration with \(b\le N^B\) cannot have \(J\le N^{2-\epsilon}\) at every split side for fixed \(\epsilon>0\) and large \(N\).

## 2. Bounded-cycle version without a global rank bound

More generally use any finite set \(\mathcal P\) of primes, \(q\in\mathcal P\), on a split center graph with \(v\) vertices. For each \(p\in\mathcal P\) let \(L_p\) bound the number of incident raw endpoints of any one \(p\)-valuation at any vertex (before deletions). A junction ratio is the ratio of any two raw endpoints at the same vertex. Suppose a product of at most \(2k\) junction ratios, \(k\ge2\) fixed, that has zero valuation at every \(p\in\mathcal P\) must equal \(1\). This only tests bounded products of ratios, not their whole generated group. Then the graph has at most
\[
 v\sum_{p\in\mathcal P} L_p+2L_q C_k\,v^{1+1/k}
\]
edges for a constant \(C_k\) depending on \(k\).

Remove edges with a raw endpoint of valuation \(v_p(h)\) for any selected prime; at most \(v\sum L_p\) are removed. Raw endpoints of each remaining edge now have identical valuation vectors on \(\mathcal P\). On a closed center cycle of length at most \(2k\), the product of junction ratios has zero valuation at all selected primes, since these valuations telescope along the sequence of equal-level raw edges. Therefore the product is 1. Dividing the actual endpoint recurrence by its cumulative products gives a signed sum equal to zero whose terms are \(h/Q_{i-1}\), one per edge, where \(Q_{i-1}\) is the cumulative product before that edge. The valuation \(v_q(Q_{i-1})\) is the edge's \(q\)-level minus the first edge's \(q\)-level. Hence the cycle cannot have a unique largest \(q\)-level. This is true also for two parallel edges, so different colors cannot be parallel.

Use \(q\)-levels as colors. Each color subgraph has maximum degree at most \(L_q\); greedily split its edges into at most \(2L_q\) matchings and retain the largest. The retained graph is simple (same-color parallel edges cannot survive a matching, and different-color parallel edges were excluded) and properly edge-colored. It has no rainbow \(2k\)-cycle, which would have a unique largest level. By [Janzer's rainbow Turán theorem](https://arxiv.org/abs/2006.01062) it has at most \(C_k v^{1+1/k}\) edges. Restore the factor \(2L_q\) and the removed edges to get the claimed estimate.

The cyclic case has a stronger logarithmic bound because it excludes a unique largest level in cycles of **all** lengths and has properly matched colors before any deletion. In arbitrary Shifts, neither bounded valuation fibers nor bounded-product detection by a chosen list of primes is automatic. This is a geometric obstruction in a specified regime; it does not prove complete (AC).