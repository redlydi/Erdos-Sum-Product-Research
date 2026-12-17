# Slopes: unconditional AC for progression-rich lines with unrelated generators

This closes the local progression regime of the [rational affine collision test](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/62c29f494c3316e99a437829571d654dd0055286/proofs/affine-collision-test.md), **for every fixed moment**. The steps, generator systems and intercepts may vary independently with the line and have no height bound.

## 1. Statements

Fix \(\rho>0\), \(K,\beta,\eta>0\), and the ordered quantifiers of (AC). Suppose at least \(N^\beta\) distinct slopes each have at least \(N^\eta\) actual first coordinates in a line-dependent arithmetic progression of index length at most \(N^K\). If
\[
 \eta>\rho,\qquad \beta>2\rho+\frac{\rho}{1-\rho/\eta},
\]
then for each fixed \(m\ge1\) and sufficiently large \(N\) the configuration has a law with \(E_m<N^{-2\rho m}\). In particular all \(N\) lines having \(N^2\)-term first-coordinate progressions suffice for \(\rho=1/300000\). The selected points may be a sparse subset of each progression.

More generally the same conclusion holds when each first-coordinate set is contained in its own rational generalized arithmetic progression with at most \(D\) generators and indices of size at most \(N^K\), under the condition that there is a fixed \(\alpha\) satisfying
\[
 \rho<\alpha<\eta/D,\qquad \beta>2\rho+\frac{\rho}{1-\rho/\alpha}.
\]
The representation need not be proper, and no AP slice is needed in this version. All parameters, including \(m,D,K,\alpha\), are fixed before \(N\) grows.

## 2. Local anti-concentration and short kernels

Use \(M=\lfloor N^\beta\rfloor\) slopes. For rank one, the uniform law on the actual AP indices has atoms of mass at most \(N^{-\eta}\), hence has mass at most \(N^{-\alpha c}\) on affine subspaces of relative codimension \(c\), with \(\alpha=\eta\). Use this law in each line.

For the generalized progression, choose one distinct bounded integer index vector for each selected abscissa on a line. Let \(A\) be that finite set. Over rational affine flats \(F\) choose a maximizer of \(|A\cap F|N^{-\alpha\dim F}\). The maximum exists by passing to affine spans of subsets, and it exceeds \(1\) since the full index space gives at least \(N^{\eta-\alpha D}\). The uniform law on \(A\cap F\) gives any relative codimension-\(c\) affine flat mass at most \(N^{-\alpha c}\), by the maximizing property. Select coordinate positions that project \(F\) injectively onto an affine coordinate system of its own dimension. Its new indices remain integral and bounded by \(N^K\); the actual label coordinates are affine functions of these indices with rational coefficient pairs of form \(a_{r,l}(1,r)\). At least one coefficient \(a_{r,l}\) is nonzero on each retained line because the abscissae are distinct and there is more than one.

Choose slopes uniformly and their retained indices independently. In an ordered \(2m\)-tuple of slopes with \(k\) distinct slopes, group signed index sums into \(k\) independent blocks \(Z_i\) (one per distinct slope). Each block inherits the appropriate affine-subspace mass bound, by revealing all its draws except one. For the direct sum of these blocks any affine flat of codimension \(t\) has conditional mass at most \(N^{-\alpha t}\): project away one block, observe that every nonempty fiber has the same codimension in that block, apply independence, and recurse on the projected affine flat. These codimensions add to \(t\).

The two additive collision equations are \(AZ=v\) with columns \(a_{r,l}(1,r)\) indexed by the distinct lines and their local index coordinates. Let \(V\) be the rational span of all integer kernel vectors of this matrix with maximum coordinate at most \(4mN^K\) in absolute value. If any feasible \(Z\) exists, all feasible \(Z\)'s lie in a translate of \(V\) by subtraction of two bounded solutions. Writing \(t=\operatorname{codim}V\), the conditional collision probability is therefore at most \(N^{-\alpha t}\), irrespective of the intercepts. For rank one this is exactly the [short-kernel bound](dot-ac-slopes-redundant-marks-and-short-kernels.md#3-progression-rich-slopes-effective-rank-depends-on-short-relations).

## 3. Short kernels force a large common bounded-coefficient carrier

