# Detecting common factors of a typical pair in a multiplicative cube

**PROVEN.** Under the same assumptions as [the elementary cube estimate](boxes.md), uniformly over all pairwise coprime integers $g_1,\ldots,g_r>1$, for all sufficiently large $r$,

$$
\min(|A+A|,|A-A|)\ge n^{1.97272},\qquad
A=\left\{\prod_i g_i^{e_i}: e_i\in\{0,1\}\right\},\qquad n=2^r.
$$

This strengthens the preceding $1.94614$ by estimating how often a generator dividing the sum divides neither input. No bibliographic priority is asserted.

## Random words and accidental divisibility

Write $N=\prod_i g_i$ and $w_i=\log g_i/\log N$. Fix either choice of sign throughout. Independently at each coordinate choose the digits of $(x,y)$ with the same four strictly positive probabilities $(p,q,c,d)$ for $(01,10,11,00)$, respectively. All four are fixed as $r$ grows. Define

$$
U(x,y)=\sum_{i:\,e_i(x)=e_i(y)=0,\ g_i\mid x\pm y} w_i .
$$

We claim $\mathbb E U=o(1)$ uniformly in the generators.

Conditional on type $00$ at $i$, the congruence requires $x/y=\mp1$ in the finite abelian unit group modulo $g_i$. Here $x/y$ is the product over $j\ne i$ of $g_j^{\xi_j}$ modulo $g_i$, with independent exponents having probabilities $p,q,c+d$ for $-1,1,0$. Fix integers $D,m\ge2$. Call $i$ good if at least $m$ other generators have order at least $D$ modulo $g_i$.

For a good index, the probability of any given residue in the unit group is at most

$$
D^{-1}+C_{p,q,c,d}m^{-1/2}.
\tag{1}
$$

Indeed by orthogonality the probability is bounded by the uniform average over group characters $\chi$ of the product of absolute values

$$
\left|c+d+p\overline{\chi(g_j)}+q\chi(g_j)\right|.
$$

Here we used independence and the identity that the uniform character average at a group element equals its indicator of being the identity. Both this identity and uniformity of $\chi(g_j)$ among all $h$th roots of unity for an element of order $h$ follow by decomposing the finite abelian group into cyclic factors. In particular evaluation has image of order $h$, since the least common multiple of the orders in those factors is $h$, and all fibers have the same size.

Drop all factors except $m$ of order at least $D$, since each is at most one. For $z=e^{2\pi i u}$ the squared modulus of $c+d+p\bar z+qz$ is

$$
1-2(c+d)(p+q)(1-\cos(2\pi u))-2pq(1-\cos(4\pi u)).
$$

As $1-\cos(2\pi u)\ge8\|u\|_{\mathbb R/\mathbb Z}^2$, the modulus to power $m$ is at most $\exp(-\kappa m\|u\|_{\mathbb R/\mathbb Z}^2)$ for $\kappa=8(c+d)(p+q)>0$. Its average over the $h$th roots is at most

$$
\frac1h+\frac2h\sum_{k=1}^{\infty} e^{-\kappa m k^2/h^2}
\le\frac1h+2\int_0^\infty e^{-\kappa m v^2}\,dv.
$$

Hölder with all $m$ exponents equal to $m$ now gives (1).

Reorder generators increasingly and take $r>m+1$. If $i$ is not good, at least one of the first $m+1$ indices $j\ne i$ has order less than $D$ modulo $g_i$. Hence $g_i$ divides $g_j^{D!}-1$. The product of all such bad generators divides $\prod_{j=1}^{m+1}(g_j^{D!}-1)$, by coprimality. Since each of the first $m+1$ logarithms is at most $\log N/(r-m)$, the total bad weight is at most $(m+1)D!/(r-m)$. Therefore

$$
\mathbb E U\le (m+1)D!/(r-m)+1/D+C_{p,q,c,d}/\sqrt m.
$$

First let $r$ tend to infinity with $D,m$ fixed and then let these two parameters grow. This proves the claim without any size restriction on the generators.

## A sharper bound on the number of representations

Put $a=p/(1-c)$, $b=q/(1-c)$, $v=a^2+b^2<1$. Use the following modified score, where $i:uv$ denotes a coordinate of the indicated type,

$$
S_*(x,y)=
2a\sum_{i:01}w_i+(2b-1)\sum_{i:10}w_i+
v\sum_{i:11}w_i-v-U(x,y).
$$

For a fixed $s$ take a nonempty family $\mathcal R$ of representations $x\pm y=s$ with all $\log_N x$ in an interval of length $\eta$. As in [the first estimate](boxes.md), select two independent uniform representations and sum the weights of coordinates where both first members or both second members contain the generator. The resulting $Z$ satisfies

$$
\mathbb E Z\le\mathbb E\log_N x+\eta+1/|\mathcal R|.
$$

At coordinate $i$ write $P_{uv}$ for the frequencies within this family. If $g_i\nmid s$, then $P_{11}=0$ and the success probability $P_{01}^2+P_{10}^2$ is at least $2aP_{01}+2bP_{10}-v$. If $g_i\mid s$, then only $00$ and $11$ are possible, and the success probability is

$$
P_{11}^2\ge P_{11}-P_{00}
\ge (1+v)P_{11}-v-P_{00}.
$$

The first inequality is $(1-P_{11})^2\ge0$, and the second uses $P_{11}\le1$. After weighting and subtracting $\mathbb E\log_N x$, the term $-P_{00}$ at coordinates dividing $s$ contributes exactly $-\mathbb E U$. Thus $\mathbb E_{\mathcal R} S_*\le \eta+1/|\mathcal R|$. As before, partitioning $[0,1]$ into $\lceil2/\delta\rceil$ intervals gives at most $\lceil2/\delta\rceil(2/\delta)$ pairs with $S_*\ge\delta$ per value of $s$.

## Entropy and exact parameters

Under the original independent word measure,

$$
\mathbb E S_*=2ap+(2b-1)q+vc-v-o(1)
=\frac{p^2+q^2}{1-c}-q-o(1).
$$

Let the constant term be $\mu$. Whenever $\mu>0$, for large $r$ the event $S_*\ge\mu/4$ has probability at least $\mu/8$, by $S_*\le2$. This event contains at least $2^{rH-o(r)}$ distinct words, where $H$ is the base-two entropy of $(p,q,c,d)$. Indeed the negative base-two logarithm of the probability of a random word is a sum of independent bounded variables with mean $rH$ and variance $O(r)$. By Chebyshev it is at least $rH-r^{2/3}$ except with probability $o(1)$, so each remaining word has probability at most $2^{-rH+r^{2/3}}$. The preceding bounded representation estimate with $\delta=\mu/4$ proves $|A\pm A|\ge n^{H-o(1)}$.

Finally take $(p,q,c,d)=(32480,19000,25477,23043)/100000$. These checks use only integers.

~~~python
from math import prod
k = [32480, 19000, 25477, 23043]
p, q, c, d = k
M = sum(k)
assert M == 100000
assert p*p + q*q - q*(M-c) == 13400
assert M**M > 2**197272 * prod(i**i for i in k)
~~~

Thus $\mu>0$ and $H>1.97272$, as required. The argument also covers subsets retaining probability $1-o(1)$ under both product measures on the input digits, of respective biases $q+c$ and $p+c$, by discarding pairs with a missing member. This does not imply the same for arbitrary subsets dense under unbiased sampling.

At the uniform four-type distribution the constant $\mu$ is $-1/12$. The present first-moment argument therefore stops short of the exponent two even on the full cube.
