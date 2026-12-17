# Round IX: exact product tests on rational unit hyperplanes

**PROVEN.** An exact nondegenerate rational unit locus has a sharp limit on the number of independent diffuse multiplicative sources whose product can lie on it with large probability. The arity threshold is sharp, even for exact positive rational points. This is a restriction on product representations, not an unrestricted Fourier theorem.

## Dimension drop, with no heights

Use the positive rational torus in homogeneous coordinates `z=(1,z_1,...,z_k)` with componentwise multiplication. Fix nonzero rational coefficients `a_0,...,a_k` and let `H*` consist of the points satisfying `sum a_i z_i=0` with no vanishing nonempty proper subsum. This allows arbitrary fixed signs by absorbing them into the coefficients. Take any rational linear subspace `V` of the hyperplane with dimension `s≥1` (vector-space, not projective dimension).

Given nonidentity torus multipliers `r_1,...,r_j`, consider all bases `z` whose corners `z prod_{i in I}r_i`, for every subset I, lie in V. Their linear constraints define the homogeneous space
```
V_0=V;   V_i=V_(i−1) intersect diag(r_i)^(-1)V_(i−1).
```
If any admissible base z in H* survives, every step strictly drops dimension. Otherwise equality of consecutive dimensions at that step would make the preceding space invariant under the nonscalar diagonal matrix diag(r_i). For any one eigenvalue the projection onto its coordinate class is a rational polynomial in this matrix (Lagrange interpolation on the distinct eigenvalues). It maps z into V, forcing the sum of a_i z_i on that nonempty proper class to vanish. Contradiction. In particular s nonidentity directions are impossible, even with repetitions allowed; for s−1 directions there is at most one surviving normalized nondegenerate base. The other corners need not themselves be nondegenerate for this statement.

## Weighted convolution test

Let X_1,...,X_s be independent torus-valued random variables, discrete and not required to have the same laws. Write CP(X) for the coincidence probability of two independent copies and A(X) for its largest atom. For arbitrary fixed g and any S contained in V intersect H*, put p=Pr(g prod X_i belongs to S). Then
```
p^(2^(s−1)) ≤ A(X_s) + sum_(i<s) CP(X_i).
```
Any chosen input can be last. For the proof start from the indicator of the displayed event. Repeated Cauchy–Schwarz gives p^(2^(s−1)) bounded above by the expectation of the product of the indicators over the (s−1)-cube of independent paired samples in the first s−1 inputs, sharing X_s. At step i, condition on every current variable except the unduplicated X_i, square the conditional mean, then average; the square makes two fresh independent copies of X_i. Freeze all pairs. The probability of a repeated draw in at least one pair is at most the sum of their CPs. Otherwise the ratios of the paired draws give s−1 nonidentity directions. The first result fixes at most one admissible value of X_s. This proves the estimate, including s=1. For a dependent law supported on the hit event, relative entropy to the product of its marginals is at least −log p by the log-sum inequality. Thus if every atom is ≤1/L, the required dependence costs at least (log L−log s)/2^(s−1).

The [fixed-boundary good-walk construction](dot-ac-shifts-short-additive-relation-ratios.md) gives exactly this nondegenerate locus on its term tuples, with k=l+1 and s≤l+1. Consequently a population of those *actual* tuples cannot be generated with positive fixed success probability as products of s independent componentwise diffuse factors. Use the same estimate with the dimension of any smaller linear component when available. It applies also to the compressed slices of the [weighted reduction](dot-ac-round-8-conditional-weighted-shifts.md). Neither compression nor high Fourier norm has been shown to furnish such an independent-source representation.

## Sharp source-count obstruction over the rationals

