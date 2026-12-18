# Round XX: bounded-height scaling eigenvalues of algebraic correspondences

**PROVEN.** A generalization from projectivities to finite algebraic correspondences, with an application to product-dependent bounded-degree rational chart menus. All physical chart coefficients and product heights may be arbitrary. The small-height assumptions concern only their indexed parameter values. It strengthens the direct-agent same-chart compatibility idea; it does not assert such chart forecasts cover arbitrary two-deficit inputs.

## 1. Scaling eigenvalue lemma

Fix integers d,D. Let C⊂P¹×P¹ be a geometrically irreducible curve, both projections dominant, with defining polynomial of bidegrees ≤D, coefficients in a number field of degree ≤D, and coefficient logarithmic heights ≤H (H≥1). Take any nonconstant f∈Q(X) of degree ≤d (no bound on its coefficients), and any λ∈Q^× with the rational-function identity on C
$$
                          f(y)=\lambda f(x).
$$
Then h(λ)=O_{d,D}(H+1), in absolute logarithmic Weil height. In particular if H=O(log n), the rational height of λ is ≤n^{O_{d,D}(1)}. This includes correspondence multivalued scaling, not merely an invertible linear fractional conjugacy.

**Periodic zeros of bounded complexity.** A zero of f is a geometric point of P¹; there are at most d different zeros, including infinity if applicable. Surjectivity of the first projection of the projective curve gives, from each zero a, some C-edge (a,b). The equality holds as an identity of morphisms to P¹ on the normalization (λ acts by scaling and fixes 0,∞), so b is also a zero. This finite directed graph has a cycle of length 1≤l≤d with points a_0,...,a_{l−1}. If λ^l=1, rational λ=±1 already has height zero. Otherwise the entire cycle scheme of length l obtained from the equations C(x_i,x_{i+1}) with cyclic indices has only finitely many geometric points: every solution gives f(x_i)=λ^l f(x_i), hence x_i is either a zero or pole of f. This finiteness argument does not bound the height of f and does not add its coefficients to the system.

The bounded number of bounded-degree equations defining this finite projective cycle scheme have coefficient heights O_D(H+1). The bounded-parameter arithmetic Bézout/height estimate used in [Round XVI](integer-round-16-projective-cross-chart-intersections.md) (Krick–Pardo–Sombra) bounds the coordinates of every isolated solution by degree O_{d,D}(1) and logarithmic height O_{d,D}(H+1). One can apply it in the finitely many affine charts, choosing 1/x when needed. For a curve defined over the bounded field, one may take products of its Galois-conjugate normalized equations first to obtain rational equations of bounded degree/height: every conjugate correspondence still satisfies the same identity with rational f and λ, so even cycles mixing the conjugate factors remain finite. This justifies applying the rational version of the height bound without an uncontrolled coefficient field.

**Local multipliers.** Choose at a geometric edge (a,b) of the zero cycle any normalization branch. Choose local coordinates X'=x−a,Y'=y−b, or 1/x,1/y for a pole at infinity of the coordinate. Let m_a,m_b denote the orders of the zeros of f at a,b, between 1 and d. Write c_a,c_b for its nonzero leading local coefficients. Along the branch the equality of rational functions implies m_a·ord(X')=m_b·ord(Y') and
$$
 L_{a,b}=\lim (Y')^{m_b}/(X')^{m_a}\ne0,\qquad
                  \lambda=(c_b/c_a)L_{a,b}.
$$
We now bound L_{a,b} using C alone, not c_a,c_b. Let G(X',Y') be a bounded-degree affine equation for this curve in the indicated local charts after clearing denominators. Its coefficients have bounded absolute degrees and heights O_{d,D}(H+1) by the preceding point bound. Form
$$
 R(X',T)=\operatorname{Res}_{Y'}\big(G(X',Y'),(Y')^{m_b}-T(X')^{m_a}\big).
