# Round XIX: independent cubic rotations force a determinant contradiction

**PROVEN.** An elementary Fourier rigidity lemma for three aligned conjugate rows. It gives a new partial missing-bin count for supplied symmetric-index cubic charts and reduces the number of independent split-field directions in a large packet. It does not assert that every dependent character packet is one field, nor the unrestricted mixed F^{-2} bound.

## 1. Independent cyclic rotations

For t≥3 let R_i,S_i (i=1,...,t) be positive real triples, indexed by k∈Z/3, and suppose R_i, S_i and the pointwise ratio R_i/S_i are each nonconstant. Define
$$
 D(v)=\det\left[1,\prod_i R_i(k+v_i),\prod_i S_i(k+v_i)\right]_{k=0,1,2},\qquad v\in(\mathbf F_3)^t .
$$
Then D is not identically zero. This uses cyclic permutations of the triples only; no odd permutation is required.

Put A_i^+(k)=R_i(k)S_i(k+1), A_i^−(k)=R_i(k)S_i(k−1), and use normalized discrete Fourier coefficients with ζ=e^{2πi/3}, so A(k)=Σ_a Ahat(a)ζ^{ak}. Expanding the determinant gives
$$
 D(v)=3\sum_{\mathbf a:\sum_i a_i=0}
 \left(\prod_i\widehat A_i^+(a_i)-\prod_i\widehat A_i^-(a_i)\right)
 \zeta^{\mathbf a\cdot v}.
$$
If D≡0 each displayed difference vanishes. The zero frequencies of the positive triples are strictly positive. Each nonconstant real triple has both nonzero nontrivial Fourier coefficients (they are conjugate); if both zero the triple is constant. For any i, A_i^+ and A_i^− cannot both be constant: dividing the two constant equations forces S_i constant (iterate the cyclic quotient), then R_i constant. Suppose one A_i^+ is constant; then A_i^− nonconstant. For each j≠i take frequency (a_i,a_j)=(1,−1), others zero. Its plus product is zero, so the minus product must vanish; hence A_j^− is constant. Since t≥3 choose two distinct j other than i. Their A_j^+ are nonconstant, and their pair frequency contradicts the vanishing coefficient. The argument with signs exchanged is identical. Thus every A_i^± is nonconstant.

Write r_i=Ahat_i^+(0)/Ahat_i^−(0)>0 and u_i=Ahat_i^+(1)/(r_i Ahat_i^−(1)). The zero coefficient gives ∏_i r_i=1. Pair coefficients give u_i conjugate(u_j)=1 for all distinct i,j, so with t≥3 all u_i coincide with one complex number u of modulus 1. Taking a frequency 1 in three distinct slots and zero elsewhere gives u³=1. Thus there is c∈Z/3 common to all i such that
$$
 A_i^+(k)=r_i A_i^−(k+c).
$$
Multiplying over k shows r_i³=1 since the two triples have identical product; r_i=1. If c=0, this equality forces S_i constant; if c=1, it forces R_i/S_i constant; if c=−1 it forces R_i constant. All are excluded. This proves nonvanishing.

The argument also holds for at least three independently rotatable slots or grouped rotating triples, with any additional slots kept fixed: absorb their products into fixed positive triples A_0^±(k). In the Fourier expansion on the variable rotations, the coefficient for a vector whose coordinates sum to 0 is multiplied respectively by the positive zero-frequency coefficients of A_0^±. Use only these coefficients in the proof (zero, (1,−1), and (1,1,1)); the zero equation now gives r_0∏r_i=1, and the same cancellation yields u_i conditions, the same impossible common shift. Thus three independently rotatable active groups cannot occur with the indicated nonconstancies, even after conditioning on the remaining slots. In character matroid terminology, for independently rotatable single slots there cannot be three such coloops. This stronger statement is not a bound on the overall rank of one large dependent circuit.

In fact D is invariant under adding the diagonal vector (1,...,1) to v (cyclic row permutation has sign +1). Thus a linear subspace V of allowed rotations on which D vanishes cannot satisfy V+<1>=F_3^t. D imposes an affine dependence of the cyclic characters, not just an arbitrary linear dependence.

## 2. Transfer to fixed known blocks, without specializing the missing bin

Consider t≥3 known oriented smooth positive triple-bin blocks as in [XVIII mixed cubic charts](dot-round-18-two-shore-three-slot-determinant.md). Each contains at most F distinct accessible legs, with symmetric index in a rank-bounded rational GAP of sides polynomial in D (indices chosen individually). Bin parameters and chart generators have unrestricted physical heights; with t fixed, the number of shared parameters is bounded. Allow each slot's R_i,S_i to be the fixed bounded exponent monomials in raw leg and (1+raw leg) used in [nonlinear centers](dot-round-18-nonlinear-center-three-slot-charts.md), including reciprocal signs. Assume that on all three branch values the two monomial triples and their ratio are nonconstant; exclude boundedly many exceptional indices, or evaluate only genuinely nonexceptional tuples. The physical output arrays here are exact root values, not iid abstract fields.

