# Search, falsification and a mixed-moment estimate

Run `python3 experiments/search.py` from the repository root. The script rewrites
[results.json](results.json) using only the Python standard library. The reference
run used CPython 3.12.16, seed 172939, about 15 seconds on one core. All counts
use ordered pairs, including the diagonal. Each saved witness is checked by a
second implementation enumerating the full Cartesian square.

In the JSON, S and P are the sum and product cardinalities. E+ and Ex are their
respective energies. We also record

$$
 M(A)=\sum_{a,b\in A} r_+(a+b)r_\times(ab).
$$

Here the multiplicities use the same set A. Hölder applied to the three
factors $(r_+r_\times)^{1/3},r_+^{-1/3},r_\times^{-1/3}$ on ordered pairs
gives $n^6\le M S P$. Thus a uniform $M\le n^{3+o(1)}$ would imply an
exponent of $3/2-o(1)$. This implication alone cannot give the target exponent.

## Numerical checks

The 32 family records cover ordinary and shifted arithmetic progressions,
geometric progressions, full divisor sets, uniform samples without replacement,
unions, odd coefficients times powers of two, and three sets of dilates.
The exhaustive search checked every subset of $[18]$ of size at least two
(262125 sets). The JSON gives tie counts and the first lexicographic witness
for each optimum at each size. Annealing swaps one element at a time in
$[5n]$, cooling geometrically for 2500 steps per restart. One start is
the initial interval, five are random. For the cardinality objective ties
are resolved by smaller $S+P$. The second objective maximizes M.

| Search | n | S | P | E+ | Ex | M |
|---|---:|---:|---:|---:|---:|---:|
| Exact minimum of max(S,P) in [18] | 7 | 18 | 18 | 151 | 175 | 563 |
| Exact minimum of max(S,P) in [18] | 8 | 20 | 22 | 236 | 236 | 908 |
| Heuristic minimum in [60] | 12 | 41 | 35 | 564 | 764 | 3080 |
| Heuristic minimum in [100] | 20 | 71 | 84 | 2716 | 2684 | 18648 |
| Heuristic minimum in [160] | 32 | 152 | 155 | 8488 | 9152 | 78096 |

**REFUTED.** The interval need not maximize M at fixed cardinality.
At $n=5$, $\{1,2,3,4,6\}$ gives 209, exceeding the interval value 171
(obtainable with `measure(list(range(1,6)))`). The heuristic records
do not assert global optimality.

**REFUTED.** The stronger uniform $M=O(n^3)$ fails even for intervals,
as proved below. Also $\min(E_+,E_\times)\le n^{3-\delta}$ for a fixed
$\delta>0$ fails for arbitrarily large n. In $[k]\cup\{2^{2k+i}:0\le i<k\}$
each energy is at least $k^4/(2k-1)$ by Cauchy applied to the corresponding
half. This familiar obstruction motivates testing multiplicities at the
same pair.

## PROVEN — a bound for dilates of an interval

Let $G\subset\mathbb R_{>0}$ be a finite nonempty set of h scales,
$m\ge1$ an integer, $[m]=\{1,\ldots,m\}$, and $\varnothing\ne A\subset G[m]$,
where $G[m]=\{gb:g\in G,b\in[m]\}$. Put
$\kappa=\max_{x>0}|G\cap[x,2x)|$ and $L=1+\log m$. Then

$$
 M(A)\ll \kappa^3(h^2 m^3+h^3m^2)L^2.
$$

All implied constants are absolute. No uniqueness of factorization or
integrality of G is needed. The powers of h and m are simultaneously
attained up to one logarithm for $\kappa=1$. Priority for this estimate
is unverified. It concerns a restricted class only.

**Product count.** Fix $g_1,g_2,g_3\in G$. We claim that the number of
choices of $g_4\in G$ and $b_1,\dots,b_4\in[m]$ with
$g_1g_2 b_1b_2=g_3g_4 b_3b_4$ is $O(\kappa m^2 L)$.
For $1\le u\le m$ the product energy of $[\lfloor u\rfloor]\times[m]$
is at most $2um L$. Indeed, if $xy=x'y'$ with $x,x'\le u$ and
$y,y'\le m$, write $x=di,x'=dj$ in reduced ratio. Then $y=ej,y'=ei$.
There are at most $2t$ choices for $(i,j)$ with $\max(i,j)=t$ and
at most $um/t^2$ choices for $(d,e)$. Summing gives the estimate.

