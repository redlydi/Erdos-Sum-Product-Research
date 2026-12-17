# Full-row mass, weighted short circuits, and \(p\)-adic diagonal walks

Continuation of [the short-circuit and center-incidence note](dot-ac-anchor-circuits-center-incidence-crt.md). These are partial results for rational (AC).

## 1. Randomize representations and use edge mass, not maximum circuit degree

As in the previous note work with affine lifts \(\widetilde l=(1,l)\). An **augmented state** consists of an actual edge and a chosen representation \(q\widetilde l=\sum_t a_t\widetilde t\), from a finite family of available charts, with the same positive \(q\) and \(\sum |a_t|\le R\). Draw an actual edge by any law, then independently choose one of its representations by any conditional law. Put a loop at each anchor and join anchors that occur together in an inclusion-minimal signed zero-sum submultiset of anchor occurrences of length at most \(2mR\). Two augmented states are adjacent when their supports touch through this graph. Let \(\eta\) be the probability that two independent augmented states are adjacent.

There is a single law on labels with
\[
 E_m\le (2m)^{2m}(4\eta)^m .
\]
Indeed label collisions remain collisions for every independent choice of representations. Expand a collision and split the signed anchor list into minimal zero-sum blocks. Every slot touches a block crossing another slot: if all blocks incident to that slot were internal, their sum would make \(q\widetilde l=0\). Thus every slot has another adjacent slot. Equivalently one can first remove internally vanishing multisets in the augmented group, without increasing the support or coefficient budget. By Markov, states with neighbor mass at most \(2\eta\) have mass at least \(1/2\); condition on that set. Neighbor mass is then at most \(4\eta\). The partner-pattern forest count yields the bound (trivial when \(4\eta>1\)), and pushing forward the conditioned law yields one iid label law.

Writing \(w_t\) for the probability that anchor \(t\) appears in the sampled representation, we have
\[
 \eta\le \sum_{t\sim t'} w_t w_{t'}
\]
with ordered pairs and loops. In particular a combinatorially large clique is not conclusive if its supporting charts carry little actual edge mass. This bound can exploit alternative representations; it does not assert such a low-mass arrangement exists.

## 2. A full-input consequence: condition away heavy anchors

On a full Shifts row, every label \((h,u,v)\) has at most \(b\) raw edges (at most one per actual left covering center), so under the uniform \(bN^2\)-edge law it has atom mass at most \(N^{-2}\). On the full \(N\)-row input that bound becomes \(N^{-3}\) because the label includes the shift. On full Slopes the \(N^3\) labels are distinct and the bound is also \(N^{-3}\). Write \(a=2\) for a single full Shifts row and \(a=3\) for either full input.

Suppose sparse representations with fixed \(R\) as in §1 are available on the full input, and that deleting at most \(N^\xi\) anchors leaves an induced short-circuit graph of degeneracy at most \(N^\gamma\) on the other anchors. If
\[
 R(\xi+2\rho+\gamma+\epsilon)<a
\]
for some fixed \(\epsilon>0\), then (AC) holds at this moment for sufficiently large \(N\). No small incidence assumption is required before conditioning.

Indeed freeze the signed coefficient vector on the deleted anchors by choosing one pattern of augmented mass at least \((2N^\xi+1)^{-R}\), then strip their common contribution. Set \(\theta=N^{-(2\rho+\gamma+\epsilon)}\). Whenever a residual anchor occurs with mass \(\ge\theta\), condition on a most frequent nonzero coefficient at that anchor (mass at least \(\theta/(2R)\)), then strip that common contribution too. Each step removes at least one unit of coefficient budget from every surviving chart, so there are at most \(R\) steps. Retained mass stays \(\gg_R N^{-R(\xi+2\rho+\gamma+\epsilon)}\gg N^{-a}\); hence the survivors cannot all have empty supports, because empty residual support fixes the original label. Stop with every residual anchor incidence below \(\theta\); discard any empty charts, which represent at most one label and have conditional mass \(o(1)\). Common stripped contributions cancel in every balanced collision, so the partner-block argument still applies to nonempty nonzero residual augmented sums. One can pre-reduce each original signed chart by removing any internal zero submultisets; the resulting subcharts remain irredundant.

Orient the remaining nonloop circuit edges with outdegree at most the degeneracy. Since \(\sum_t w_t\le R\) and \(\max_t w_t\le2\theta\) after the last removal, the weighted ordered adjacency sum is at most \(2R(2N^\gamma+1)\theta\). The bound of §1 is strictly below \(N^{-2\rho m}\) for large \(N\). This removes one half of the problem (heavy reuse), but does not show existence of a dictionary with small residual degeneracy.

## 3. Diagonal center graphs: \(p\)-adic depths constrain actual row mass

Fix \(h\) and a normalized endpoint ratio \(\kappa\ne0\) (in Shifts \(\kappa>0\)); write \(d=h/u=\kappa c_R-c_L\) for a physical center increment as in [the center-graph note](dot-ac-ratio-transfer-density-barriers.md). A given \(d\) at a center determines the neighbor and the raw edge. Let \(D\) now denote the distinct increments of a selected subgraph, choose a prime \(p\), and set \(L=\max_v|\{d\in D:v_p(d)=v\}|\).

