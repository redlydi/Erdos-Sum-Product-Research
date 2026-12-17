# Affine Shifts lifting and compatible conditional certificates

Continuation of [the weighted popularity checkpoint](dot-ac-transversals-weighted-popularity.md). These are partial results for rational (AC), not a full solution.

## 1. Distinct-pair lifting removes nonidentity affine fixed points

A Shifts label \(z=(h,u,v)\) acts on its actual cover centers by
\[
 g_z(c)=a_z c+t_z,\qquad a_z=u/v,\quad t_z=h/v.
\]
Let \(r_z\) be the number of realized pairs \(c_L\mapsto c_R\) for that label. Both the domain and image of its partial map have size \(r_z\), because at a fixed label a repeated left or right center would repeat the actual endpoint. Take \(b\ge2\), padding the state count to at most \(b(b-1)\) with isolated states. Acting simultaneously on ordered pairs of distinct centers gives a partial permutation with \(r_z(r_z-1)\) realized ordered pairs. For any one law \(\sigma\) on labels put
\[
 q_z=\frac{r_z(r_z-1)}{b(b-1)},\qquad \Theta=\sum_z\sigma(z)q_z.
\]
The averaged partial-permutation matrix \(K\) has operator norm at least \(\Theta\) by testing normalized constant vectors. Thus \(\operatorname{tr}((KK^\top)^m)\ge\Theta^{2m}\). In the trace expansion, each closed walk of ordered distinct center pairs yields an alternating affine word that fixes two distinct rational numbers. The word is therefore the identity, and each sequence accounts for at most \(b(b-1)\) starts. Accordingly
\[
 \Pr_{\sigma}[\text{alternating word is the affine identity}]
 \ \ge\ \Theta^{2m}/[b(b-1)] .
\]
This holds with labels drawn independently from the same \(\sigma\). Word order matters in \(\operatorname{Aff}(\mathbb Q)\). Identity implies a collision in the products of \(a_z\), not in both endpoint products. For example at \(h=1\), translations \(g(c)=c+t\) correspond to \(u=v=1/t\): \(1+3=2+2\) is an affine composition collision but \(1/3\ne1/4\) for the corresponding endpoint products.

A valuation tree on the distinct multipliers can now be combined with the trace exactly as in the diagonal weighted inverse. For each multiplier choose its most popular label by \(q_z\), denoted \(q(a)\). For any additive-tree weights \(w_a\) on the integer valuation of a detecting prime (or another integer homomorphic coordinate of the **multiplicative** multiplier group), where the actual splitting coordinate is a translated integer valuation as in §3 below, one obtains \(\sum_a w_a q(a)^2\le [b(b-1)]^{1/m}\). More generally use any valid multiplier-energy tree. This tests repeated labels, not a row consisting only of singleton labels.

If the affine maps send one common left center \(s\) to a common right center \(t\), then \(g_z(c)-t=a_z(c-s)\). Remove \(s,t\) from the respective state spaces, losing at most one matching pair per label. A one-state closed alternating walk now already forces multiplier product 1, so the same argument gives the multiplier energy lower bound \((\sum_z\sigma(z)(r_z-1)_+/b)^{2m}/b\). At fixed \(h\) the concurrent line condition is \(t v-s u=h\), and hence \(v=h/(t-sa)\). Joint (AC) energy on such a family equals the multiplicative energy of \((a,|t-sa|)\), because \(u=a v\) and the sign of \(t-sa\) is fixed. This is a more informative reduction than multiplier energy alone.

## 2. A published incidence theorem forces structure in the rich subfamily

