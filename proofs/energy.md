# Sparse denominator square functions and a sumset theorem

**PROVEN** below, with the classical Szemerédi–Trotter theorem used only in the grid application. This is a special-class estimate. Priority has not been established.

All sets are finite and nonempty. Put
$$
E(U,V)=\#\{(u,u',v,v')\in U^2\times V^2:u-u'=v-v'\},\qquad E_+(U)=E(U,U).
$$
For positive rationals write $E_\times(U)=\sum_{\lambda}r_{U/U}(\lambda)^2$, counting ordered pairs. Both energies and the cardinalities in the sum-product problem are unchanged by clearing denominators.

## 1. Sparse square-function bound

Group a finite $A\subset\mathbb Q$ into $A_q$ by **exact reduced denominator** $q$. Write $\omega(q)$ for the number of distinct prime divisors, with $\omega(1)=0$. Then

$$
E_+(A)\ \le\ \sum_{q,r} C^{\omega(q)+\omega(r)} E(A_q,A_r), \qquad
C=8,\quad\text{or }C=4\text{ if all denominators are squarefree}. \tag{1}
$$

The number of different primes in the union of supports does not occur in the cost. The right side retains the mixed energies, which can be much smaller than the geometric means of the individual energies.

### Proof

Let $L$ be the lcm of all denominators. Use integer frequencies $La$, characters $e(jt)=\exp(2\pi ijt)$, and normalized integration on $\mathbb R/\mathbb Z$. Fix $p^h\Vert L$ and a finite vector $H$ of Fourier polynomials with nonnegative real coefficients. Split coordinatewise as
$$
H=F+G,\qquad G=\sum_{v=0}^{h-1}G_v,
$$
where $F$ has frequencies divisible by $p^h$ (including zero), and $G_v$ has frequencies of exact valuation $v$. All norms inside integrals are Euclidean. Write
$$
S=\sum_v\|G_v\|^2,\quad X=\int\|F\|^2 S,\quad Y=\int S^2,\quad Z=\int\|G\|^4.
$$

First $Z\le36Y$. Indeed expanding $Z$ gives equations $a-b+c-d=0$ with $a,b$ from one coordinate and $c,d$ from another. Two of the four valuations must tie for the minimum by reduction modulo the next power of $p$. Upper bound by summing over six choices of that pair, forgetting minimality and retaining equality of their valuations. This uses nonnegative coefficients. For a chosen pair in the same coordinate its contribution summed over $v$ is $\int S\|G\|^2$. For a pair in distinct coordinates it is bounded by the same quantity, since for each $v$ the two coordinate sums factor into inner products or bilinear pairings of $G_v$ and $G$ or their conjugates, each bounded pointwise by $\|G_v\|\|G\|$. Thus $Z\le6\sqrt{YZ}$, as claimed. If $h=1$ then $Z=Y$.

In the fourth power of $\|F+G\|$, terms linear in $G$ integrate to zero by reduction modulo $p^h$. Also $\int\|F\|^2\|G\|^2=X$ since distinct lower valuations cannot differ by a multiple of $p^h$. Expanding the square of $\|F\|^2+2\operatorname{Re}\langle F,G\rangle+\|G\|^2$, the quadratic terms contribute at most $6X$, and the cubic terms at most $4\sqrt{XZ}$ by Cauchy–Schwarz. Therefore

$$
\int\|H\|^4\le\int\|F\|^4+6X+4\sqrt{XZ}+Z
\le\int (\|F\|^2+C S)^2.
$$

For $C=8$ this follows from $24\sqrt{XY}\le10X+28Y$. For $h=1,C=4$ use $4\sqrt{XY}\le2X+15Y$.

Start with the scalar polynomial $\sum_{a\in A} e(Lat)$. At each prime replace the vector by the concatenation of $F$ and all $\sqrt C\,G_v$. Nonnegative coefficients are preserved. For each frequency the lower branches occur precisely at primes of its reduced denominator, and their valuations determine the exponents in that denominator. Thus after all primes the squared norm equals $\sum_q C^{\omega(q)}|\sum_{a\in A_q}e(Lat)|^2$. Orthogonality on expanding its square proves (1).

## 2. Arbitrary numerator sets and a threshold sharp for energy

Let $B,Q\subset\mathbb Z_{>0}$ have sizes $m,d$. Suppose $\omega(q)\le k$ for $q\in Q$. Let $A$ be any subset of the fractions $b/q$ with $b\in B,\ q\in Q,\ (b,q)=1$. No bound on heights or on $\omega(b)$ is imposed. Then

$$
E_+(A)\ll C^{2k}\left(d^2m^2+\min\{dm^4,\ m^3\sqrt{E_\times(Q)\log(2m)}\}\right). \tag{2}
$$

