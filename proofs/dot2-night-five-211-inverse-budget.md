# Five-position rank-two 2+1+1 with an inverse-anharmonic singleton

**PROVEN.** Suppose a genuine minimal five-position Shifts packet has rank-two inherited rotations on the four known slots of type \(2+1+1\): two locked slots \(H\), and two different singleton characters \(A,B\). If at least one of the singleton effective charts is inverse anharmonic, the nominal \(O(D^{o(1)}\max(J,\sqrt{JTF})^5)\) budget holds for every admissible fixed choice of remaining charts from a fixed finite \(GL_2(\mathbf Z)\) menu, with no numerical-name genericity assumption. The other \(2+1+1\) chart patterns remain open in general. The independent-mask \(2+2\) type was closed [separately](dot2-night-five-locked-pairs-budget.md).

## The universal aggregate incidence

Fix numerical bin names of the two singletons \(A,B\), not the names of the locked pair. The three inherited tests against the free locked-group aggregate \(w=[Y:U]\in\mathbb P^5\) can be straightened to
\[
 D_Y(A,B)Y=D_U(A,B)U,\qquad
 (D_y)_{j,k}=y_A[k+j] y_B[k-j],\quad \prod_iY_i=\prod_iU_i.
\]
Use the prescribed \(Y_i=X_iZ_{i+1},U_i=X_iZ_{i-1}\), raw effective charts and \(\mathbf F_3\) indices. Every permutation of these three indices has the form \(k\mapsto\pm k+c\), hence
\[
 \det D_y=\pm\left((\prod_i y_A[i])\sum_i y_B[i]^3-
                           (\prod_i y_B[i])\sum_i y_A[i]^3\right),
\]
with a fixed order-dependent overall sign. This identity is geometric, not an assertion of extra rotations on an actual packet.

Any incidence component whose projection to the two singleton bin curves is **proper** gives \(O(F)\) singleton pairs, by bounded-degree curve/grid counting on their product. Distinct singleton characters span the rank-two actual rotation image (if the actual rank is one, the old field count applies immediately). Once the singleton indices and the pattern are chosen, both locked indices cost only \(D^{o(1)}\) by their prescribed field lines. Thus these vertical components can be discarded at the nominal cost without analyzing their possibly high-dimensional aggregate fibres.

## Smooth generic cubic and generically finite aggregate projection

Make \(A\) the inverse-anharmonic singleton. At its forward raw cusp the effective \(Y_A\) has a pole of order two in exactly one coordinate, while every entry of \(U_A\) has a nonzero finite limit. Write \(s\) for the cusp parameter. Then \(s^2 D_Y\) tends to an invertible monomial matrix generically on \(E_B\). Meanwhile \(D_U\) tends to \(E[j,k]=b[k+j]U_B[k-j]\) with every \(b_i\ne0\). Its entries and all two-by-two minors are nonzero generically: the two terms in a minor use *different* multisets of \(U_B\)-indices (equal multisets would force a repeated row or column), so their ratio includes a nonconstant balanced character. The determinant is nonzero generically too. Indeed \(\kappa(U_B)=\sum U_B[i]^3/\prod U_B[i]\) is nonconstant: for a nonsigned chart at least one cusp parity gives singleton minimum in \(U_B\) (the two shores cannot both have doubletons, and reflection interchanges them), yielding a pole in the normalized sum. For signed inverse it is again a singleton-pole test; for signed direct write \(\kappa=K^3/(PQ)-3K\sigma_2/(PQ)+3\) on the cubic with sum \(K\ne0\) and product \(PQ\ne0\); the second symmetric sum \(\sigma_2\) cannot be constant along a varying ordered triple. These arguments hold on the entire irreducible raw \(B\) bin for its actual admissible name.

Therefore \(M=D_Y^{-1}D_U=s^2(M_0+O(s))\), with \(M_0\) invertible and all its entries and complementary minors nonzero. The generic aggregate fibre over \(A,B\) is the plane cubic
\[
 \prod U=s^6\prod((M/s^2)U).
\]
It is smooth generically: the special fibre is the coordinate triangle; the smoothing polynomial is nonzero at all three ordinary nodes (each column of \(M_0\) has all entries nonzero). In local coordinates \(x,y\) at such a node, a singular section would from the two partial derivatives have \(x,y=O(s^6)\), incompatible with \(xy=s^6\) times a unit. Over any ramified local extension the valuation comparison is identical. Elsewhere the special triangle is smooth, so there is no limiting singular section. Thus the fibre is geometrically irreducible on an open subset. There is only one incidence component dominating the singleton-pair base.

For the projection of that component to \(w\)-space, a tangent in the kernel would fix the projective \(U\), hence after a local normalization fix its representative \(U\). At a generic point with \(U\) approaching a general point of the triangle edge \(U_0=0\) (lift by the implicit function theorem, since \(\partial(\prod U)/\partial U_0\ne0\)), the two base derivative columns of \(Y=M U\), treating \(U\) fixed, have leading terms
\[
 2s M_0U,\qquad s^2(\partial_BM_0)U.
\]
They are independent generically on the edge. Otherwise the restriction of \(M_0^{-1}\partial_B M_0\) to \(\operatorname{span}(e_1,e_2)\) would send every vector to its own line, hence be scalar there. But every row of \(M_0\) has entries in columns \(1,2\) with ratio a nonzero constant times \(U_B[r]/U_B[r']\), \(r\ne r'\): the leading inverse of \(D_Y\) just row-permutes and row-scales \(E\). This ratio is nonconstant by the raw cusp character test. In characteristic zero its derivative does not vanish identically, contradiction. Thus the dominant incidence component of dimension three projects generically finitely to aggregate space.

## Exceptional aggregate and its numerical name catalogue

On this dominant component the exceptional aggregate values with positive-dimensional singleton-pair fibre lie on a bounded-degree curve or finite set: their preimage is a proper subset of the dimension-three component, and the contributing fibres have dimension at least one. All other aggregate values give a bounded number of singleton pairs. Fix the two original singleton names \(A,B\) and the first locked name \(H_1\). On that exceptional aggregate curve, the [aggregate recovery and positive-permutation cut](dot2-night-five-locked-pairs-budget.md) gives only boundedly many second locked numerical names with a positive-dimensional valid fibre: recover projective aggregate coordinates from \(Y,U\), divide by the first leg, invert the partner chart, and test the three-point determinant on the aggregate curve times the first locked bin. At fixed valid aggregate the determinant is nonidentically zero by positive-permutation and actual proper-subset minimality. The variable partner's raw triples and bin name are finitely reconstructed from their projective values. Exceptional catalogue membership is a bounded-complexity truth test before specialization, using a fixed number of distinct witnesses for the relevant bounded-degree fibre cap.

Each locked group costs \(FD^{o(1)}\) by first index and its precise cubic field; on good aggregate values finish the singletons in boundedly many ways. For exceptional aggregate values but noncatalogued names the group itself has boundedly many valid locked tuples with that aggregate in the exceptional curve; choose one singleton in \(F\) ways and recover the other at subpower cost because its character is in the span of that singleton and the locked group. A catalogue of one lost known numerical name costs \(O(TJ^3)\) original block tuples and uses the old \(F^2\) rank-two count; the final missing-bin factor \(T\) is separate. Together the cost is \(D^{o(1)}(TJ^4F+T^2J^3F^2)\), as claimed. This does not control \(2+1+1\) menus with neither singleton inverse-anharmonic, and does not settle packet packing at all moments.
