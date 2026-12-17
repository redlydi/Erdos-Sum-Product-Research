# Optimizing affine collision energy over sparse multiplicative coordinates

**PROVEN below:** exact tensorization of the minimum energy, a support counting bound, and the sparse-coordinate theorem for both configurations of [the collision test](affine-collision-test.md). **OPEN:** unrestricted (AC), hence an independent completion of the sum–product argument. Neither Qiu's estimates nor a height inequality is used here.

## Theorem

Keep the definitions of Slopes and Shifts, $\rho=1/300000$, and natural logarithms. Write $v(q)=(v_p(q))_p$ for the prime valuation vector of a positive rational. Allow any fixed rational basis on the finite-dimensional rational span needed for the vectors under consideration, including the centers. A support means the nonzero basis coordinates. The basis and centers may depend on the configuration.

For every fixed integer $B\ge1$ and **every** fixed integer $m\ge1$ there is $c=c(B,m)>0$ such that for all sufficiently large $N$ the following respective conditions suffice for (AC), with $s=\lfloor c\log N\rfloor$.

* **Slopes:** at least $N^{1/2}$ distinct slopes $r$ have $v(r)-a$ supported on at most $s$ coordinates, for a common vector $a$.
* **Shifts:** for at least one of the specified nonzero shifts $h$, at least $bN^{3/2}$ pairs have
  $v(x/c_{j(x)})-a$ and $v(y/c_{j(y)})-a'$ supported **together** on at most $s$ coordinates, with fixed centers $a,a'$.

There is no bound on the ambient rank, exponents, intercepts, or heights. Supports may be different for every item. The second assertion is uniform for $1\le b\le N^B$. For example, polynomial heights for the indicated multiplicative entries suffice in the prime basis: $t$ distinct primes have product at least $t!$, giving $t=O(\log N/\log\log N)$. This example is not an assumption.

## 1. Exact transfer from correlated pairs

For a nonempty finite set $S$ in a torsion-free abelian group put
$e_m(S)=\min_\nu E_m(\nu)$ over all laws on $S$, with $E_m(\nu)=\|\nu^{*m}\|_2^2$. The support can be restricted to a finitely generated free group. By orthogonality on its dual torus $E_m=\int|\widehat\nu|^{2m}$. In particular the functional is convex and continuous on the compact simplex.

For a minimizing law $\mu$, let
$$
 F_\mu(l)=\langle \delta_l*\mu^{*(m-1)},\mu^{*m}\rangle.
$$
The derivative towards $\delta_l$ is $2m(F_\mu(l)-E_m(\mu))$, so $F_\mu(l)\ge E_m(\mu)$ everywhere on $S$, with equality on the support by averaging. These inequalities are also sufficient by convexity. For two minimizers the product law has factored potential and energy, so it satisfies the same inequalities on the Cartesian product. Therefore
$$
 e_m(S\times T)=e_m(S)e_m(T).
$$
Consequently, if $D$ is the image of **any subset** of $S^2$ by a homomorphism on the ambient product group, then
$$
 e_m(S)^2\le e_m(D).
 \tag{1}
$$
Indeed lift a minimizing law on $D$ using one pair per value. Collisions before mapping imply collisions afterwards. The two entries of a lifted pair need not be independent. In Slopes take two distinct points on each chosen line and subtract the two additive coordinates. This gives one $(d_r,r d_r)$ per slope with $d_r\ne0$, removing all intercepts.

## 2. Many supports

Take one representative from each of $M$ distinct supports of size at most $s$, and put the uniform law on those labels. For Shifts support refers to the union for the two centered entries. In either case
$$
 E_m\le (2^{2m}+1)^{2ms} M^{-m}.
 \tag{2}
$$
A collision implies equality of the two sums of centered valuation vectors, since the same centers are subtracted $m$ times on both sides. Every index appearing must occur in at least two of the $2m$ draws. We drop all further requirements.

