# A full-name bound for reciprocal and mixed signed G in regular Shifts

**PROVEN.** In the actual regular \((b+h,b,c,c+h,c-h)\) orbit, let both G charts be signed anharmonic, with at least one reciprocal (up to independent raw anharmonic reparametrization). The H charts consist of one arbitrary designated nonsigned chart and two signed charts. The contribution obeys the two-term nominal
\[
 O(D^{o(1)}(TJ^5F+T^2J^4F^2)).
\]
The direct class is raw \((x,1+x)\), up to a raw anharmonic map and rescaling; the other class is obtained by simultaneous reciprocation. The result is not the previous one-term bound for a nonsigned G, does not claim the both-direct case, and does not infer general AC.

## Constrained double-fast boundary

Write A for the designated nonsigned H, C/E for the two signed H, with G phases \(k+h,k\) and H phases \(k+r,k+r+h,k+r-h\). If necessary exchange the G roles by \(h'=-h,k'=k+h\), adjusting \(r\) and exchanging C/E. For a hypothetical component dominating the G projection, lift the two raw G cusps at rates \(1,2\), the first Y-active, the second U-active, with common normalized holes zero and fast pole units fixed to 1. This is possible by dominance on the independently parameterized ordered G bins, not by freely varying a non-dominant physical component. Both possible G sign patterns in this normalization are \((-,-)\) and \((+,-)\). Normalize the C hole to zero when active and test **all three relative E hole rotations**, including when C is finite.

The [exact primary checker](../research/check_dot2_both_signed_primary.py) uses seven homogeneous coordinates: fast scale, four designated H order coordinates in each orthant, and two signed H rates. Requiring two minima in each of the nine rows gives the finite exact cone/face tests from the earlier chart arguments. Each relevant face projects to at most two nonzero primitive oriented rays in the four designated H order coordinates. A single projected ray allows integral unimodular orders only if its primitive matrix determinant is \(\pm1\), in which case every survivor in this test is a signed chart. For two independent projected rays \(a,b\), let \(D_0\) be the gcd of their two-by-two minors. Integral coordinates anywhere on their positive span must be \((ia+jb)/D_0\), \(i,j\) positive integers, by Cramer's rule with the minors and Bézout. The three terms of the determinant quadratic have one weak sign in each tested case. If the mixed coefficient \(Q\ne0\), both \(i,j\) are at most \(D_0^2/|Q|\); otherwise the two endpoint coefficients are both nonzero, giving individual square-root bounds, or the determinant is identically zero. This finite exact search leaves no nonsigned unimodular orders. Collinear projection reduces to the single primitive case. Thus designated A is finite at this boundary. In particular its orders vanish; its actual residue values are not automatically constant.

The checker prints all actual finite-A masks and signed orientations. For \((-,-)\) they are three masks with both signed H cuspidal and coincident centered holes; for \((+,-)\) they are two both-cuspidal masks with coincident holes and the two sole-positive-Y-cusp patterns (C or E active). The latter are each repeated with the same centered equations under the allowed relative hole rotations. Distinct slots may have different Puiseux rates; the coefficient calculation just below uses each pole unit as an independent nonzero variable.

## Leading coefficients recover one entire numerical name

In raw HOM order \([\infty,0,-1]\) the leading basic triples are \(x=(u,-P/u,-1)\), \(1+x=(u,1,Q/u)\) for pole unit \(u\) and named raw products \(P,Q\); rotate to make the spike at index 0 and invert both triples in the reciprocal case. These formulas follow by keeping the two raw products fixed. Real raw signs may change under an anharmonic coordinate; named values are nonzero. We use centered effective finite triples (\(\prod X=\prod Z=1\) after choosing a cube root of each named product); their respective constant multipliers cancel across each correlation. [The exact exponent and resultant verifier](../research/check_dot2_signed_name_charge.py) computes the leading monomials using the actual cyclic phases and \(Y_j=X_jZ_{j+1}, U_j=X_jZ_{j-1}\), assigning opposite signs to the two shores in each zero sum. A row reduction of Laurent **exponent vectors** for binomials is an exact multiplicative consequence up to bounded roots after clearing denominators. Only absolute values are used where explicitly needed below.

