# Round XIX: a monodromy criterion for additive B_h coloring with few poles

**PROVEN.** A generic subset-product criterion strengthens the [Round XVIII additive orbit-pole coloring](integer-round-18-additive-orbit-pole-coloring.md) for arbitrary degree. It applies to some maps with only two distinct poles, even when both poles are multiple. In particular any indecomposable rational map of characteristic zero with a double pole and at least one other distinct geometric pole qualifies. The exact criterion is a balance condition on the geometric monodromy action, not an assumption of rational split fields of bounded height for the original points.

Fix h,d,k. Let Φ be a nonconstant rational map of degree k'≤k over Q, and H any affine rational GAP with ≤d directions and integer indices bounded by D. X is a finite set of distinct positive rational numbers with Φ(x)∈H, all defined. Describe the geometric poles p_0,...,p_{t−1} (t≥2) of Φ on P¹ over the algebraic closure, their multiplicities e_j with sum k', and the k' generic branches z_i of Φ(z)=U. Let Γ act transitively on the generic branches over the algebraically closed constant field. At any one place over U=∞ in the geometric normal closure the branches split into parts C_j of size e_j, the branches approaching p_j. Say a subset O⊂{1,...,k'} is **balanced** if for every γ∈Γ and every j,
$$
 |O\cap \gamma C_j|/e_j=|O|/k'.
$$
The property does not depend on the chosen place, since Γ acts transitively on the places above ∞. Assume no nonempty proper subset is balanced. Then X admits D^{o_{h,d,k}(1)} colors, each genuinely additive B_h (all balanced sum identities of at most h terms are multiset identities). There is no physical height restriction.

## 1. Exact generic criterion

For a projective point p, use a fixed nonzero linear homogeneous form L_p vanishing there; scalars in the algebraically closed constant field do not affect valuations. On the finite affine coordinate write L_j(z)=L_{p_j}(z:1). If p_j=∞ this is constant. For a nonempty proper subset O of generic roots consider the tuple of functions
$$
 W_j(O)=\prod_{i\in O} L_j(z_i)/L_0(z_i),\quad 1≤j<t.
$$
All its zeros and poles on the smooth geometric normal-closure curve lie above U=∞: a zero or pole is possible only when some branch meets one of the specified poles of Φ. At a place above infinity with ramification index E over the U-line, each member of C_j satisfies v(L_j(z_i)/L_0(z_i))=E/e_j if j≠0, each member of C_0 satisfies −E/e_0, and all other contributions vanish. This remains true when one pole is infinity by the projective ratio convention (ratio of sections with a simple zero and simple pole). Therefore valuations of W_j at this place are
$$
 E\big(|O\cap C_j|/e_j-|O\cap C_0|/e_0\big).
$$
All other places over infinity are translates, giving the same expression with C_j replaced by γ C_j. These valuations all vanish exactly when all the fractions agree, which by summing equals |O|/k'. A rational function with zero divisor on the geometrically integral smooth projective curve is constant. Consequently the tuple W_j(O) is entirely constant if and only if O is balanced.

This equivalence is stronger than the sufficient gcd obstruction: if constant, k' divides |O|e_j for each j; when gcd(e_j)=1 no proper O can work. It also recovers the doubly transitive sufficient condition. Indeed the vector of differences 1_{C_j}/e_j−1_{C_0}/e_0 is a nonzero vector in the augmentation module of the permutation representation. For a doubly transitive action this augmentation module over C is irreducible (the permutation character has inner product 2 with itself). All its translates span it. The balance condition makes the indicator of O orthogonal to the entire augmentation module, hence constant.

## 2. Primitive monodromy with a double pole

Suppose one e_j=2. A nontrivial balanced subset must have |O|/k'=1/2 and meet every translated two-element pole block in exactly one point. Make the undirected graph on the k' branches whose edges are all Γ-translates of that double-pole pair. Then that subset colors this graph with two colors so every edge has opposite colors. In particular a single odd cycle in this graph disproves balance (even without primitivity).

If Γ is primitive, its nonempty edge graph is connected: the components form a Γ-invariant partition, each of size ≥2 by transitivity and existence of an edge. A connected bipartite graph has a unique unordered bipartition. Γ must preserve that partition, which is an imprimitivity system when k'>2 and the parts each have k'/2 elements. Contradiction. The case k'=2 cannot have both a double pole and another distinct pole. Thus double-pole primitive monodromy is a sufficient condition. In characteristic zero, primitivity is equivalent to indecomposability as a rational map over algebraically closed constants (intermediate extensions by Lüroth). The criterion is not claimed for every primitive action with larger pole multiplicities.

## 3. Preserve the criterion under bounded-complexity specialization

As in XVIII choose coherent designated real roots at each actual index; preserve all true sum identities through order h, distinct index values, distinct selected roots, map degree and coprimality, and the factorization of the homogeneous denominator into the prescribed distinct poles with multiplicities. Poles can be complex: use their real and imaginary parts as additional boundedly many algebraic parameters.

