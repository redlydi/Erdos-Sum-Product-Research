# Exact extension of the four-slot monomial atlas

Use the three known determinants of the rank-two, no-coloop, counterrotation circuit from the [Night 1 proof](dot2-night-four-slot-circuit.md). The first leg is physically positive, the bins have the stated ordered irreducible cusp charts, and valid tuples have the true minimality hypothesis. For the other two effective matrices \(M,N\in GL_2(\mathbb Z)\) use raw H/O/M order vectors
\[
 v_H=(-1,-1),\quad v_O=(1,0),\quad v_M=(0,1).
\]
**PROVEN.** The enhanced predicate below independently passes 10,708 of the 10,816 ordered matrix pairs with entries in \([-2,2]\), allowing interchange of the variable slots. It gives \(O(F)\) per fixed known name in those cases. The remaining 108 pairs have both matrices among the 12 anharmonic signed charts. In those charts the exceptional-name catalogue gives the nominal **aggregate** four-slot bound, not a uniform per-name \(O(F)\) guarantee.

## Exact leading coefficients, not merely unique minima

Index the six determinant terms by \((i,j)\), \(i\ne j\), for the first product row \(i\) and second product row \(j\), with signs \(+,-,-,+,+,-\) in order \((0,1),(0,2),(1,0),(1,2),(2,0),(2,1)\). For the primary ordered cusp H/O/M let \(a_{ij}=M_1v_i+M_2v_j\). With a finite third leg, unique minimum excludes the cusp. If there are precisely two tied terms \(k,h\), let \(\kappa_k,\kappa_h\) be their products of primary cusp coefficients, substituting H:\((1,1)\), O:\((-P,1)\), M:\((-1,Q)\) in the two monomial factors. After multiplying the three rotated leading equations, all first and finite leg factors cancel, so
\[
 \left(\frac{-\operatorname{sgn}(k)\kappa_k}{\operatorname{sgn}(h)\kappa_h}\right)^3=1.
\]
Thus a real ratio forced different from 1 by \(P>0,\ Q>P,\ Q>1\) excludes that unmatched cusp. Only inequalities in this cone were used by the finite test.

At a paired cusp with permutation \(w\) of the raw valuations of the third bin and ratio \(\lambda>0\) of pole orders, let \(b_{ij,l}=N_1 w_{i-2l}+N_2 w_{j-2l}\); reindex so the primary bin is held in raw order. The six orders are \(a_{ij}+\lambda b_{ij,l}\). If any of the three rotations has a unique minimum, exclude. For each rotation \(l\) with exactly two tied minima \((i,j),(i',j')\), the leading equation forces a character of the first physical triple times a power of the same Laurent leading ratio to be constant. Put
\[
 d=b_{ij,l}-b_{i'j',l},\qquad
 e=(\mathbf e_{i-l}-\mathbf e_{i'-l},\ \mathbf e_{j-l}-\mathbf e_{j'-l}).
\]
If one such \(d=0\) with \(e\ne0\), or two give \(d'e-de'\ne0\), elimination gives a nonconstant character of the first leg equal to a specified constant depending only on the bin names and cusp orders. This holds regardless of complex phases: rescale a local uniformizer to normalize the first pole coefficient, then eliminate the other leading coefficient with integer powers. A monomial in raw \(x_i,1+x_i\) is constant only when each of its two exponent lists is constant, since orders at all six permutations of H/O/M give \(-g_H-h_H+g_O+h_M=0\). Swap O,M to get \(g_i-h_i\) constant, then the original tests force each list constant. The exponents in \(e,d'e-de'\) each sum to zero, and an invertible first monomial chart preserves nontriviality. The resulting bounded-degree divisor excludes all but \(O(1)\) first tuples. Vertical components through physical tuples and the exceptional-index count are handled by the same positive-permutation test as before. Interchanging the two variable slots is legitimate by changing counterrotation parameter \(l\mapsto-l\).

The exact computation evaluates the minimum sets on positive rational breakpoints of these six affine functions and one rational sample from every complementary interval. It uses no numerical minimization and accepts an orientation only if the unmatched test and every paired permutation/ratio test pass. Counts, in order: unique-minimum-only 7,216; after interchange 9,376; adding just matched binomial cancellations 7,660 in the original orientation and 9,844 either; adding unmatched coefficients 10,156 in the original orientation and 10,708 either. Two independent exact computations agreed.

## Treatment of the 108 residual pairs

The matrices appearing in residual pairs are the six effective \((z,1+z)\) maps up to row-constant signs, and their simultaneous inverses, for
\[
 z=x,\quad -1-x,\quad 1/x,\quad -1-1/x,\quad -x/(1+x),\quad -1/(1+x).
\]
The only residual sign pairs are the 36 direct/direct and the two orders of the 36 direct/inverse pairs. For all-anharmonic triples choose a global projective permutation of the columns, divided rowwise by the appropriate common column, so the first effective raw \(z\) lies in \((0,\infty)\) if useful. If \(z< -1\), swap through \(z'=-1-z\); if \(-1<z<0\), \([1,U,V]\mapsto[V,U,1]\) and divide by \(V\), giving \(z'=-z/(1+z)\) on each raw slot. This retains the direct/inverse type, up to global signs. More generally the signed bin names satisfy \(K=Q-P-1\ne0\) and \(I=PQ/K^3>0\): in the middle interval \(P<0<Q\) and \(|P|+Q<1\), since the mixed terms in \(\prod_i(|z_i|+(1-|z_i|))=1\) are positive. The constant/sign conditions in the prior swapped standard proof are used only to ensure certain two-term cusp coefficients are not identities. In the middle interval they may vanish at individual first legs, but are still nonidentically zero by the just-proved character lemma; remove their bounded zero divisors. The signed \(I\) catalogue, tangent-difference minors, and exceptional-name equations are algebraic; \(Q-P\ne1\) is the requisite nonzero factor. The same applies to the mixed coefficient catalogue, swapping both columns to pin the other signed name. This bounds the residual aggregate as in the [Night 1 bookkeeping](dot2-night-four-slot-circuit.md). If any one of the three known matrices is outside the twelve, choose it as part of the variable pair and use the exact passing predicate. This is coverage of the specific finite **effective** matrix box; original matrices in the box need not yield effective matrices in it after solving the missing slot.
