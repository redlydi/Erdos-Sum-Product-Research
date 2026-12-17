# Round XIX: a weighted mixed-switch moment, and why neither forecast shore can be too short

**PROVEN.** No external sum–product theorem is used. This is a joint restriction on *genuine sum and product alternatives at the same edge*, on arbitrary restricted rectangles. The grid inverse used is B. Murphy, [*Upper and lower bounds for rich lines in grids*, Theorem 4](https://arxiv.org/pdf/1709.10438), complex case. Asymmetric sum–product **support** expansion is already studied in that paper; this statement bounds a weighted physical simultaneous-fiber moment and applies even to deletions and comparison transcripts.

Let $U,V$ be finite sets of positive rationals, $m=|U|$, $M=|V|$, and $G\subseteq U\times V$ any graph. For $e=(u,v)\in G$, let $r_+(e)$ and $r_\times(e)$ count its actual alternatives IN $G$ at the same sum and product, respectively, including $e$. Set
$$
 \Omega={1\over m^3 M}\sum_{e\in G}r_+(e)r_\times(e).
$$
Thus $0\le\Omega\le1$. If $\Omega>0$ and $J\ge1$ is an integer satisfying $(\Omega/4)^{2^J}\ge 1/M$, then
$$
   (\Omega/4)^{C2^J}\,M^{-C/J}\ \ll\
       {\log(2m)\over \Omega m},                              \tag{1}
$$
where $C$ and the hidden constant are absolute. No regularity or independent-neighbor assumptions are made. The same bound with $U,V$ exchanged uses the corresponding normalization.

**Proof.** At $e=(u,v)$ pick independently a true alternative $(i,v')$ at its sum and $(j,v'')$ at its product. Thus $i,j\in U$, $v'=v+u-i$ and $v''=uv/j$ belong to $V$. Fixing the ordered physical triple $(u,i,j)$, the resulting points $(v',v'')$ lie on the nonvertical line
$$
 y=(u/j)(x-(u-i)).
$$
The map $v\mapsto (v',v'')$ is injective for that triple. There are exactly $\Omega m^3M$ rooted triples with anchor $v$, and at most $M$ anchors for each triple. Thus at least $\Omega m^3/2$ triples have at least $\Omega M/2$ anchors and yield $\Omega/2$-rich lines of the actual $V\times V$ grid. Several triples can give the same line. A slope class contains at most $m^2$ triples in total (given $u,i$ the nonzero slope fixes $j$). A pencil through any fixed point $(x_0,y_0)$ contains at most $m^2$ triples (given $u,j$, $i=y_0 j/u-x_0+u$). Both bounds also hold for any selection of triples and when the point is on an axis.

Partition the distinct selected lines by dyadic range of the number of selected triples inducing them. There are $O(\log(2m))$ bins. One bin carries $\gg\Omega m^3/\log(2m)$ triples. In that bin every parallel/concurrent subfamily has fractional *line* count $\ll m^2\log(2m)/(\Omega m^3)$, since weights differ by less than two. Murphy's theorem supplies a subfamily occupying fraction $\gg(\Omega/4)^{C2^J}M^{-C/J}$ under the stated size condition. This proves (1).

### Uniform polynomial gain on the smaller side

Fix $s>0$. There is $e=e(s)>0$ with the following implication for large $n$. Suppose $m,M\le n$, $G$ has density at least $1/2$, and each retained edge has $r_+,r_\times\ge n^s$. Then
$$
                    m,M> n^{s+e}.
$$
Indeed $m,M\ge n^s$ already, since a fiber injects into each shore. If $m\le n^{s+e}$ then $\Omega\ge\tfrac12 n^{-2e}$. Choose fixed $J$ with $C/J<s/4$, then $e$ so small that $2e2^J<s/2$ and $2e(1+C2^J)<s/4$. The size condition follows from $M\ge n^s$. Inequality (1) would require $m\ll_J n^{C/J+2e(1+C2^J)}\log(2n)=o(n^s)$, a contradiction. Swapping the two shores finishes. The proof tolerates density $n^{-\zeta}$ and both exponents $s-\zeta$ for a sufficiently small fixed $\zeta=\zeta(s)>0$: replace $2e$ in the bounds on $\Omega$ by $2e+3\zeta$ and $s$ in the antecedent $M\ge n^s$ by $s-\zeta$. It suffices that the sum of the two log-degrees be large and that both shores already be polynomial-sized; equation (1) states the general tradeoff.

### Unconditional input to the two-deficit forecast

Suppose $|A+A|\le n^{2-\delta}$, $|AA|\le n^{2-d}$, and set $s=\min(d,\delta)$. In the [minimum forecast theorem](integer-round-19-padic-minimum-forecasts.md) take its $\lambda,b>0$ much smaller than the $\zeta(s)$ just specified and $W\le cN$ with $c=c(d,\delta)$. After the one common pruning, a random original pair lies, except on polynomially small mass, in a leaf with surviving graph density at least $1/2$, and all its retained edges have both degrees at least $n^{s-\lambda-b}$. Equation (1) now forces **both actual leaf shores** to have size $>n^{s+e(s)}$ (decrease $e$ if necessary). Merely applying the trivial fiber bound would yield only $n^{s-\lambda-b}$. This works for *any* transcript for which the two separate cheap forecasts hold to the indicated margins, not just these p-adic minima. No small-shore assumption is being made about the original input; this is a limit on how far a legitimate low-price splitter can shrink it. It is not a reduction to a square of size $n^{s+e}$ and not an unrestricted ES proof.

For comparison only, if a particular full rectangle has *support* bounds $|U+V|,|UV|\le m M n^{-\xi}$, Plünnecke's inequality implies $|V+V|,|VV|\le m M^2 n^{-2\xi}$ (e.g. choose a nonempty growth-minimizing subset of $U$ for each operation separately). This makes a genuine same-shore support saving if $m<n^{2\xi}$ by a power. It is not valid to insert the larger near-original graph-degree exponent in place of $\xi$ in this argument: the full-support bound after charging atypical pairs may be substantially weaker.

### Audit and checks

In the [finite enumerator](../experiments/round-19-min-switch-forecasts.js) 961 actual positive-integer rectangles and 2,883 restricted graphs give 26,896 exact sorted-switch incidences. Enumeration checks the mixed moment equals the true line-anchor sum; 183 parallel and 14,300 finite pencil checks verify the *weighted* $m^2$ cap in all tested cases. The conditional forecast arithmetic is separately checked there in 7,817 comparison nodes (20,224 original ordered-pair/node visits), including ties and path-dependent names. These are unit checks, not a verification of Murphy's theorem or an ES certificate. The proof of (1), the precise density thresholds, and the antichain/peeling argument in the companion note were also reciprocally reviewed.