We must additionally preserve the absence of a constant generic subset tuple, rather than assuming a geometric Galois group does not change under specialization. Here is a bounded-complexity expression of that absence. For each r between 1 and k'−1 and independent variables w_j,T_j form the resolvent
$$
 R_r(U,\mathbf w,\mathbf T)=
 \prod_{|O|=r}\left(\sum_{j=1}^{t-1} T_j (w_j-W_j(O))\right).
$$
The product is symmetric in the generic roots, so it lies over the constant field in rational functions of U, with degrees bounded in k. Clear nonzero generic denominators (they arise from the leading coefficient and pole evaluations) using bounded powers of their polynomial coefficients. For any fixed tuple w of nonzero constants, the resulting polynomial vanishes identically in U,T if and only if some generic subset O has ratio tuple identically w: over the generic splitting field a product of linear polynomials in independent T_j is zero only when a whole factor is zero. Thus forbidden balance can be expressed by the existence of w satisfying a finite bounded-degree list of coefficient equations, with w_j≠0. Equivalently, one can quantify over all complex U outside the finite bad fibers and ask for an r-element subset of distinct roots with the same w; algebraic functions nonconstant in U cannot take the same constant value over infinitely many generic U. The first formulation avoids having to bound roots of a parameter-dependent polynomial denominator.

The absence of such a tuple for each r is a bounded-complexity constructible first-order condition (over C, or by writing real and imaginary parts and quantifying over R). Include it in the [coherent real branch specialization](integer-round-17-coherent-real-branch-specialization.md) tests. The original rational coefficients with their genuine poles satisfy it. The lemma gives common bounded-degree parameter field K of heights O(log D), retaining the absence condition, all pole data, and all required physical identities. In the primitive-double-pole application one could instead preserve indecomposability by the constructible negation of existence of a bounded-degree rational composition; preserving absence directly covers all criteria in this note.

## 4. Per-name occupancy with only two or more pole evaluations

In the specialized model adjoin the poles to K (already supplied by tests). At primes outside a common list S of O(log D/loglog D) rational primes, make coefficients of the map integral with unit homogeneous resultant, all index values integral, pole coordinates good and pairwise pole separations units. A finite specialized inverse root z cannot reduce to a pole at such a place: its image s is finite/integral, and good reduction of the morphism prevents base points. Each L_j(z)/L_0(z) is thus an S-unit (using projective coordinates), of height O(log D). The estimates use the bounded number and degree of the shared parameters and the bounded field degree.

Let L be the compositum of the selected roots' splitting fields over K and use additive rational isotypic names of z. For a nontrivial name χ let Hχ be its kernel and Fχ the fixed field, of bounded degree. The Hχ-orbit O_z of z among its ℓ distinct conjugates has size r≤ℓ/2≤k'/2: the orbit sizes are uniform because Hχ is normal, and if the orbit were all conjugates then its sum would be invariant, but its projection onto χ equals r times the nonzero projection of z. Norm the pole ratios over the distinct orbit:
$$
 w_j(z)=\prod_{u\in O_z} L_j(u)/L_0(u)\in F_\chi^\times .
$$
Each w_j is a common S-unit of height O(log D). For fixed χ the bounded-degree field Fχ is fixed, so the [unit scarcity lemma](integer-round-17-bounded-height-unit-scarcity.md) gives D^{o(1)} possible tuples w. For each fixed tuple and r, evaluate the resolvent from §3: a root orbit product at a genuine index s gives zero as a polynomial in T. Because the retained generic no-balance condition says it is not identically zero in U,T, at least one coefficient in T is a nonzero bounded-degree polynomial in U, and there are only O_k(1) possible s. A bounded number of exceptional index values where a leading coefficient, discriminant or denominator vanishes may be handled in singleton colors; the generic discriminant is nonzero and all fibers of the rational map have ≤k' distinct finite roots. Repeated special roots do not cause any extra possibilities.

Thus every individual nontrivial additive isotypic name occurs at only D^{o(1)} selected labels, not merely every full list. Empty-list roots lie in K and are D^{o(1)} by using one invertible pole ratio (two distinct poles). Greedy color the conflict graph of labels sharing a nontrivial additive name, isolating the empty-list labels. Each root has boundedly many names; the maximum degree is D^{o(1)}. A balanced sum relation of at most h physical labels on a single color specializes coherently. Collect its signed coefficients on distinct labels. Each nonzero coefficient would multiply a private nonzero additive component, contradiction. This proves the claimed coloring.

**Scope and open question.** A nonempty proper balanced generic subset invalidates the above finite-resolvent proof, not necessarily the actual coloring theorem. The criterion adds primitive-double-pole and odd-cycle classes beyond gcd=1 and the simple-pole case. It does not force low-index rational maps from arbitrary two-deficit sets, and does not establish unrestricted independent ES or AC.
