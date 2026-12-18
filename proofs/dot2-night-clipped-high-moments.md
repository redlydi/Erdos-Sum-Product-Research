# Localizing high multiplicative moments: nearly every actual collision has distant slots

This is an unconditional necessary condition on product fibres and on a fixed test law for Shifts. It does not force the distant alternatives to disappear. "Distant" here only means large reduced rational height, or large multiplicative Weil height in the algebraic extension. The ordinary real ratio may be arbitrarily close to one.

## Weighted compact-box estimate

For the positive rational box F_T={a/b:1<=a,b<=T}, and every fixed integer t>=1, a Fourier sum on its multiplicative group satisfies
$$
 \left\|\sum_{x\in F_T} w_x\chi(x)\right\|_{2t}
 \le \exp\left(O_t\left({\log T\over\log\log T}\right)\right)
 \left(\sum|w_x|^2\right)^{1/2}.
$$
Haar measure on the dual of the finitely generated subgroup of all entries suffices. For arbitrary complex weights one can use their absolute values to majorize the even moment.

**Elementary proof.** Assign the occurring primes independently red or blue; keep x when all primes in its reduced numerator are red, and those in its denominator blue. Its individual retention probability p_x is at least exp(-O(log T/loglog T)), by the classical divisor bound, since the total number of distinct primes in its numerator and denominator is at most O(log T/loglog T). In any retained family there is no cancellation between the product numerators and denominators. A fixed t-fold product has at most d_t(numerator)d_t(denominator) representations as an ordered t-tuple, bounded by exp(O_t(log T/loglog T)); both integers are <=T^t and d_t(k)<=tau(k)^(t-1). Orthogonality followed by Cauchy on each product bounds the 2t-norm of the retained weighted sum by the claimed factor times the Euclidean norm of its weights. Multiply retained weights by 1/p_x so the expected sum is the original one, and use Minkowski. This proof includes nonuniform weights. For t=2 compare the independent [Shteinikov energy theorem](https://doi.org/10.1134/S0371968517010198).

We also use the bounded-individual-degree analogue from [the field and Möbius energy note](dot2-night-field-mobius-energy.md): the same estimate, constant allowed to depend on t and a fixed degree bound, for algebraic entries of that individual degree bound and multiplicative Weil height <=T. There is no bound on their joint field degree. The rational arguments below are independent of this extension.

## Short-ratio matching theorem

Let S be n distinct nonzero positive rationals. A paired edge x,y is short at cutoff Q if H(x/y)<=Q, where H is the maximum of numerator and denominator in lowest terms. For algebraic entries also demand [Q(x/y):Q]<=e on every short edge, for fixed e; H then denotes the absolute multiplicative Weil height. The entries of S themselves need have neither bounded degree nor bounded height.

For fixed m>=2, the sum of weights over product collisions of two m-lists admitting a perfect short matching is at most
$$
 m!\,n^{o(1)}\left(\sum_{x\in S}|w_x|^2\right)^m
$$
if log Q=o(log n loglog n); a tuple contributes the product of the absolute weights of its 2m entries. For unit weights this is n^(m+o(1)). For every fixed eta>0 the o(1) may instead be replaced by eta when Q=exp(c log n loglog n) for a sufficiently small fixed c=c(m,e,eta)>0 and all sufficiently large n.

**Padded clusters.** On the graph of short edges choose an integer radius s uniformly in 1,...,R and independently permute all vertices. Assign x to the first center in its graph ball B(x,s). For a short pair x,y, the union of their two s-balls lies in B(x,s+1); their intersection contains B(x,s-1). Hence the probability of a shared center is at least the arithmetic mean of |B(x,s-1)|/|B(x,s+1)|, which by the geometric mean inequality and telescoping is >=n^(-2/R). Loops require no estimate. After dividing a cluster by its center, its entries have height <=Q^R by the multiplicative height inequality. In the algebraic case their individual degrees are <=e^R by the compositum bound along one path.

For a fixed pairing use m independent partitions, one per slot. Each qualifying pair of m-tuples survives with probability >=n^(-2m/R). For fixed cells U_1,...,U_m the count is bounded by the Haar integral of the product of the m respective squared Fourier absolute values, hence by the product of their squared 2m-norms by Hölder. Multiplicative cell normalization changes a Fourier sum only by a unit-modulus character factor. The compact-box bound, followed by summation over the cells of each partition, gives
$$
 n^{2m/R}\exp\left(O_{m,e,R}\left({R\log Q\over\log\log(Q^R)}\right)\right)
 \left(\sum |w_x|^2\right)^m
$$
for the fixed pairing. The constant may be chosen independent of R in the *rational* case for fixed m. Replace Q by max(Q,n) in upper bounds when useful. Taking R fixed but arbitrarily large proves the o(1) for the stated cutoff, including Q=n^((log log n)^(1-epsilon)) with 0<epsilon<1. For the endpoint with a fixed exponent allowance take R large, then c sufficiently small. A union bound over the at most m! pairings completes the proof. In the rational pair case Q=n^C the choice R comparable to sqrt(loglog n) gives the more explicit excess factor exp(O_C(log n/sqrt(loglog n))).

## Partial matchings and their deficiency

Suppose k slots are matched by short edges, leaving l=m-k>=1 unrestricted. For unit weights, the total number of product collisions with this specified partial matching is at most
$$
 n^{m+l-1+o(1)} .
$$
For l=0 use the separate perfect-matching bound n^(m+o(1)). The same estimates allow an arbitrary fixed exponent loss eta>0 at Q=exp(c log n loglog n) if c is sufficiently small.

**Proof.** Partition independently for the k matched slots. For fixed cells, the Fourier upper bound is the integral of |F_S|^(2l) times the product of |F_Ui|^2, taking F_T to be the unweighted character sum on the indicated set (not the Farey box here). Bound |F_S|^(2l-2) by n^(2l-2). Give each remaining compact cell factor Hölder exponent t>k, a fixed integer; the remaining bare |F_S|^2 factor has exponent p=1/(1-k/t). Interpolation of Parseval and the supremum bound gives ||F_S||_(2p)^2<=n^(1+k/t). The compact estimates and cell summations contribute n^k times the compact-box excess, and the survival loss is n^(2k/R). Thus the exponent is at most m+l-1+k/t+2k/R plus the compact-box excess exponent. Choose t, then R sufficiently large, then c sufficiently small if at the fixed-c endpoint. For k=0 the bound is just n^(2m-1) by solving for the last entry. There are only O_m(1) ways to choose the slots and a matching.

**True small product supports.** Suppose |SS|<=n^(2-d), with d>0 fixed. For every fixed m>=2 let D=floor(m/2)d. Grouping the m factors in pairs gives |S^(m)|<=n^(m-D). Thus for all but o(n^m) left lists their true product row has >=n^(D-delta) alternatives, for any fixed delta>0. Let M be the maximum size of a matching using the short edges between the two lists (repeated draws are separate slots). For almost every left list and for a 1-o(1) fraction of its actual alternatives,
$$
 m-M \ \ge \lceil D\rceil+1 .
$$
Indeed, the total exceptional count from perfect matchings and from l=1,...,ceil D is <=n^(m+ceil(D)-1+eta), for any fixed eta>0, at the subpower cutoff. Choose eta<D-(ceil(D)-1), then take delta positive strictly smaller than half the remaining gap. Markov shows all but o(n^m) left lists have <=n^(ceil(D)-1+eta+delta) exceptional alternatives. Divide by the true lower bound n^(D-delta). With the same strict choices and a single sufficiently small c for the finitely many matching sizes, the conclusion also holds at Q=exp(c log n loglog n). No sumset assumption has been used.

## A genuine Shifts test law

At one fixed physical height h, use the usual bN^2 physical records and fixed covering assignment. Consider the bipartite multigraph on the numerical normalized endpoints u and v, one edge per record. The degree on either side is at most b: a specified numerical coordinate permits at most one actual endpoint for each covering index, and the physical endpoints are distinct on that side within the row. Hence by bipartite edge colouring a matching of at least N^2 records exists, even with repeated normalized pairs elsewhere. Choose exactly n=N^2 of them and take the uniform law on this one actual set. Both u and v are injective on the test labels; the additive h-coordinate is constant so it is automatically balanced in the two lists.

For two lists of iid selected labels, call a slot pair close if **either** H(u_i/u'_j)<=Q **or** H(v_i/v'_j)<=Q. The preceding perfect and partial matching estimates still hold for actual joint equality of both product coordinates. For each of the k matched slots fix its witnessing coordinate (at most 2^k choices); its partition graph then uses just this coordinate. The joint Fourier 2t-norm of any resulting cell is at most its chosen-coordinate norm for unit weights: after expansion all terms count genuine joint collisions, which are a subset of the chosen-coordinate collisions, and the projection is injective. The full multivariate Fourier integral and Hölder work even when different slots choose different coordinates. The bare full-set sum still satisfies Parseval and the same supremum bound. This proves the claimed transfer, without assuming that two separate optimal laws can be combined.

If the actual joint collision probability for this one law at a fixed m is at least N^(-2rho m)=n^(-rho m), its ordered count is >=n^(2m-rho m). Divide the preceding exceptional upper bounds by this number. For rho m>=1, conditional on a true joint collision, with probability 1-o(1) the maximum matching using either-coordinate-close edges has size at most floor(rho m)-1. Set D=(1-rho)m and use the same strict eta<D-(ceil(D)-1) when 0<rho<1. For rho m<1 such a high collision probability is impossible for this test law, since one label is determined by the other 2m-1 at a collision. The estimate concerns the distribution conditional on collisions, not their unconditional scarcity at large m. It does not rule out configurations in which almost all of the needed collision partners genuinely have enormous reduced ratios.
