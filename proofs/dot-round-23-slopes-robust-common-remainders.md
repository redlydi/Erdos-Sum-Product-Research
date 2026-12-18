# Erasure-robust multiplicative remainders and a paid core-arity dichotomy on actual rows

**Uniform-failure inverse, not unrestricted Slopes.** Work in the one failed-uniform physical palette $P$ of size $s\ll_m N^{2\rho}$; the underlying argument below is finite and only needs the stated short actual representations. On every rich row there are $H\gg N^{2-\rho}$ distinct original points with $kL(z)=\sum b_p L(p)$, $1\le k\le m$, $\sum|b_p|\le a=2m-1$. Put $v_p=(1,(v_\ell(r_p))_{\ell})$ for the augmented *multiplicative* palette vector of anchor $p$ (the index $p$ here is a physical anchor, not a prime). Supports and representations below may repeat anchors, and cost counts repetitions. Distinguish an actual row direction from a multiplicative certificate for that direction.

### 1. Exact common remainder from the original thinning

In the [spread-core thinning](dot-round-22-slopes-disjoint-thinned-directions.md) for a fixed rich row, its $k$, core $S$ and signed coefficients on $S$ were fixed BEFORE all the random colors. Each successful color captures at least two actual petals. Thus the exact same group remainder
$$
 u=k(1,(v_\ell(r))_\ell)-\sum_{p\in S} b_p v_p
$$
has short integer representations in every one of those disjoint color blocks, not merely in their rational spans. It may be zero; no nonzero claim is required. The planar translates of the captured points still give true secants as proved there. Moreover the singleton spread bound $\Pr[p\in G]\ll_m H^{-1/a}$ for a uniform petal implies that even after deleting any $c_m H^{1/a}$ specified anchors (small enough $c_m$), most such petals survive. Thus every rational character nonzero on this particular $u$ must be nonzero on $\gg_m H^{1/a}$ anchors of $P$. The character may combine arbitrarily many prime valuations; this is not separate smallness at individual primes.

### 2. A single reusable robust group for every row and every arity

Fix an integer $t\ge1$. For $0\le q\le a$ call a vector robust at cost $q$ if it has an actual signed sum representation in the $v_p$ of length at most $q$ outside **every** prescribed set of at most $t$ anchors. Include zero (the empty word). The total number of candidate vectors is at most $(2s+1)^a$. Every nonzero robust vector has $\lfloor t/a\rfloor+1$ pairwise support-disjoint such representations: while at most $t$ indices have been consumed its robustness supplies another. Set
$$
 J=\max(1,\lfloor (t/(C_a\log(2s+2)))^{1/a}\rfloor).
$$
There is a single partition into $J$ blocks of size $O_a(s/J+\log(2s+2))$ such that EVERY cost-$q$ robust vector, simultaneously for EVERY $q\le a$, has an exact representation of cost $\le q$ on each block. Indeed under independent uniform colors the probability that a fixed block misses all the disjoint words of one nonzero vector is $\le\exp(-J^{-a}(\lfloor t/a\rfloor+1))$: each word has at most $a$ distinct indices, and the candidate events are independent. Union bound over the blocks, vectors and $q$, then binomial size tails, suffice for large enough fixed $C_a$ when $t\le s$; if $t>s$ there are no nonzero robust vectors, and one can instead take any desired partition up to $s$ blocks. For $J=1$ the result holds directly. We only use $1\ll t\le s$ below.

Let $D$ be the rational span of all robust vectors (one can keep the finitely generated integer subgroup for the exact representation claim). If $V_j$ is the rational span on block $j$, then $D\subseteq\bigcap_j V_j$. In particular
$$
 \dim D\ll_a s/J+\log(2s+2),\qquad
 \operatorname{rank}\langle v_p:p\in P\rangle+(J-1)\dim D\le s.
$$
The second inequality follows by passing each $V_j$ to the quotient by $D$ and summing dimensions; it is not an independence assumption. It remains meaningful even when the ordinary full multiplicative rank of the anchor set is large.

### 3. A short common core with many true endpoints; blacklists are paid in the count