$$
This is not identically zero: over the generic field with X',T algebraically independent, the roots of G are algebraic over the field of X' and the fixed coefficients, and none can satisfy T=(Y')^{m_b}/(X')^{m_a}. Dominance ensures positive Y'-degree and X' not identically zero. Degrees and coefficient heights of the resultant are bounded in terms of d,D,H by the Sylvester determinant. Strip its maximal power of X' as a polynomial; evaluating the remaining polynomial at X'=0 gives a nonzero polynomial r_0(T). Along the normalization branch, T=(Y')^{m_b}/(X')^{m_a} satisfies the resultant equation and tends to L_{a,b}; dividing by X' is legitimate in its function field. Evaluation of the resulting regular relation at the branch gives r_0(L_{a,b})=0. Thus L_{a,b} has bounded degree and height O_{d,D}(H+1), by the standard height inequality for polynomial roots (over the bounded coefficient field).

Multiplying λ=(c_b/c_a)L_{a,b} along the whole zero cycle telescopes all the uncontrolled local coefficients of f:
$$
                       \lambda^l=\prod_{i=0}^{l-1} L_{a_i,a_{i+1}}.
$$
Since h(λ^l)=l h(λ), the claimed height bound follows. There is no assumption of unramified cycle branches: the ratio deliberately uses the actual zero multiplicities to equalize the local ramification orders. The same proof would allow bounded-degree algebraic f,λ with their constant fields retained; the rational formulation suffices here.

## 2. Interpolating a short-parameter relation

Fix C_0,d. Suppose a bounded-bidegree relation between two rational functions of degree ≤d is satisfied by more than L_d distinct pairs of rational parameter points (t,u), each of numerator/denominator height ≤n^{C_0}, where L_d is a sufficiently large absolute constant depending on d. The coefficients of the original relation can be arbitrarily large. For the relations used below, every chosen pair is away from poles and neither chart is constant. The relation polynomial has total degree D_0≤2d. Discard any finite vertical or horizontal factor that is excluded by these definedness assumptions; each distinct physical image value has at most d preimages per chart, and our chosen pairs use distinct values in each projection.

One geometrically irreducible component contains more than D_0² points if L_d≫D_0³. That component is defined over Q: two different Galois-conjugate components would contain all the same rational points, contrary to Bézout. Interpolate a nonzero Q-polynomial of total degree ≤D_0 vanishing at all its selected points (the original equation witnesses a nontrivial kernel). The matrix entries of the monomial evaluations have rational heights bounded by n^{O_{d,C_0}(1)} and the number of columns is bounded. A maximal linearly independent set of rows and Cramer's rule produce a nonzero kernel vector of logarithmic height O_{d,C_0}(log n), independent of the number of rows. Bézout forces this polynomial to contain the chosen component. Taking its primitive factor retains a logarithmic coefficient-height bound O_{d,C_0}(log n). For fixed degrees this last fact follows by Kronecker substitution into one variable with base exponent larger than the total degree (injective on all factor coefficient lists), then the usual factor/Mahler measure coefficient bound. Thus there is one bounded-height correspondence contained in the original relation and dominating both coordinate lines. Only existence of one such component is required, not preservation of every selected point.

Also, composing two bounded-height projective correspondences of fixed degree, both projections dominant, yields at least one such component of bounded degree and height with dominant projections. Indeed the projective fiber product over the middle line has a one-dimensional component dominating the initial line (surjectivity and finite fibers of both curve projections); the final projection must be dominant since otherwise successively all earlier coordinates would be finite. For a generic point all coordinates can be taken finite. The resultant in the middle variable is a nonzero bounded-degree polynomial containing the projected component: nonzero follows from the dimension≤1 of the fiber product (a common factor over the two independent outer variables would contradict it); discard any extraneous vertical/horizontal factors by selecting the required dominating component. Determinant coefficient bounds and the same fixed-degree factor-height estimate give height O(log n). For geometric factors one can first normalize and work in a bounded-degree coefficient field, with the factor-height argument applied over every embedding. Repeat boundedly many times. Compositions referred to below are fixed-length, not long chains with growing height.

