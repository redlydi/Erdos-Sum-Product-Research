# Simultaneous flat repairs can miss almost every true pair

This tests the conclusion of the [common-operation lemma](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/fced0d38ef1a170fb7d1a21eb3e11cc36e908263/proofs/integer-round-18-common-operation-dictionary.md), strengthened to both operations on every root. Compare [nonhereditary dictionaries](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/fced0d38ef1a170fb7d1a21eb3e11cc36e908263/proofs/integer-round-19-nonhereditary-seed-dictionary.md).

There are arbitrarily large sets $A$ of $n$ positive integers with a partition into $n^{2/5-o(1)}$ palettes of size at most $n^{3/5+o(1)}$ such that every $x\in A$ has both
$$
 x=a+d-c,\qquad x=uv/w
$$
in **each** palette, using three distinct seeds different from $x$ for each formula. Yet a fraction $1-o(1)$ of ordered pairs has a unique unordered representation at its sum and at its product, even allowing diagonal competitors. Both supports have size $(1/2+o(1))n^2$. The repair hypotheses do not include the two small-support hypotheses of the integer problem.

Take $m=L^3$, $t=L^2$, $R=\lceil\log m\rceil$, $n=Rmt$. Use blocks $0\le b<R$, with integer $D_0=m$, $D_{b+1}>4m(D_b+m)$ and integer $B>2(D_{R-1}+m)^2$. Take
$$
 A=\{(D_b+i) B^{j(2t+1)^b}:1\le i\le m,\ 1\le j\le t,\ 0\le b<R\}.
$$
Every exponent identifies the block and row $j$. For any cross-block sum two different nonzero digits recover both operands, since two coefficients cannot carry. For products the coefficient is below $B$, and the exponent in base $2t+1$ recovers both blocks and both row digits. A same-block competitor has only one digit. For $b<c$ the quotient on dividing $(D_b+i)(D_c+i')$ by $D_c$ has integer part $D_b+i$ since $(D_b+m)m<D_c$. This recovers both remaining indices. Cross-block ordered pairs account for exactly $1-1/R$ of the total, proving the support lower bounds. The upper bounds are $n(n+1)/2$.

For a fixed root $(b,i,j)$ work just inside block $b$. Additive supports at fixed $j$ come from $a+d=i+c$ on indices in $[m]$. There are $\gg m^2$ proper unordered triples uniformly. By reflection take $i\le(m+1)/2$ and range $c$ from $\lceil m/2\rceil$ to $\lfloor3m/4\rfloor$. Each sum has $\gg m$ decompositions. Removing coincidences with one another or the root costs $O(m)$ triples overall. Passing to supports has bounded cost. The maximum vertex degree is $O(m)$ and a pair lies in $O(1)$ triples since two indices in specified roles determine the third.

For multiplication use positions
$$
 (i,u),\quad (k,v),\quad (k,w),\qquad u+v-w=j,\quad k\ne i,\quad u\ne j.
$$
The first two divided by the last give the root. The seeds are distinct and avoid it since $v\ne w$. There are $\asymp mt^2$ supports by summing $t-|u-j|$ over $u\ne j$. The maximum degree is $O(mt)$ and any two positions have bounded codegree, including two positions with the same $k$.

Independently color each element uniformly in $q=\lfloor t/\log^2 n\rfloor$ colors. For one specified color this is Bernoulli sampling with probability $1/q$. First consider a single smaller independent sample with probability $p=1/t$. For a triple family of size $H$, maximum degree $\Delta$ and bounded pair codegree, the number $Z$ of surviving triples satisfies
$$
 \mathbb EZ=Hp^3,\quad
 \mathbb EZ^2\le (Hp^3)^2+Hp^3+O(H\Delta p^5+Hp^4)
$$
by separating identical triples, disjoint supports and overlaps of one or two vertices. In both families $Hp^3$, $Hp/\Delta$ and $Hp^2$ are bounded below by absolute positive constants. Thus Cauchy gives $\Pr(Z>0)\gg1$. The union of $\lfloor\log^2 n\rfloor$ independent such samples has independent vertex indicators with inclusion probability at most $1/q$. One color therefore fails with probability at most $\exp(-c\log^2 n)$ by monotonicity. A union bound over $2nq$ tests and binomial concentration for color sizes prove the assertion.

Reserve disjoint halves of the colors for the two operations to ensure disjoint supports even across operations. A deletion of fewer than the number of reserved colors in each half leaves a witness of each kind per surviving root. For any fixed finite further role-color alphabet, independently color the vertices once more. For each root choose one ordered witness per reserved color in advance. These witnesses have disjoint vertices, so every prescribed three-role pattern survives in a positive proportion of the reserved colors simultaneously for all roots by the binomial tail and union bound.

Supplying an arbitrary target's repair seeds as if they were known from a random half-word is an additional information assumption in the [posterior estimate](astra-collision-posterior.md). The construction shows why the availability of both types of repairs by itself cannot replace the original pair hypotheses.