On one row fix $k$ shared by at least $H/m$ actual represented points. Choose one actual signed word per such point; they are distinct since the full planar/mixed word determines the point. In the **multiplicative augmented projection** their output is the same known $u=k(1,(v_\ell(r))_\ell)$. For any partial ordered list of $l$ signed occurrences from one point's word, let $y=u-$ its partial augmented multiplicative sum. If $y$ is robust at cost $a-l$, stop. Otherwise there is a fixed blacklist $E(y,a-l)$ of at most $t$ indices meeting every word of that cost representing $y$. Choose these blacklists canonically in advance. The current point's remaining word represents $y$ at that cost, so name one signed occurrence meeting the blacklist and subtract it (choose deterministically if several are available). This has only $2t$ choices **conditional on the fixed row target and previous hits**. It is not a cheap unconditional way to communicate the unknown row identity. Iterate; stopping is guaranteed by depth $a$, since zero is robust.

At each reached leaf a single actual core (signed word) of length $l$ was chosen in common, its remainder belongs to the globally fixed cost-$a-l$ robust list, and every physical endpoint routed there has the same planar core translate and is generated beyond it by at most $a-l$ true signed palette operands. The total leaves are at most $\sum_{j=0}^a (2t)^j\le2(2t)^a$, so every rich row has such a leaf of $\ge H/[2m(2t)^a]$ genuine endpoints. The exact robust *multiplicative* message can be supplied within EVERY §2 block; this latter claim does not turn its substitute word into the same planar endpoint.

More sharply the number of row words whose process reaches depth $L$ (including stopping there) is at most
$$
 (2t)^L(2s+1)^{a-L}
$$
because a depth-$L$ prefix plus its remaining signed suffix determines the initial word, and the suffix can be padded to length $a-L$. Hence whenever this bound is at most $H/(2m)$, some leaf at depth $<L$ has at least $H/[4m(2t)^L]$ actual endpoints. For $t=\lfloor N^\eta\rfloor$, $0<\eta<\min(2\rho,(2-\rho)/a)$ and the original $s,H$, this saves almost $(2-\rho-a\eta)/(2\rho-\eta)$ occurrences from the worst-case core bound $a$ (integer rounding and a fixed strict exponent slack are necessary). Explicitly choose any nonnegative integer $d<(2-\rho-a\eta)/(2\rho-\eta)$ with $a-d\ge1$ and put $L=a-d$; then the required counting bound is $o(H)$ and the selected core uses $<a-d$ signed occurrences. As $\eta\downarrow0$ the ratio approaches $(2-\rho)/(2\rho)=299999.5$. This is a saving in the upper bound on core length, not a claim that every point's original full word had that length. The case $t>s$ cannot occur on a large genuine thick input at these parameters if $H\ll_m(2s+1)^a$, by choosing $\eta<(2-\rho)/a$ as stated.

### 4. A quantitative two-branch resource test

Using the large leaf guaranteed without a depth cutoff, fix one such leaf per rich row. For any fixed integer threshold $L_0<a-1$, rows of core length $l\le L_0$ have their directions in at most $m(2s+1)^{L_0}$ cosets of the multiplicative projection of $D$ saturated in the rational valuation space: a fixed $k$ and fixed core determine the projected class modulo that subspace by division by $k$. On those rows one can apply a low-rank coset energy bound with the actual row weights; no change of their original measure is necessary. For the other rows the leaf's actual translated points use at most $q=a-L_0-1$ remaining signed occurrences. Apply the genuine spread-core **secant** thinning again to this family of at least $H'=H/[2m(2t)^a]$ points per row, retaining their true plane coordinates up to the single fixed leaf translate and dividing by the same $k$. This supplies $\gg_m(H')^{1/q}/\log N$ disjoint actual blocks of the original palette, each revealing direction via a true neutral secant on EVERY one of these long-core rows. The block count is a polynomial improvement over $H^{1/a}$ whenever $H'$ is a positive power and $(\log H')/q>(\log H)/a$ by a fixed multiple of $\log N$; one can choose $\eta$ accordingly. Reusing the *same* partition as §2 is unnecessary and not asserted. Rich surviving rows can again be assigned to these two branches when working on an untrimmed uniform residual; any Fourier estimates must pay the genuine masses of the two branches. Large robust rank and/or a still-positive exponent of dictionary size can remain. This is not a complete Slopes proof.
