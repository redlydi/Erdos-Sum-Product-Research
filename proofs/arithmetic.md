# Large cross sums via logarithms of prime powers

**PROVEN.** Elementary argument, no assertion of bibliographic priority. All logarithms are natural. Work with a finite nonempty set $A$ of $n$ positive integers. Put

$$
v(a)=(v_p(a)\log p)_p,\qquad d(a,b)=\|v(a)-v(b)\|_1.
$$

Here $v_p$ is the usual prime valuation. Only finitely many coordinates occur. Extend $v$ to positive rationals. For $a/b$ in lowest terms, $\|v(a/b)\|_1=\log(ab)$.

For $T\ge0$ let $D\ge1$ be an integer such that, for **every** $c\in A$, the unit vectors

$$
\left\{\frac{v(a)-v(c)}{d(a,c)}:a\in A,\ d(a,c)>T\right\}
$$

are covered by at most $D$ balls of $\ell^1$ radius $1/64$. Write $L(T)=\max_{1\le k\le e^{2T}}\tau_3(k)$, where $\tau_3$ counts ordered triples of positive factors.

## Theorem

Set $m=\lceil n/(2(64D+1))\rceil$. At least one of the following holds.

1. There are disjoint $X,Y\subset A$ with $|X|\ge m$, $|Y|\ge n/(2D)$, such that both addition and subtraction are injective on $X\times Y$.
2. There are $c\in A$ and $B\subset A$, $|B|\ge m$, with $d(b,c)\le 2T$ for $b\in B$. Then $|AA|\ge |B|^2/L(T)^4$.

Consequently

$$
\max\{\min(|A+A|,|A-A|),|AA|\}
\ge \frac{n^2}{4(64D+1)^2L(T)^4}.
$$

In particular the exponent is $2-o(1)$ for $D=n^{o(1)}$ and $T=o(\log n\log\log n)$. The theorem also gives a structural conclusion under an additive doubling hypothesis. If $|A+A|\le Kn$ and $K<m/(2D)$, the second alternative must hold.

## Proof of the separation step

Take the least radius $R$ of a closed ball centered at a point $c\in A$ containing at least $m$ elements of $A$ in the metric $d$. Such a minimum exists by finiteness. If $R\le 2T$, the second case applies. Suppose $R>2T$ and let $X$ consist of all elements in this ball.

The ball of radius $16R$ about $c$ contains fewer than $n/2$ points. Indeed the points at distance at most $T$ are fewer than $m$. For the others use the $D$ direction balls and the 64 distance intervals $(jR/4,(j+1)R/4]$ with $0\le j<64$. Two vectors in the same class have distance at most $R/4+16R/32=3R/4$ by the triangle inequality. Centering at one class member shows that each class has at most $m-1$ elements. The total is at most $(64D+1)(m-1)<n/2$.

Choose $Y$ among the outside points in one direction ball with at least $n/(2D)$ members. Write $w=v(c)$. For $x,x'\in X$ put $g=\gcd(x,x')$. Componentwise minimum gives $v(g)\ge w-e$ with

