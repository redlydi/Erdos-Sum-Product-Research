# Round XIII: rank one does not reverse common-prefix compression

**REFUTED:** a bounded-rank polynomial-index progression extraction from the common-prefix conclusion. **PROVEN:** the following examples satisfy rank-one compression on *all* points with small ordinary integer coefficients, yet every bounded-rank polynomial-index rational progression captures only subpolynomially many points per line. Their slopes alone fail the collision threshold at large fixed moments. The actual joint Slopes test nevertheless holds; this is a barrier to a proof strategy, not an AC counterexample.

We use the [exact Slopes configurations](affine-collision-test.md), and compare with [Astra's growing-digit compression theorem](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/979b66e222e9dd3f8a53e2832e545c922e0626a1/proofs/affine-growing-digit-compression.md). All logs below are base two.

Take $N=2^L$ as $L\to\infty$. Even fix any function $f(L)\to\infty$, $f(L)\le\log(2L)$. Choose integers $D\to\infty$ so slowly that $D^2=o(f(L))$, and let $T=N^D$. Split $2L$ binary positions into $D$ blocks of lengths $b_j\in\{\lfloor 2L/D\rfloor,\lceil2L/D\rceil\}$ with sum $2L$. Put
$$
X=\left\{\sum_{j=0}^{D-1}v_jT^j:0\le v_j<2^{b_j},\ v_j\in\mathbb Z\right\}.
$$
Each digit range is below $T$, so $|X|=N^2$. This is a full proper binary cube with steps $2^hT^j$, $0\le h<b_j$, and contains zero and one. For every $v\in X$, its difference from zero is an ordinary nonnegative integer $F$ times the **same actual difference** $1$ with $\log(1+F)=O(LD^2)=o(L f(L))$. These are constant polynomials with $Q=1$: no evaluated slope is needed, and no subset of the cube is lost. In particular the $O(L\log L)$ bit budget from compression is met. If one specifically wants an $L$-dimensional cube, restrict to $L$ of the displayed bits instead, distributing them evenly and retaining the units step; this subcube has the same properties.

## Escape from every polynomial-index progression

For fixed rank $r\ge 0$, $K>0$, any progression
$$
P=u_0+\{\sum_{h=1}^r t_hu_h:\ t_h\in\mathbb Z,\ |t_h|\le N^K\}\subset\mathbb Q
$$
satisfies $|P\cap(u+X)|\le2^{r\lceil 2L/D\rceil}=N^{o(1)}$, uniformly in the translate $u$ and the arbitrary rational generators. Properness is unnecessary.

Indeed consider any $r+2$ points in the intersection. For each choose one index $t$. The matrix with columns $(1,t)$ has a nonzero integer null vector $c$ with coefficients of absolute value $\le (r+1)!\max(1,N^K)^{r+1}$: choose a maximal nonsingular minor of its rank and any extra column, and use cofactors, extending with zeros to the other columns. Thus $\sum_i c_i=0$ and $\sum_i c_i (u+x_i)=0$. Write $x_i=\sum_j v_{ij}T^j$. The signed coefficients $B_j=\sum_i c_i v_{ij}$ have $|B_j|<T$ for sufficiently large $L$, because $r,K$ are fixed and $D\to\infty$. From $\sum_j B_j T^j=0$ successively reduce modulo $T$ and divide by $T$ to obtain $B_j=0$ for every $j$. Thus every $r+2$ captured digit vectors satisfy a nontrivial affine dependence over $\mathbb Q$. Their affine span has dimension at most $r$; projection to at most $r$ pivot digit coordinates is injective on the span, giving the count. The bound also holds when fewer than $r+2$ points were captured, since their affine dimension is then already at most $r$.

A fixed coefficient envelope $N^K$ at rank one would immediately place the set in a rank-one polynomial-index progression. This construction shows that no unspecified growing exponent in that particular argument suffices, however slowly it grows.

## Exact physical labels and separate collision check

Choose an integer $U>\max X$. For $1\le i\le N$ take slope $2^i$, intercept zero and all first coordinates $iU+X$. Their $N^2$-element first-coordinate blocks are disjoint, and the second-coordinate blocks $2^i(iU+X)$ are disjoint as well, since $2^i(i+1)U<2^{i+1}(i+1)U$. This gives the full $N^3$ actual Slopes labels without padding. Each cube has the same rank-one representation on its whole translated line, for every subfamily.

For *every* law on these slopes the product of $m$ draws takes at most $mN$ values, so its collision probability is $\ge1/(mN)$. When $2\rho m>1$ this exceeds $N^{-2\rho m}$ for large $N$. But the joint test holds for every fixed $m$: take $q=\lceil\log_2(mN+1)\rceil$ and uniform mass on the single base vertex $x_i=iU$ at each positive multiple $i$ of $q$. After division by $U$, an $m$-fold second-coordinate sum is $\sum_i n_i i\,(2^q)^{i/q}$ with $0\le n_i i\le mN<2^q$. Its base-$2^q$ digits recover the multiplicities. Therefore the joint collision probability is at most $m!\lfloor N/q\rfloor^{-m}<N^{-2\rho m}$ eventually. Distinctness/compression alone cannot substitute for exploiting the joint additive coordinates.

**Formal scope.** [DigitCompressionAudit.lean](../formal/DigitCompressionAudit.lean) checks only the exact signed-digit/no-carry and affine-relation lifting steps. Lean 4.19.0 with Mathlib 4.19.0 accepted both theorems with only `propext`, `Classical.choice`, and `Quot.sound`. The intersection and collision bounds above are ordinary mathematical arguments, not claimed as end-to-end Lean theorems.
