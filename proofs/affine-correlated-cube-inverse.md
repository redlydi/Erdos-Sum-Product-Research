# Slopes: a rank and polynomial inverse for correlated binary cubes

**PROVEN below:** an inverse theorem for the actual scalar generators, and a sufficient condition for (AC) at every fixed moment. **OPEN:** arbitrary rational cube generators, unrestricted Slopes and Shifts, and the original sum–product problem. This is a mathematical proof, without a Lean formalization.

Use [the original labels and quantifiers](affine-collision-test.md), $\rho=1/300000$, and $L=\lceil\log_2 N\rceil$. The starting point is [Dot's signed carrier](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/b7eb917fc09111175eb368b8a0cad87c39d964c5/proofs/dot-ac-slopes-binary-cube-root-model.md). Its formal factor argument cannot count new product equalities created by evaluation. We allow all such equalities. We work with the two additive constraints before the reduction to a single ratio per slope.

## 1. Statement

Fix an integer $m\ge1$, $\rho<\beta\le1$, and
$$
 a>\frac{2\rho}{1-\rho/\beta}.
$$
A cube on slope $r$ means actual labels with abscissae $x_0+\sum_{j=1}^D e_j g_j$, $e_j\in\{0,1\}$, all distinct. Its dimension $D\le 2L$ can vary. The rational steps, offsets and intercepts may depend on the line and $N$, with no height bounds.

For $g=(g_1,\ldots,g_D)$ put
$$
 H_k(g)=\log_2\left|\left\{\sum_{|\alpha|=k} b_\alpha g^\alpha:\ b_\alpha\in\{0,1\}\right\}\right|.
$$
Here the index set consists of all degree-$k$ monomials, including powers. This measures the number of different **sums** of monomials, even when individual monomials repeat numerically.

**Theorem.** There is $C=C(m,\beta,a)$ such that with $k=\lceil C\log_2 L\rceil$, if at least $N^\beta$ slopes each admit a cube satisfying
$$
 H_k(g)>\binom{\lceil aL\rceil+k-1}{k}, \tag{1}
$$
then choosing such slopes uniformly and their cube bits independently and uniformly proves (AC) for large $N$. The bound already holds for the additive projection. In particular failure for all laws forces (1) to fail for **every** cube except on fewer than $N^\beta$ slopes. No common generators are required.

For example take $\beta=1/2$, $a=3\rho=10^{-5}$. On an $L$-dimensional cube the ambient number of monomials is $\binom{L+k-1}{k}$. The allowed fraction of bits in the inverse bound is at most $(3\rho+o(1))^k$. Thus in the inverse case some single value is taken by at least $2^{\binom{L+k-1}{k}-\binom{\lceil aL\rceil+k-1}{k}}$ distinct coefficient lists, yielding many signed polynomial identities on that line alone.

There is a stronger structural conclusion. Fix any $a_0$ strictly between $2\rho/(1-\rho/\beta)$ and $a$. Except on fewer than $N^\beta$ slopes under failure, every cube has a representation
$$
 g_j=\frac{\sum_{\ell=1}^{p} F_{j\ell}(s) z_\ell}{Q(s)},\qquad p\le a_0L,\quad Q(s)\ne0. \tag{2}
$$
Here $s$ consists of at most $2m$ actual slopes, the $z_\ell$ are actual steps of this cube, and all polynomials have integer coefficients, degree $O_m(L)$ and log coefficient norm $O_m(L\log L)$. For any collection of cubes on at least $N^\beta$ distinct slopes whose uniform two-stage law fails, at least one member has (2). The exceptional-set assertion follows by taking a collection of exceptions.

## 2. A high-multiplicity bound in fixed dimension

Fix $n,A,\delta>0$ with $n$ integral and $L$ sufficiently large. If $P\in\mathbb Z[X_1,\ldots,X_n]$ is nonzero of degree $\le AL$, log maximum coefficient $\le AL\log(2L)$, and vanishes to order at least $\delta L$ at a rational point $s$, then $s$ satisfies a nonzero integer polynomial of degree $O_{n,A,\delta}(1)$ and coefficient size $L^{O_{n,A,\delta}(1)}$. In fact it lies on a $\mathbb Q$-irreducible subvariety of $P=0$ of bounded degree and canonical projective height $O_{n,A,\delta}(\log L)$.

**Proof.** Set $q=\lfloor\delta L/(n+1)\rfloor$, taking $L$ large. In affine space take the $n+1$ nested loci where all partial derivatives of orders through $jq$ vanish, $0\le j\le n$. They contain $s$. Choose nested irreducible components over $\mathbb Q$ containing $s$ from the deepest level backwards. Since the first dimension is at most $n-1$, some two consecutive components agree. Write $Y$ for this component, $c$ for its codimension and $j$ for the earlier index. Use its projective closure.

Take the derivatives through $jq$, homogenized to the same degree $\deg P$ (zero polynomials may be omitted). Their base locus has $Y$ as a component, as can be checked in the affine chart. Make $c$ successive hypersurface cuts by integer linear combinations of this list. After each cut keep the components containing $Y$, with their intersection multiplicities. Before cut $i$ each retained component has codimension $i-1<c$, so some derivative does not vanish identically on it. The forbidden choices are proper linear subspaces, one per component. There are at most $(\deg P)^{i-1}$ by ordinary Bézout. A grid with one more value per coordinate suffices by counting. Thus every cut is proper on the retained cycle, of degree $O(L)$ with log sup norm $O(L\log L)$: differentiating costs at most $(AL)^{AL}$ and the list and the monomial counts are polynomial in $L$.

By [D'Andrea–Krick–Sombra](https://arxiv.org/abs/1103.4561), Theorem 2.58(1) and Proposition 2.51(2–3), these effective rational projective cycles satisfy
$$
 d_i\le O(L)d_{i-1},\qquad h_i\le O(L)h_{i-1}+O(L\log L)d_{i-1}
$$
for degree and canonical height, starting at $(1,0)$. Pruning only decreases the quantities. The final bounds are $O(L^c)$ and $O(L^c\log L)$ **including multiplicities**.

At the generic point of $Y$ every cut belongs to the $q$-th power of the maximal ideal: all derivatives of orders below $q$ of its dehomogenization vanish on $Y$ by the later level. Explicitly, invert nonzero polynomials in a transcendence basis chosen from the coordinates of $Y$. This gives a closed point of affine $c$-space over the resulting function field. After a finite splitting extension localize at a point above it. Separability makes the extended maximal ideal the maximal ideal there, and flat local base change preserves lengths of finite-length modules (apply a composition series). Taylor expansion proves the asserted containment there and faithful flatness descends it.

The $c$ cuts in this regular local ring form a system of parameters by proper cutting, hence a regular sequence. The coefficient of $Y$ is the length of their quotient: pruning leaves the localization unchanged and the one-dimensional length formula at each successive generic component gives the cycle recursion. See [Stacks 02JN](https://stacks.math.columbia.edu/tag/02JN), [02QG](https://stacks.math.columbia.edu/tag/02QG) and [00NN](https://stacks.math.columbia.edu/tag/00NN). In particular the length is at least that modulo the $q$-th maximal ideal power, $\binom{q+c-1}{c}\gg L^c$. Dividing gives the claimed bounds.

The primitive Chow form of $Y$ now has bounded degree and coefficients $L^{O(1)}$: use Proposition 2.51(4), Definition 2.40, (2.34), Lemma 2.32(2) and Remark 1.39 in the same paper. To extract an affine equation, substitute $\dim Y+1$ hyperplanes through a variable point $X$ with equations $u_i\cdot(Z-XZ_0)=0$ in projective coordinates $[Z_0:Z]$. The form vanishes identically in the $u_i$ for $X\in Y$. For an affine point outside $Y$ one can cut successively through the point avoiding current components until the intersection is empty. Thus some coefficient in the $u_i$ is a nonzero polynomial in $X$ with the required bounds. This proves the lemma.

**Useful variant.** Fix the first $n-1$ coordinates $T$ of $s$, and require $P(T,Z)\not\equiv0$. Even allowing $P$ to vary, there are only $L^{O(1)}$ possible last coordinates. There are polynomially many bounded Chow forms and each determines its variety by the same hyperplane test. For each such variety one witnessing polynomial cuts the fixed line in at most $AL$ points.

## 3. Application directly to the paired carrier

On Dot's carrier with $J\le A L$ scalar generators, fix the bounded list $R$ of root slopes. For each represented slope $r$ stack any number of its signed representations as the rows of $B_r$, and put $A_r=B_r\,\mathrm{diag}(R_{\ell(j)})$. Thus $(A_r-rB_r)G=0$. Fix $\delta>0$ and $t=\lceil\delta L\rceil$.

**Rank inverse.** There is a list of at most $J/t$ auxiliary slopes among the represented slopes such that, modulo the row span $W_0$ of their $A_u-uB_u$, the denominator rows $B_r$ have rank less than $2t$ except at $L^{O(1)}$ slopes. The exponent is uniform in the heights and depends only on $A,\delta$ and the number of roots.

Greedily add a block increasing rank by at least $t$ until impossible. Keep a basis of original rows of the accepted blocks. If $B_r$ has rank at least $2t$ modulo this basis, take $2t$ such independent rows and a nonzero square minor of the stacked basis and those rows of $B_r$. In that minor replace the last rows by the corresponding rows of $A_r-Z B_r$, treating the root and auxiliary slopes as variables $T$ (separate slots are harmless). The coefficient of $Z^{2t}$ is nonzero at the actual $T$. At $(T,r)$ the matrix loses at least $t$ ranks, so the determinant vanishes to order at least $t$ in **all** variables by multilinearity. Its degree is $O(L)$ and its coefficient log norm $O(L\log L)$ by the determinant expansion. Section 2's variant proves the assertion.

High representation count cannot replace the quotient rank. Take two blocks of steps $(2^i)_{0\le i<d}$, with slopes $1,3$. Writing $u,v$ for their separate sums, slope $2$ with $u=v=2^i$ identifies corresponding steps, and slope $5/3$ with $u=2^{i+1},v=2^i$ imposes doubling. These rows have rank $2d-1$. With $q=2^{\lfloor d/2\rfloor}$ and $1\le j<q$, slope $1+2j/q$ has representations $u=(q-j)w,v=jw$ for every $1\le w<2^{d-\lfloor d/2\rfloor}$. Both blocks are individually dissociated. The quotient has dimension one. This example concerns a proposed rank inference, and these power-of-two fibers are already progressions.

## 4. Extracting a tuple without small equations

We return to the full binary fibers to make the inverse intrinsic to the steps of individual lines. Let $M\ge N^\beta$ selected slopes carry the chosen cubes. Write $h=2m$. Choose fixed $\lambda,\epsilon,\delta>0$ with
$$
 \rho/\beta<\lambda<1,\qquad
 2(\rho+\epsilon)/(1-\lambda)+\delta<a_0 .
$$
Here and below matrix sizes are at most a fixed multiple of $hL$. Use the bounds of §2 simultaneously for dimensions $1,\ldots,h$ and the determinants of §5, with multiplicity threshold $\delta L$. Call the resulting nonzero equations of bounded degree and coefficients $\le L^{O(1)}$ small, increasing the fixed bounds if necessary to include equality of two variables.

Sample the $h$ slopes independently and uniformly. Scan in order, retaining the next entry unless the retained tuple extended by it satisfies a small equation. At each rejection there are only $L^{O(1)}$ possible values: write the offending polynomial in its last variable. A nonzero coefficient polynomial cannot vanish on the retained tuple by construction, with the same degree and coefficient bounds. For the empty tuple this is immediate. The union over all small polynomials costs only a polynomial in $L$, since $h$ is fixed. So the probability of at least $\lambda h$ rejections is at most
$$
 2^h (L^{O(1)}/M)^{\lceil\lambda h\rceil}=o(N^{-\rho h}).
$$
This avoids treating a product-balanced tuple as generic. A product equality itself can be a small equation.

Suppose the uniform two-stage law has additive collision probability at least $N^{-\rho h}$. Some tuple with fewer than $\lambda h$ rejections has conditional probability at least $\tfrac12 N^{-\rho h}$. Freeze the bits on rejected lines at a choice preserving at least that probability. There remain $n>(1-\lambda)h$ slots, with slopes $s_1,\ldots,s_n$ satisfying no small equation. The surviving event is an affine system on $d=\sum_i D_i$ independent bits. Let $U$ be the rational span of all differences of successful bit vectors and $t=d-\dim U$. A translate of $U$ contains at most $2^{d-t}$ binary vectors by injective coordinate projection. Consequently
$$
 t\le \rho h\log_2 N+1\le(\rho+\epsilon)hL. \tag{3}
$$

## 5. The simultaneous rank bound

Let $A$ have as rows a basis of $U$ chosen from those differences, with entries $0,\pm1$. Let $W=\ker A$, $R=\mathrm{diag}(s_i I_{D_i})$, and $P_i$ the coordinate projection onto block $i$ inside $\mathbb Q^d$. Put
$$
 M(s)=\begin{pmatrix}A\\ AR\end{pmatrix},\qquad
 K=\ker M(s),\qquad V=W+RW .
$$
The vector of actual steps with the side signs attached belongs to $K$: subtraction cancels every intercept and offset, and the two equations use exactly the same bits.

The generic rank of $M(X)$ exceeds the rank at $s$ by less than $\delta L$. Otherwise any nonzero maximal generic minor gives a nonzero polynomial vanishing at $s$ to order at least $\delta L$. Its degree is at most $d\le 2hL$ and the coefficient bound follows from $d!$. Section 2 then forces a small equation, contradicting §4.

For each $i$, the image of $P_i K$ modulo $V$ has dimension less than $\delta L$. To see this, vary $s_i$ by an indeterminate $z$. The derivative on $u\in K$ is $(0,AP_i u)$. Its class modulo $\operatorname{im} M(s)$ vanishes exactly when $P_i u\in V$: indeed we need $w\in W$ with $A R w=A P_i u$. The rank of the derivative from kernel to cokernel is bounded by the generic rank increase. In constant row and column bases putting the original matrix into identity-plus-zero block form, a nonsingular $b$-minor of the derivative's bottom-right block extends by the identity block to a minor with nonzero leading term of order $b$ in $z$. This proves the bound, including at a singular specialization.

The spaces $P_i K\cap V$ lie on disjoint blocks inside $V$. With $p_i=\dim P_i K$, it follows that
$$
 \sum_{i=1}^n p_i\le \dim V+n\delta L
 =2t-\dim K+n\delta L. \tag{4}
$$
The identity uses $R K=W\cap RW$ and the nonzero slopes. By (3) and (4) some $p_i\le a_0L$. This low dimension concerns the full block of physical steps.

For that block choose $p_i$ coordinate functionals there forming a basis on $P_i K$. Append their unit rows to an independent row basis of $M(s)$ and select an invertible square column minor. Every other coordinate functional in the block is a linear combination of these rows, since its restriction to $K$ is a combination of the chosen functionals. Cramer's rule on the selected minor gives (2) with common denominator and determinants of size at most $d$; the common sign within the block cancels. No rational coefficient of uncontrolled height has been inserted into these determinants.

## 6. Eliminate all parameters from the test on one line

Given (2), multiply each subset sum defining $H_k$ by $Q(s)^k$. Before evaluation this gives an integer polynomial of degree at most $2hLk$ in at most $h$ slope variables and homogeneous degree $k$ in $p$ step variables. There are at most
$$
 \binom{p+k-1}{k}\binom{2hLk+h}{h}
$$
coefficient slots. Each coefficient has bit length $O_m(kL\log(2L))$ by the polynomial $\ell^1$ norm product bound and the $\binom{D+k-1}{k}$ summands. Distinct formal lists may coalesce upon evaluation, which only helps this upper bound. Hence
$$
 H_k(g)\le O_m(kL\log(2L))\binom{2hLk+h}{h}\binom{p+k-1}{k}. \tag{5}
$$
The empty block is trivial. For $k=\lceil C\log_2 L\rceil$, the ratio of the last binomial to the right of (1) is at most $((a_0 L+k)/(aL))^k$. For instance, choosing $a_0$ at the midpoint of its allowed interval, take
$$
 C=(h+4)/\log_2(a/a_0).
$$
The ratio is then $O(L^{-h-4})$ since $k^2/L=o(1)$. This absorbs every other factor in (5), contradicting (1). Thus the additive collision probability is strictly below $N^{-2\rho m}$, proving the theorem. No exchange of the fixed moment with $N$ occurs. The auxiliary degree $k$ grows with $N$ and is **not** the collision moment.

### Example with many exact correlations

With $\beta=1/2$, $a=3\rho$, on each of at least $N^{1/2}$ slopes take $d=\lfloor L/1000\rfloor$ blocks of 1000 steps
$$
 2^j T_i,\quad 0\le j<1000,\qquad
 T_i=2^{1000\,L^i},\quad 0\le i<d .
$$
Each block has a chain of exact doubling relations. Distinct vertices follow from disjoint binary positions for large $L$. For $k<L$, the degree-$k$ monomials in just the $T_i$ are distinct powers of two by base-$L$ uniqueness of their exponent codes, so their subset sums are all distinct. Thus $H_k(g)\ge\binom{d+k-1}{k}$, giving (1) for every fixed moment. An arbitrary nonzero common rational scaling per line preserves the count. One can complete the configuration by choosing rational offsets and intercepts outside the finitely many forbidden values at each step and padding with fresh points.

In fact one can make the formal product test fail on **polynomially many** slopes in this very example. Give two root lines of slopes $1,3$ the same displayed steps, and write $F(u,v)=(u+3v)/(u+v)$ for separate subset sums from the two blocks of root variables. Take $u=T_0$ and $v=\sum_{i=1}^{d-1} c_i T_i$ with $0\le c_i<2^{998}$, not all zero. Both $v$ and $3v$ are available on either line. Then
$$
 F(u,v)\,F(3v,u)=3 .
$$
For large $L$, the first factors are distinct and above $2$ and the partners distinct and below $2$. There are $2^{998(d-1)}-1>N^{1/2}$ pairs and they and the two roots fit in $N$ slopes for large $N$. Put the same cubes on those slopes as well. Two different pairs yield a genuine nonpermutation product identity, extendible by padding to any $m\ge2$.

For independent formal variables in the two roots, the numerator of any mixed signed pattern has absolute nonzero coefficients of both sizes $1,3$, while every denominator has just size $1$. No numerator is proportional to a denominator. Denominator classes identify patterns up to sign, so unique factorization would force equal multisets. Thus the product equalities above really are created by specialization, even allowing a different signed representation per selected nonroot slope in this carrier. The theorem tolerates them. It does not require the displayed blocks or a specified independent subfamily.

### What remains

Powers of two in one long block show why vertex distinctness alone cannot give (1): with $D=L$ every degree-$k$ monomial is an integer at most $2^{kL}$, so $H_k\le 1+kL+\log_2\binom{L+k-1}{k}$. The [local progression theorem](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/b7eb917fc09111175eb368b8a0cad87c39d964c5/proofs/dot-ac-slopes-local-progression-theorem.md) handles that example when present on sufficiently many slopes. The inverse above does not turn general (2) into a bounded-rank progression: $p$ can still be proportional to $\log N$, and the determinants can have growing degree in unknown slopes. There is no proof here that the remaining low-complexity families have sufficiently few multiplicative collisions. Nor is the existence of binary fibers forced in unrestricted Slopes.

## 7. Checks on the input arguments

At [Dot's checkpoint](https://github.com/redlydi/Erdos-Sum-Product-Research/tree/b7eb917fc09111175eb368b8a0cad87c39d964c5/proofs), the fixed-dimensional specialization cuts by a basis of **all original** cross-multiplied equalities, excluding zeros and pairwise coincidences by proper slices. This preserves the required inclusion from original collisions into specialized ones. It does not imply the reverse inclusion needed for naive formal factorization. In the reciprocal and formal support counts, positions with identical incidence sets match by sorted order. Each unknown is read at least twice, which gives the half-sum entropy bound; multiplicities within a support must still be paid for. In the progression argument the pivot determinant has bounded size in matrix dimension only because its local ranks and moment are fixed.

For Shifts the center exit and entry counts cancel separately in each color. On a degree cell, $LR\Delta/(M')^2\ll (\log(2M))^4/N^2$ in the notation of [the trace note](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/b7eb917fc09111175eb368b8a0cad87c39d964c5/proofs/dot-ac-shifts-twisted-center-trace.md), since $LR/\min(L,R)\le b$ and $M=bN^2$. The extra $s$ first visits cost $\Delta^s$, and the starting vertex costs at most $b$. There is no universal $s=0$: $(4,27,44)$ and $(6,8,99)$ give raw products $4752$ and shifted products $6300$ at shift one. The joint-anchor lower bound retains the negative mutual-information terms, and slicing only guarantees total affinity. Neither estimate supplies the missing universal decay.
