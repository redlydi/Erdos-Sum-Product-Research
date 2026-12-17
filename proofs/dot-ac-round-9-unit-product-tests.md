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

Exact rational check: for lambda=[1,2,4,8], [1,2,4,8,16], and [1,2,5,11,23,47], independently freeze each of k−1 parameters to each of 100,...,104. Respectively all 25,125,625 ordered tuples obeyed the full identity and every proper subsum test; there were 15,35,70 distinct normalized products. The theorem does not depend on these checks.

**OPEN.** Neither the independent-source test nor its sharpness controls the general optimized m-fold energy. A typical word in the failure measure has dependent factors; an upper bound for product hits under independent sampling is not itself a contradiction at the required exponent proportional to m. No unrestricted Shifts or integer sum–product claim is made.

## Elementary sumset corollary (not a linear moment bound)

Let T be a nonempty finite subset of the nondegenerate locus in V, and K=|T·T|/|T|. Use s independent uniforms on T above. The sum over g∈T/(T^(s)) of their hit probabilities equals |T|, since for each outcome the maps to T are distinct. By [Plünnecke–Ruzsa](https://arxiv.org/abs/1101.3507) in the multiplicative tuple group, that set of g has size ≤K^(s+1)|T|. Hence some p≥K^(−s−1). The independent-source test gives p≤(s/|T|)^(1/2^(s−1)), so K≥(|T|/s)^[1/((s+1)2^(s−1))]. This rules out polynomial-size uniformly tiny doubling for exact nondegenerate unit populations, without heights or rank. It does not imply the linear-in-m decay of optimized energy required by Shifts.