For every k≥2 the preceding test with s=k cannot extend to just k−1 sources, even with an arbitrarily small atom cap and an exact nondegenerate (not approximate) unit equation. Choose k+1 distinct positive rationals lambda_i, i=0,...,k, and let
```
b_i = 1 / prod_(j != i)(lambda_i-lambda_j).
```
The leading coefficient in Lagrange interpolation gives sum b_i P(lambda_i)=0 for all polynomials P of degree ≤k−1. Choose lambda generically so that b has no proper zero subsum. Indeed for any nonempty proper index set J choose i in J, h outside J; as lambda_i tends to lambda_h with others generic, only its i-th summand has a pole in sum_(j in J)b_j. Finitely many nonzero polynomial conditions can be avoided over the positive rationals.

Give each factor independently a uniform parameter t from an arbitrary L distinct sufficiently large positive integers, and form
```
X(t)_i=(lambda_i+t)/(lambda_0+t),  i=0,...,k .
```
These are L distinct points of atom 1/L. Every product of k−1 such independent points is on the unit hyperplane with coefficients b: use P(T)=prod_j (T+t_j)/(lambda_0+t_j). As all parameters increase, the products approach (1,...,1) uniformly, so the finitely many proper partial sums stay nonzero. The population has homogeneous span of dimension k for L≥k: holding all k−1 parameters equal in turn gives k independent polynomials (T+t)^(k−1) by Vandermonde, and evaluation at the lambda_i is injective on their span. Thus this obstruction does not rely on an overlooked linear relation. It does not assert compressed height, high Fourier norm, or physical realization of this entire product family as Shifts paths.

## Rigidity when the threshold is attained setwise

Suppose a translate of the product of k−1 finite nonsingleton sources lies entirely in H*. Translate each source by a chosen own base so that it contains the identity, absorbing the product of bases into the coefficients. Write W_J for the homogeneous span of products of any subfamily J, including the empty product. Then
```
dim W_J = 1+|J|.
```
Indeed all partial products also lie in the translated H*, and for each fresh source containing a nonidentity r the enlarged span contains W_J+diag(r)W_J. Failure of strict growth again contradicts spectral projection on the admissible base. Apply strict growth from the empty set to J and then from J to the full family, whose span is at most k. In particular every single source lies on a projective line, whatever its cardinality. This uses full setwise containment, not merely a positive hit probability.

There is also a classification in the generic case. Suppose a ratio r in a single normalized source has k+1 distinct coordinates, including its initial coordinate 1 (one may choose its denominator as the source base). Every other normalized source with a nonidentity direction s has a bilinear relation
```
A+B r_i+C s_i+D r_i s_i=0   for every i,
```
since its two-source span has dimension three. A relation in just r or just s is impossible. A reducible relation would place all coordinate pairs on one vertical and one horizontal line, forcing s to be constant outside at most one index because the r_i are distinct. As both the identity and s belong to the same nondegenerate hyperplane, subtracting that constant times the base equation gives a nonzero single summand, impossible. Thus s_i is a nonconstant fractional linear function of r_i, with no denominator vanishing among the r_i. (For k=2 there is no second source to consider.) As every source has span two, its normalized coordinates are evaluations of a variable linear polynomial in r_i divided by a fixed linear polynomial in r_i. The first source has constant denominator. Products therefore belong, after fixed componentwise scaling, to the degree-(k−1) univariate polynomial evaluation model. The remaining case also admits an explicit recursion, as follows.

### Full endpoint recursion when some nodes coincide

Fix one nonidentity direction r in the chosen source. Let the n distinct values r_i index classes C of coordinates. We have n≥3: for n=2 the equations for the base and the moved base imply zero subsums on both classes; n=1 is identity. For every other source choose any nonidentity normalized direction s. The bilinear relation above still applies. If irreducible, s is a nonconstant fractional linear function of r: this entire source is constant on classes, with the values given by variable linear numerators in r over one fixed linear denominator. Together with the chosen source call these *global*. If reducible, s is constant outside one class C; its entire line shares this property. Divide each of its points by that point's positive common outside value (projective normalization). It is now identically 1 outside C. Call the source *local to C*. This is not ambiguous: the two alternatives are disjoint for n≥3, and two genuinely distinct local classes cannot both cover the nonconstant part. Per-point projective normalization preserves all homogeneous equations and all vanishing-subsum tests. Re-normalizing at a chosen coordinate is a group isomorphism between charts of this projective torus.

