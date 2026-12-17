# Round XI: the large-moment tail is universally cheap

**PROVEN arithmetic counterexamples to a one-moment exclusion, and a sharpening of the finite-area criterion.** Both exact AC types admit full physical configurations, with actual distinct endpoints and all required edges, satisfying stronger growing-moment compression than [the Round-X extraction](dot-ac-round-10-finite-size-area.md). This does **not** make them witnesses coming from a bad integer set, refute AC at arbitrarily large fixed moments, or refute Erdős–Szemerédi. It does show that a contradiction cannot follow from the physical incidence definition and that single moment's return/collision bounds alone.

We use base-two logarithms. For Slopes at size $M\ge2$ write $L=\log M$. If $M$ distinct positive integral slopes $\sigma_j\le H$ are specified, take $j=0,\ldots,M-1$, $x=jM^2+k$, $1\le k\le M^2$, and $y=j(1+M^3H)+\sigma_j x$. All first coordinates are distinct; all second coordinates are distinct by the disjoint output blocks. The inputs are at most $M^3$ and the outputs at most $M(1+M^3H)$.

The elementary prime estimate $p_d=O((d+1)^2)$ suffices below: $\binom{2a}{a}\ge 2^a$ and each prime power dividing it contributes at most $2a$ (in the factorial valuation difference each power of a prime contributes 0 or 1). Thus $(2a)^{\pi(2a)}\ge 2^a$, which yields the claim for large $d$, and changing a constant covers the rest.

## Same Slopes configuration for all moments

Set $r=\lceil L\rceil$, take any $M$ squarefree divisors of the first $r$ primes' product $P$, and use $H=P$. Here $\log H=O(L\log(2L))$. At every $m\ge1$ the number of possible mixed aggregates is at most
$$
 (1+mM^3)(1+mM(1+M^3H))(m+1)^r,
$$
the last term counting prime exponents of the product. A law supported on $K$ outcomes has collision probability at least $1/K$. Thus *every* law on these labels satisfies
$$
 -\log E_m(\nu)/(m\log M)\le C[\log(2L)+\log(m+1)]/m. \tag{1}
$$
This already confines the potentially relevant universal area to much smaller moments than the Round-X pivot extraction.

## Moment-adapted Slopes: sharper universal tail

For $4\le m\le M$ set $s=\lceil\sqrt m\rceil$, $g=\lceil L/\log s\rceil$. Use $gs$ distinct primes, split into $g$ blocks of $s$ primes each, and choose one prime per block. There are $s^g\ge M$ different slopes, of size at most $H=p_{gs}^g$. Their product exponents for an $m$-fold aggregate lie between $0$ and $m$. The logarithm of the aggregate support is therefore at most
$$
 C[L+\log(m+1)+g\log(2gs)+gs\log(m+1)].
$$
Since $g=O(L/\log(m+1))$ and $\log(2gs)=O(\log(2L)+\log(m+1))$, the normalized quantity on the left of (1) is now at most
$$
 C\left[m^{-1/2}+\frac{\log(2L)}{m\log(m+1)}\right].\tag{2}
$$
For $m>M$, (1) is $O(m^{-1/2})$; for $m<4$ enlarge the absolute constant using the $M^3$-label trivial bound. The infimum over configurations in the Round-X profile can use a different physical configuration at each $(M,m)$; (2) is therefore valid for the profile at all sizes and moments. For the weighted window maximum $q_N$ it remains valid with $L=\log N$ since $\log M/\log N\le1$. In particular, unconditionally,
$$
 \sum_{t\ge T}q_N(2^t)\le C'\left[2^{-T/2}+\frac{\log(2\log N)}{2^T(1+T)}\right].\tag{3}
$$
Thus any tail beginning at $m_0=2^T$ with $m_0\log(m_0+1)\gg\log(2\log N)$ in the sense of a ratio tending to infinity is $o(1)$. In particular the entire area around and beyond $2^{\Theta(\sqrt{\log N})}$ tends to zero **without any hypothesis on bad sets**. This does not preclude mass escaping to much more slowly growing moments.

For a hypothetical bad sequence use the centered Round-X bound on $t<T$ and (3) on the tail, for instance with $T=\lceil\log_2(2+\log_2(2\log N))\rceil$. Then $T=o(\log n)$ and (3) tends to zero. This removes the whole earlier additive $36876D$ correction:
$$
 \limsup_{\rm bad}\sum_{t\ge0}q_N(2^t)\le896D/\lambda.
$$
Consequently an entire-profile liminf strictly above $896D/\lambda$ suffices for ES in the same fixed-$\delta$ reduction. No such lower bound is obtained here.

## Exact Shifts with all large moments cheap

Set $X=N^8$, $Y=\lfloor(\log N)^4\rfloor$ and $k=\lfloor\log X/\log Y\rfloor$. Products of $k$ distinct primes at most $Y$ form a set $S\subset[1,X]$ with
$$
 |S|\ge \binom{\pi(Y)}k\ge(\pi(Y)/k)^k\ge N^{6-o(1)}.
$$
Indeed, the central binomial estimate above gives $\pi(Y)\gg Y/\log Y$, $k=(2+o(1))\log N/\log\log N$, and $\log(\pi(Y)/k)\ge(3-o(1))\log\log N$. All unordered distinct pairs yield positive differences (larger minus smaller), giving $N^{12-o(1)}$ representations in total. If fewer than $N$ positive shifts had $>8N^3$ representations, at most $8XN^3+NX=O(N^{11})$ would result, a contradiction. Keep $N$ rich shifts. Greedily choose $N^2$ pairs for each, globally avoiding previously used endpoints. At most $2N^3$ endpoints are used at any step; each excludes at most two pairs of the current shift. This produces the exact Shifts configuration with $b=1$, center 1, all $2N^3$ endpoints distinct.

For every law its $m$-fold output is supported on at most
$$
 (mX+1)(1+m\log X)^{2Y}
$$
outcomes: the two separate endpoint products involve only primes at most $Y$, and the additive shift total is bounded by $mX$. This is a true physical example, not a model with independent endpoint assignments.

## Explicit common-return sets at the extracted scale

Both same-configuration examples admit common sets with constant return for **all** labels, not just small aggregate support. In each additive coordinate use the integer interval $[0,16H_*]$, where $H_*$ bounds the largest absolute displacement in that coordinate. In each multiplicative coordinate covered by at most $R$ primes and individual exponents at most $J$, use the corresponding exponent box $\{0,\ldots,\lceil16R J\rceil\}^{R}$ interpreted as positive rationals. A nonnegative move in a coordinate box retains at least $1-\sum_{p}J/(\lceil16R J\rceil+1)\ge15/16$ by the union bound. The additive intervals also retain at least $15/16$. The three-coordinate cartesian product $W$ has return $p>1/2$ uniformly. For the Slopes primorial example $\log |W|=O(\log N\log(2\log N))$; for Shifts $\log |W|=O((\log N)^4\log(2\log N))$. In particular at $m=2^{\Theta(\sqrt{\log N})}$ these are much smaller than the Round-X allowance $\log|W|=O_\delta(m\sqrt{\log N})$.

At that moment (in either example) $\log$ of the aggregate support is only polynomial in $\log N$. For any $B_m$ palette $P$, its distinct $m$-term words give at least $(|P|/m)^m$ outputs. Consequently $|P|\le m\,2^{o(1)}$ at this scale, simultaneously for *all* such palettes, and the maximal-palette bounded-word criterion follows exactly as in Round X. Removing these examples would need more than the displayed physical conditions and the extracted estimates at that scale; small/fixed moment arithmetic or more of the original bad set's structure could distinguish them.