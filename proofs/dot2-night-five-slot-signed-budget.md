# Five-position Shifts: the full signed anharmonic menu

**PROVEN.** The [direct budget theorem](dot2-night-five-slot-direct-budget.md) holds also for the full twelve-chart signed anharmonic menu, with \((z,1+z)^\sigma\) in each slot after row-independent signs, and independent \(\sigma\in\{1,-1\}\). The original true packet, single full-support character relation, and minimality assumptions are unchanged. The good/bad per-name counts remain \(O(F)\)/\(O(F^2)\), with \(O(J^3)\) bad name choices. The estimate \(O(D^{o(1)}\max(J,\sqrt{JTF})^5)\) follows exactly as before. This is still a genuine five-position subcase, not arbitrary effective \(GL_2\) menus and not full Shifts.

## Leading orders and two-cusp catalogue

Write \(Y_i^\sigma,U_i^\sigma\) for the products of effective columns. A forward (H/O/M) cusp has its dominant terms in the \(Y\) shore, and a reverse (H/M/O) cusp in the \(U\) shore. In the direct case the acting shore has two leading terms at pole order one. In the inverse case it has a singleton at pole order two, the former zero of the direct leading triple (raw \(z_O(1+z_M)\sim-PQ u^2\)); the other shore has a nonzero finite triple of reciprocals. Row-independent normalizations of either shore may be absorbed into the one leading scalar.

At a solitary cusp with singleton support one highest term is impossible. Otherwise use the direct proof's cyclic product over the other finite rotations. The relevant fixed physical triple, or its reciprocal, has same-sign entries in each shore, and constant entries would contradict the strictly monotone cyclic-map test. At a same-polarization pair of cusps, choose relative position so the two leading supports meet at exactly one row (singleton or two-entry supports); this is also impossible.

For opposite-polarization cusps \(j,\ell\), use the same matrix and set the flags for the effective signs of \(j,\ell,A\) independently. With names as before, the replacements for inverse \(j\) are
\[
  (1,0,-1)\longmapsto(0,1,0),\qquad (Q,-P,-1)\longmapsto(P,-Q,-PQ);
\]
for inverse \(\ell\) they are
\[
  (1,-1,0)\longmapsto(0,0,1),\qquad (R,-1,-T)\longmapsto(T,-TR,-R).
\]
Use these same replacements for \(A\) in the forward and reverse cusps when \(A\) is inverse. The finite \(S\) has projective blocks \([Y^\sigma(S)],[U^\sigma(S)]\); invert pointwise if necessary before recovering its name. For unequal polar orders, each block is injective at a physical fixed \(A\). If its active cusp has singleton support, cycle the other shifts to get all entries. With a two-entry active support, for fixed active high row and varying both finite rotations under the relation, a nonzero kernel triple cannot have a zero coordinate, by propagation across the three cyclic adjacent entries. For fixed index \(t\) of \(A\), multiply the three leading equalities: the cyclic ratios of the finite opposite cusp and of the unknown triple each have product one. The cube of the corresponding ratio of \(Y^\sigma(A)\) (or \(U^\sigma(A)\)) is one for each \(t\), impossible as before. No positivity of the other residue is used.

For equal polar orders, rank at least 5 generically in \(A\) follows from [the exact finite rank atlas](../experiments/dot2-night-five-slot-signed-atlas.js). It strips only nonzero uniform factors from whole blocks. Out of the 21 extra cases (seven nonzero inverse flag sets times the three character patterns), 18 have a certified monomial five-by-five minor with nonzero integer coefficient. In the three residual cases, two binomial minors force equality of two names:
- (++−−) with only \(\ell\) inverse: \(b=Q,\ a=P\);
- (+−+−) with only \(j\) inverse: \(b=R,\ a=T\);
- (+−−+) with only \(A\) inverse: \(Q=R,\ P=T\).

The powers/signs in these computations are for the oriented raw names; they do not compare a name to its reciprocal. The polynomial expansion and the three residual reductions were independently reproduced. Therefore the exact same finite-name incidence argument applies, with all equal-name exceptions already in \(O(J^3)\). It allows complex residues and fractional local orders.

## Triple cusps including inverse charts

If all three variable polarizations agree, place the active supports to meet at exactly one row. Otherwise reflect to make \(j,k\) forward and \(\ell\) reverse; compare the sum of the two forward polar orders (each already doubled if inverse) to the reverse polar order. Both leading coefficient vectors in the nine inherited tests are nonzero rationally in \(A\): arrange the two active supports to meet once on the \(Y\) shore; for the \(U\) shore specialize \(A\) to its own \(U\)-active cusp and similarly arrange its support with \(\ell\)'s. Unequal orders can therefore occur only at boundedly many \(A\)'s. At equal orders all vector minors vanish at that \(A\). To test whether these are identities, specialize \(A\) to a forward cusp. Scale the \(Y\)-vector by the appropriate full pole order of \(A\); the \(U\)-vector stays finite. For each of the three possible right sides of the high-row character relation, the leading \(Y\)-vector is nonzero: choose the three forward supports to intersect at one row, solve for \(h_\ell\), and use that its finite \(Y\) entries are nonzero. Therefore any assignment with empty intersection forces the corresponding \(U\)-entry to vanish. For fixed three forward high rows one can give \(h_\ell\) every value by testing the three cyclic choices of raw \(A\) cusp.

If \(\ell\) is inverse, its \(U\)-entry on such an assignment has a single nonzero term: contradiction. If \(\ell\) is direct, varying \(h_\ell\) shows the product of the three finite \(U\)-triples of \(A,j,k\) is row-constant for each of these assignments. If those three are all direct, the two distinct-high orientations give the equal-name catalogue in the direct proof. If any of the three is inverse, two of their active supports can be made disjoint (two different singleton rows, or put a singleton on a direct hole). Keep those two high rows fixed and vary the third. The products must be row-constant for each translate of its finite \(U\)-triple, so the cyclic successive ratios of that triple are constant. They are real with product one, hence all one. The finite triple \((Q,-P,-1)\) or its reciprocal would be constant, forcing \(P=1,Q=-1\); this is impossible for a physical anharmonic bin (the first two real intervals give both names of the same sign; the middle gives \(P<0<Q\)). This completes the triple exclusion up to bounded exceptional \(A\)'s and the same finite name catalogue. It does not impose a real boundary branch.

The four-anchor count, the prior per-name \(O(F^2)\) bound on the exceptional menu, and the final budget give the theorem. No new Lean certification is claimed.
