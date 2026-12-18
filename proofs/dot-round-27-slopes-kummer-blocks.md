# Slopes XXVII: one positive terminal controls many separate binary forms

**Geometric theorem, characteristic zero (unconditional); arithmetic corollary conditional only on weak Bombieri–Lang.** Let h≥4 and k<h−2. Let f_i∈Q[T] be monic squarefree degree-h polynomials (in the application all roots are rational); let C∈Q× have arbitrary height. The number of rational tuples (z₁,…,z_k) with all f_i(z_i) nonzero and
\[
                        \prod_i f_i(z_i)\in C(\mathbb Q^\times)^h
\]
is uniformly O_{h,k}(1) under weak Lang. No bounds on coefficients, denominators, roots, C, or supports of primes are required. The proof uses the positivity of all divisor multiplicities in a *product*, not signed energy or an unconstrained product over separate terminals.

### 1. Ramification on every subvariety

Work over an algebraically closed characteristic-zero field. Consider the open cyclic cover
\[
             X:\ w^h=C^{-1}\prod_{i=1}^k f_i(z_i),\qquad f_i(z_i)\ne0.
\]
It is smooth and finite étale over its specified affine base. It is integral, e.g. the indicated product has valuation one along a simple zero of the first polynomial in the ambient rational function field. Let Z be any irreducible positive-dimensional subvariety of X and Y a smooth projective birational model resolving its coordinate maps z_i to P¹ simultaneously. Omit the constant z_i: their factors are nonzero constants. The remaining coordinates contain a transcendence basis, since w is algebraic over them. For a coordinate basis I we obtain a generically finite morphism π:Y→(P¹)^I. Put L_i=z_i^*O(1). The canonical bundle formula in characteristic zero reads
\[
                  K_Y\sim -2\sum_{i\in I} L_i+\mathrm{Ram}_\pi ,
\]
where the Jacobian divisor is effective; finiteness of the morphism everywhere is not needed.

For a prime divisor E of Y, let a_i be the multiplicity at E of the divisor z_i^*(f_i=0) using only the h finite distinct roots, and write a=∑_{i∈I}a_i, b=∑_{i∉I}a_i. The defining cyclic-cover equation gives a+b≡0 mod h: contributions from z_i=∞ have orders divisible by h, and all other contributions are included in a+b. When a>0, the Jacobian has order at least a−1 here. Indeed at the generic point of E use a local uniformizer t. For each vanishing basis coordinate relative to its finite root, its local expression t^{a_i}u_i yields differential t^{a_i}(a_i u_i dt/t+du_i); in their wedge at most one dt/t can occur. Use regular target parameters on P¹ for all other basis coordinates (also near infinity). This gives the claimed order. Since a+b≥h if a>0, at every E,
\[
           \operatorname{ord}_E(\mathrm{Ram}_\pi)
               \ge (1-1/h)a-b/h ;
\]
for a=0 this is just effectiveness. Summing and using z_i^*(f_i=0)∼hL_i gives the effective Q-divisor inequality
\[
             K_Y \succeq (h-2)\sum_{i\in I} L_i-\sum_i L_i .       \tag{1}
\]
Here D≽D' means D−D' is Q-linearly equivalent to an effective Q-divisor.

There are l≤k nonconstant coordinates. Each belongs to at least one transcendence basis, by basis extension. Choose one such basis for each, and average (1) over these l bases. Since every L_i is effective and nef,
\[
            K_Y \succeq \big((h-2)/l-1\big)\sum_i L_i .
\]
The right side is big: its coefficient is positive, and ∑_i L_i dominates the pullback of an ample divisor by a generically finite projection through any basis. Thus Y is of general type. This works for **every** positive-dimensional subvariety meeting our open locus, including special diagonal and ramified subvarieties, and does not assert anything about components entirely on the omitted boundary.

### 2. Why the number bound is uniform