For all five both-cuspidal masks the centered X/Z arrays of the finite designated A are determined up to finitely many choices by the other named products. The binomial exponent matrix fixes the four independent centered A coordinates, even when a shared signed pole-unit ratio remains undetermined. Inverting the effective \(GL_2\) change gives projective triples of raw \(x\) and \(1+x\). Their raw scales follow uniquely from \(1+x_i\) minus \(x_i\) equal to 1: the linear system has rank two because the triples cannot be proportional (otherwise all raw entries equal). The original positive distinct named bin precludes an all-equal complex residue: \(|1+x|\le1+|x|\) conflicts with the original strict inequality \(Q^{1/3}>1+P^{1/3}\) in that situation. Any independent anharmonic change of coordinates is inverted at the end. Hence the full numerical A name is recovered.

For each one-active pattern the six binomials leave three free centered variables. In C-only write \(B,D_1,E_1\) for the cubes of \(Z_A[1],X_E[1],Z_E[1]\). The binomials additionally fix \(X_E[0]X_E[1]^2\) and \(Z_E[0]Z_E[1]^2\) up to bounded choices from other names. For E-only take \(B,D_1,E_1\) the cubes of \(Z_C[1],X_A[1],Z_A[1]\); the analogous two fixed relations now recover A once \(D_1,E_1\) are fixed. In both cases the three trinomials reduce to
\[
  aBD_1+bBD_1/E_1=1,\quad c B/E_1+e B/D_1=1,\quad
  gBE_1+j BE_1/D_1=1
\]
with all coefficients nonzero and depending only on the two G names and the active cusp names, up to bounded roots and signs. The verifier checks the six full Laurent exponent rows of these coefficients. In particular with absolute logarithms \(P,Q\) for the first G raw names, \(p,q\) for the second, and \(R,S\) for the active cusp, the six coefficient absolute logs in order \((a,b,c,e,g,j)\) are
\[
 (-2R+S+P-Q,\ -2R+p+q,\ Q,\ -R+S+P+Q+p-2q,\ -S+2P-Q-2p+q,\ -R-S+2P).
\]

By equating the first two reciprocals of \(B\), solve
\(E_1(aD_1^2-e)=cD_1-bD_1^2\).
At a singular denominator \(D_1\) belongs to a fixed finite set and \((gD_1+j)E_1^2=cD_1+eE_1\) is a nonzero polynomial in \(E_1\). Away from this, substitution into that last equation yields \(D_1^2\) times a cubic, with coefficients
\[
 -a^2c+b^2g,\qquad
 abe+b^2j-2bcg,\qquad
 ace-2bcj+c^2g,\qquad
 -be^2+c^2j.
\]
Unless it vanishes identically, \(D_1,E_1\) have finitely many choices and the two centered relations recover the relevant finite slot's full projective X/Z and hence its name. In the identically-zero case the ends require \(g=a^2c/b^2,\ j=be^2/c^2\); taking absolute logarithms gives \(3(q-S)=0,\ 3(q+R-p-S)=0\), respectively. Hence the active cusp name's two absolute coordinates equal the specified second G raw name, which fixes the original positive name up to bounded choices after undoing the raw changes. This charges one name instead of the finite one.

Thus every potential dominant named fibre has a bounded full-name catalogue, a necessary condition on the **original overall names**. The previously established bound on each physical regular fixed-G fibre applies with designated nonsigned H. The proper projection case costs \(O(F)\) physical G pairs per name tuple by the fixed-degree grid estimate. The bounded full-name catalogue permits the same lost-name accounting \(O(TJ^4)\) and worst fixed-name \(O(F^2D^{o(1)})\) as in [the earlier named-bound proof](dot2-night-six-standard-direct-nominal.md), preserving truth of catalogue tests under the same-name coherent specialization rather than relocating numerical identities to another input. This yields exactly the stated two terms after the separate missing-bin factor. We claim no one-term bound in these sign classes.