For fixed integer \(k\ge2\), color the increments by \(v_p(d)\) modulo \(1+\lfloor\log_p k\rfloor\) and by their ordinal within that exact depth. In a color the depths are distinct and spaced. A nontrivial balanced \(k\)-sum equation would have a unique least valuation term after collecting multiplicities, since nonzero signed coefficients have \(p\)-adic valuations at most \(\lfloor\log_p k\rfloor\). Thus each color is additive \(B_k\). Apply the earlier center walk bound to each color to obtain
\[
 M\ll_k L\,b\bigl(k+(bk!)^{1/k}\bigr).
\]
In particular a full-mass diagonal core with \(M\ge bN^\delta\), \(b\le N^B\), requires \(L\gg_k N^{\delta-B/k}\) at **every** prime. Choosing \(k\) fixed for any desired slack gives exponent \(\delta-o(1)\) in the usual quantified sense.

One can also keep multiple increments at the same depth. Fix \(s\) with \(p^s>2\). At every depth let a signed-unit class identify the leading units modulo \(p^s\) up to sign, and let \(J\) be the maximum size of any such class. Color within each depth using \(J\) colors with each unit class injective in color and each color load at most \(\lceil L/J\rceil\): enumerate whole signed-unit classes consecutively and run through colors cyclically. Separately color depths modulo \(s\). In each resulting subgraph prune to minimum degree \(M_{\rm col}/(4b)\), then count \(k\)-step walks with distinct depths, forbidding at most \(k\lceil L/J\rceil\) incident edges per step. Two walks to the same end must have identical signed increments at every depth: at their first differing depth the disagreement survives mod \(p^s\) after dividing by its prime power, by signed-unit separation (the same unit with opposite signs differs by twice a unit), while all higher depths disappear. Hence there are at most \(k!\) orders per destination. Summing over the \(sJ\) classes yields
\[
 M\le 4s b\left[k(L+J)+J(bk!)^{1/k}\right].
\]
This improves the previous bound when exact depths repeat but signed-unit multiplicities are small. One may use the maximum number of edges at a depth incident to a single vertex of a colored graph, rather than its global load, in the individual-walk estimate.

## 4. Why maximum circuit degree cannot be forced from mere row density

For \(k\ge2\) consider the anchors \(\widetilde t_i=(1,i,i^2,\ldots,i^k)\), \(1\le i\le T\). They form a \(B_k\) set by Newton identities. For any \(i<j\le T/(k+2)\), finite differences give a signed relation among the \(k+2\) anchors with indices \(i+s(j-i)\), \(0\le s\le k+1\), with coefficients \((-1)^s\binom{k+1}{s}\). This relation is a minimal signed multiset of length \(2^{k+1}\): the Vandermonde kernel of these \(k+2\) distinct indices has dimension 1, and its displayed integer vector is primitive (its end coefficient has magnitude 1). Thus short-circuit budgets at least \(2^{k+1}\) produce a clique of size \(\gg_k T\).

Realize such anchors as selected diagonal labels \((h,u_i,u_i)\), with \(u_i=\prod_{j=1}^k p_j^{i^j}\), at fixed shift \(h\) by choosing disjoint actual pairs and one pair of center factors for each label. For \(b\ge2T\), the same input can be padded to all full rows; a greedy extension of the anchors to a maximal \(B_k\) set in the complete label set does not erase their circuits. This disproves a maximum-degree bound for **every** maximal \(B_k\) dictionary based only on full-density existence. It does not concern a carefully chosen dictionary.

Crucially the clique family cannot itself carry a full row: \(v_{p_1}(h/u_i)=v_{p_1}(h)-i\) is injective, so §3 applies with \(L=1\). This separates high circuit degree from high actual incidence. The open task is to bound the weighted circuit mass of suitable charts or excise high-degeneracy portions using the arithmetic of arbitrary full inputs, not merely this diagonal example.

## 5. What optimizing circuit mass can and cannot buy

On the finite graph of augmented states with loops, the minimum of the ordered edge mass \(\eta=\Pr[s\sim t]\) over all laws is \(1/\alpha\), where \(\alpha\) is the independent-set size in the underlying loopless graph. A short proof: if two distinct adjacent states have positive weights, their self and mutual terms sum to the square of their combined mass. Keeping that mass fixed, their interaction with all other states is linear in its split. Move all their mass to one endpoint without increasing \(\eta\). Repeat until the support is independent; on such a set the remaining energy is the sum of squares. Equality comes from the uniform law on a maximum independent set.

An independent family of charts projects to distinct labels (two charts of the same label would collide in a balanced relation and hence touch by a cross-slot minimal block) and gives a \(B_m\) set of labels: after cancelling common occurrences in a balanced equality, the partner condition cannot hold across distinct states. Thus unconstrained optimization of this **particular** weighted graph objective is a packing problem again. The benefit in §§1–2 is arithmetic control of actual incidences and choices of charts before optimizing, not automatic improvement by arbitrary reweighting.
