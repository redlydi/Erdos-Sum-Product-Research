# Slopes: simultaneous compression on large subsets and a growing-rank theorem

**Status after [aa8a58bb](affine-correlated-cube-inverse.md).** Theorems 1 and 2 below are proved for the stated classes. All binary cubes, unrestricted [AC](affine-collision-test.md), and sum–product remain **OPEN**. The gain is an arbitrarily small *relative* rank on a large subset, even when starting with very few independent digits compared to $\log N$. The subset loss matters.

Write $L=\lceil\log_2 N\rceil$, use bits for entropy, and fix $m\ge1$, $h=2m$, $\rho=1/300000$. All assertions are for sufficiently large $N$ after the constants and moment are fixed. They hold at every fixed moment, independently of $B$.

## 1. Inverse with a common prefix

Fix $\beta,\eta>\rho$, $0<\beta'<\beta-\rho$, $0<\eta'<\eta-\rho$, and $0<\epsilon<1$. On $M\ge N^\beta$ distinct slopes choose sets of at least $N^\eta$ actual first coordinates
$$
 x=b_r+v\cdot g_r,\qquad v\in[-H,H]^d\cap\mathbb Z^d.
$$
Fix one index per point. All generators are rational and can vary arbitrarily with the line. Assume $H\ge1$ and $\log(2dH)=o(L)$. Zero padding is allowed.

**Theorem 1.** Choose slopes uniformly, then points uniformly on their selected sets. If even the two-additive-coordinate collision probability is at least $N^{-\rho h}$, then at least $N^{\beta'}$ slopes have the following property simultaneously. On each such line there are at least $N^{\eta'}$ selected points such that their differences from one of them are
$$
 x-x_*=\sum_{\ell=1}^{p_r} F_{x,\ell}(s) z_{r,\ell}/Q_r(s),\qquad
 p_r\le\epsilon d. \tag{1}
$$
The *same* list $s$ of at most $h+\lceil 4h/\epsilon\rceil$ actual slopes works throughout. Each $z_{r,\ell}$ is a difference from the chosen base point on that line. Polynomials are integral with degree $O_h(d)$ and log coefficient norm $O_h(d\log(2dH))$, with nonzero evaluated denominator. In particular this conclusion is forced by failure for all laws. If the bound on $p_r$ is below one, the premise is impossible.

**Proof, extracting actual differences.** Condition the independent $h$ draws on the two signed additive sums being zero. The relative entropy against the original law is at most $\rho h\log_2 N$. Reveal slopes from left to right and then points from right to left. By the chain rule, some position $i$ has combined expected divergence for its slope and its point at most $\rho\log_2 N$. Fix a prefix of slopes before $i$ with conditional combined cost at most this much. Here the point cost is computed given all slopes and the points after $i$, and then averaged given the prefix.

