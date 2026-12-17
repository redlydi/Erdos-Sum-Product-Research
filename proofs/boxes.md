# Sum and difference sets of multiplicative binary cubes

**PROVEN.** No claim of priority. Let $g_1,\ldots,g_r$ be pairwise coprime integers greater than one and

$$
A=\left\{\prod_{i=1}^r g_i^{e_i}: e_i\in\{0,1\}\right\},\qquad n=2^r.
$$

This includes the full divisor set of every squarefree integer. Uniformly as $r\to\infty$,

$$
\min(|A+A|,|A-A|)\ge n^{1.94614}.
$$

Here the product set size is exactly $3^r=n^{\log_2 3}$. Thus the bound above improves the estimate supplied by counting products in this class. All constants are independent of the sizes and relative growth of the generators.

## The estimate for one sum

Let $N=\prod_i g_i$ and $w_i=\log g_i/\log N$, so that $\sum_i w_i=1$. The word for $(x,y)\in A^2$ records at coordinate $i$ the two binary digits for the factors $g_i$ in $x,y$. Unique factorization makes this encoding bijective.

Take nonnegative real $a,b,t$ with $a^2+b^2\le t^2$. Define scores

$$
F(00)=0,\quad F(01)=2a,\quad F(10)=2b-1,\quad F(11)=2t-1,
\qquad S(x,y)=\sum_i w_i F(e_i(x)e_i(y))-t^2,
$$

where adjacent digits in the argument of $F$ denote a two-letter word. For either fixed sign and any integer $s$, let $\mathcal R$ be a nonempty family of **distinct ordered pairs** with $x\pm y=s$ and with $\log_N x$ in a single interval of length $\eta$. Then

$$
\sum_{(x,y)\in\mathcal R} (S(x,y)-\eta)\le 1.
\tag{1}
$$

To prove this choose two independent uniform pairs $(x,y),(x',y')$ from $\mathcal R$. At each coordinate mark a success if either both $x,x'$ or both $y,y'$ have digit one there. Write $Z$ for the sum of weights of successful coordinates. For distinct pairs the integer $x-x'=\mp(y-y')$ is nonzero and divisible by the product of the successful generators, by coprimality. Since $|x-x'|<\max(x,x')$, we have $Z\le\max(\log_N x,\log_N x')$.

Indeed $Z\le\log_N x+\eta$ for distinct pairs. For identical pairs, of probability $1/|\mathcal R|$, use $Z\le1$. This gives $\mathbb E Z\le\mathbb E\log_N x+\eta+1/|\mathcal R|$.

At one coordinate write $P_{uv}$ for the proportion of representations of type $uv$. If $P_{11}>0$, then $g_i\mid s$. A mixed type $01$ or $10$ is impossible because the member with digit zero is coprime to $g_i$. Thus the probability of success is $P_{11}^2\ge 2tP_{11}-t^2$. If $P_{11}=0$, the success probability is $P_{01}^2+P_{10}^2\ge 2aP_{01}+2bP_{10}-t^2$ by completing squares. In either case it is at least

$$
2aP_{01}+2bP_{10}+2tP_{11}-t^2.
$$

Summing with weights $w_i$ and subtracting $\mathbb E\log_N x=\sum_i w_i(P_{10}+P_{11})$ proves (1). In particular for any $\delta>0$ the pairs with $S(x,y)\ge\delta$ have at most

$$
C_\delta=\lceil 2/\delta\rceil\cdot(2/\delta)
$$

representations of a given sum or difference. Partition $[0,1]$ into $\lceil2/\delta\rceil$ intervals of length at most $\delta/2$, assigning endpoints once, and apply (1) to each part.

## Counting many pairs with positive score

Use the following exact rational parameters in the order $01,10,11,00$,

$$
p=(36352,17645,24551,21452)/100000,\qquad
(a,b,t)=(584380,283654,649585)/10^6.
$$

Direct multiplication gives $t^2-a^2-b^2=0.000001096109$ and

$$
\mu=\sum_j p_j F(j)-t^2=0.000007686275>0.
$$

Choose integer counts $k_j$ summing to $r$ by rounding down $rp_j$ for the first three types and using the remainder for the last. For a uniformly random word with those counts each coordinate has marginal probabilities $k_j/r$. Consequently, for every choice of weights $w_i$, the mean score is $\mu+O(1/r)$, hence at least $\mu/2$ for all sufficiently large $r$. Since $S\le2$, the fraction with $S\ge\delta=\mu/4$ is at least $\mu/8$. No concentration hypothesis on the prime sizes is used.

Stirling's formula gives $r!/\prod_j k_j!=2^{rH(p)+O(\log r)}$, where $H(p)=-\sum_j p_j\log_2 p_j$. Dividing the positive-score count by $C_\delta$ gives each claimed cardinality at least $n^{H(p)-o(1)}$. In particular $H(p)>1.94614$, which absorbs the lower-order loss. The following exact integer comparison certifies the strict numerical inequality.

~~~python
k = [36352, 17645, 24551, 21452]
assert 100000**100000 > (2**194614) * __import__('math').prod(i**i for i in k)
~~~

## Limitations and comparisons

The proof of (1) applies without change to any subset $B\subseteq A$. It gives a lower bound for $|B\pm B|$ of $C_\delta^{-1}$ times the number of ordered pairs in $B^2$ with score at least $\delta$. The entropy count used fullness of the cube. For example, with nearly equal logarithmic weights a central layer forces the two mean digit densities close to $1/2$, preventing the compositions used above. Such a layer can have $n^{1-o(1)}$ members. This is a genuine gap for arbitrary large subsets.

The [few-prime-factor theorem of Agrawal, Bloom and Petridis, arXiv:2512.04931v2, Theorem 2](https://arxiv.org/abs/2512.04931v2) assumes boundedly many distinct prime factors per element, with a stated extension to $o(\log n/\log\log n)$. The full squarefree divisor cube already has an element with $\log_2 n$ prime factors. The rank here is also $\log_2 n$, outside the sublogarithmic rank regime. These comparisons do not establish priority for a divisor-set estimate. The available search for direct work on sums of divisors, additive energy of divisors, and multiplicative cubes did not locate a matching theorem.
