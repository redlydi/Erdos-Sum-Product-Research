# The small opposite-determinant hat \(g=3\) in regular Shifts

**PROVEN.** The one-term regular six-position Shifts bound \(O(D^{o(1)}TJ^5F)\) in the [opposite-determinant family](dot2-night-opposite-det-hat-shifts.md) also holds for \(g=3\) (and reflection \(g=-1\)). The other G is arbitrary effective \(GL_2(\mathbb Z)\); designated H is arbitrary nonsigned effective \(GL_2(\mathbb Z)\), other two H signed. This concerns the reduced regular orbit, not extraction or unrestricted AC.

## The exact census and active branch

For fast \(g=3\) the Y/U order arrays are \((-2,0,2)\) and \((-1,-2,3)\). Disable the common excess variable and enumerate exactly as in the hat certificate. The [small-parameter checker](../research/check_dot2_hat_g3.py) gives zero-signed mask words, up to cyclic relative-phase rotation,
\[
 04/04/04,\quad 034/04/04,\quad034/13/04,\quad0134/04/034,\quad
 03/14/04,\quad04/34/13,\quad013/04/34.
\]
If one signed rate is positive then both are, and the designated H also cusps. There are four words for each of the two opposite-sign Y/Y cases, and five for each of the opposite-shore positive/positive cases (no U/U cases). The exact checker verifies the required binomials in every word. For Y/Y the 04 and 23 comparisons give two independent cyclic ratios in \(W_B=X_B/Z_B\) of the finite generic slow B, the 13 and 24 (or 05 for the other signs) give two independent ratios in \(X_B\). For the mixed shores 14 and 03 give two independent \(Z_B\) ratios and 04 and 23 two \(W_B\) ratios. These independence calculations use term indices: 04 or 23 compares \(W_i/W_{i+1}\) for its indicated \(i\); 13,24,05 compare \(X_{i+1}/X_i\); 03,14 compare \(Z_{i+1}/Z_{i-1}\), with cyclic indices. In each pair the indicated indices differ. Because \(B\) has effective unimodular rows, each selected pair of character rows is independent. As in the [three-pole rank obstruction](dot2-night-arbitrary-h-triangular-g.md), their four cyclic characters have rank four on the generic ordered B, while leading binomials express them as constants times Laurent monomials in three H pole units (fast unit fixed). Impossible. All coefficients are nonzero leading units at their designated places.

For zero-signed words 034/04/04, 034/13/04, 0134/04/034, the designated cusp has equal X and Z order triples, contradicting unimodularity. For 013/04/34 the exact rays give, in unscaled integral coordinates,
\[
 x=A,\quad y=0,\quad z=A+2v,\quad t=-v,\qquad A=a/b>0,\quad v\ge0.
\]
Thus \(\det=-Av=\pm1\), with \(A,v\) integers, and \(A=v=1\). Its X and Z triples are \((1,0,-1)\) and \((3,-1,-2)\). The other three zero-signed words are excluded by the leading coefficients below, without an extra determinant hypothesis.

## Finite signed companions: elementary and cubic residue exclusions

Continue with \(W=X/Z\), \(Y_i=X_iZ_{i+1}\), \(U_i=X_iZ_{i-1}\) and all indices modulo three. Let \(s=-h,q=r-h\); at \(k=s\) the phases for fast G, slow B, designated H, signed C,E are \(0,s,q,q-s,q+s\), and all advance by the same amount if \(k\) advances. In a binomial, multiplying over \(s\) cancels variable cyclic products on all finite legs except their fixed numerical names, so the common fast/designated leading-coefficient ratios of the comparison are constants. Write \(\asymp_{\rm id}\) for equality up to nonzero **constant** factors which may depend on the indicated cyclic index, not on the generic variable of B. Projective cyclic ratios can be integrated to such identities by the fixed products of the relevant arrays; their scalar has fixed cube and is therefore constant along an irreducible locus. This notation is not an asymptotic approximation.