Write b_i for the coefficients including the base factors absorbed above, and b_C=sum_(i in C)b_i. Every b_C is nonzero by base nondegeneracy. Vary only the product Q of the factors local to C: the equation becomes
```
sum_(i in C)b_i Q_i = b_C.
```
This is nondegenerate on its |C|+1 homogeneous entries, since a zero subsum among its variables is already forbidden in the full equation (and when the constant participates, pass to its complement). The projection preserves distinct local source points because their other entries are 1. Its cube bound allows at most |C|−1 local sources. For the global sources, with all locals fixed to the base, the exact nondegenerate equation on class nodes is sum_C b_C z_C=0. Any improper vanishing there would yield one on the union of original classes. There are at most n−2 global sources by the same cube bound. The total capacity is
```
(n−2)+sum_C (|C|−1)=k−1.
```
As there really are k−1 sources, all these inequalities are equalities. The global system is already in the generic linear-polynomial evaluation model on the n distinct nodes r_C. Each nonsingleton local system is another saturated problem of strictly smaller arity |C|≤k−1, so induction gives the same description there. Singletons contain no local factors. This proves an unconditional decomposition of every saturated pointwise product into smaller polynomial-evaluation families attached to coordinate classes. The proof is one-way; arbitrary choices of signs and independent component systems do not automatically guarantee global nondegeneracy.

For a concrete nongeneric instance, take homogeneous coefficients (1,2,−5,2), multiply global points (1+u,1+u,1+3u,1+6u) by local points (1+t,1−t/2,1,1), and normalize at index zero. For positive rational u and 0<t<2 all products are exact nondegenerate solutions; the one negative summand balances all three positive ones. The first two coordinates form the split class. Both sources may be arbitrarily large.

In particular each generic endpoint source of size L is multiplicatively B_m up to permutations for every m≤k. Equality of two m-fold products gives equality of products of their linear numerator polynomials at k+1 distinct arguments, hence polynomial identity. Unique factorization recovers the m projective linear factors including constant factors (tracked by degree deficit); distinct normalized source points correspond to distinct projective linear forms. Its uniform energy is at most m! L^(−m). By the recursive description the same assertion applies to every source of the general endpoint model at m≤n'−1, where n'≥3 is the number of distinct evaluation nodes in its own subsystem. Thus all individual sources are multiplicative Sidon sets. These are fixed-order assertions for the separate sources, not for the unrestricted product population at high moments.

Exact rational check: for lambda=[1,2,4,8], [1,2,4,8,16], and [1,2,5,11,23,47], independently freeze each of k−1 parameters to each of 100,...,104. Respectively all 25,125,625 ordered tuples obeyed the full identity and every proper subsum test; there were 15,35,70 distinct normalized products. The theorem does not depend on these checks.

**OPEN.** Neither the independent-source test nor its sharpness controls the general optimized m-fold energy. A typical word in the failure measure has dependent factors; an upper bound for product hits under independent sampling is not itself a contradiction at the required exponent proportional to m. No unrestricted Shifts or integer sum–product claim is made.

## Elementary sumset corollary (not a linear moment bound)

Let T be a nonempty finite subset of the nondegenerate locus in V, and K=|T·T|/|T|. Use s independent uniforms on T above. The sum over g∈T/(T^(s)) of their hit probabilities equals |T|, since for each outcome the maps to T are distinct. By [Plünnecke–Ruzsa](https://arxiv.org/abs/1101.3507) in the multiplicative tuple group, that set of g has size ≤K^(s+1)|T|. Hence some p≥K^(−s−1). The independent-source test gives p≤(s/|T|)^(1/2^(s−1)), so K≥(|T|/s)^[1/((s+1)2^(s−1))]. This rules out polynomial-size uniformly tiny doubling for exact nondegenerate unit populations, without heights or rank. It does not imply the linear-in-m decay of optimized energy required by Shifts.
