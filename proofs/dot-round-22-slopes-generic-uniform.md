# Generic uniform Slopes for every prescribed exponent pattern, with a genuinely compressed arithmetic class

**Positive theorem, not unrestricted rational Slopes.** Fix $m\ge2$. For **each** $N$ and **every** list of distinct exponent vectors $e_1,\ldots,e_N\in\mathbb Z^d$, there is a nonempty Zariski-open subset $U$ of the $d$-dimensional multiplicative torus, defined over $\mathbb Q$, with the following property. For every $g\in U(\mathbb Q)$ with positive coordinates, take $r_i=g^{e_i}$. On **every** valid choice of rational intercepts and physical row points for those slopes, the literal uniform law $\mu$ on the $N^3$ actual labels satisfies
$$
 E_m(\mu)\ll_m N^{-m/2-2m/(2m-1)} .
$$
No bounds on exponent sizes, rank, generators, intercepts or physical coordinates. The constant in the energy bound depends only on $m$, though $U$ itself depends on the entire finite exponent list, $N$ and $m$. For $m=1$, $E_1=N^{-3}$. Finite intersections of these opens allow any prescribed **finite** list of moments at a given size. This does not give the claim at every positive rational specialization, nor one rational generator tuple serving an arbitrary infinite sequence of different sizes or tests.

Every product equality from the exponent vectors holds everywhere. By excluding finitely many more Laurent polynomials one preserves the **iff** for all product lists up to any specified finite length throughout $U$. One can choose $g$ to consist of distinct rational primes in $U$, in which case every multiplicative relation at *any* length agrees exactly with its exponent relation by unique factorization. Arbitrary-order multiplicative independence is not asserted throughout a Zariski-open set. The example in §3 shows why this is not simply a product-energy or a one-place lacunarity theorem.

## 1. Finite avoidance and a hereditary direction bound

Use the [guarded deformation lemma](dot-round-22-slopes-guarded-torus-minors.md). For each $1\le b\le N^3$, any choice of distinct rows, words $w_i\in\mathbb Z^b$ of norm $\|w_i\|_1\le C_m=4m^2$, and a square minor of the row matrix $(-g^{e_i}w_i^T,w_i^T)$, include its determinant in a catalog if it is **not identically zero as a Laurent polynomial** in $g$. Only at most $2b$ rows enter one minor. This catalog is finite regardless of exponent sizes. Exclude its zero loci and all row-equality loci; the union of finitely many proper zero sets does not fill the torus. Distinctness of fixed-length product lists with unequal exponent sums is guarded in exactly the same way. The positive integer grid is Zariski dense by elementary induction on variables; the product of any $d$ infinite disjoint sets of primes is dense by the same argument. Thus these are actual rational/integer existence statements.

At any such good $g$, every family $I$ of the given directions with actual common words
$$
 X(w_i)\ne0,\qquad r_i=Y(w_i)/X(w_i)
$$
in $b$ generators and norm $\le C_m$ must have $|I|\le b^2$. Otherwise the guarded deformation supplies a vanishing numeric minor that becomes nonzero upon $r_i\mapsto r_i t^{\lambda(r_i)}$ for a homomorphism on their actual multiplicative group. The corresponding Laurent polynomial cannot have been formally zero: equal exponent sums imply equal true products and hence equal $t$-weights. Thus the vanishing minor was in the excluded catalog. This argument does not assume the specialization introduced no extra multiplicative relations. It works simultaneously for every restricted point subfamily and every allowable choice of words and physical forms.

## 2. Thick rows force larger real $B_m$ subsets; integrate the peeling

Consider an arbitrary residual set of original labels and a maximal $B_m$ subset of size $s$ in it. All residual labels satisfy $kL(z)=\sum b_iL(i)$ for $1\le k\le m$, $\|b\|_1\le a=2m-1$, by the maximal-palette conflict. If there are $R$ rows each retaining at least $H\ge2$ points, then
$$
 s\gg_m R^{1/2}H^{1/a}.
$$
Here no logarithmic loss for simultaneously covering *every* row is needed. Apply the [spread-core sampling argument](dot-round-22-slopes-disjoint-thinned-directions.md) to EACH such row at inclusion probability $p=A'_m H^{-1/a}\le1$. With constant probability $\ge1/8$ for each row, two actual points on it have a secant represented by a word of norm $\le2a$ entirely on the sampled anchors: first fix denominator, support size and core coefficients on a large family, then capture two distinct petals. If $p>1$ take all anchors instead, whenever $H$ is bounded in terms of $m$; direct subtraction after clearing denominators gives norm $\le4m^2$ in that case. In the nontrivial random case at least $R/16$ rows succeed with probability at least $1/16$ by the first moment and the bound of $R$ on their number. The chance of more than $32sp$ selected anchors is at most $1/32$ by Markov. Hence some actual subpalette of $\ll_m s H^{-1/a}$ anchors supports at least $R/16$ different directions. Its two linear forms are the actual coordinate sums. Apply §1 to obtain the displayed inequality, adjusting the constant for the bounded-$H$ case.

Let a residual have fraction $x$ of all $N^3$ physical labels. At least $xN/2$ rows retain at least $xN^2/2$ points apiece, by counting. While $x\ge1/N$ and $N$ is large, §2 gives a removable actual $B_m$ group of size
$$
 s\gg_m N^{1/2+2/a} x^{1/2+1/a}.
