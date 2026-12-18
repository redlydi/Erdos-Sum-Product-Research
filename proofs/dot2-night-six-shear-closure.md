# One upper shear on both sides: all slow companions in the true six-position orbit

**PROVEN.** In the actual full-rank \((b+h,b,c,c+h,c-h)\) Shifts orbit, if G contains a designated upper shear and H an upper shear plus two signed anharmonic charts, the other G chart can be **any** fixed effective \(GL_2(\mathbb Z)\) matrix. The regular contribution is \(O(D^{o(1)}TJ^5F)\). Separately, for arbitrary G pair and *any one* nonsigned H chart plus two signed, each regular physical fixed-G fibre is bounded, including sparse tables. These conclusions concern one six-position orbit, not unrestricted Shifts or its nonregular fringe.

## Fixed physical G: constant sparse offset excuses no field ambiguity

Use the [dense fixed-pair theorem](dot2-night-six-dense-fibre-wrap.md) if both table and inverse are dense. Otherwise swap shores if needed, writing \(Y_h=M_hU_h\) with \(M_h\) nonmonomial sparse circulant and its inverse dense. The physical \(h\) automorphism in the true orbit acts on the first G leg at index \(k+h\) and fixes the second at k. In the fixed k-frame it sends each G ordered array at h to its array at \(h+1\), coefficientwise. The rational circulant construction from them commutes with this automorphism, with any reflection taken once for all h. Thus \(M_{h,r}=0\) holds at the **same convolution offset** r in all h; each row is sparse with two present offsets. The [general local valuation argument](dot2-night-six-shear-H.md#local-sparse-valuation-result-for-a-general-nonsigned-h-chart) rules out a cusp of the nonsigned slot. If a positive-dimensional regular physical H fibre remained, its nonsigned coordinate would then be finite constant along a curve, and at least one signed coordinate would have a cusp. The centered equal-depth argument excludes one signed cusp alone or two on the same shore by averaging over the distinct phase frames of the active slots (the opposite shore is flat and forces both aggregates flat).

Only opposite signed cusp pairs remain. An input singleton has an output doubleton, whose hole equals its singleton index plus the fixed missing offset. An input doubleton has two single-contribution output indices, both nonzero, and one overlapping output index, the only possible cancellation. Thus a doubleton output has hole at a fixed translate of the input hole; a singleton output is impossible. The two signed cusp indices (whether holes or singletons) have **different** h-slopes, so neither of these fixed-offset hole rules can hold for all h. This excludes the remaining sparse cusp pairs before any claim about constant leading ratios in the fixed field. All physical fibres are therefore zero-dimensional at admissible regular points, and boundedness follows by the inherited fixed-degree bound.

The distinction matters: for a general nonsigned chart, positivity plus genuine cyclic conjugacy does **not** preclude a uniform single shore. For example take \(x_i=\cot^2(2^i\pi/7)\), \(0\le i<3\). They are distinct positives in the real cubic subfield of the seventh cyclotomic field, cyclically related by doubling. The chart \((X,Z)=(x/(1+x)^2,1+x)\), matrix \((1,-2;0,1)\), has forward shore \(x_i(1+x_{i+1})/(1+x_i)^2=1/4\) by the double-angle cotangent formula. The other shore is not asserted uniform, and this is not a full pair of G/H configurations. The fixed-offset argument avoids this obstruction.

## Single-fast arc with generic finite slow companion

Assume a regular component whose G projection is dominant for fixed numerical names. Take its generic arc with the first G (upper shear) approaching the chosen HOM cusp, and the second G companion B staying at a generic finite point of its ordered bin. Lift after finite ramification and compactification; the initial arc may be perturbed above any required order to stay on the dominant open. The primary tropical test is independent of the effective B chart. The [single-fast certificate](../research/check_dot2_shear_fast_only.py) gives, after normalizing the first H relative rotation, exactly 144 oriented configurations at feasible vertices. All of them have one reflected H upper-shear cusp at the same rate as the fast G (normalized rate 1), with the other H legs C,E finite. The same test also excludes any feasible tangent away from this vertex.

For completeness a tropical cell is cut out by weak linear inequalities and the chosen term ties in the nonnegative three-rate orthant. The singleton G minima in both shores identify all H minimizing indices and depth differences as in [the previous shear argument](dot2-night-six-shear-H.md). For each choice of common H minima K the three necessary equations are \(Ew=\mathbf1\). Extend an independent row basis of E by term-comparison or coordinate-axis equations to obtain all potential vertices, checked by integer Cramer and all nine correlations (at least two minima in each). Every nonempty feasible cell has a vertex since the nonnegative orthant has no line. At the sole possible vertex the H shear has strict displayed minimum at 0 in both shores, so near it K is fixed. E's column for the shear is \(\mathbf1\), the two other columns are signed rotated \((2,-1,-1)\), and a feasible tangent away from the vertex would have first component zero and other components equal positive (their columns must be opposite). The script checks that the primary/secondary lexicographic test has at least one forbidden singleton for this direction in each of the 144 configurations. Thus no other point of any feasible cell exists. These tests are over the valuations only; the step below uses actual leading coefficients.

## Three leading comparisons and a pole obstruction

Use positive raw fast names \(P=\prod x,Q=\prod(1+x)\), and \(P',Q'\) for the H shear. Denote the two raw local pole units by \(u,u'\); leading units need not be real. Raw fast orders at indices \(0,1,2\) have units of \(x\) as \((u/z,-Pz/u,-1+Qz/u)\), where the third entry denotes its expansion through the first nonconstant term. With the convention of the earlier shear proof the leading triples are
\[
  Y_G=(u^2,-PQ/u^2,-Q),\quad U_G=(Qu,-P,-Q/u),
\qquad
  Y_H=(Q'u',-Q'/u',-P'),\quad U_H=(u'^2,-Q',-P'Q'/u'^2).
\]
Write s for \(-h\) modulo 3. In the cross-correlation with relative \(r=h\), the primary binomial is at \(k_Y=k_U=s\); for \(r=h-1\) it is at \(k_Y=s,k_U=s+1\). Multiplying over all s cancels the three finite legs' products between shores (they always have \(\prod Y=\prod U\)). Hence
\[
 \theta=(u/u')Q'/Q,\quad \theta^3=1,\quad
 ((u/u')^2 P'/P)^3=1.
\]
Write \(t=Q/Q'>0\); positivity of both name pairs gives \(P'/P=1/t^2,\ u/u'=\theta t\), and the second binomial normalization is \(\theta^2\).

For effective finite coordinates \(Z,W=X/Z\), these binomials yield projectively
\[
 Z_C[-s]\sim\theta^{-s}Z_B[s]Z_E[s],\qquad
 W_C[-s]\sim\theta^{-2s}W_B[s]W_E[s-1].
\]
The projective scalar for each array is common for the three s. To check the second, \(Y_i=(\prod Z)W_i/Z_{i-1}\), \(U_i=(\prod Z)W_i/Z_{i+1}\), and at \(r=h-1\) the compared indexed Z factors cancel exactly between the two binomial terms. At \(r=h+1\) both shores instead have two leading points \(k=s,s-1\). Put
\[
 \alpha_s=Z_B[s+1]^3/\prod Z_B,\quad
 \beta_s=Z_E[s]^3/\prod Z_E,\quad
 \zeta_s=W_E[s+1]^3/\prod W_E.
\]
All three products in s are 1. Dividing by the finite Y product at \(k=s-1\) and using the two projective identities, the finite factors for \((Y_s,Y_{s-1},U_s,U_{s-1})\) are \((\theta\alpha_s\zeta_s/\beta_s,1,\theta^2\zeta_s,\theta\alpha_s)\), while the matching fast coefficients after dividing their second coefficient are \(((u/u')^2/Q,1,u/u',1/((u/u')Q'))\). Thus the four-term equality becomes
\[
 \alpha_s(1-t^2\zeta_s/\beta_s)=Q(1-t\zeta_s).
\]
The normalization was also checked in symbolic Laurent arithmetic modulo \(\theta^3=1\) for all three s. Multiplying gives the necessary identity
\[
 \prod_s(1-t^2\zeta_s/\beta_s)=Q^3\prod_s(1-t\zeta_s).
\]

At the divisorial residue where B remains generic, E either stays constant or varies. If it varies, this last equality is an identity on E's irreducible ordered raw bin (dominant image of the nonconstant residue). Choose the named HOM cusp of its signed chart with effective Z orders \(\sigma(-1,0,1)\) and W orders \(\sigma(0,1,-1)\), \(\sigma=\pm1\), in the corresponding raw index order. This cusp is available on the irreducible bin: a signed anharmonic change permutes \(\infty,0,-1\), with simultaneous inversion supplying \(\sigma\). Then \(\zeta/\beta\) has orders \(3\sigma(2,-1,-1)\); the left-hand product has pole order exactly 6 in both signs and no zero-order factor. The right-hand product has pole order at most 3 since \(\zeta\) has orders \(3\sigma(1,-1,0)\). Contradiction.

If E is constant, every \(\alpha_s\) is nonconstant at the generic B (its effective \(Z_B\) is a nonconstant rational monomial on its raw bin, by the nonzero second row of its unimodular matrix, and its product is fixed by B's name). Each affine equality therefore forces both coefficients to vanish, whence \(t\zeta_s=1,\ t^2\zeta_s/\beta_s=1\) for all s. Products and \(t>0\) give \(t=\beta_s=\zeta_s=1\). Then \(|Z_E[i]|\) and \(|W_E[i]|\) are separately constant, so invertibility of its integer chart forces \(|x_i|\) and \(|1+x_i|\) separately constant. This is impossible by \(|1+x_i|\le1+|x_i|\) and the raw-name inequality \(Q_E^{1/3}>1+P_E^{1/3}\) for the genuine distinct positive triple (AM–GM on its single and pair elementary symmetric sums). This also covers a finite complex residue. Irreducibility and existence of named cusp orientations are those proved in [the standard-direct six-slot analysis](dot2-night-six-standard-direct-nominal.md#1-orientation-conventions-and-the-pair-kernel).

Thus G dominance is excluded for arbitrary slow B, and the bounded degree inventory gives \(O(F)\) physical G choices per fixed named tuple with bounded fixed-G regular H fibre, proving the claimed \(O(D^{o(1)}TJ^5F)\). A separate [parametric interval check](../research/check_dot2_shear_hex.py) confirms that the six primitive slow second rows left over from the previous *two-cusp* test leave exactly the twelve signed charts as valuation survivors with that two-cusp rate. It does not by itself address the surviving coefficients; the single-fast proof here does. No general Lean certificate.