* **04/04/04:** Hold \(s\) fixed and multiply this binomial over \(q\). On H,C,E all three phases occur and the \(W_i/W_{i+1}\) ratios telescope, forcing \((W_B(s)/W_B(s+1))^3\) to be constant as \(s\) changes along the generic bin. The ratio is nonconstant: an identical constant ratio of conjugate raw Laurent values, on the full \(S_3\) ordered bin, would force each Laurent value constant (take their fixed product). This is impossible for a nonzero row of an invertible chart. The argument permits finite H as well.
* **03/14/04:** Compare the same-index binomials at \(q=0,s+1\) and \(q=1,s\). B,C phases agree and only consecutive E ratios remain; see the [equal-modulus obstruction](dot2-night-opposite-det-hat-shifts.md#the-two-leading-coefficient-obstructions), which uses only signed \(E\)'s positive numerical names, not realness of its finite residue.
* **04/34/13:** Those three binomials in order give
  \[
  W_C[-s]\asymp_{\rm id} W_B[s+1]W_E[s+1],\quad
  U_C[1-s]\asymp_{\rm id} U_B[s+1]U_E[s+2],\quad
  X_C[-s]\asymp_{\rm id} X_B[s]X_E[s+2].
  \]
  Substitute \(U_C[1-s]=X_C[1-s]X_C[-s]/W_C[-s]\) in the middle identity, using the other two. \(E\) cancels since \(U_i=X_i Z_{i-1}\). Multiplying by the fixed \(\prod X_B\) gives
  \(X_B[s+1]^3\asymp_{\rm id} Z_B[s+1]/Z_B[s]\).
  The raw transposition fixing \(s+1\) and swapping \(s,s-1\) contradicts this (otherwise \(Z_B[s]=Z_B[s-1]\) identically, impossible for a nontrivial Laurent row).
* **013/04/34:** With the forced raw X/Z triples above, \(U_H(2)/U_H(0)\) has raw order \(-1\); the last same-shore binomial therefore fixes the H pole unit to a constant after the fast one is fixed. It follows that all three coefficients of the first trinomial are constant up to their common scalar. The second and third binomials give
  \[
       W_C[1-s]\asymp_{\rm id}W_B[s+1]W_E[s+2],\qquad
       U_C[2-s]\asymp_{\rm id}U_B[s+1]U_E[s].
  \]
  In the first trinomial substitute \(Z_C[i+1]\asymp_{\rm id} W_C[i]/U_C[i]\) (the actual identity includes the fixed \(Z_C\)-product), use the last two displayed identities and \(U_i=X_iZ_{i-1}\), then divide by the nonzero U term. This gives
  \[
   1=A_s\left(\frac{W_B[s-1]Z_B[s+1]}{X_E[s-1]}\right)^3
       +B_s\left(\frac{X_B[s+1]}{W_B[s]}\right)^3,\qquad A_s,B_s\in\mathbb C^\times
  \]
  with constants in the above sense. The first factors' product over \(s\) is nonzero constant by the fixed names. Thus the product of \((1-B_s f_s^3)\) is a nonzero constant with \(f_s=X_B[s+1]/W_B[s]\).
  Each \(f_s\) is nonconstant (transposition fixing \(s\) while swapping the other two in the \(X_B\)-factor). On the compact normalized ordered B curve, at each raw cusp every Laurent monomial of order zero has a **real** finite nonzero value: all raw \(x_i,1+x_i\) leading units are real named monomials times powers of the common pole unit, and that unit cancels at order zero. The only possible Laurent poles are raw cusps. Take a nonreal cube root of \(1/B_s\). The nonconstant meromorphic \(f_s\) on this compact irreducible curve attains it and does so at an interior point, so one factor of the nonzero constant vanishes while none has a pole. Contradiction.

The last step is reusable: in a real-named positive ordered raw bin, if \(\prod_i(1-\lambda_i f_i^d)\) is constant nonzero for Laurent monomials in the raw units, \(d\ge3\), \(\lambda_i\ne0\), then all these monomials are constant. The same choice of a nonreal root avoids every raw cusp.

These exclusions preclude dominant G projection. The same independently established fixed-physical-G regular fibre theorem and bounded-degree grid count yield the nominal one-term bound. The exact cone checker is finite validation of mask possibilities, not a Lean formalization of dominance or coefficient exclusions.
