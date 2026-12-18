# One globally thinned palette per block, covering all thick physical directions

**Unconditional conditional-structure theorem, not unrestricted uniform Slopes.** In an arbitrary set of retained original labels suppose a common set $P$ of $s$ actual augmented mixed labels gives actual representations
$$
 k L(z)=\sum_{i\in P} b_i L(i),\quad 1\le k\le m,\quad \|b\|_1\le a=2m-1
$$
for every retained point. Here $L=(1,x,y,(v_p(r))_p)$ and this means an equality in all coordinates, not only the plane. Any maximal $B_m$ palette in the retained set has this property: an extending conflict containing $k$ net occurrences of the new point has $\|b\|_1\le 2m-k$. Anchors themselves have the one-term representation. On each of at most $N$ actual rich rows suppose there are at least $H$ retained points, with $H$ a positive power of $N$, $H\le N^2$. No height restrictions. The implicit constants below depend only on $m$.

For all sufficiently large $N$ there exists a partition into
$$
 J\gg_m H^{1/a}/\log N
$$
**disjoint blocks of this one palette**, each of size $O_m(s/J+\log N)$, with the following simultaneous property. Every rich row in *each* block has two different genuine original points on it and a representation of $k$ times their secant by a bounded signed integer word entirely within that block. That word has zero net slope exponent at EVERY prime, zero net augmented count and $\ell^1$ norm at most $2a$. In particular the *identical* numeric slope lies in the projective short-word direction set of every one of these disjoint small global blocks. Both endpoints may vary with the block and the row; no common secant length or small entropy of the endpoints is claimed.

**Proof.** Fix one representation per point. On a given row keep the most frequent $(k,d)$ with $d=|\operatorname{supp} b|\le a$. This leaves $\gg_m H$ points. A support of size $d$ supports only $O_m(1)$ signed coefficient choices, hence only that many true points; keep one point and word per distinct support. Denote the resulting $d$-uniform family by $\mathcal F$, of size at least $c_m H$. (A zero support is impossible for a represented label, by the first coordinate.) Fix a common $t=(c_m H/2)^{1/a}$, taking conservative $c_m$ valid on all rows, and assume $t>1$. Among subsets of a member choose $S$ maximizing $\deg(S)t^{|S|}$, where $\deg$ counts sets of $\mathcal F$ containing the specified subset. It is not a full member because $t^d\le t^a<|\mathcal F|$. Every extension has
$$
 \deg(S\cup T)\le \deg(S)t^{-|T|}\qquad(T\cap S=\varnothing).
$$
Within the members containing $S$ keep a most frequent restriction of their signed coefficients to $S$, losing only a constant factor $B_m'$. Their petals form an $h$-uniform family $\mathcal G$, $h=d-|S|\ge1$, with $\Pr[T\subseteq G]\le B_m' t^{-|T|}$ for uniform $G$ and any nonempty $T$. In particular $|\mathcal G|\ge t^h/B_m'$.

Take a random subpalette retaining anchors independently with probability $p=A_m/t$. For $X$ the number of captured petals, $\mathbb E X=p^h|\mathcal G|\ge A_m^h/B_m'$. For independent uniform $G,G'$,
$$
 \frac{\mathbb E X^2}{(\mathbb E X)^2}
 =\mathbb E p^{-|G\cap G'|}
 \le 1+B_m'[(1+(pt)^{-1})^h-1].
$$
Expand $(1+(p^{-1}-1))^{|G\cap G'|}$ over its subsets and condition on $G$. Choose the fixed $A_m$ sufficiently large. The mean is at least 8, the displayed ratio at most 2, hence with probability at least $1/8$ the subpalette contains at least two distinct petals (Paley–Zygmund at half the mean). No independence of different petals is assumed. The corresponding two actual points have the same $k$ and the same coefficients on $S$, which cancel exactly. No anchor of $S$ needs to be sampled. Subtract the two original mixed identities to obtain the asserted neutral word. Its planar vector is nonzero and nonvertical since two distinct points on this physical row have distinct abscissae.

Now give each anchor one independent uniform color from $[J]$, where $J=\lfloor t/(C_m\log N)\rfloor$ with sufficiently large $C_m$. The marginal law of each color class is independent Bernoulli on the anchors. This marginal stochastically contains the union of $\lceil40\log N\rceil$ independent Bernoulli($A_m/t$) samples, since the union inclusion probability is at most $\lceil40\log N\rceil A_m/t\le 1/J$ (increase $C_m$). Failure probability for a given row/class is at most $(7/8)^{\lceil40\log N\rceil}$. The monotone event used is capture of two petals for that row's fixed core. A union bound over $N J\le N^3$ shows all classes succeed with probability $1-o(1)$. A binomial tail and union bound give simultaneously $|P_j|\ll s/J+\log N$ for all classes. Only the single-class marginal was coupled to independent trials, not different color classes.

**Application to literal uniform failure.** Under failure at fixed $m$, the common residual peeling in [XXI](dot-round-21-slopes-projective-place-escape.md#5-when-the-literal-uniform-law-on-all-physical-labels-works) gives the above hypotheses with one $s\ll_m N^{2\rho}$ palette, $H\ge N^{2-\rho}/4$, and at least $N^{1-\rho}/4$ rich rows. Thus each actual disjoint block has at most
$$
 O_m\big((1+N^{2\rho-(2-\rho)/(2m-1)})\log N\big)
$$
anchors, and all the rich row directions live in each one's neutral short-word image simultaneously at all places. The one-place signature theorem of XXI now applies to any one block, reducing its squared palette factor to this squared bound, for the exact same rows at every place. Moreover, a minimum support count $H\ll_m s^a$ already rules out failure when its exponent contradicts $s\ll N^{2\rho}$. Charts subsequently deleted from the common residual remove points but cannot change a surviving row's numeric direction; the two particular witnesses supplied by thinning need not avoid a later deletion of individual abscissae or ordinates. None of these statements bounds arbitrary joint multisite signatures solely by the square of a block size, or proves moment decay linear in unrestricted fixed $m$.