At a fixed \(h\), a normalized pair \((u,v)\) is equivalent to its map \(g(c)=a c+t\) with \(t\ne0\). Distinct such labels give distinct maps. Let the center set have size \(n\), and suppose \(k\) distinct labels each occur on at least \(\alpha n\) center pairs, with \(\alpha \ge C n^{-1/2}\) for the absolute threshold in [Petridis–Roche-Newton–Rudnev–Warren, *Energy Bound in the Affine Group*, Theorem 2.3](https://academic.oup.com/imrn/article/2022/2/1154/5850679). Apply its real-field assertion to the \(k\) lines \(c_R=a c_L+t\) in the center grid. It forces either \(\gg \alpha^{12} k^3/n^2\) parallel lines (fixed \(a\)) or \(\gg \alpha^6 k^2/n\) concurrent lines (as in the preceding section). All slopes are positive, so nonvertical and nonhorizontal. In particular for \(k\ge n\) this gives a power-density structured subfamily in terms of \(\alpha\). This imports structure only in the rich-label regime; neither branch alone gives a proof of (AC), and low-multiplicity labels need not satisfy the incidence hypothesis.

## 3. Combine different leaf certificates with one law

Suppose an adaptive Fourier tree has leaf costs \(1/w_i\). A leaf need not be a singleton: choose any conditional joint law \(\mu_i\) there and write \(E_i=E_m(\mu_i)\). The norm inequality gives, for leaf probabilities \(\lambda_i\),
\[
 E_m\Big(\sum_i\lambda_i\mu_i\Big)^{1/m}
 \le \sum_i\lambda_i^2 E_i^{1/m}/w_i .
\]
Minimizing this quadratic over the simplex, with one set of probabilities used throughout all draws, gives
\[
 E_m\Big(\sum_i\lambda_i\mu_i\Big)\le
 \Big(\sum_i w_i E_i^{-1/m}\Big)^{-m},\qquad
 \lambda_i\ \propto\ w_i E_i^{-1/m}.
\]
Thus local-rank, rare-witness, two-slot, or other certified leaf laws can be mixed in one tree without reusing a conditional law inconsistently.

A permitted split on any finitely generated abelian label group is to choose an integer-valued homomorphism \(\phi\), integer \(s\), and prime \(p\), and split by exact \(v_p(\phi(z)-s)\), with infinity first. Higher levels have a common residue mod \(p^{j+1}\) and the next lower level \(j\) does not. In any integrated term with one lower-level frequency and all others from higher levels, applying \(\phi\) to a putative balanced relation gives a nonzero residue; the common center \(s\) cancels. Hence the linear mixed term vanishes, and [the sharp smoothness inequality](dot-ac-mixed-splitting-limits.md) and first-child rule apply. For example \(\phi\) can be the integer \(v_q(u/v)\) after which the tree tests divisibility of that integer minus \(s\). This is not a claim that simply testing the exact value of \(v_q(u/v)\) gives the same split cost.

## 4. Bounded-dimensional center steps control repeated labels

Fix \(h\ne0\). Cover the left centers by \(K_L\) translates of a common rational GAP \(P\), and the right centers by \(K_R\) translates of a common rational GAP \(Q\); a GAP means an integer box in finitely many fixed rational steps. The ranks are fixed and coefficient bounds polynomial in \(N\); heights of offsets and steps are arbitrary. Assign a covering part for each center. A label occurring on more than \(K_LK_R\) raw edges has two distinct occurrences in the same ordered pair of covering parts. Their differences give
\[
 a=\frac{c_R-c_R'}{c_L-c_L'},\qquad t=c_R-a c_L .
\]
Both differences are nonzero, and the offsets cancel in each difference. Choose one such ordered part pair per repeated label. Among \(T\) qualifying different labels, at least \(T/(K_LK_R)\) share the chosen type. On that selection the coefficients in the differences are polynomially bounded, and the steps and the two part offsets are common parameters of fixed dimension. Both \(a\) and \(t\) are bounded-degree rational functions of those parameters with polynomial coefficient bound. Distinct \((a,t)\) give distinct labels, so at least one of the two projections has at least \(\sqrt{T/(K_LK_R)}\) distinct values. Projection to \(a=u/v\), or to \(t=h/v\) at this fixed shift, preserves the implication from a joint collision to a multiplicative collision. Apply [the bounded-dimensional specialization and energy lemma](dot-ac-bounded-dimensional-specialization.md) to the uniform law on one representative per projected value. Thus \(T/(K_LK_R)\ge N^\beta\) with \(\beta>4\rho\) proves (AC) for every fixed moment. The cited specialization preserves every original collision while keeping the chosen values distinct, not merely distinctness.

If \(a\) is fixed and one cover-pair type contains \(N^\beta\) different translations \(t\), the same projection works for \(\beta>2\rho\) without any repeated-label requirement. The regime of low multiplicities and very diverse multipliers remains untreated.

## 5. Slopes: shared steps and the remaining moment gap

A related fixed-dimensional criterion uses common GAP steps rather than common translates. On each of at least \(N^\beta\) slopes, \(\beta>2\rho\), suppose the \(x\) values are covered by \(K_x\) translates of a fixed-step GAP \(P\) dilated by a line-dependent scale \(\lambda_r\ne0\), and the \(y\) values by \(K_y\) translates of a fixed-step GAP \(Q\) dilated by the *same* \(\lambda_r\). Assume \(K_xK_y<N^2\), fixed ranks, polynomial coefficient bounds. The two points with common ordered covering type give \(r=\Delta y/\Delta x\); translates and \(\lambda_r\) cancel, leaving a ratio of two linear forms in the common steps. The same specialization proof then verifies every fixed moment. Distinct per-line *relative* dilations would not cancel unless their ratios had a compatible model.

Such a bounded-parameter capture cannot follow from line geometry alone. For any fixed \(N\) and \(D<N\), finitely many allowed rational functions of at most \(D\) parameters with specified degree and integer coefficient bounds give a finite union of proper closed subsets of the ambient \(D+1\)-tuple of slopes (take closures of the rational images, each of dimension at most \(D\)). Include all choices of the \(D+1\) slope indices. Distinct positive primes can avoid that union, since the product of infinite prime sets is Zariski dense and diagonals are proper. These prime slopes admit valid rich lines and already satisfy (AC) by their multiplicative coordinate, so this is not a hard configuration for (AC) but shows that any general model extraction must use collision failure.

Finally the finite-moment Slopes estimate cannot be plugged directly into [the current reduction](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/62c29f494c3316e99a437829571d654dd0055286/proofs/affine-collision-test.md#simultaneous-return-probabilities). With its notation it requires \(m>(k+1)J/(6\lambda\rho-12(k+1)\gamma)\), where \(J=2^{s+1}\) and \(6\lambda\rho=\delta/800000\). In contrast a collision bound with fixed exponent 5 can only beat the target for \(m<750000\). In the abstract, even arbitrarily many fixed-power moment bounds cannot be amplified to a per-draw exponent: the uniform law on an interval of length \(M\) has \(E_m\le1/M\) for every \(m\), but every law there has \(E_m\ge1/(mM)\) by the size of the \(m\)-sum support. The genuinely joint arithmetic step or a substantially stronger reduction is still needed.
