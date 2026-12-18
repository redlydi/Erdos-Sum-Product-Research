# Simultaneous multiplicative deformation detects genuine additive certificates among true slope products

**Proved inverse under uniform failure, not unrestricted Slopes.** The conclusions below are global, not separate tests at selected places. A witness is a nontrivial integer additive dependence among *distinct numeric products of true slope names*, after collapsing every equality already forced by the multiplicative group. It has a bounded-height multilinear determinant before collapse and imposes simultaneous inequalities/ties at all places. The arity grows with the palette; this is precisely where a general contradiction is missing.

## 1. Guarded deformation lemma

Let $r_i$ ($i\in I$) be distinct positive rationals. Suppose there are fixed integer words $w_i\in\mathbb Z^b$, $\|w_i\|_1\le c$, and two fixed rational linear forms $X,Y$ on this word space with
$$
 X(w_i)\ne0,\qquad Y(w_i)=r_i X(w_i).
$$
If $|I|>b^2$, some set of at most $2b$ of the actual row names admits an integer relation
$$
 \sum_{z\in Z} n_z z=0,	qquad |Z|\ge2,\quad n_z\ne0,\quad \sum_{z\in Z}|n_z|\le (2\max(1,c))^{2b},
$$
where $Z$ consists of **distinct positive rational numbers**, each a squarefree-in-the-row-names product of the same number of names from this set. Equal numeric products have been grouped; this is not a formal multiplicative identity rewritten additively. The inequalities include coefficient growth from grouping. A representation may have several row subsets for the same numeric product; one representative suffices.

Choose a homomorphism $\lambda:\langle r_i\rangle\to\mathbb Z$ that is injective on the listed slopes. The finitely generated group of positive rational numbers embeds by its full vector of prime exponents; an integer linear functional avoiding the finitely many difference hyperplanes suffices. Put $R_i(t)=r_i t^{\lambda(r_i)}$ and form the row matrix
$$
 M(t)_i=(-R_i(t)w_i^T,\ w_i^T).
$$
This deformation preserves *every* multiplicative relation before specialization and all $R_i(1)=r_i$. Over $K=\mathbb Q((t))$, no vector in its kernel can keep all guards $X'(w_i)\ne0$. Indeed a rational span of $b$ Laurent series has at most $b$ attained orders on its nonzero elements: any elements of distinct orders are linearly independent over the trivially valued constant field, by the least-order term. The ratios $Y'(w_i)/X'(w_i)$ could then have at most $b^2$ distinct orders, whereas all $\lambda(r_i)$ are distinct. A finite union of proper linear subspaces cannot fill a vector space over this infinite field (including the zero-kernel case by direct inspection). Thus some one guard row $g=(w_i^T,0)$ lies in the $K$-row span of $M(t)$. At $t=1$ the original physical realization satisfies every guard, so this same $g$ is NOT in the row span of $M(1)$. Specialization cannot increase the generic rank of the augmented Laurent-polynomial matrix $[M(t);g]$. It follows that
$$
 \operatorname{rank} M(1)<\operatorname{rank}_K M(t).
$$
The guard step is essential: a formal kernel containing only degenerate solutions is not a genuine physical lift.

Take a maximal-size generic nonzero minor whose specialization vanishes, of size $v\le2b$. Its distinct rows form a subset $I_0$. Expanding by the $u$ selected columns in the first block gives, up to signs,
$$
 D(R)=\sum_{S\subset I_0,\,|S|=u} c_S \prod_{i\in S}R_i .
$$
Each $c_S$ is a product of two integer minors of the corresponding word matrices, so $|c_S|\le c^{v}$ by Hadamard, and the coefficient $\ell^1$ norm is at most $(2\max(1,c))^{2b}$. At $R=r$ this determinant is zero. At $R=R(t)$ it is nonzero. If coefficients of every identical numeric product $z$ had summed to zero, then the latter polynomial would vanish identically, since its terms of product $z$ all acquire *the same* factor $t^{\lambda(z)}$. This proves the claimed nonformal relation (and in particular at least two grouped terms). No reliance on actual numeric sizes of slope numerators/denominators.

Geometrically the same field argument shows: on a multiplicative torus translate of direction tuples where these *same* words and nonzero guards are generically realizable, at most $b^2$ distinct variable characters may occur among the slope coordinates (their constant factors may differ). Choose a generic one-parameter subtorus distinguishing the distinct characters; or apply a monomial order to the rational function field in the torus parameters. This assertion concerns a generically realizable translate, not the existence of a lift through an arbitrary rational point.

## 2. Short witnesses on sparse actual blocks

Use the [disjoint thinned directions](dot-round-22-slopes-disjoint-thinned-directions.md) from the genuine uniform-failure residual. There are $R\gg N^{1-\rho}$ distinct rich rows, each giving an actual neutral secant word on *every one* of $J$ disjoint actual blocks. On any fixed block, write $b$ for its size, $a=2m-1$, $d=2a$ for a common word arity/norm bound. The hypotheses of §1 hold with the same physical $X,Y$ for all selected rows. For fixed $m\ge2$ and $R\gg_m b^2$ one can use an even smaller (not necessarily common-to-all-rows) support bound
$$
 K\ll_m 1+b(b^2/R)^{1/(d-2)}.
$$
There are $\gg R/K$ **pairwise row-disjoint** certificates as in §1, each supported on at most $2K$ actual slopes with coefficient norm $\le (2d)^{2K}$. This applies separately to every block; certificates on different blocks need not coincide. Trivially $b^2\ll R$ in the uniform-failure application.

Indeed, while $T\ge R/2$ unused rows remain, expose a uniform exact-size $K$ subset of the block. For $K\ge2d$, capture probability for each sparse word is at least $(K/(2b))^d$, by the falling-factorial formula. Thus if $T(K/(2b))^d>K^2$, one such support captures more than $K^2$ rows, and §1 applies. Choose an appropriate fixed-d constant in $K=\lceil 2d+C_d( b^d/R)^{1/(d-2)}\rceil$. If this exceeds $b$, use the whole block directly; $T>b^2$ in the stated regime, and the same big-O bound (with $K=b$) holds. Remove only the at most $2K$ names actually used by the resulting certificate, not the entire captured pool. Repeat until fewer than $R/2$ names remain. The argument does not require independent row supports or disjointness of all previously observed physical secants.

## 3. Adelic consequence and boundary

On each such true certificate, every prime $p>(2d)^{2K}$ has the minimum of the valuations of the *distinct numbers* $z\in Z$ attained at least twice: all nonzero integer coefficients are $p$-units, and a single least-order term cannot sum to zero. At any prime, the minimum of $v_p(z)+v_p(n_z)$ repeats, with $v_p(|n_z|)\le 2K\log_p(2d)$. At the real place the ratio of the largest numeric product to the next-largest is at most $(2d)^{2K}$ by triangle inequality. These constraints all hold for **one and the same finite family of genuine numeric products**. They also allow repeated slopes in different certificates only across different block applications; each packing from §2 is disjoint in row names.

The coefficient/arity cost still grows like a small positive power of $N$ at very large fixed $m$; addition of distinct slope products with these integer coefficients occurs in many valid rational configurations. No bound on how often all these certificates can coexist on the uniform collision law is proved. In particular absence of a generic toric lift is a rank obstruction, not a transcendence or algebraic independence conclusion about rational numbers.
