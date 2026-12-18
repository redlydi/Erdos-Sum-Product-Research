# Round XXVII: a nonformal projectively persistent Slopes minor costs at least three independent exponents

**PROVEN.** This is a fixed-format theorem for the actual secant rank tests, not a proof of unrestricted Slopes. It uses no exterior arithmetic theorem for its algebraic part. The last case of its small-rank classification has a short [reproducible finite proof](../experiments/dot-round-27-slopes-projective-rank-three.js).

Let \(r_1,\ldots,r_k\) be *distinct positive* rational slope names. Put \(M_i=\prod_p T_p^{v_p(r_i)}\) in the rational function field in independent prime variables. Suppose a rational polynomial \(P\) satisfies \(P(M_1,\ldots,M_k)\ne0\) but
\[
 P(g(r_1),\ldots,g(r_k))=0
\]
for every common Möbius map away from poles. The numerical projectively persistent minors of [Dot-2's physical determinant construction](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/cfa8c2ab8243278fbded0776f522eebb19176dbd/proofs/dot2-night-determinantal-slopes.md) are examples. Substitute \(g(x)=(ax+b)/(cx+d)\), clear the individual denominators, and collect coefficients in the four parameters. This gives fixed polynomials \(P_j\) with \(P_j(r)=0\), homogeneous in the \(r_i\) since the total degree in \(a,c\) in each parameter monomial is the sum of variable exponents. Discard zero polynomials and zero coefficients, and collect like terms first. At \(r\), partition each \(P_j(r)\) into arbitrary zero subsums, in particular into minimal ones. Let \(L\subset\mathbb Q^k\) be the span of all differences of exponent vectors *within* these blocks. Then
\[
                             \dim L\ge3. \tag{1}
\]
The bound is sharp: the cross-ratio equation \(6(r_1-r_2)(r_3-r_4)=(r_1-r_3)(r_2-r_4)\) at \((2,3,5,7)\) is persistent and nonformal; homogeneity bounds its combined rank by three.

### Dominance test

All vectors in \(L\) have coordinate sum zero. Let \(H\subset\mathbb G_m^k\) be the connected subtorus cut out by \(L\cap\mathbb Z^k\), and \(\chi_i\) its coordinate characters. A pair of exponent vectors gives the same character exactly when their difference lies in \(L\). The translate \(rH\) satisfies every \(P_j\): all terms in each zero block are multiplied by the same character. Hence the image of the rational action map \(\mathrm{PGL}_2\times rH\to(\mathbb P^1)^k\) lies in \(P=0\) on the affine regular locus, and is not dominant. If all \(w\in L\cap\mathbb Z^k\) were *true multiplicative equalities*, \(r^w=1\), every zero block would have coefficient sum zero and all its monomials would be formally equal at \(M\). Then \(P_j(M)=0\) for each \(j\), hence \(P(M)=0\) by setting \(g\) to the identity, contrary to the hypothesis. It suffices that a rational basis of \(L\) consist of integer true equalities: positive rationals are torsion-free.

For a basis matrix \(A\) of \(L\) (basis vectors as rows), tangent vectors along \(rH\) in logarithmic coordinates at \(x_i=r_i\chi_i\) span \(\ker A\). Infinitesimal common translation, dilation and fractional linear change \(x\mapsto x/(1-t x)\) give the additional vectors \((1/x_i),(1),(x_i)\). The dilation is already tangent to \(H\). Thus if \(A(x_i)\) and \(A(1/x_i)\) span the \(d=\dim L\) dimensional quotient at a generic point, the action map is dominant (full-rank differential in characteristic zero), impossible. For \(d=0\) dominance is immediate. For \(d=1\), if all active \(\chi_i\) are different, \(A(x_i)\ne0\) by independence of characters. If \(\chi_i=\chi_j\) for any distinct indices, \(L=\mathbb Q(e_i-e_j)\), and \(r_i\ne r_j\) gives the same conclusion.

For \(d=2\), write \(a_i\in\mathbb Q^2\) for the columns. Non-dominance requires the Laurent polynomial on \(H\)
\[
 W=\sum_{i,j}\det(a_i,a_j)\frac{r_i}{r_j}\frac{\chi_i}{\chi_j}
\]
to be identically zero. We prove that for distinct positive \(r_i\) this forces \(L\) to be spanned by true multiplicative equalities, already excluded.

### Classification at rank two

Write \(\Delta_{ij}=e_i-e_j\), allowing \(i=j\). A *short relation* is a nonzero vector \(\Delta_{ij}-\Delta_{kl}\in L\); on division by its gcd and up to sign and permutation it has the form \((1,-1),(2,-1,-1)\), or \((1,1,-1,-1)\). Let \(L_0\) be the span of all short relations.

* If \(L_0=0\), each nonzero determinant term of \(W\) has its own character.
* If \(\dim L_0=1\), take a primitive generator \(u\) of the stated short form as first row of \(A\). If \(u=e_i-e_j\), some \(k\notin\{i,j\}\) has nonzero second-row entry \(b_k\). The character \(\chi_i/\chi_k\) has exactly the two terms from \(i,k\) and \(j,k\): a further contributing pair with this character would give a short relation not proportional to \(e_i-e_j\). Its coefficient is \(b_k(r_i-r_j)/r_k\ne0\). Otherwise there are no repeated coordinate characters. If any \(a_j\) outside \(\operatorname{supp}u\) is nonzero, a nonzero determinant with some \(a_i\) inside gives an unshared character: any nonidentical pair with the same difference necessarily creates a relation involving \(j\) (sharing a source or a target would force equal characters). If all active indices lie in the three-element support of \(u=(2,-1,-1)\), the two negative indices have nonzero determinant, else the zero-sum second row is proportional to \(u\); their difference is unshared. For the four-element balanced support, at least one pair of like-sign indices has nonzero determinant by the same zero-sum argument, and again its difference is unshared. In all cases \(W\ne0\).
* If \(\dim L_0=2\), take a basis consisting of two primitive short vectors. At most eight columns are active, so pad by zeros and work in eight coordinates, permuting and normalizing the first vector into one of the three forms. The second runs over precisely \(406=28+168+210\) possible primitive short vectors up to sign. This is a **constant-size exact finite classification**, unrelated to \(N,m\) or any observed slopes.

Here are the classification tests and their certificate. For each of the 1,215 independent ordered bases in this list, group the nonzero terms \((i,j,D_{ij})\), \(D_{ij}=\det(a_i,a_j)\), by \(\Delta_{ij}\) modulo the *rational row span*. If a bucket has size one, \(W\ne0\). If a size-two bucket has coefficients of the same sign, positivity likewise excludes cancellation. If its coefficients are opposites, vanishing proves the exact equality \(r^{\Delta_{ij}-\Delta_{kl}}=1\). If such an equality involves only two indices, distinctness fails. Two independent exact equalities already span \(L\). After these tests the only cases have three active indices all of the same character, or four active indices in two equal-character pairs. In the first case \(A\) spans the zero-sum subspace on three indices; \(W\ne0\) is the invertibility of the matrix with rows \(1,r_i,1/r_i\) on them (ordinary Vandermonde). In the second case take the basis \(e_i-e_j,e_k-e_l\) from the two pairs. The coefficient of \(\chi_i/\chi_k\) becomes \((r_i-r_j)(1/r_k-1/r_l)\ne0\).

For reproducibility, the [integer-only verifier](../experiments/dot-round-27-slopes-projective-rank-three.js) produces respectively 670 singleton exclusions, zero sign-only exclusions, 419 forced diagonals, 40 full true-rank conclusions, 35 triple and 51 two-pair cases. It checks every remaining case against the *explicit* character pattern, not just class counts. It tests equality of characters by the integer map \(w\mapsto (D_{uz} w_t-D_{tz}w_u-D_{ut}w_z)_t\) for any nonzero pivot minor \(D_{uz}\); its kernel is exactly the rational row span. This finishes (1).

### What this pays in an actual route

For fixed \(k\) and bounded determinant support the preceding persistent coefficient family has boundedly many minimal-block partitions. On a slope alphabet \(R\) of size at most \(N\) admitting a common real Fourier dual score \(\ge N^{-\sigma}\) at every name, the weighted unit-hyperplane restriction argument bounds the number of ordered distinct tuples satisfying any one such *nonformal* test by
\[
                N^{\,k-3+(6\sigma)+o(1)} \qquad(0<\sigma<1/2).
\]
Indeed in each minimal partition choose \(d\) pivot columns of the within-block monomial exponent matrix. Fix the nonpivot slopes. The map from the remaining \(d\) names to all block ratios is injective on positive rationals. Each ratio block solves a lower-arity nondegenerate unit equation after fixed rescaling; their Cartesian product has \(\Lambda_{2m}=N^{o(1)}\) by tensorization of restriction and the [weighted unit bound](dot-round-27-shifts-weighted-physical-restriction.md#3-arithmetic-dependency-with-its-precise-role). A uniform set of \(M\) admissible pivot tuples has moment-root at most \(M^{-1/2}N^{o(1)}\) by the collision-preserving ratio map, and at least \(N^{-\sigma d}\) by the \(d\)-fold real dual tensor. There are at most \(N^{k-d}\) choices of nonpivots. Apply (1). The algebraic theorem (1) does not depend on this separate auxiliary Vojta input.

This is stronger than treating one numerical determinant zero as one pivot. Multiplicatively formal tests (for example reciprocal pair involutions) must not be included. Nor may one pretend that the determinants derived for arbitrary true rows already have boundedly many indices or boundedly many possible formats: Dot-2's shared physical bases can have \(O_m(N^{2\rho})\) directions. No fixed-size-density extraction from unrestricted failure is proved here.
