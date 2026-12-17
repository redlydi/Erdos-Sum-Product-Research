# Endpoint-ratio transfer and density barriers for Shifts

Continuation of [the energy extraction and cube checkpoint](dot-ac-robust-cubes-energy-inverse.md). The statements below do not settle unrestricted rational (AC).

## 1. Raw-to-normalized ratio transfer with arbitrary cover assignments

Fix a nonzero shift \(h\) and select \(M\) raw edges \(e=(x_e,y_e)\). Define \(r_e=y_e/x_e\), \(v_e=c_{j(y_e)}/c_{j(x_e)}\), and \(V=\{v_e\}\). The normalized ratio is \(r_e/v_e\). Since \(y_e=x_e+h\), the map \(e\mapsto r_e\) is injective: \(x_e=h/(r_e-1)\) and \(r_e\ne1\).

Write \(V^{(m)}\) for the set of \(m\)-fold products, allowing repeats. For any one probability law on these edges, with pushforwards \(\mu\) to \(r_e\) and \(\nu\) to full labels, one has
\[
 E_m(\nu)\le |V^{(m)}/V^{(m)}|\;E_m^\times(\mu).
\]
Indeed a full collision forces equality of the two normalized ratio products. Hence the raw product on one side equals the raw product on the other multiplied by some \(w\in V^{(m)}/V^{(m)}\). Ignoring the assignments of \(v_e\) can only enlarge the event. For each fixed \(w\) the resulting probability is the inner product of \(\mu^{*m}\) with a multiplicative translate of itself, at most \(E_m^\times(\mu)\) by Cauchy–Schwarz. Sum over \(w\). No independence between a raw ratio and its covering ratio is assumed.

For example, if the covering factors are from a single geometric progression of length at most \(b\), then \(|V^{(m)}/V^{(m)}|\le4mb+1\), without a height bound on the progression. If the \(M\ge bN^\beta\) distinct raw ratios have a bounded-height model, i.e. have height at most \(N^K\) or lie in a fixed-dimensional bounded-degree rational model with polynomial coefficient bound as in [the specialization estimate](dot-ac-bounded-dimensional-specialization.md), the uniform raw law has \(E_m^\times(\mu)\le N^{o(1)}M^{-m}\). Therefore \(E_m(\nu)\ll_m b^{1-m}N^{-\beta m+o(1)}\). In particular \(\beta>2\rho\) suffices for every fixed \(m\), with no height restriction on the normalized ratios or the covering factors. More generally the transfer uses the actual number of quotient products, not a geometric-progression assumption.

A separate counting constraint requires no energy estimate. Let \(R=\{r_e/v_e\}\) and \(U\) be the actual set of center factors. Then \(M\le|R||U/U|\), because the normalized ratio and its covering ratio determine \(r_e\), and \(r_e\) determines the edge. For each \(d\in U/U\) choose a representation \(a_d/b_d=d\); the map \((d,u)\mapsto(a_d u,b_d u)\) injects \((U/U)\times U\) into \((UU)^2\). Thus \(|U/U|\le K^2|U|\) if \(|UU|\le K|U|\). If the selected labels are contained in an affine Boolean cube and at most \(k\) direction vectors are nontrivial in the normalized endpoint ratio, then \(|R|\le2^k\). Hence \(M\le 2^k K^2 b\): a core of \(\gg bN^2\) with \(K=N^{o(1)}\) must vary in at least \((2-o(1))\log_2N\) ratio directions. This conclusion needs only the indicated number of nontrivial directions, not an independence condition on them.

## 2. A density bound for a single normalized ratio, with arbitrary centers

Suppose \(v/u=\kappa>0\) is constant across the selected normalized endpoint pairs \((u,v)\). Write \(c_L,c_R\) for the covering factors at each edge. Then
\[
 d=h/u=\kappa c_R-c_L .
\]
Use the bipartite graph on the distinct \(c_L\) and the distinct \(\kappa c_R\), at most \(b\) vertices on each side. Each selected raw edge is a graph edge of signed right-minus-left increment \(d\). There are no parallel edges: its pair of centers fixes \(d\), hence \(u=h/d\) and the two raw endpoints. At each vertex a given increment identifies the neighbor.