Call a possible current slope good if for some such continuation at least $N^{\eta'}$ current points occur with positive conditional probability. Let $u$ be the conditional mass of good slopes. If there are fewer than $2N^{\beta'}$ good slopes, the slope divergence is at least $u(\beta-\beta')\log_2 N-2$ by splitting entropy according to goodness. The expected point divergence is at least $(1-u)(\eta-\eta')\log_2 N$, since every bad continuation has support smaller than $N^{\eta'}$ on its line. Their sum contradicts the cost bound. This step avoids losing a factor $N^{\rho h}$ when fixing other slopes.

For every good slope $r$ fix one witnessing continuation, one completion per available point and a base completion. Subtract the base collision. The suffix cancels, including all offsets. The prefix has $J=(i-1)d$ scalar generators $G$ with corresponding slopes repeated on the diagonal of $D$. Every resulting difference $w=x-x_*$ satisfies
$$
 w=B_w G,\qquad rw=B_w D G
$$
with the **same** row of integer index differences, entries at most $2H$ in absolute value, incorporating side signs. An empty prefix is impossible. Stack these rows as $B_r$.

**Proof, rank and height.** Let $t=\lceil\epsilon d/4\rceil$. Greedily add blocks $B_u(D-u I)$ increasing row rank by at least $t$. At most $J/t\le4h/\epsilon$ blocks are added. Their row span $W$ annihilates $G$. Choose a basis of original rows. At termination every block adds fewer than $t$ ranks.

Except for $N^{o(1)}$ good slopes, $B_r$ has rank below $2t$ modulo $W$. Indeed, otherwise choose $2t$ independent rows modulo the basis and a nonsingular column minor of the stacked rows and basis. In that square matrix replace the new rows $B$ by $B(D-ZI)$ and treat the prefix and pivot slopes as variables $s$. Its determinant $P(s,Z)$ has nonzero leading coefficient in $Z$ at the actual $s$. At $(s,r)$ it vanishes to order at least $t$ in all variables, by the rank loss and multilinearity. Its degree is $O_h(d)$ and log coefficient norm $O_h(d\log(2dH))$ by expansion.

Here is the scale adjustment to [the high-multiplicity lemma and vertical-line count, §§2–3](affine-correlated-cube-inverse.md). With fixed ambient dimension $n$ and order at least $\epsilon d/4$, use derivative spacing $\lfloor\epsilon d/(4(n+1))\rfloor$. For large $d$ the same proper cuts through the persistent component have degree $O(d)$, log sup norm $O(d\log(2dH))$ including derivative and grid costs. In codimension $c$ the total degree and canonical height are $O(d^c)$ and $O(d^c\log(2dH))$, while local multiplicity is $\gg d^c$. Hence the primitive Chow forms have bounded degree and log coefficient size $O(\log(2dH))$. There are $(2dH)^{O(1)}$ possibilities, each cutting the fixed vertical line in at most $O(d)$ points using one witnessing determinant. Constants may depend on $h,\epsilon$. For $d$ below the fixed spacing threshold, count the bounded-degree integer determinants with the same coefficient budget directly. Both counts are $N^{o(1)}$. This argument counts all possible minors at once, regardless of how the rows were selected.

Discard those exceptions. Put $p_r=\dim((W+\operatorname{row}B_r)/W)$. The crude bound $p_r<2t$ implies $p_r\le\epsilon d$ when $\epsilon d\ge2$. When $\epsilon d<2$, $t=1$ and the same minor argument with **one** new row works: the actual increment is zero, so the determinant vanishes, and $d$ is bounded. This leaves rank zero and contradicts distinct points. Finally append $p_r$ original denominator rows independent modulo $W$ to the basis of $W$. Express each remaining row using a nonsingular column minor by Cramer's rule. Evaluation on $G$ kills the basis rows and gives (1) with the claimed bounds. This proves Theorem 1.

## 2. A positive theorem at every intermediate digit scale

Fix $C>0$. In the preceding setup assume $d\to\infty$, $d\le C L$ and $d\log_2(2H+1)\le C L$. Write $k=L^2$ and $U=(4dH)^k$.

**Theorem 2.** Set $\eta'=(\eta-\rho)/2$, $c=\eta'/(2C)$. The uniform law proves (AC) if on each selected line the following condition holds. For every $q\times d$ integer matrix $A$ of full row rank, $cd\le q\le d$, entries bounded by $2H$, put $w=Ag_r$ and $D_q=\binom{q+k-1}{k}$. Require
$$
 \log_2\left|\left\{\sum_{|\alpha|=k} e_\alpha w^\alpha:e_\alpha\in\{0,1\}\right\}\right|>D_q/2. \tag{2}
$$
In particular it suffices that $g_r$ annihilate no nonzero homogeneous integer polynomial of degree $k$ and coefficient size at most $U$. These tests involve only a single line at a time. They place no restriction on product relations among slopes, or on how parameters of different lines are related.

**Proof.** The last sufficient condition implies all $2^{D_q}$ sums are distinct: a signed difference stays a nonzero polynomial under the surjective linear map $A$, and has coefficient norm at most $D_q(2dH)^k$. For large $L$, $D_q\le(k+d)^d=2^{O_C(L\log L)}\le2^k$, as required.

Apply Theorem 1 with $\epsilon=c/2$, $\beta'=(\beta-\rho)/2$. The index differences of the resulting subset on one line span dimension $q\ge cd$: indeed projection onto $q$ coordinates is injective on the affine hull, so $(2H+1)^q\ge N^{\eta'}$. Select $q$ independent differences as rows of $A$. For $w=Ag_r$ every entry has representation (1). Multiply the sums in (2) by $Q_r(s)^k$ and count possible integer polynomial coefficient lists in $s,z$. There are at most
$$
 (O_h(dk)+1)^{h+\lceil4h/\epsilon\rceil}\binom{p_r+k-1}{k}