For every known tuple of physical indices with a row alignment satisfying D(0)=0, preserve that determinant identity as a bounded-complexity test on the common parameters, together with the actual ordering of the three distinct positive real roots, the inequalities asserting the indicated triple nonconstancies, distinct indices and all bin tests. There are polynomially many tests in D for t fixed. The [coherent branch specialization](integer-round-17-coherent-real-branch-specialization.md) supplies one bounded-degree small-height parameter field K for the **known blocks only** (no arbitrary missing-bin parameters). All selected roots and 1+roots are small-height common S-units, by their monic cubic equations with constants −P,−Q (or the shifted equivalents). Discard indices of reducible cubic with a K-root: there are D^o per block by the fixed-field unit count, and a root recovers the symmetric index; an irreducible cubic over K is separable.

Take L to be the compositum of all the irreducible cubics' splitting fields in these known blocks over K, and K_2/K the compositum of their quadratic discriminant fields (trivial for cyclic cases). The finite group Gal(L/K_2) is elementary abelian of exponent 3: each cubic splitting field remains cyclic cubic over K_2, since its 3-part cannot be killed by a 2-power extension. Its action on each cubic's roots is the group of cyclic rotations. Choose an orientation of that cycle; the corresponding nonzero character χ_s is a linear form Gal(L/K_2)→F_3, well-defined up to sign.

If a selected determinant-zero tuple has t independent characters, then the induced rotations realize all of F_3^t, preserving the determinant identity over K, contradicting §1 and the retained nonconstancy. More strongly the column space of rotations does not become all even after adjoining the diagonal vector (with the row order orientations chosen for that identity). Thus all such t-tuples have linearly dependent character lists.

A character line over K_2 determines the original splitting field over K, despite the unbounded degree of K_2. Indeed conjugation by Gal(K_2/K) on the character line is by ±1, the sign being precisely the discriminant character of that S_3 cubic (trivial for cyclic cubics). If two lines coincide, their sign characters and hence quadratic subfields coincide. Over that common quadratic field (or over K in the cyclic case), each splitting field is cyclic cubic. Distinct cyclic cubic extensions remain distinct after the 2-power base change to K_2: the compositum of two distinct cyclic cubics has degree 9 and is linearly disjoint from a 2-power extension, whereas equal base changes would have degree 3. Therefore equality of lines implies equality of the original splitting fields. This argument uses only elementary Galois theory, not a class-group bound.

For each fixed original splitting field, of bounded absolute degree, the uniform S-unit scarcity lemma bounds the number of actual indices of any designated block which specialize to roots in that field by D^o. When t character lines are dependent, at least one line belongs to the span of the other t−1 characters; over F_3 that span has bounded size in terms of t. Pick all other t−1 indices, then the dependent line has O_t(1) options, each giving D^o possibilities for the last index. Consequently for fixed t known blocks the number of true determinant-zero tuples with all irreducible and nonexceptional selected indices is at most
$$
 F^{t-1}D^{o_t(1)}.
$$
This bound also covers tuples with at least one reducible/exceptional index by charging that slot D^o instead of F (assume the stipulated bounded exceptional-index condition). Branch order/orientation choices are bounded. The count is proved by specializing only the known blocks, simultaneously over all their physically realized determinant tests; it does not depend on a specialization involving a varying missing bin.

## 3. Partial missing-bin count, not the full target

For an actual same-field packet of j=t+1≥4 slots, invert the missing slot's unimodular monomial map as in XVIII. After normalization the three row equations read x_k=αR_k, 1+x_k=βS_k, where R_k and S_k are the products of the fixed known legs. Hence D=0. Conversely for a fixed known raw-leg tuple (including the finite row ordering choices), the two columns R and S have rank 2 for a genuine missing distinct triple: if proportional then the constant vector 1 in their span would make them both constant, impossible since the three missing x_k are distinct. Thus α,β are uniquely determined by the system αR+1=βS and fix all three missing raw legs. Their products fix the missing bin. With at most T repeats per oriented bin among J candidate blocks, the missing block has at most O(T) possibilities, and within it the raw leg is fixed.

Combine with §2 for every fixed ordered tuple of j−1 known blocks: the count of such packets is at most
$$
 O_j(J^{j-1} F^{j-2}T D^{o_j(1)}).
$$
Here a “packet” must satisfy the exact three-row relations in XVIII, with a genuine missing orbit and the specified fixed nondegenerate maps and supplied charts; no independent arbitrary packets are substituted for true collision tuples. This bound applies without a Jacobian-rank budget and uses the physical branch identities. It can be combined with the earlier F-cost per packet bound for the full selected block sequence. In regimes J≥F^{j−2}T it gives the target packet cost J^j up to subpower for these high-arity packets. It does not settle the critical J vs F regimes in general (e.g. J only comparable to F).

**Open:** determinant vanishing under a proper rotation space V can still allow rank t−1 or other nontrivial affine dependencies. Proving substantially more constraints on the same known tuple, or a finer multibin count using its actual finite-field character matroid, is needed for unrestricted F^{-2}. This is consistent with XVIII's real high-arity obstruction and is not an independent full AC proof.
