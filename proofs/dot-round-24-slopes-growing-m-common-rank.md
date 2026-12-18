# Large genuine common defect rank on a high-energy physical cloud at growing moment

**A boundary on the quantifiers, not a counterexample at fixed moment.** Take even $d\to\infty$, $N=\binom d{d/2}$, $m=\lfloor d^{1/3}\rfloor$, and $R$ all products of exactly $d/2$ of the first $d$ primes. Give row $j=0,\ldots,N-1$ its distinct slope $r_j$, let $V=\max R$ and take $1\le k\le N^2$,
$$
 x_{j,k}=jN^2+k,\qquad y_{j,k}=j(1+N^3V)+r_j x_{j,k}.
$$
These are the genuine rational rows, with every abscissa and every ordinate globally distinct by the separated row intervals. Under the literal full uniform iid law $U$ (indeed every law), $E_m\ge N^{-o(m)}$, so it actually **exceeds** $N^{-2\rho m}$ for all sufficiently large $d$. No rare planted terminal or isolated edge law is used.

The reason is support counting. The elementary $p_d=O(d^2)$ gives $\log V=O(d\log d)$. An $m$-fold mixed aggregate has at most
$$
 Q=(1+mN^3)\big(1+m[N(1+N^3V)+VN^3]\big)(m+1)^d
$$
possibilities; the last factor counts the actual prime exponents of its slope product. Thus $\log Q=O(d\log d+d\log(m+1))=o(m\log N)$ and Cauchy gives $E_m\ge1/Q$. Also if an actual $B_m$ palette has $s$ labels, its unordered $m$-multisets give different aggregates, hence $s^m/m!\le Q$ and
$$
 \log(2s+2)=O(d^{2/3}\log d).
$$
This bounds the maximum as well as a given maximal palette.

On **any** maximal physical $B_m$ palette $P$ of the entire cloud, every actual point has a representation $kL=\sum b_iP_i$ with $1\le k\le m$, $\|b\|_1\le a=2m-1$. The disjoint thinned direction construction still gives at least $J=\exp(c d^{2/3})$ pairwise disjoint actual blocks for an absolute $c>0$, each supplying a true neutral nonvertical secant word for **every** direction. For clarity track its constants rather than applying a fixed-$m$ asymptotic to growing $m$. Of the $N^2$ words on each row at fixed $(k,|\mathrm{supp}|)$ keep one per support: there are at most $m(a+1)(2a+1)^a=\exp(O(m\log m))$ multiplicities to lose. In the maximal-core argument of [XXII](dot-round-22-slopes-disjoint-thinned-directions.md) take $t=(N^2/[2m(a+1)(2a+1)^a])^{1/a}$, so $\log t\gg d^{2/3}$. Fixing the core coefficients worsens the petal spread by $B'\le(2a+1)^a$. Bernoulli sampling at $p=A/t$, $A=100(a+1)(B'+1)$, has captured-petal mean $\ge A/B'>8$ and second moment ratio $\le1+B'[(1+1/A)^a-1]<2$; thus one trial succeeds with probability $\ge1/8$. The cost $\log A=O(m\log m)=o(d^{2/3})$ and $p<1$. Use $\lfloor t/(100A\log N)\rfloor$ uniform independent colors on anchors; a given color marginal contains the union, in stochastic order, of $\lceil40\log N\rceil$ independent such sparse trials. A union bound over all row/color pairs gives the conclusion exactly as in the fixed-$m$ proof. The two captured words have the same fixed $k$ and core and give the claimed actual neutral secant.

On any $T\le d^{1/4}$ distinct such blocks, take ANY one legitimate set of secant-word witnesses and ANY allowed nondegenerate packet choices defining its [actual rank-obstruction groups](dot-round-23-slopes-relative-defect-subgroup.md). Then
$$
 \operatorname{rank}\bigcap_{j=1}^T H_j\ \ge\ \log_2 N-2T\log_2 s\ = (1-o(1))d .
$$
Here $H_j$ denotes the rationally saturated packet subgroup. Each block gives at most $s^2$ occupied cosets. Intersecting these covers yields at most $s^{2T}$ cosets of their intersection. In one coset of a rational rank-$q$ subspace inside the $d$-prime exponent space at most $2^q$ binary vectors can occur: projection to $q$ independent coordinate pivots is injective there. Now use $T\log s=O(d^{11/12}\log d)=o(d)$ and $\log_2 N=d-O(\log d)$. The same rank lower bound follows for the intersections of the corresponding **unsaturated** subgroups: for finitely many finitely generated abelian subgroups the rational span of their intersection is the intersection of their rational spans (clear the finitely many denominators of each rational vector). This is only a rank statement; it does not assert primitive index one. It holds as well on any common restricted family of $N^{1-o(1)}$ true binary directions on which these dictionaries serve the actual secant words, substituting its size for $N$. The component supporting high energy is the whole admissible cloud, not a negligible specially inserted row set.

This rules out a common-rank upper bound $o(\log N)$ inferred uniformly in moment from high mixed energy, full row thickness, a small actual maximum $B_m$ palette and many separate true direction dictionaries alone. It does NOT rule out a bound after an uncontrolled $m$-dependent cutoff, which the original fixed-moment conjecture allows. The support estimate at fixed $m$ has no such near-base guarantee.
