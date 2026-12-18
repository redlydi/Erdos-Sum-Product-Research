# A local projected list code, genuine sunflower fans, and the neutral relation spectrum

**PROVEN necessary arithmetic on each actual small positive repair bundle; not unrestricted AC.** Use the [XXV closed positive core](dot-round-25-slopes-closed-positive-terminal-cores.md). We establish a uniform high-probability property of the honest random bundles, then intersect it with the original same-terminal construction. No independently resampled target subset or guessed piece of a hidden product is substituted.

Write H=N², n=NH. Each physical record z=(x,y,r_z) is on its own row y=r_z x+b_(r_z), with H distinct abscissae per row; the N target slopes are positive rationals. A bundle has M<=N^(lambda+o(1)) distinct rows sampled uniformly without replacement, one independent uniform true point per sampled row. Up to N bundles can be taken from a common permutation; union bounds below use their marginals only. All arities, m and j are fixed before N grows.

## 1. Uniform constant projected lists below three units of supplier rate

For an actual target ray slope s let psi_s(z)=(r_z, y-sx), with multiplication on the first coordinate and addition on the second. On ALL input records outside the row s this is **injective**: knowing the first coordinate gives the row and its intercept, and (r_z-s)x+b_(r_z) determines x. The output group is torsion-free. For all actual s, every bundle, all residues g, and any fixed k>=1, consider the k-subsets of its addresses avoiding row s whose psi_s total is g. With probability 1-o(1) their size is uniformly
\[
  \begin{cases}
     O_{k,\lambda}(1),&\lambda k<3,\\
     \le N^{(\lambda k-3)_++\epsilon},&\text{all }k,\ \text{each fixed }\epsilon>0 .
  \end{cases}                                                       \tag{1}
\]
Any fixed finite list of k,epsilon can be handled simultaneously. Ordered distinct-address words change the bounds by at most k!.

Indeed if a family with common total contains d linearly independent incidence vectors, subtracting its first from the other d-1 gives independent integral equations. Expose all nonpivot records. A nonzero pivot minor and torsion-freeness determine at most one tuple of pivot psi_s outputs, hence at most one tuple of actual records outside row s. For v distinct involved slots, conditional sampling without replacement costs at most [(N-v+1)H]^(-(d-1)) for these prescribed records, also when the desired rows are inadmissible. There are at most kd involved addresses. For fixed k,d the total cost bound after enumeration and summation over at most N target slopes and N bundles is O_(k,d)(N^(2+lambda k d-3(d-1)+o(1))). For lambda k<3 take fixed d>5/(3-lambda k). Bounded rank of the incidence vectors bounds family size by 2^d, projecting injectively to coordinates of a column basis. No residual g was enumerated or guessed.

For the other estimate count all ordered L-tuples of successful same-total subsets, repetitions allowed, WITHOUT fixing their common g. If v is their union size and d their rank then v<=kd, because the support of a row-space basis contains the support of all vectors. There are O_(k,L)(M^v) patterns. Their expected number for fixed s and bundle is at most
\[
 \sum_{v\le kL} O_{k,L}(M^v)(2/n)^{\lceil v/k\rceil-1}
 \le N^{3+L(\lambda k-3)_++o(1)}.
\]
It dominates the Lth power of any one list. Take L>6/epsilon, then Markov and union over slopes/bundles prove (1). The projection excludes the exceptional row s, and comparisons between different directions did not assume independent prime signals.

## 2. Consequences within one closed core, uniform over its true rows and repairs

Set k0=j-1. Let H_t denote the closed symmetric core at a good genuine terminal t; write S for its one-slot record support. Every one of its successful bundles has internal positive repairs z+B_z=t for ALL z in S. Repairs use k0 distinct rows not equal to that of z. The closed-core proof constructs successful bundles using the above exact uniform disjoint-row marginals with probability 1-o(1), for each good fixed t and each allowed retained family. The projection property holds with probability 1-o(1) uniformly in every possible t, core and r once the bundles are sampled. Thus one may choose the SAME successful library realization with (1); no simultaneous random choice for all adversarial t/retentions is asserted. At j=m one may take lambda=4rho+o(1); at the specified late j the smaller positive-prefix exponent applies.