Suppose (AC) fails at this fixed \(m\). Tuples with multiplicatively unbalanced slopes cannot contribute; those with \(t>\lfloor2\rho m/\alpha\rfloor\) contribute \(o(N^{-2\rho m})\). Thus \(\gg M^{2m}N^{-2\rho m}\) admissible ordered tuples have \(t\le\lfloor2\rho m/\alpha\rfloor\). For any such tuple, form an integer matrix whose rows are an independent short basis for \(V\). Choose a full-rank square pivot minor of that matrix. Taking the remaining \(t\) columns as roots, solve by the adjugate: **every** step vector of the form \(a_{r,l}(1,r)\) is a rational linear combination of the \(t\) root step vectors, with integer coefficient numerators of size \(N^{O_{m,D,K}(1)}\) and one common denominator (the pivot determinant). For each represented slope use a nonzero step vector and take the ratio of its two coordinates; the denominator cancels. All slopes of this tuple therefore lie on the bounded-coefficient ratio-of-linear-forms carrier determined by the actual root step pairs. If \(t=0\), the original two rows would vanish, contradicting a nonzero step.

Group tuples by their \(k,t\) and the number \(j\le t\) of distinct root slopes. These indices range over a bounded number of possibilities. Fix a type retaining \(\gg M^{2m}N^{-2\rho m}\) tuples. There are \(O_{m,D}(M^j)\) possible sets of root columns, since each root slope contributes at most \(D\) column choices. Some one set is used by \(\gg M^{2m-j}N^{-2\rho m}\) tuples. Let \(U\) be the set of slopes in the original configuration that lie in its fixed carrier within the coefficient bound. For that set of roots there are at most \(O_m(|U|^{k-j})\) ordered tuples: the other \(k-j\) distinct slopes come from \(U\), and the multiplicity/ordering patterns cost only a constant.

The exponent \((2m-j)\beta-2\rho m\) is positive, since \(j/(2m)\le\rho/\alpha\) and the stated inequality on \(\beta\) holds. Hence \(k=j\) would be a contradiction. Otherwise
\[
 |U|\ \ge\ N^{\beta-\rho/(1-\rho/\alpha)-o(1)}.
\]
Indeed divide the preceding exponent by \(k-j\le2m-j\). The exponent is strictly larger than \(2\rho\). Now apply the [fixed-dimensional rational specialization theorem](dot-ac-bounded-dimensional-specialization.md) at the **same fixed moment \(m\)**. Its parameters are the \(2t\) actual root step coordinates, it uses degree-one numerator and denominator with polynomial coefficient bounds, and it preserves all original product collisions. It gives the uniform slope law on \(U\) multiplicative energy at most \(N^{o(1)}|U|^{-m}<N^{-2\rho m}\). Lifting each slope to one actual label also bounds the full mixed energy. This contradicts failure and proves both assertions.

## 4. A limitation of progression extraction from one additive marginal

The simple proposed dichotomy “either one line has fast additive decay or it contains a large subset of a polynomial-length progression” is false. Use \(N^2\) binary vectors among dimension \(d=\lceil 2\log_2N\rceil\) and encode them as distinct positive integers with widely spaced powers of an integer base \(R_N\) growing faster than every power of \(N\). For example take \(R_N=2^{\lceil(\log_2 N)^2\rceil}\) and add a common positive constant. The \(m\)-fold sum takes at most \((m+1)^d\) values for any weighting, so every law has additive energy at least \((m+1)^{-d}\). For all sufficiently large fixed \(m\), this is larger than \(N^{-2\rho m}\) as \(N\to\infty\).

But any three distinct points in a progression of polynomial index length give a nontrivial integer affine relation on three values with polynomial-size coefficients. For large \(N\), reduction modulo \(R_N\) and induction force the relation separately in every digit because its coefficients are much smaller than the base. No three distinct Boolean vectors are collinear: in some coordinate two endpoints differ, so the intermediate point of the line segment would have a non-Boolean entry. This proves that even three points on one polynomial-length progression cannot be guaranteed from slow additive energy alone. The examples can form individual rational line fibers. This is not a counterexample to joint (AC), and an inverse that uses the other coordinates remains necessary.
