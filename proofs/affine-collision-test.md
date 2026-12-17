# A collision test with many disjoint witnesses

This is an unconditional reduction, not a proof of the collision test. It replaces both pointwise arithmetic estimates in [the cube argument](astra-cube-graph.md) by tests with many simultaneous witnesses. In particular, a single bad difference, or even one collision for each of many slopes, is insufficient to obstruct this version.

Use the abelian groups $\mathbb Q^2\times\mathbb Q_{>0}$ and $\mathbb Q\times\mathbb Q_{>0}^2$, with addition in unrestricted coordinates and multiplication in positive ones. Write $\star$ for the group operation. Set $\rho=1/300000$.

## Sufficient arithmetic statement

For every fixed integer $B\ge1$, for arbitrarily large **fixed** integers $m$, and then for all sufficiently large integers $N$ (depending on $B,m$), each of the following labelled configurations admits a probability law on its labels such that for two independent lists of $m$ independent draws from this law,

$$
 \Pr[L_1\star\cdots\star L_m=L'_1\star\cdots\star L'_m]<N^{-2\rho m}.
 \tag{AC}
$$

The law can depend on the configuration and on $m$. It can be supported on a subfamily. All coordinates and constants in the configurations are rational.

* **Slopes.** $C$ consists of $N$ distinct positive slopes $r$. For each there is an arbitrary intercept $t_r$ and $N^2$ pairs $(x,y)$ with $y=rx+t_r$. All $N^3$ first coordinates are distinct and all $N^3$ second coordinates are distinct. The label is $(x,y,r)$.
* **Shifts.** $X$ consists of $N$ distinct nonzero shifts $h$. For each there are $bN^2$ pairs $(x,y)$ with $y=x+h$, where $1\le b\le N^B$. All $2bN^3$ endpoints are distinct and positive. They lie in the union of at most $b$ dilates $c_j C$ with $c_j>0$ rational. Fix one covering index $j(z)$ per endpoint. The label is $(h,x/c_{j(x)},y/c_{j(y)})$. Here $C$ can simply be taken to be the set of normalized endpoints.

There is no height restriction. Unlike the original estimates this test has no auxiliary noise sets. Its failure in the reduction below holds for **every** law, even one selected after seeing all the labels.

### A finite counting lemma

If every label moves a fraction at least $p$ of a common finite nonempty set $W$ back into $W$ under the group operation, then for every law the collision probability is at least $p^{2m}/|W|$.

Indeed on $W$ let $K$ be the average of the partial permutation matrices for these moves, with rows indexing starting points. For the normalized constant vector $e$, $\langle e,Ke\rangle\ge p$. Hence the largest singular value is at least $p$. Expand $\operatorname{tr}((KK^\top)^m)\ge p^{2m}$. Each term counts closed walks with alternating forward and inverse moves, weighted by the draw probabilities. For fixed draws there are at most $|W|$ starts and closure requires the displayed group equality by commutativity. This proves the bound. It would be unjustified simply to assert small unrestricted iterated sumsets of popular moves.

## Reduction

Fix $0<\delta<1$. Use $\lambda,\gamma,\sigma,s$ and the smoothing lemma of §§1–2 of the cube argument. Suppose the graph bound (1) there fails for arbitrarily large $n$. Put

$$
 k=\lceil4/\delta\rceil,\quad N=\lfloor n^{3\lambda}\rfloor,\quad
 B=\lceil 8/\delta\rceil,\quad J=2^{s+1}.
$$

Restrict $H$ to popular differences in $A-A$ and $R$ to popular ratios in $A/A$, keeping 0 and 1 respectively. This preserves all group moves. The two noise sets after the two-move lift have sizes at most $n^J$. Use the bins, full balls and deletion in §3 there, without invoking II. Let $D$ be the retained bin, $F$ the retained graph and $b\le n^{1-\mu}\le N^B$ the number of centers. Every $z\in D$ has $z/c_{j(z)}\in R^{(2)}$ since its ball meets the center's ball. Here superscripts in parentheses denote product sets.

### Pruning shifts

Call $h\in H\setminus\{0\}$ bad if $|D\cap(D+h)|>8bN^3$. If there are at least $N$ bad shifts, take $N$ of them. For each shift greedily choose $bN^2$ pairs avoiding every previously used endpoint, including those used for this shift. Each used endpoint excludes at most two pairs for a fixed shift. Fewer than $2bN^3$ endpoints have been used at any choice. This produces the shifts configuration.

Otherwise use the substochastic walks from §4 there, deleting all bad shifts as well. A specified shift costs at most $n^{-\delta+3\lambda}$ per row since the partner count is at most $n$. Thus the extra loss per step is at most $N n^{-\delta+3\lambda}=o(1)$. Now

$$
 P(x,x+h)\le 8N^3 n^{-\delta-\mu+3\lambda},
 \quad M(x,rx)\le w(r),\quad
 \max w\le n^{-\delta+3\lambda},\quad
 \sum w\le n^{\mu-\delta+4\lambda}.
$$

### Pruning slopes with large lists

Use the same $V_0=\{0\}$, $V_i=r_iV_{i-1}+H$. At each history call a slope $r\in R$ bad if for some $z$ there are more than $4N^3$ pairs

$$
 v\in V_{i-1},\quad h\in H,\qquad rv+h=z.
$$

