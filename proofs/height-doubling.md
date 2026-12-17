# An elementary height-metric criterion for sum–product

**PROVEN.** Let \(A\subset F^\times\) be finite in a number field of degree \(D\), put \(n=|A|\ge1\), and use the pseudometric \(d(x,y)=h(x/y)\) associated to absolute logarithmic Weil height. Fix \(T\ge1\). Suppose every ball in \(A\) of radius \(16t\) centered in \(A\), for \(t\ge T\), is covered by at most \(K\) balls of radius \(t\) centered in \(A\). Then
\[
 \max\{\min(|A+A|,|A-A|),|AA|\}
 \gg \frac{n^2}{K^2}\exp(-O(DT/\log(2+T))).
\]
There is no hypothesis on the ambient rank, the directions from a given point, the total diameter, or the number of distance scales. This version uses height inequalities for separation, not the gcd/lcm argument from [the direction criterion](arithmetic.md). No priority claim.

Take \(m=\lceil n/(2K)\rceil\). Choose \(c\in A\) and the minimum radius \(R\) whose closed ball \(X\) centered at \(c\) contains at least \(m\) elements. If \(R\le2T\), scaling \(X\) by \(1/c\) gives height at most \(2T\). The [cell energy bound](fields.md#cell-estimate) and Cauchy–Schwarz give \(|AA|\ge m^2\exp(-O(DT/\log(2+T)))\). This handles \(R=0\) as well.

Otherwise cover the ball of radius \(8R\) by \(K\) balls of radius \(R/2\), using \(R/2>T\). Each has at most \(m-1\) elements by minimality, so at least \(n/2\) lie at distance \(>8R\). Partition them into shells \(S_j<d(y,c)\le 2S_j\) with \(S_j=8R\cdot 2^j\), \(j\ge0\). Retain one parity of \(j\) containing at least \(n/4\) elements. In each retained shell cover its points by \(K\) balls of radius \(S_j/8\), and keep a largest ball's intersection with that shell. Their union \(Y\) has at least \(n/(4K)\) elements.

If \(x,x'\in X\) are distinct then \(h((x-x')/c)\le2R+\log2\). For distinct \(y,y'\) from the same retained cluster we have \(h(y'/y)\le S_j/4\), so
\[
 h((y-y')/c)\ge h(y/c)-h(1-y'/y)>3S_j/4-\log2
\]
by subadditivity of multiplicative height and the sum bound. For different retained shells, label \(y\) from the farther one, whose lower radius is \(S_j\). Then \(h(y/c)>S_j\) and \(h(y'/c)\le S_j/2\). Writing \(y/c=(y-y')/c+y'/c\) gives \(h((y-y')/c)>S_j/2-\log2\). Both lower bounds exceed \(2R+\log2\) since \(S_j\ge8R\) and \(R>2T\ge2\). Thus \(x-x'=\pm(y-y')\) is impossible for distinct entries. The addition and subtraction maps on \(X\times Y\) are both injective, giving \(\min(|A+A|,|A-A|)\ge n^2/(8K^2)\).

In particular, \(K=n^{o(1)}\) and \(DT/\log(2+T)=o(\log n)\) give the target exponent. A general mechanism forcing small \(K\) (or otherwise proving large expansion) for arbitrary \(A\) is missing; the theorem does not impose or infer such a covering bound from multiplicative doubling.

## A class not captured by a global direction cover

Let $m_0\ge2$ grow, $n=m_0^2$, and choose distinct odd primes $p_i$ with $H_i=\log p_i$ satisfying $H_1>100n$ and $H_{i+1}>100H_i$. Set
$$
 A=\{p_i 2^a:1\le i,a\le m_0\}.
$$
The product set has exactly $\binom{m_0+1}2(2m_0-1)$ elements by factorization. From $p_1 2$, the directions of the differences to $p_i 2$, $i>1$, in the weighted valuation norm of [the earlier theorem](arithmetic.md) have a private coordinate of mass greater than $1/2$. This forces at least $m_0-1$ direction balls there at any threshold $o(\log n\log\log n)$.

In contrast the present $K$ is bounded absolutely with $T=1$. Within a row the metric is $|a-b|\log 2$; across two rows $i<j$ distances lie between $H_j$ and $H_j+m_0\log2$. A ball $B(c,16t)$ meeting only one row can be covered by at most 33 radius-$t$ balls by packing that interval. If it meets multiple rows, let $j$ be the largest row index present. Then $H_j\le16t$, the diameter of that row is less than $t$, and all lower rows together have diameter at most $H_{j-1}+m_0\log2<t$. Two balls suffice. Thus there are cross sums and differences of size $\gg n^2$ even though a single collection of directions requires polynomial size. The example separates hypotheses and does not claim optimal constants or bibliographic priority.