Let \(D\) be the set of increments occurring. If \(D\) has unique \(k\)-term additive sums up to permutation, then
\[
 M\le 4b\bigl(k+(bk!)^{1/k}\bigr).
\]
Prune vertices of degree below \(M/(4b)\), losing at most \(M/2\) edges. From any remaining vertex, take \(k\)-step walks with distinct increments along each walk; at most \(k\) choices are forbidden at any step. When \(M/(4b)>k\), there are at least \((M/(4b)-k)^k\) walks. Two walks with the same destination have equal signed sums, alternating signs with parity. Move their negative terms to the opposite sides; both expressions are \(k\)-term sums, so their multisets match. Since each walk's increments are distinct, this makes its positive increment set and its negative increment set equal to those of the other walk. There are at most \(k!\) orders of those increments, and a starting vertex and the order determine at most one walk. At most \(b\) destinations are possible. The conclusion follows, including the case \(M/(4b)\le k\).

In particular, with \(b\le N^B\), any \(\delta>0\) and fixed \(k>B/\delta\), this rules out \(M\ge bN^\delta\) for large \(N\). It applies to diagonal normalized cubes \(u=\prod_j p_j^{-\epsilon_j}\) whose physical increments \(h/u\) form a sufficiently lacunary multiplicative cube. For example take \(p_j>2k\prod_{i<j}p_i\); for distinct ordered positive products, the larger is more than \(2k\) times the smaller, by considering the highest index on which the bit patterns disagree. After cancellation the largest remaining term cannot be cancelled by the other at most \(2k-1\) terms, so the products have unique \(k\)-sums. This excludes densification for this family even when no restriction is imposed on the covering centers' product set.

**Necessary energy for general increments.** For any law \(\sigma\) on \(D\), write \(r_d\) for the number of selected edges of increment \(d\). Then
\[
 E_m^+(\sigma)\ge \frac1b\left(\frac{\sum_d \sigma(d)r_d}{b}\right)^{2m}.
\]
Indeed the weighted bipartite adjacency matrix has entries \(\sigma(d)\) at edges and operator norm at least \(\sum_d\sigma(d)r_d/b\) by testing normalized constant vectors on the two sides. The trace of its alternating \(2m\)-walk operator is at least that norm to the \(2m\)-th power. Each closed walk yields equal additive \(m\)-sums of increments and is fixed by its increment sequence and one starting left vertex. The trace is therefore at most \(bE_m^+(\sigma)\). In particular uniform \(\sigma\) replaces the numerator by \(M/|D|\). If one instead restricts to increments each occurring at least \(r_*\) times, the bound holds with \(r_*\) for every law on those increments. This is a necessary, not sufficient, condition for density.

## 3. Optimality of the abstract unique-sum extraction exponent

The earlier extraction exponent \(1/(2m-1)\) is optimal up to subpower factors for every fixed \(m\ge2\) if only optimized energy is used, even in \(\mathbb Z\). Let \(R\) be a uniformly random \(\lfloor n^{1/m}\rfloor\)-subset of \([n]\). [Dellamonica–Kohayakawa–Lee–Rödl–Samotij, Theorem 6](https://users.ime.usp.br/~yoshi/MSs/B_h/B_h-sets.pdf#page=3) gives \(L_m(R)=n^{1/(2m-1)+o(1)}\) with high probability: \(1/m\) lies in their middle interval. Their definition allows repeats and agrees with uniqueness up to permutation.

For the energy comparison, the expected number of ordered collisions is \(O_m(n)\). Trivial collisions, with matching multisets, contribute at most \(m!|R|^m=O_m(n)\). For each nontrivial equality pattern using \(k\) distinct integers, at least one signed coefficient after grouping equal integers is nonzero. After fixing the other \(k-1\) numbers this chooses at most one value of the remaining integer, so there are \(O_m(n^{k-1})\) ambient solutions. Each is included with probability at most \((|R|/n)^k\) by hypergeometric sampling. Over the finitely many patterns and \(k\le2m\) this contributes \(O_m(n)\). By Markov the energy-count condition holds with a fixed positive probability, and intersects the high-probability unique-sum bound. For such realizations the uniform law has \(E_m=O_m(1/n)\), whereas any law on \(R\) has energy at least \(1/(mn)\) from the size of its additive \(m\)-sum support. Hence \(L_m(R)=e_m(R)^{-1/(2m-1)+o(1)}\). This is an application of the cited random-set theorem; it does not assert tightness within rational Slopes or Shifts.

**Next gap.** Rational Slopes is not an arbitrary set in a torsion-free group, so better extraction would need to exploit its rich lines. For Shifts, the graph and ratio bounds remove some densification routes but do not rule out cubes with strongly colliding physical increments or configurations not near a single normalized ratio.