## 3. Two product bins carrying arbitrary rational charts

Consider two true product bins p,q for an arbitrary finite set of positive rationals. For bin p let both operands of each marked pair be in a **single common** rational chart f_p(t), t a rational of height ≤n^{C_0}; likewise chart f_q in bin q, with arbitrary coefficients but nonconstant degree ≤d. If there are ≥L_d distinct actual shared operand values a such that both p/a and q/a are also marked in their respective common charts, choose one parameter per needed chart occurrence. The following three correspondences each have sufficiently many short parameter pairs:
$$
 f_p(x)f_p(y)=p,\qquad
 f_q(s)f_q(t)=q,\qquad f_p(x)=f_q(s).
$$
Each original relation holds exactly on its chosen low-height component from §2. Compose shared transition p→q, q-bin inverse product map, reverse shared transition, and p-bin inverse product map. At a generic chain each identity holds, so the resulting low-height correspondence between initial and final p-chart parameters satisfies
$$
                   f_p(x')=(p/q)f_p(x).
$$
The scaling lemma forces h(p/q)=O_{d,C_0}(\log n). This conclusion applies even if f_p or f_q is non-Möbius, or the bin forecasts have wildly different coefficients. It is not claimed if only two parameter points or too few shared physical factors exist. If the two operands have *different* charts in each bin, the analogous conclusion needs sufficiently many shared values in BOTH chart-shore transitions; one common factor shore alone cannot justify the other transition.

## 4. Actual menu-escape application

As in the direct same-chart Möbius argument, let A have n members with |AA|≤n^{2−δ}, and let Q of M distinct genuine heavy ratios satisfy |D_q|≥n^{1−e}, D_q={y∈A:qy∈A}, and pairwise relative ratio height >n^{C_1}, with C_1 the sufficiently large fixed bound from §3 for d,C_0. Such height-separated subfamilies were obtained in the [XIX transfer-height rectangles](integer-round-19-transfer-height-rectangles.md) when a large heavy transfer family is supplied. Allow an arbitrary menu of at most K nonconstant rational maps of degree≤d for EACH actual product p, with coefficients depending freely on p. Mark (x,qy) only if both operands are in ONE of these same charts for p=xqy, with input parameter heights ≤n^{C_0} (the chosen chart may vary with the true pair). Define Z(x,y) to be the number of q∈Q with y∈D_q and a marked pair at (x,qy). For each fixed distinct q,r, each p=xqy and each pair of chart indices for p and (r/q)p, there are <L_d distinct x with both marks, by §3 since the product ratio is r/q and y is determined by x,p,q. Thus
$$
 \sum_{x,y\in A} Z(x,y)(Z(x,y)-1)
 \le L_d K^2 M(M-1)|AA|.
$$
Under independent uniform x,y∈A, Jensen gives E Z≤1+sqrt(L_d) K M n^{-\delta/2}. The total possible physical transferred incidences is nΣ_q|D_q|≥M n^{2-e}. Consequently the marked fraction of the actual anchor-transfer law (uniform over all these genuine incidences) is at most
$$
             O_d\big(n^e/M + K n^{e-\delta/2}\big).
$$
Thus the same-chart per-product Möbius menu-escape estimate has a genuine extension to arbitrary fixed-degree rational charts, even when coefficients are tailored to each product. This is a joint statement over actual high-relative-height transfers, not a single rich bin prediction bound.

**Open.** We still need to force a sufficiently efficient product-dependent menu covering many transferred pairs from the additive deficit or other true inverse constraints. There is no claim that general actual sets or independent two-shore forecasts admit the required common-chart compatibility. Single-bin rational counterexamples with f and z/f allowed separately are not ruled out.