If there are at least $N$ bad slopes at any history, select $N$ of them, fixing one $z$ per slope. On each line $(x,y)=(v,-h)$ with $y=rx-z$ greedily choose $N^2$ pairs. Fewer than $N^3$ previously used inputs and as many outputs exclude fewer than $2N^3$ pairs on the current line. This yields the slopes configuration.

Otherwise prune those slopes each time, losing at most $N\max w=o(1)$ per step. The surviving mass is $1-o(1)$ by the same detailed balance and domination argument as in §4. For fixed start, endpoint and multiplier list, backward decoding now has at most $(4N^3)^k$ branches. Each last residual $z$ gives at most $4N^3$ choices for its preceding residual and last shift. Consequently survival is bounded by

$$
 n\left(32N^6 n^{-2\delta+7\lambda}\right)^k
 \le 32^k n^{1-7k\lambda}=o(1),
$$

since $k\lambda\ge1/4$. Thus at least one configuration exists. These arguments use only the finite part of the earlier proof.

### Simultaneous return probabilities

Let $T,Z$ be the additive and multiplicative noise sets. For slopes, the first coordinate $v$ is a linear combination of $i-1$ elements of $H$ with coefficients fixed by history. Apply the exact lift (2) of §1 to this combination, using a singleton for the empty combination. Take its Cartesian product with $T$ for $-h$ and $Z$ for $r$. Every label moves a fraction at least $n^{-6(i+1)\gamma}$ of this common set into itself. For shifts, take $T$ and two copies of the lift of the product of two elements of $Z$. The corresponding overlap is at least $n^{-30\gamma}$. In both cases

$$
 |W|\le n^{(k+1)J},\qquad p\ge n^{-6(k+1)\gamma}.
$$

Since $6(k+1)\gamma\le36\delta/10^8<3\lambda\rho$, fix $m$ from (AC) large enough that

$$
 12(k+1)\gamma+(k+1)J/m <6\lambda\rho .
$$

The counting lemma then gives collision probability strictly above $N^{-2\rho m}$ for every law for large $n$, a contradiction. This proves the claimed reduction for the graph bound, hence also for the complete graph.

## Converse check using I and II

The following explains why the proposed test follows from the original arithmetic inputs. It also gives a way to pass from failure of (AC) to popular moves without carrying along any of the cube data.

Suppose (AC) fails on one configuration for fixed $m$. Let $S$ be its distinct labels, and $W_0$ all group products of at most $m$ labels including the identity. Its cardinality is polynomial in $N$ for fixed $B,m$. For any law $\nu$ on $S$, let $f_j=\nu^{*j}$, starting with unit mass at the identity. Then $\|f_m\|_2\ge N^{-\rho m}$ by failure for this law. Telescoping the norm ratios gives some $j<m$ with $\|f_{j+1}\|_2/\|f_j\|_2\ge N^{-\rho}$. Normalize $f_j,f_{j+1}$ in $\ell^2$ to $f,g$. For translation $\tau_l$ by label $l$,

$$
 \sum_l\nu(l)\langle\tau_l f,g\rangle\ge N^{-\rho}.
$$

Apply finite minimax to the convex hull of the vectors $(\langle\tau_l f,g\rangle)_{l\in S}$ over all nonnegative unit vectors $f,g$ on $W_0$ (extended by zero). This hull is compact. It contains a mixture giving at least $N^{-\rho}$ in **every** coordinate, since the preceding inequality holds for every opposing law. Equivalently, strict separation from the upper orthant based at that threshold would give a nonnegative separating normal, which normalizes to a contradicting law.

Let $P,Q$ be the mixture averages of $f^2,g^2$. Pointwise Cauchy–Schwarz gives $\sum_z\sqrt{(\tau_lP)(z)Q(z)}\ge N^{-\rho}$ for each $l$. Since the sum of the pointwise maxima is at most two, the overlap (sum of minima) is at least $N^{-2\rho}/2$. Thus $(P+Q)/2$ overlaps its own translate by at least $N^{-2\rho}/4$ for every label.

Project to each coordinate. Overlap cannot decrease. Round each marginal to denominator $\lceil N^2 |W_0|\rceil$ by rounding down and distributing remaining units to distinct atoms, with $\ell^1$ error at most $N^{-2}$. Overlap loses at most $2N^{-2}$. Lift each marginal to a set as in §1 of the cube argument. Hence all coordinate moves are popular on their respective common polynomial-size sets at exponent $\eta=1/125000>2\rho$ relative to $N$, for sufficiently large $N$.

* For slopes, subtract two pairs on each line. The numerator and denominator are differences of popular translations, so (2) gives exponent $2\eta$. The slope itself has exponent $\eta$. Apply I with base $N$, $a=1$, since $2\eta<10^{-4}$ and $\eta<10^{-5}$. This contradicts the $N$ slopes.
* For shifts, combine the two multiplicative sets by the product lift, allowing identity moves. Quotients of any normalized endpoints are popular at exponent $2\eta$ using one further two-factor lift of that common set. Partition endpoints by covering index. Use II with base $n_0=N^{B+4}$, $a=1/(B+4)$ and $v=2\eta/(B+4)$. There are at most $2bN^3\le n_0$ endpoints. Each shift has at most $bN$ representations, contradicting $bN^2$.

Thus I and II imply (AC) even for each fixed positive $m$ once $N$ is large enough. Conversely, the graph deduction needs (AC) only at arbitrarily large fixed moments. This does not show that (AC) implies the original full I and II. The outstanding independent arithmetic task is to prove (AC) on the two displayed configurations without invoking those estimates or a height conjecture. The counting and minimax arguments alone do not prove this.