Fix a row s with K_s actual core points, one permitted repair per point in a fixed such bundle. Their unordered incidence vectors form K_s distinct k0-subsets F_s; otherwise z=t-B_z would be identical. Their true psi_s totals are all identical (product t_prod/s, normal t_y-s t_x-b_s). Their true abscissa sums are pairwise distinct. Fix any k0-k of the supplier addresses in the repair. Subtract these addresses' projected total and apply (1): at most O_(m,lambda)(1) repaired targets extend that prescription when lambda k<3, or at most N^((lambda k-3)_++epsilon) at any tested k. This bound works for the entire candidate repair union across the row, not just for a random retained point.

Consequently, when lambda k<3, a constant fraction (depending only on m,lambda) of the row's K_s targets may be selected so that chosen repairs of distinct selected targets have more than k changed addresses per side: they share fewer than k0-k addresses. This follows by graph degree bounded by binom(k0,k) times the constant list size and greedy selection. At k=k0 this asserts only the consistent trivial fact K_s is bounded in the subcritical case (select a singleton). More generally apply (1) at k0 itself: any such complete family requires K_s<=N^((lambda k0-3)_++epsilon), giving the explicit rate lambda k0>=3+alpha-o(1) if K_s>=N^alpha for fixed alpha>0. This is a distinction between the supplier's physical point labels and their row names. A product-only projection has no injective N³-record bank.

There are also polynomial-size actual sunflower fans on each polynomially rich row, not just many distinct projections. The elementary sunflower induction on k0 shows that any family of more than k0! (D-1)^k0 distinct k0-sets contains D with equal pairwise intersection: a maximum disjoint subfamily yields either D disjoint sets or a hitting set of size <=k0(D-1), after which one fixes a common element and applies the induction. Take D of order K_s^(1/k0) for growing K_s. The sunflower's fixed common addresses are the center; its nonempty petals are pairwise disjoint, of identical length b. All petals have one actual numerical product and one actual normal sum; their abscissa totals remain pairwise distinct. In particular for K_s>=N^alpha, (1) gives lambda b>=3+alpha/k0-o(1), by using an arbitrarily small epsilon; even an unbounded-size fan needs lambda b>=3. This lower bound does not come from paying for the center of the sunflower or from pretending distinct candidate completions are independent observations.

## 3. Quadratically many direction-separated short supplier product relations

For the F_s just chosen, every fixed formal sum of two incidence vectors admits at most (2k0)! ordered decompositions, uniformly in the bundle size, because positive address counts have total mass exactly 2k0. Thus the raw-address additive energy is at most (2k0)! K_s². The same energy counts equal formal differences, so |F_s-F_s| >= K_s²/(2k0)!. Every nonzero difference vector is a true numerical multiplicative relation on the supplier addresses of length at most 2k0. Moreover its evaluated nonzero planar displacement is parallel to row s: it is exactly the difference of the two repaired target points up to sign. Its abscissa difference cannot vanish. Therefore nonzero difference-vector sets from different target rows are DISJOINT even if they come from the same bundle. This is not a claim that the numerical differences on a single row are all distinct, or that different bundles use matching address words.

For j=m and a subpolynomially retained typical terminal one has |S|>=N^(3-2rho-o(1)). Every single bundle supports, for every selection of genuine positive repairs, at least
\[
     \frac{\sum_s K_s^2}{(2k0)!}-N
               \ \ge N^{5-4\rho-o_m(1)}
\]
distinct nonzero bounded supplier product relations with nonzero direction certificates. The rational rank of their formal span is at least N^((5-4rho)/(2k0)-o_m(1)): a rank-D subspace projects injectively onto D address coordinates, containing at most O_(k0)((1+D)^(2k0)) integral vectors of norm <=2k0. In particular the total short-relation kernel of the actual small supplier alphabet has polynomial rank deficiency in its free-address presentation; this is not numerical multiplicative rank of the supplier slopes. Distinct bundles may reflect the same numerical core displacements. The closed-core near-full posterior mass and the deterministic selection quantifier are indispensable.

**Boundary.** The many independent formal relators, their direction labels, and the bounded-address local lists are all compatible with highly nonlinear, very long corrections. They provide no shared small bank forecasting a macroscopic hidden target packet on positive original posterior mass. No full independent AC or ES proof follows.

**Exact finite check.** `experiments/round-26-slopes-supplier-list-fans.js` constructs a genuine 20-row, H=400 configuration (8,000 physical records) and an 18-record bundle with two distinct target rays and eight positive repairs at one true terminal. It verifies both projected maps are injective off the exceptional row on the full bank, all 64 partial erasure residuals recover their actual missing addresses, and 24 nonzero formal product relations have the correct, separated actual directions. Its finite lists are not evidence for the asymptotic failure hypothesis.