$$
Remove the entire group and repeat, choosing a new maximal group in the current residual. The normalized uniform measure on a $B_m$ group has $E_m^{1/(2m)}\le(m!)^{1/(2m)}s^{-1/2}$. The actual uniform measure is the positively weighted mixture of these measures and its final residual. For an abelian group, $E_m(\nu)^{1/(2m)}=\|\widehat\nu\|_{2m}$, also for positive submeasures. Therefore Minkowski bounds the norm of the sum by the sum of the weighted norms; no independence between the peeled groups is used. Put $\gamma=1/4+1/(2a)<1$. If $\Delta x$ is the removed fraction at starting mass $x$, its norm contribution is $\ll_m \Delta x\,N^{-1/4-1/a}x^{-\gamma}$. The sum of $\Delta x\,x^{-\gamma}$ is at most $\int_0^1 u^{-\gamma}\,du$ by monotonicity on each mass interval, including a final possible jump to zero. The terminal residual contributes at most $1/N$. Since $1/4+1/a<1$ for $m\ge2$, raising the bound to $2m$ proves the claimed exponent. This produces genuine decay linear in arbitrarily large fixed $m$ on the generic arithmetic class, not merely a bounded-moment endpoint.

## 3. Quantitative arithmetic family: all one-place probes stay cheap, products compress

Let $d\to\infty$ be even and use all $N=\binom d{d/2}$ zero/one exponent vectors of weight $d/2$. Fix $m$, let $\rho=1/300000$, $B=\lfloor N^{5\rho/2}\rfloor$, and require avoidance only for $b\le B$. There are at most $\exp(O_m(B\log N))$ relevant nonzero polynomials: for each at most $2b$ row names there are $\le (2b+1)^{C_m}$ choices of its bounded integral word, then at most $4^b$ choices of columns, and the sums over minor sizes and $b$ are absorbed. Each polynomial has degree at most $2Bd$ in the individual prime-generator variables counted in total (no negative exponents in this family).

Draw the $d$ generators independently from the first $L=\lceil\exp(C'_m B\log N)\rceil$ primes, with $C'_m$ sufficiently large. A nonzero polynomial of total degree $D$ has vanishing probability at most $D/L$ on this product grid, by induction in the last variable/leading coefficient. A union bound over the catalog and $O(d^2/L)$ for equal primes shows the required avoidance and distinctness with probability $1-o(1)$. This is an existence and high-probability statement, not an efficient search algorithm. Elementary $p_L=O(L^2)$ gives
$$
 \log\max_i r_i\ll_m d B\log N=N^{5\rho/2+o(1)} .
$$

Peel disjoint $B_m$ groups of **exactly** $B$ original labels until no such group remains. By taking a maximal group of size $<B$ in the residual, any remaining row with at least two points has a secant word of norm $\le4m^2$ on this group. Truncated avoidance therefore leaves at most $B^2$ such rows. The same Fourier triangle inequality yields
$$
 E_m(\mu)^{1/(2m)}
 \le (m!)^{1/(2m)}B^{-1/2}+B^2/N+N^{-2},
 \quad E_m(\mu)\ll_m N^{-(5\rho/2)m}.
$$
In particular this passes the strict target for all large $N$ on every arbitrary valid physical completion for these prime generators.

In contrast all slope-only laws have collision probability at least $(m+1)^{-d}$, since each prime exponent in an $m$-product is in $[0,m]$. Whenever $2\rho m>\log_2(m+1)$, this fails the desired strict bound by a power as $d\to\infty$ (since $\log_2 N=d-o(d)$). Each individual unshifted prime valuation on each direction is just 0 or 1. More strongly, the integer slope set in $[1,H_*]$, $H_*=\max r_i$, occupies $O(1+\log H_*)$ bins for distance to *any* fixed algebraic local center: at a finite place all but at most one integer have valuation in a fixed interval of length $\log_p H_*$ (outside the integral unit ball the magnitude is constant); at infinity all but at most one have comparable-below-$1/2$-excluded distances and a dyadic range of length $O(1+\log H_*)$, or all are within a constant factor for a center far outside the interval. At a finite extension, for integer inputs all but at most one of the attained valuations are **integers** or a single exceptional fractional cutoff: choose an input nearest to the center, then for all others $v(r-a)=\min(v(r-r_0),v(r_0-a))$; $v(r-r_0)$ is integral. Thus there is no ramification loss in counting levels. The [nearest-root simultaneous-menu argument](dot-round-21-slopes-projective-place-escape.md#4-simultaneous-nonlinear-probes-at-one-place-without-a-degree-loss-in-the-exponent) now shows that for *any one place* and any rational probe menu of total degree $N^{o(1)}$, the entire vector of local valuation levels (or real dyadic bins) occupies at most $N^{5\rho/2+o(1)}$ possibilities. Consequently the positive result cannot be read off from a one-place signature count exceeding $N^{4\rho}$, nor from low multiplicative collision probability of the slopes alone at the large fixed moments just specified. It exploits arithmetic outside that dichotomy. The exceptional rational specializations of the generic theorem remain unruled out.