According to [Abramovich–Voloch, *Lang's conjectures, fibered powers, and uniformity*, Thm 1.5 and §2](https://nyjm.albany.edu/j/1996/Abramovich-Voloch.pdf), weak Lang and the fibered-power theorem imply uniform rational-point bounds over a fixed number field for families whose fibers are geometrically Mordellic (every positive-dimensional subvariety is birationally of general type). The geometric input, including a positive-dimensional general-type target on a high fibered power, is provided by [Abramovich, Theorem 0.1](https://arxiv.org/abs/alg-geom/9604024). Apply this to the finite-type family parametrized by C∈G_m and the k monic squarefree coefficient vectors.

For clarity about removing the boundary one can obtain the required implication directly by the following uniform-cut argument. Given a bounded family of geometrically integral subvarieties V of this open cover in a fixed affine embedding, with positive fiber dimension and general-type projective models, stratify the parameter space and resolve its generic fiber, spreading out the birational modification and shrinking to a smooth proper family. By the fibered-power theorem over a characteristic-zero field of definition and weak Lang over a fixed finite extension if necessary, the rational tuples in a sufficiently high fibered power lie in a proper closed subset on its dominant component (also include the rational-map indeterminacy). Pass from the birational model to the original fibered power on a dense open, and add its complement. Shrinking the parameter space, this gives a polynomial of bounded multidegree vanishing on V_b(Q)^n but not identically on V_b^n (perform this on an affine chart and include its complement). The remaining base strata are handled by Noetherian induction. If V_b(Q) were not cut out on V_b by any nonidentical polynomial of degree ≤that multidegree, evaluating one point variable at a time would imply that this polynomial vanished identically on V_b^n. Therefore the rational points belong to a hypersurface of uniformly bounded degree not containing V_b. Adjoin its rational equation to the parameters (one can choose a rational equation by rational linear algebra), intersect and descend dimension. All new subvarieties meeting the open locus are again geometrically Mordellic by §1. Components of bounded degree form bounded families (Chow or Hilbert parameter spaces); a component defined over Q has a rational parameter, while rational points on a non-Q component lie also on a distinct conjugate, a lower-dimensional intersection of bounded degree. This gives the claimed uniformity without requiring a projective compactification with hyperbolic boundary.

### 3. Application: several different affine shapes at a *single* true product

Suppose j=kh and the j ordered slopes are grouped into k blocks of size h. In each block fix its own affine shape on h pairwise distinct entries, with rational representative (λ_{bi})_i, normalized to start with 0 and 1. Every admissible block can be written uniquely as r_{bi}=s_b(z_b+λ_{bi}) with s_b≠0. At an actual positive product R,
\[
         \prod_b f_b(z_b)= R /(\prod_b s_b)^h,\qquad
                          f_b(T)=\prod_i(T+\lambda_{bi}).
\]
Consequently only O_j(1) normalized parameter tuples (z_b)_b occur, even though no separate block products were specified. For each such tuple, exposing one actual slope per block for the first k−1 blocks fixes their scales, and the final scale has at most h possibilities from R. Thus the fixed vector of block shapes has at most **O_j(N^{k−1}) actual slope words** in any N-element positive rational alphabet, rather than the naive O(N^{2k}) count. This conclusion is applicable to arbitrary fixed j having such a partition; extra fixed/exposed slots just change R. For an original iid true terminal subset of mass ≥N^{-2σj-o(1)} on distinct rows, a menu of H vectors of block shapes accounts for at most
\[
              O_j(H)N^{-(1-2\sigma)j+k-5+o(1)}
\]
of its conditional measure. This follows by the Q^{j−2} bound for actual planar fillings and Q=N². Importantly the saving involves only one *common* positive-terminal scalar; treating k block products as separately known would be false.

For k≥h the conclusion of uniformly bounded z-tuples can fail even with all f_i equal: take k=h, z₁=⋯=z_h arbitrary and C=1. The proof gives the more general necessary condition on a non-general-type positive-dimensional subvariety: among its nonconstant coordinates there must be a nonempty J whose transcendence rank is ≤|J|/(h−2). Indeed otherwise a rational α>1/(h−2) slightly above this threshold satisfies α|J|≤rank(J) for all subsets; the matroid independence polytope and extension to bases give a rational distribution on bases in which every coordinate is selected with probability ≥α. Use this distribution in (1). This last statement is geometric, not an asserted all-k uniform arithmetic exponent here.

This multi-block lemma is a partial positive-word result, not a derivation of universal Slopes energy decay. In general the block shapes live in word-dependent families that have not been encoded economically.