Order the basis indices. In each draw record for every occupied slot in increasing index order the subset of draws containing that index, padding to $s$ slots with blanks. This costs at most the prefactor in (2). For each subset $I$ its $j$-th occurrence in all draws in $I$ denotes the same index, by the common ordering. Thus at fixed record the unknowns are the indices of these occurrence classes. Each draw sees a projection with at most $M$ possibilities, because its ordered support fixes all its indices. Each unknown is seen at least twice. For the uniform distribution on compatible assignments, the sum of the projection entropies is at least twice the joint entropy: use the chain rule in any fixed order of unknowns and condition each term on all earlier unknowns. Thus there are at most $M^m$ assignments. Each determines the tuple of representatives. Division by $M^{2m}$ proves (2).

This part also works after **any** linear projection of valuation coordinates, without a rank restriction on its kernel. If $M\ge N^{1/10}$, choose $c$ with $2c\log(2^{2m}+1)<1/20$ to get (AC). For the rest use the unprojected basis in the theorem and $M<N^{1/10}$.

## 3. Slopes on one support

At least $L\ge N^{2/5}$ slopes share a support. Their valuation differences span a space of dimension at most $s$. Some $t\le s$ actual prime coordinates separate them, by choosing independent rows of a matrix of basis vectors for this space.

Here is the Fourier estimate used for the differences in (1). For a trigonometric polynomial $f$ in two variables, with integral frequencies, split into pieces $f_j$ by the exact $p$-valuation $j$ of one nonzero frequency coordinate. Then
$$
 \|f\|_{2m}^2\le C_m\sum_j\|f_j\|_{2m}^2
$$
for a constant depending only on $m$. Order levels from high to low. If $g$ is the sum of preceding levels, averaging over shifts by multiples of $1/p^{j+1}$ in that variable fixes $g$ and kills $f_j$. Hence the linear terms in the integrated expansion of $|g+f_j|^{2m}$ vanish. Hölder bounds the rest by
$$
 A^{2m}+\sum_{l=2}^{2m}\binom{2m}{l} A^{2m-l}D^l
 \le (A^2+C_m D^2)^m,
$$
where $A=\|g\|_{2m}, D=\|f_j\|_{2m}$. For $D\le A$ bound the remainder by $4^m A^{2m-2}D^2$, otherwise by $4^m D^{2m}$, so $C_m=4^m$ suffices. Iterate.

Clear denominators of the difference vectors with one common multiplier. For each separating prime split on the first and then second frequency coordinate. Their valuation difference gives $v_p(r)$, so after at most $2t$ splits along each branch the pieces are singletons. Applying the estimate recursively to the uniform Fourier sum gives
$$
 e_m(D)\le (C_m^{2s}/L)^m,\qquad
 e_m(S)\le (C_m^s/\sqrt L)^m.
$$
Taking $c\log C_m<1/10$ proves (AC) on the original labels. One choice of law is the convex minimizer on just the selected pairs of points, whose optimality test was proved in §1.

## 4. Shifts on one support

A common support now contains $M_0\ge bN^{7/5}$ pairs for the fixed $h$. Within each side separately, ratios of normalized endpoints belong to the same group $\Gamma$ of positive rationals whose valuation vectors are in the span of this support. Its rank is at most $s$. Separate centers cause no problem.

Form a bipartite multigraph on two copies of the at most $b$ covering indices. Each pair is an edge carrying its actual endpoints $x,y$. Repeatedly delete vertices of degree below $d=M_0/(4b)$. This removes at most $M_0/2$ edges. From a fixed surviving edge traversed left to right take walks of $k=2B+8$ edges, alternating orientations. Write $w_i$ for the actual endpoint on arrival at step $i$. The next departure is $r_iw_i$ with $r_i\in\Gamma$, since the covering index and the side agree at that junction. Distinct choices give distinct $r_i$ by endpoint disjointness. Thus
$$
 w_{i+1}=r_i w_i+(-1)^i h.
$$

Maintain the expanded expression for $w_i$ with no nonempty zero subsum, starting with $w_1>0$. Multiplying all old terms by $r_i$ preserves this property, and adjoining the new constant forbids at most $2^i$ ratios: each nonempty old subsum forbids at most one. For large $N$ there are at least $(d/2)^{k-1}$ surviving walks.

Fix a last edge as well. Write $P_j=\prod_{i=j}^{k-1}r_i$ and $P_k=1$. Then
$$
 w_1P_1+\sum_{j=2}^k(-1)^{j-1}hP_j-w_k=0.