$$
slots by total degree in $s$ and homogeneity in $z$. Each coefficient has bit length polynomial in $L$ by the determinant bounds, the polynomial $\ell^1$ product inequality and the $D_q$ summands. This gives a log count at most $L^{O_{h,C,\epsilon}(1)}\binom{p_r+k-1}{k}$. Yet
$$
 \frac{\binom{p_r+k-1}{k}}{D_q}
 =\prod_{j=p_r}^{q-1}\frac{j}{k+j}
 \le (C/L)^{cd/2}.
$$
As $d\to\infty$ this beats every fixed inverse power of $L$, contradicting (2). The auxiliary degree is independent of the order of quantifiers for the collision moment. This proves Theorem 2.

### Explicit compressed cubes outside the preceding monomial test

For large $L$ let $d=\lfloor\sqrt L\rfloor$, $b=\lfloor L/d\rfloor$, $H=2^b$, $k=L^2$, and on each line take the $db$ binary steps
$$
 2^j T_i,\qquad 0\le j<b,\quad 0\le i<d,\qquad
 T_i=R^{(k+1)^i}
$$
for any integer $R>2(4dH)^k+2$. Thus the points form a $d$-digit box of side $2^b$. Monomials of degree $k$ in the $T_i$ have distinct base-$R$ exponents by base-$(k+1)$ coding. Reducing the lowest nonzero term modulo $R$ proves the polynomial condition. The vertices are distinct by the same argument. The hypotheses hold with $\eta=1/2$, $C=3$ and all $N$ slopes. One may vary $R$ and scale by a nonzero rational separately per line. Complete the lines to $N^2$ points by avoiding finitely many forbidden coordinates at each choice. All slopes may be chosen arbitrarily, including pairs $F(u,v),F(3v,u)$ with product $3$ from [the previous example](affine-correlated-cube-inverse.md).

These systems have $d=o(L)$ generators after grouping, with each binary step an integer multiple of an actual step by at most $2^b$. Thus they already satisfy the previous compression conclusion for large $N$. More precisely the earlier test (1) on the displayed binary steps fails for **every** fixed $a>0$ and $k_0=\lceil C_0\log_2 L\rceil$, $C_0>0$. After grouping by the degree-$k_0$ monomials in the $T_i$, each coefficient is at most $2^{bk_0}\binom{db+k_0-1}{k_0}$. Hence the earlier log count is at most
$$
 \binom{d+k_0-1}{k_0} O(bk_0+k_0\log L)
 =o\left(\binom{\lceil aL\rceil+k_0-1}{k_0}\right)
$$
by the factor $((d+k_0)/(aL))^{k_0}$. Even a bounded-rank polynomial-index progression cannot capture a polynomial-size subset of this box. In a rank-$r$ progression with fixed $r$ and index bound $N^K$, any $r+2$ points have a nontrivial integer affine relation of height $N^{O_{K,r}(1)}$ by minors. It must hold on their digit vectors by reduction modulo $R$ for large $N$. The captured digit vectors therefore have affine dimension at most $r$ and number at most $2^{br}=N^{o(1)}$. This comparison concerns the chosen box, independently of any padding.

### Boundary and unresolved lemma

The argument gives a large subset with relative rank below any fixed threshold. It does not give bounded rank, or a full-cube representation with an arbitrarily small threshold. The size of $s$ and the exponent in the Chow count depend on $\epsilon$. Substituting $\epsilon=1/d$ would invalidate the count. The resulting coefficients are evaluated at slopes of unrestricted height, so iterating (1) as if it were another short integer box is unjustified.

A precise remaining case is to prove (AC) for full binary fibers of dimension $\lfloor\log_2 N\rfloor$ on all slopes when, for each fixed $\epsilon>0$ and every subfamily of at least $N^{1/2}$ lines, at least $N^{1/4}$ of its lines have $N^{1/2}$ vertices admitting (1) with a common slope list for that subfamily. These exponents follow under failure from Theorem 1 with $d=\lfloor\log_2 N\rfloor,H=1,\eta=3/4$. The assertion is asymptotic for each fixed $\epsilon$ separately. Mere distinctness does not rule this out: one block of powers of two has a rank-one description with integer coefficients of log size $O(L)$, and is handled separately by [the progression theorem](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/b7eb917fc09111175eb368b8a0cad87c39d964c5/proofs/dot-ac-slopes-local-progression-theorem.md). No inference to arbitrary Slopes or to the joint raw Shifts bound is made.
