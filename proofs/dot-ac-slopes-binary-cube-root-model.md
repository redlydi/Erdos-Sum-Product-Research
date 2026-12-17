# Slopes on additive cube fibers: a bounded-coefficient inverse

Continuation of the [local progression theorem](dot-ac-slopes-local-progression-theorem.md). Full binary cubes can have slow additive energy with no three points on any polynomial-length progression; the earlier proof cannot assume an AP subfiber. The following compresses such fibers to a bounded number of root lines using **exact signed coefficients**. It does not impose a fixed bound on the number of scalar root parameters.

## 1. Dissociated step vectors instead of arbitrary short kernels

Take \(M=\lfloor N^\beta\rfloor\) selected slopes with actual first-coordinate fibers containing translated full binary cubes with \(D\) generators, with all vertices distinct. Suppose \(D\ge d_0\log_2 N\) for fixed \(d_0>0\). On line \(r\), the two-coordinate step columns are \(g_{r,j}(1,r)\). A finite set of columns is dissociated when there is no nontrivial zero sum with coefficients in \(\{-1,0,1\}\). Each line's full set of columns is dissociated because its subset sums are distinct.

Choose slopes uniformly and their cube bits independently and uniformly. Conditional on an ordered \(2m\)-tuple of slopes whose multiplicative coordinates balance, let \(t\) be the largest size of a dissociated set of columns in the union of its distinct line blocks. For each column in such a set keep its bit in one occurrence of its line unexposed. The remaining \(t\) bits give distinct signed subset sums: the difference of two outcomes is a \(\{-1,0,1\}\)-relation in the original columns, regardless of which side supplies the chosen occurrence. Thus the conditional additive probability is at most \(2^{-t}\). If (AC) fails, then for every fixed \(\delta>0\) there are \(\gg M^{2m}N^{-2\rho m}\) balanced ordered tuples with
\[
 t\le (2\rho m+\delta)\log_2 N .
\]
This eliminates generic determinant blowup: any column not in a maximal dissociated set is exactly a signed \(\{-1,0,1\}\) combination of that set.

## 2. Compress to a bounded number of root lines, allowing private directions

Fix \(\theta\in(0,1)\). Grow one common dissociated set, accepting a new root line if its columns permit an extension by at least \(\lceil\theta D\rceil\) columns, and adding such an extension. There are \(j\le t/\lceil\theta D\rceil\) accepted root lines. When no such line remains, take any other line \(r\) and separately extend the common set maximally by columns of that single line. This uses fewer than \(\lceil\theta D\rceil\) of its own columns, so there is an unused column. It is a signed sum of the common columns and these local extra columns. Move the extra columns to the other side. The resulting same-line physical vector is nonzero, by dissociation within the line, so its slope \(r\) is the ratio of two linear forms of the common root step columns, with the **same** coefficients in \(\{-1,0,1\}\) in both coordinates. This works even if a private direction forces the line to meet every exact basis of its full quotient.

One need not pigeonhole the specific chosen columns: after fixing the root **lines**, use all their step columns as the carrier, with unused coefficients set to zero. Pigeonhole the number \(k\) of distinct slopes and \(j\) root lines from the many tuples above. If \(\rho/(\theta d_0)<1\) and
\[
 \beta>2\rho+\frac{\rho}{1-\rho/(\theta d_0)},
\]
choose \(\delta>0\) sufficiently small at the fixed moment. Pigeonhole the root line set at cost at most \(M^j\). It occurs on \(\gg M^{2m-j}N^{-2\rho m}\) tuples, all of whose remaining \(k-j\) distinct slopes lie on the one common carrier \(U\). This forces \(k>j\) because the numerator exponent is positive. As in the progression proof, \(|U|\ge N^{\beta-\rho/(1-\kappa)-o(1)}\), where \(\kappa=(2\rho m+\delta)/(2m\theta d_0)\), an exponent strictly above \(2\rho\). The number of root lines is fixed when \(m\) is fixed, but they can use order \(\log N\) separate generators even for \(D\asymp\log N\).

## 3. What arithmetic condition closes this carrier

Fix the actual root slopes \(R_\ell\) as rational coefficients, and use one formal variable \(G_j\) for each scalar root generator. A carrier function now has the form
\[
 P(G)/Q(G)=\frac{\sum_j\epsilon_jR_{\ell(j)}G_j}{\sum_j\epsilon_jG_j}.
\]
It suffices that evaluation at the actual scalar root generators does not annihilate any **nonzero** cross-multiplied \(m\)-product polynomial of the represented functions. These polynomials have degree at most \(2m\); each coefficient is a signed sum of at most \(2(J+1)^{2m}\) products of \(m\) actual root slopes, with \(J\) scalar variables. This separation is consistent over \(\mathbb Q\): for fixed root slopes clear a common denominator of the finite coefficient family, then take generators at sufficiently widely spaced exponents of a large base to separate those monomials. The root slopes need not themselves be algebraically independent.

Discard ratios that are formally constant; they are among the root slopes because proportionality requires all nonzero summands to have the same \(R_{\ell(j)}\). For any remaining ratio the numerator and denominator are nonproportional linear factors in \(\mathbb Q[G]\). Each unordered pair of factor classes represents at most two of these rational functions, even allowing arbitrary rational scalar factors: once the denominator's factor class is chosen, its coefficients in \(\{-1,0,1\}\) determine it up to sign, and then the numerator is fixed by the same coefficient pattern. Formal product equality therefore forces every factor support coordinate to occur at least twice among the slots, with at most two choices per support. Recording the support pattern and applying Shearer as in [sparse denominator counting](dot-ac-slopes-reciprocal-fibers.md) gives \(E_m^\times(\operatorname{unif}U)=O_m(|U|^{-m})\) after deleting the bounded number of constant values. Distinct formal choices used for \(U\) may be fixed once per numerical value; formal sameness could not have given distinct numerical values. Thus this condition proves (AC) in the indicated cubic regime, with no bound on the number of scalar root parameters. It is not guaranteed by within-line dissociation, or by huge heights alone.

Two cautions help locate the gap. A near-low-rank quotient does not force an exact basis to concentrate in few lines; one private generator on every line suffices to spoil that inference. Also a subspace of codimension one can have a basis of uniformly short relations while meeting every Boolean fiber in at most one point: the rational kernel of \(\sum_{j=0}^{D-1}2^j z_j\) is spanned by \(2e_j-e_{j+1}\), but binary expansion is injective on the cube modulo this kernel. Short rational relations or small codimension alone do not justify retaining an exponentially large fiber. The greedy dissociation argument avoids both inferences; the remaining problem is to estimate products on the common signed carrier when the root parameters are correlated.