Write $\rho=g_3g_4/(g_1g_2)$, and group values by
$2^k\le\max(\rho,1/\rho)<2^{k+1}$ for $k\ge0$. There are at most
$2\kappa$ choices of $g_4$ per group (a right-closed, left-open
dyadic interval also has occupancy at most $\kappa$ by finiteness).
On the smaller side of $b_1b_2=\rho b_3b_4$ in terms of **unscaled**
products, one factor must be at most $u=m2^{-k/2}$. If $u<1$ there are
no solutions. Otherwise choose which factor is small, then apply
Cauchy to the two product multiplicity functions after rescaling one
by $\rho$. Scaling is injective, so for each $g_4$ the count is at most
$2(2umL)^{1/2}(2m^2L)^{1/2}=4m^2 L 2^{-k/4}$. Summing a geometric
series proves the claim. In particular $E_\times(A)\ll\kappa h^3 m^2 L$.

**Separation of pairs.** Assign each element of A one representation
$gb$. A pair is close if its larger assigned scale is at most m times
the smaller one, and far otherwise. The number of ordered close scale
pairs is $O(h\kappa L)$ by dyadic subdivision. The product count gives

$$
 \sum_{(a,b)\ \mathrm{close}}r_\times(ab)\ll h^2\kappa^2 m^2 L^2.
$$

For any sum s, the larger summand belongs to $[s/2,s)$. For every
coefficient in $[m]$ at most $\kappa$ scales can give such a summand,
so $r_+(s)\le2m\kappa$. Moreover $r_F(s)$, the number of ordered far
representations, is $O(\kappa L)$. In a far pair the larger scale g
lies in $[s/(2m),s)$, and the smaller summand is strictly below g.
Thus the larger coefficient is $\lfloor s/g\rfloor$, determining both
summands up to order. Count g by dyadic subdivision.

In M the contribution from close pairs is therefore
$O(h^2\kappa^3 m^3 L^2)$. For far pairs split $r_+=r_F+r_C$.
The $r_F$ term costs $O(\kappa L E_\times(A))$. The $r_C$ term costs at most

$$
 n\sum_s r_F(s)r_C(s)\ll n\kappa L\cdot h\kappa L m^2
 \le h^2\kappa^2 m^3 L^2
$$

since $r_\times\le n$ and each close scale pair gives at most $m^2$
ordered pairs. Combining proves the bound.

**Direct cardinality corollary.** For $\alpha=n/(hm)$,
$\max(S,P)\gg \alpha^4 n^2/(\kappa^2 L^2)$.
If at least half the pairs are far, $S\gg n^2/(\kappa L)$.
Otherwise $n^2\ll h\kappa L m^2$, hence $h\ll\kappa L/\alpha^2$.
The energy bound gives $P\gg n^4/(\kappa h^3m^2L)
=\alpha^2 n^2/(\kappa hL)$, as required. This argument uses the
separation and product estimates directly. It does not derive the
corollary from Hölder.

**Lower examples.** For $B=[m]$, $M(B)\gg m^3 L$. To see this,
take coprime $1\le j<i\le m/8$ and integers
$m/(4i)\le d\le m/(2i)$, $1\le e\le m/(2i)$.
Then $(a,b,c,f)=(di,ej,dj,ei)$ satisfies $ab=cf$ and
$m/4\le a+b\le m$, so $r_+(a+b)\ge m/4-1$. Each quadruple
determines the parameters by reducing $a/c$. There are
$\gg m^2/i^2$ choices for $(d,e)$.
The sum of $1/i^2$ over these coprime pairs is $\gg \log m$ for
large m. Indeed for $T=4^k\ge8$ at least $T^2/4$ pairs in $[T]^2$
are coprime, since $\sum_{d\ge2}d^{-2}\le1/4+\int_2^\infty x^{-2}dx=3/4$.
Remove the square $[T/4]^2$ and take half by symmetry. Each resulting
block with $T\le m/8$ contributes an absolute positive constant.
Bounded m can be absorbed in the implied constant. This proves the
lower bound and implies $E_\times(B)\gg m^2 L$ because $r_+\le m$.

Finally take $G=\{Q^i:0\le i<h\}$ for an integer $Q>\max(2,m^2)$,
and $A=GB$. The layers are disjoint and $\kappa=1$.
Products with the same exponent sum have at least the coefficient
multiplicity times the exponent-sum multiplicity. Therefore
$M(A)\ge E_\times(A)\gg h^3m^2L$ by Cauchy on the $2h-1$ exponent sums.
For each layer i, pairs inside it retain at least their sum multiplicity
in B, and their product multiplicity is multiplied by at least
$1+2\min(i,h-1-i)$. Summing these weights gives at least $h^2/2$.
Thus $M(A)\gg h^2m^3L$ as well.


`python3 experiments/graph-residue-checks.py` reproduces 2,160 graph likelihood tests, 3,678 ordered residue cases, 207,886 affine pair/operation checks, 174,752 peeling pair/operation checks, and 48 exact product counts. These are finite checks, not proofs of the asymptotic statements.


Run `python3 experiments/full-attack-checks.py` for 20,649 mixed-prime exact digit likelihood checks, 5,460 matched CRT pair checks, and 256 exact weighted cross-energy checks. These are finite checks, not formal proofs.