$$
e=(w-v(x))_+ + (w-v(x'))_+,\qquad \|e\|_1\le 2R.
$$

Thus $\log g\ge\log c-2R$ and $\max(x,x')\le c e^R$.

Suppose $x-x'=\pm(y-y')$ for $y,y'\in Y$. Write $v(y)=w+t u$, $v(y')=w+t'u'$ with $t,t'>16R$, $\|u\|_1=\|u'\|_1=1$, $\|u-u'\|_1\le1/32$.

* If both $\|u_+\|_1$ and $\|u'_+\|_1$ are below $1/3$, then $\sum_p u_p=2\|u_+\|_1-1<-1/3$ and likewise for $u'$. Hence $\max(y,y')<c e^{-16R/3}<g$. The common difference is a multiple of $g$ of absolute value below $g$.
* Otherwise, by interchanging the two $y$'s suppose $\|u_+\|_1\ge1/3$. Put $h=\gcd(y,y')$, $z=\min(u_+,u'_+)$ coordinatewise. We have $\|z\|_1\ge1/3-1/32$. Wherever $z_p>0$, $v(h)_p\ge w_p+16Rz_p$. At other coordinates we retain the bound for $g$. Therefore
  $$
  \log\operatorname{lcm}(g,h)\ge\log c-2R+16R(1/3-1/32)>\log c+R.
  $$
  The common difference is divisible by this least common multiple and has smaller absolute value.

Either way the difference vanishes. This proves both injectivity assertions.

## Proof for the small ball

We give details to account for cancellation of rational factors. For a finite set $Q$ of positive reduced fractions with numerators and denominators at most $H$, put $L=\max_{1\le k\le H}\tau_3(k)$. Then

$$
E_\times(Q)\le |Q|^2 L^4.
$$

To see this, write a multiplicative relation as $q_1q_2q_3q_4=1$ with $q_1,q_2\in Q$ and $q_3,q_4\in Q^{-1}$. For each prime the four integer valuations sum to zero. Match each positive unit of valuation to one negative unit at another vertex. On each edge $i<j$ of the complete graph on four vertices put a positive rational $z_{ij}$ whose prime valuation is the signed number of matched units contributed by $i$ to this edge. The three incident factors at $i$ are $z_{ij}$ for $j>i$ and $z_{ji}^{-1}$ for $j<i$. Their product is $q_i$ and for each prime their valuations have one weak sign.

Let $f_i$ indicate precisely this local condition, including membership of the product in $Q$ or $Q^{-1}$ as appropriate. For product $a/b$ the possible incident triples number $\tau_3(a)\tau_3(b)$, by separate factorizations with no cancellation. Hence $\sum f_i^2\le |Q|L^2$. Every relation has at least one such assignment, and each assignment recovers a single ordered relation. Thus

$$
E_\times(Q)\le \sum_{(z_{ij})}\prod_i f_i \le \prod_i\left(\sum f_i^2\right)^{1/2}.
$$

The second inequality follows by eliminating edge variables one by one. Each occurs in two factors, which Cauchy–Schwarz replaces by their respective partial $\ell^2$ norms, leaving all other variables fixed. Each factor has finite support. This proves the claimed bound.

Apply this to $Q=B/c$ with $H=e^{2T}$. Cauchy–Schwarz gives $|AA|\ge |QQ|\ge |Q|^4/E_\times(Q)$. This completes the proof.

For completeness $\log L(T)=O(T/\log T)$ as $T\to\infty$. Primes up to $\sqrt T$ contribute at most $O(\sqrt T\log T)$ to the logarithm since each exponent is $O(T)$. Larger primes have total exponent at most $4T/\log T$, and $\tau_3(p^j)\le 3^j$ by assigning each of $j$ labeled factors to one of three places.

## A class covered by the theorem

Suppose $A\subset b_0\Gamma Q$, where $b_0$ is a fixed positive rational within each instance, $\Gamma\subset\mathbb Q_{>0}$ is a multiplicative subgroup of rank $r$ and each $q\in Q$ has reduced numerator and denominator at most $H\ge1$. There are no shape, density, independence or size requirements on the exponents used. Then the theorem applies with

$$
T=1024\log H,\qquad D=257^r.
$$

Indeed $v(\Gamma)$ lies in a real subspace of dimension at most $r$ by the definition of rank (or by taking a rational basis before the diagonal scaling by $\log p$). Each difference of two logarithmic vectors is $s+e$ in which $s$ lies in that subspace and $\|e\|_1\le4\log H$. For differences of norm above $T$, $s\ne0$ and normalizing both vectors changes their distance to at most $2\|e\|_1/\|s+e\|_1\le1/128$. A maximal $1/128$-separated subset of the subspace unit sphere covers it and has size at most $257^r$ by disjoint open balls of radius $1/256$ inside the ball of radius $257/256$, using volume within the subspace. The zero-dimensional sphere is empty. This proves the covering claim.

Thus $r=o(\log n)$ and $\log H=o(\log n\log\log n)$ suffice for the conjectural exponent. For fixed $r$, either there is a cross sum of size $\gg_r n^2$ with unique representations on the rectangle, or a positive fraction of $A$ lies in a ball of radius $2048\log H$.

## Scope and comparison

[Agrawal, Bloom and Petridis, arXiv:2512.04931v2](https://arxiv.org/abs/2512.04931v2), Theorem 2, addresses few distinct prime factors **per element** without requiring one common low-rank group and small coefficients. Neither that hypothesis nor their exponent is improved here in general. [Lemley and Chew, arXiv:2610.26737](https://arxiv.org/abs/2610.26737) address fixed-field lattice constructions and obtain an asymptotically maximal sumset under their assumptions. The result above works in the rational setting with an arbitrary subset and growing rank, with a weaker conclusion on the leading constant. The proof uses unique factorization and the ordinary magnitude of rational integers. It gives no corresponding bound for arbitrary real sets.

A serious obstruction to direct extension is $A=\{p_i^{M}:1\le i\le n\}$ for distinct primes and $M$ so large that $M\log2>T$. From the center $2^M$ (include $2$ among the primes), each other normalized direction has a private coordinate of mass at least $1/2$. Thus $D\ge n-1$ even though $|AA|=n(n+1)/2$. The covering hypothesis is sufficient, not necessary. No general improvement for arbitrary positive integers follows.
