# The height loss and a mixed multiplicity consequence

Use the notation and hypotheses of [the collision theorem](collisions.md), in particular the same cells and $L\ge1$. Write $P=|AA|$.

## PROVEN — the order of the log-height loss is necessary

Even when $r=0$, a factor $\exp(o(L/\log L))$ in place of $\exp(O(L/\log L))$ in the bound for $B_k$ is impossible for any fixed $k\ge2$. The example is of the classical Erdős–Szemerédi type. We give the details to quantify the obstruction for this particular estimate.

Let $N$ be the product of the first $j$ primes, $D$ its divisor set and $C=\{b\le N:(b,N)=1,\ b>0\}$ in the integers. Put $A=CD$. The two factors of each element are uniquely recovered by taking its gcd with $N$ and the remaining quotient. The $i$th prime is at least $i+1$, so by the Chinese remainder theorem

$$
 n=2^j\varphi(N)\ge 2^j N/(j+1).
$$

All elements are at most $N^2$, hence $L=2\log N$ works with trivial group. We have $P\le N^2 3^j$ by counting possible coefficients and possible exponents $0,1,2$ independently. Moreover $|kA|\le kN^2$. Thus

$$
 B_k\ge n^k-k!k N^2=(1-o(1))n^k,\qquad
 \frac{B_k}{n^{k-2}P}\ge (1-o(1))\frac{(4/3)^j}{(j+1)^2}.
$$

By the prime number theorem $L\sim 2j\log j$, proving the claim. It is also impossible to improve the order of this loss for the mere cardinality bound $\max(|A+A|,P)\ge n^2/F$ in this class. Here $\log n\sim\log N$, so this is not a fixed power saving in $n$. The example places no lower bound on the necessary dependence on $r$.

## PROVEN — simultaneous concentration at the same pair

Define $M$ as in [the experiments](../experiments/README.md). With $F=\exp(O(1+r+L/\log(2+L)))$, we have

$$
 M(A)\ \le\ 2 E_\times(A)+F n P\ \ll\ F n^3. \tag{1}
$$

To see this, expand the additive multiplicity at each ordered pair. Permutations contribute at most $2E_\times(A)$. The rest is the sum of $r_{AA}(ab)$ over non-permutation solutions $a+b=c+d$. As proved in the energy consequence of the collision theorem, for any fixed one of the four cells there are at most $\exp(O(1+r))$ possible triples of remaining cells.

Fix the cells $X,Y,Z,W$ of $a,b,c,d$. For a given $(a,b)$ there are at most $\min(|Z|,|W|)$ completions. We claim

$$
 \sum_{a\in X,b\in Y} r_{AA}(ab)
 \le \exp(O(1+r)) R^4 n \sqrt{|X||Y|}, \qquad
 R=\max_{d\le e^{3L}}\tau_3(d).
$$

Indeed for $ab=ef$ with $e,f$ in cells $I,J$ the centers obey
$\|U_X+U_Y-U_I-U_J\|_1\le 12L$. For fixed $I$ there are $\exp(O(r))$ possible $J$ by packing, and conversely. For each such choice the number of equalities is bounded, by Cauchy applied to the two product multiplicity functions and Step 2 of the theorem, by $R^4\sqrt{|X||Y||I||J|}$. Summing uses $2\sqrt{|I||J|}\le |I|+|J|$ and the degree bound just proved.

Now $\sqrt{|X||Y|}\min(|Z|,|W|)$ is at most the sum of the four squared sizes. Summing over admissible quadruples costs at most $\exp(O(1+r))\sum_U m_U^2$ for this factor. Since $\sum_U m_U^2\le\exp(O(r))R^4P$, this proves the first inequality of (1). The second follows from $P\le n^2$ and $E_\times(A)\le n^3$.

The $FnP$ term can alternatively use the smaller quantity $\exp(O(1+r))R^4 n\sum_U m_U^2$. For a union of an interval and a large geometric progression, both individual energies can be cubic. Inequality (1) controls the product of local multiplicities averaged over the *same* pair in this class.