$$
This relation has no nonempty proper zero subsum, by construction for subsums avoiding $-w_k$ and by complementation otherwise. Divide through after moving the constant $(-1)^{k-1}h$ to the right. The remaining $k$ terms give a nondegenerate unit equation with variables $(P_1,\ldots,P_{k-1},1)$ in a group of rank at most $(k-1)s$. All coefficients are nonzero and fixed by the two edges and $h$.

By [Evertse, Schlickewei and Schmidt, Theorem 1.1](https://arxiv.org/abs/math/0409604) there are at most $\exp((6k)^{3k}((k-1)s+1))$ solutions. Each determines $r_i=P_i/P_{i+1}$ and hence the whole walk. There are at most $bN^2$ last edges, so
$$
 (N^{7/5}/8)^{k-1}\le N^{B+2}\exp((6k)^{3k}((k-1)s+1)).
$$
Choose $(6k)^{3k}(k-1)c<1$. This contradicts $(7/5)(k-1)>B+3$ for large $N$. Thus the few-support branch is impossible here. The uniform representative law in §2 works for Shifts.

## 5. Boundary of the result

Choose $c$ satisfying all three strict upper bounds above. They are independent of $N$. All arguments apply before taking $N$ large at the chosen fixed $B,m$. The conclusion is not restricted to a bounded list of moments.

In particular failure at a fixed moment forces fewer than $N^{1/2}$ sparse slopes in **every** basis and center, or fewer than $bN^{3/2}$ sparse pairs at **each** shift in every such choice, respectively. It also forces fewer than $N^{1/10}$ distinct supports of size at most $s$ after any fixed linear projection and centering.

There is a sharper simultaneous restriction. Write the entire mixed group additively for a moment (using valuation coordinates for products). Choose a maximal subset $T$ of labels whose $m$-term sums determine their multisets. A uniform draw on $T$ has collision probability at most $m!|T|^{-m}$ by counting permutations. Consequently failure forces
$$
 |T|\le (m!)^{1/m}N^{2\rho}.
$$
Every label $l$ then obeys a relation
$$
 ql=\sum_{i=1}^m t_i-\sum_{j=1}^{m-q}t'_j,\qquad
 1\le q\le m,\quad t_i,t'_j\in T.
$$
For $l$ outside $T$, use a collision witnessing failure of maximality after adjoining $l$, cancel common copies of $l$ and pad both lists with the same old elements. Equal multiplicities of $l$ would give an old collision after padding. For $l$ in $T$ the formula is immediate. The **same** coefficients work in all coordinates. This bounds the dimension of the full rational span by $(m!)^{1/m}N^{2\rho}$.

One cannot simply treat $T$ as a basis. For example, the sparsity conclusion of the theorem would follow if the projected generators in the multiplicative space (both lists together for Shifts) were linearly independent after deleting zeros and duplicates: each label then uses at most $4m$ such generators. But uniqueness of $m$-term sums does not imply linear independence, even for the unprojected generators. In $\mathbb Q$ the two elements $1,2$ have unique fixed-length multiset sums at every length yet are linearly dependent.

A quantitative consequence controls this obstruction. Form the set $U$ of distinct nonzero multiplicative valuation vectors occurring in $T$, taking both coordinate lists for Shifts. If $D=|U|-\dim\operatorname{span}(U)$, then failure requires
$$
 D>N^{1/(16m)}
$$
for sufficiently large $N$. Indeed choose a basis from $U$. In the preceding relation record $q$ and at most $4m$ signed slots for the multiplicative coordinates, recording the identity of each nonbasis vector and a blank otherwise (use the predetermined order and signs of the two lists). This costs at most $m(D+1)^{4m}$ records, below $N^{1/2}$ if the claimed strict bound fails. Each record fixes the contribution of the nonbasis terms after division by $q$, hence fixes the center or pair of centers. The remaining support uses at most $4m\le s$ basis indices. Apply pigeonholing to one label per slope or to all $bN^2$ pairs at a single shift. This gives exactly the concentrations ruled out above.

The remaining case includes valuation vectors spread across many coordinates with intermediate rank. A collision there need not have singleton indices and the record count in (2) can overwhelm the gain. Applying the unit equation bound with that whole rank can likewise cost more than any fixed power of $N$. Neither a low energy law in this remaining regime nor a configuration defeating every law has been established here.