Here and below the implied constants are absolute. If $Q$ is squarefree in the sense that all its elements are squarefree, this implies

$$
E_+(A)\ll 16^k\left(d^2m^2+2^k dm^3\sqrt{\log(2m)}\right). \tag{3}
$$

In particular, suppose $n=|A|\to\infty$, $dm\le n^{1+o(1)}$, and $k=o(\log n)$. Then $|A+A|\ge n^{2-o(1)}$ whenever

- $d\ge m^2$, with no further constraint on $Q$, or
- $d\ge m$ and $E_\times(Q)\le d^{2+o(1)}$, or
- $d\ge m$ and all denominators are squarefree.

The same applies to $LA\subset\mathbb Z_{>0}$. These conclusions follow by $|A+A|E_+(A)\ge n^4$.

### Proof of (2) and (3)

Enlarging the mixed energies in (1) to $E(B/q,B/r)$ costs nothing by positivity. The zero differences give $d^2m^2$. For the rest, given four numerators with both differences nonzero and a choice of $q$, the equation $(b_1-b_2)/q=(b_3-b_4)/r$ fixes $r$. This proves the $dm^4$ alternative.

For the other alternative, let $T_\lambda$ count ordered pairs of distinct points of $B\times B$ on a common line of slope $\lambda>0$. The nonzero contribution before the factor $C^{2k}$ is $\sum_\lambda r_{Q/Q}(\lambda)T_\lambda$. We show
$$
\sum_{\lambda>0}T_\lambda^2\ll m^6\log(2m).
$$
For $m=1$ this is immediate. Otherwise take a set of $s$ realized slopes, $1\le s\le m^4$. On a line with $t$ points the contribution is $t(t-1)$. When $s>m^2$, the bound $m^4\le m^3\sqrt s$ on all pairs suffices. Suppose $s\le m^2$. For $t\le u=\max(2,m/\sqrt s)$ the total is at most $usm^2\ll m^3\sqrt s$ because for each slope the lines partition the grid. For $t>u$ use dyadic ranges $2^j u<t\le2^{j+1}u$ up to $m$. By the [Szemerédi–Trotter rich-line estimate](https://doi.org/10.1007/BF02579194), the number in each range is $O(m^4/(2^ju)^3+m^2/(2^ju))$. Multiplication by $(2^{j+1}u)^2$ and geometric summation give $O(m^4/u+m^3)=O(m^3\sqrt s)$. Thus the $s$-th largest value is $O(m^3/\sqrt s)$. Squaring and summing proves the claim. Cauchy–Schwarz gives (2).

If $q,r$ are squarefree, a fixed $qr$ determines both factors except for allocation of primes with exponent one, with at most $2^{2k}$ choices. Thus $E_\times(Q)\le 4^k d^2$, proving (3).

### Highly repeated ratios can also be handled for prime powers

Suppose $Q$ consists of powers of a single prime $p$, including possibly $1$. Then even if $E_\times(Q)$ is of order $d^3$,
$$
E_+(A)\le64(d^2m^2+2dm^3\log_2 m).
$$
Indeed, fix $q$ and an ordered pair of numerators with nonzero difference $x$. As $r$ varies, the required differences $y=xr/q$ have distinct $p$-adic valuations. Discard nonintegral $y$. For any prescribed list of integer differences with distinct valuations, at most $2m\log_2 m$ ordered pairs of $B$ realize the list. To see this, partition $B$ successively by residues modulo $p^j$, starting from $j=0$ and ending when all cells are singletons. A difference of valuation $j$ splits at a unique node at depth $j$, with endpoints in different children. Charge the pair to an endpoint outside a chosen largest child. Each such element receives at most two charges at that level because the prescribed signed difference is unique there. Every time an element belongs to a nonlargest child its cell size at least halves. This proves the claimed bound upon summing over $q$ and numerator pairs and applying (1). In particular $d\ge m$ suffices for the same dense-set conclusion.

### Sharpness and a failed strengthening

The threshold $d\ge m$ cannot be lowered by a fixed power in a uniform near-quadratic **energy** bound. Take $Q$ to consist of $d$ distinct primes larger than $m$ and $B=[m]$. Then $n=dm$, and contributions within one denominator give
$$
E_+(A)\ge dE_+([m])=d(2m^3+m)/3.
$$
For $d=m^{1-\delta+o(1)}$ with $0<\delta<1$ this exceeds $n^2$ by a polynomial factor. This is no counterexample to the sumset conjecture. In this example the product set is already nearly quadratic by the ordinary divisor bound. The point of (2) is its uniformity over numerators, including those with arbitrarily many prime factors.

## 3. Adaptive scalar variant with a sharp exponential rate

Consider a finite rooted partition tree of $A\subset\mathbb Z$ ending in singletons. At each internal node choose a prime $p$ and integer $t$, and partition that node by the different values $v=v_p(a-t)$, with $v_p(0)=\infty$. Both choices may depend on the node. Assign cost 1 to the largest occupied valuation. For any lower shell form the set $R$ of its nonzero residues $(a-t)/p^v\bmod p$. Assign cost 2 if
$$
(R+R)\cap(R\cup\{0\})=\varnothing, \tag{4}
$$
and cost 3 otherwise. Let $W_a$ be the product of path costs. For arbitrary nonnegative weights $w_a$ one has

$$
\left(\sum_{a+b=c+d}w_aw_bw_cw_d\right)^{1/2}
\le\sum_a W_aw_a^2,\qquad
|A+A|\ge\left(\sum_a W_a^{-1}\right)^2. \tag{5}
$$

To prove this, build each node's Fourier polynomial in decreasing valuation order. With $f$ the higher part and $g$ a new shell, the linear term in $\int |f+sg|^4$ vanishes by congruence after translating by $t$. Write $I(s)=\int |f+sg|^4$. Differentiation for real $s$ gives $I''(s)\le12\int |f+sg|^2|g|^2\le12\sqrt{I(s)}\|g\|_4^2$. Consequently $(\sqrt I)''(s)\le6\|g\|_4^2$ wherever $I>0$, automatic for nonzero $f$ by disjoint frequencies. Integration on $[0,1]$ gives $\|f+g\|_4^2\le\|f\|_4^2+3\|g\|_4^2$. If (4) holds, three new frequencies are impossible and two must appear on opposite sides, by dividing the translated equation by $p^v$ modulo $p$. Hence the fourth power is at most $\|f\|_4^4+4\|f\|_4^2\|g\|_4^2+\|g\|_4^4$, permitting cost 2. Iteration proves the first inequality. Apply Cauchy–Schwarz to the sum representation weights with $w_a=1/W_a$ to get the second.

For one rational per reduced denominator, after scaling by the lcm, query all its primes with center zero. Only primes in the denominator can incur cost greater than one. Thus $E_+(A)\le 9^k n^2$ when $\omega(q)\le k$, and the factor becomes $4^k$ when (4) holds on all charged shells.

**Sharp exponential rate under (4).** Let $p_1,\ldots,p_M$ be distinct odd primes, $L=\prod_i p_i$, and take
$$
A=\left\{L\sum_{i\in S}\frac1{p_i}: |S|=k\right\}.
$$
Each subset is recovered by reductions modulo the primes. At prime $p_i$ the lower shell has the single residue $L/p_i$, satisfying (4). There are at most $k$ charged steps. If $M/k^2\to\infty$, a proportion $1-o(1)$ of ordered pairs of subsets are disjoint by the union bound. Each such pair has at least $\binom{2k}{k}$ ordered pairs with the same sum by repartitioning its union. Therefore
$$
(1-o(1))\binom{2k}{k} n^2\le E_+(A)\le4^k n^2.
$$
Since $\binom{2k}{k}\ge4^k/(2k+1)$, no uniform exponential base below 4 works in this class.

**Why cost 2 fails without (4).** In the local step adjoining the lowest shell modulo 2 to the union of higher shells take higher frequencies $2,4,\dots,2N$ of weight 1 and lower frequencies $3,5,\dots,2N+1$ of weight $s$. Denote the two unweighted polynomials by $f,g=e(t)f$. The fourth power integral divided by $\|f\|_4^4$ equals $1+(4+2\rho_N)s^2+s^4$ where $\rho_N=\int |f|^4\cos(4\pi t)/\int|f|^4$. With $h_j=(N-|j|)_+$, orthogonality gives $\rho_N=\sum_j h_jh_{j+1}/\sum_j h_j^2=1-N/\sum_j h_j^2\to1$. A local cost $c$ would bound the ratio by $(1+cs^2)^2$. Letting $s\to0$ and then $N\to\infty$ forces $c\ge3$. This proves local optimality only.

## Scope and comparison

[Hanson–Rudnev–Shkredov–Zhelezov, Corollary 5.2](https://doi.org/10.1112/S0010437X24007735) already give a mixed-energy square-function inequality costing an exponential in the total number of primes queried. Equation (1) charges individual denominator supports, which can remain bounded while the union grows. [Bloom–Maynard, Proposition 1](https://arxiv.org/abs/2011.13266) concerns rational energies with bounded denominator heights. [Agrawal–Bloom–Petridis, Theorem 2](https://arxiv.org/abs/2512.04931) treats integers with few prime divisors. Here the scaled integers can have many prime divisors. None of these comparisons certifies priority. The argument does not force a general set into a sparse denominator model.
