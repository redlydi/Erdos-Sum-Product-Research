# Five-position rank two: the two locked pairs (2+2) are closed

**PROVEN.** Let a genuine minimal five-position Shifts packet have exactly two independent rotation coordinates among its four known slots, with the inherited rotations independent between two groups of size two and locked within each group. Then its known-index/missing-bin estimate is
\[
 O(D^{o(1)}(TJ^4F+T^2J^3F^2))
     \ll D^{o(1)}\max(J,\sqrt{JTF})^5
\]
for arbitrary fixed finite effective \(GL_2(\mathbf Z)\) charts. No independence of the *two legs within a locked group* is assumed. The rank-two three-class pattern \(2+1+1\) is not implied by this theorem.

## Physical groups and their invariants

In group \(G\) use the aggregate two positive coordinate triples \(X_G,Z_G\), and let \(Y_{G,i}=X_{G,i}Z_{G,i+1}\) and \(U_{G,i}=X_{G,i}Z_{G,i-1}\). The second group \(H\) is analogous. Independent rotations of the two groups give
\[
 \widehat Y_G(\ell)\widehat Y_H(-\ell)=
 \widehat U_G(\ell)\widehat U_H(-\ell)\quad(\ell=0,\pm1).
\]
Each of \(X_G,Z_G,X_G/Z_G\) is nonconstant at a valid physical tuple (similarly in \(H\)). Joint constancy is forbidden by minimality. If just \(X_G\) were constant, cofactor expansion in the other aggregate column as \(G\) rotates would impose that all three cyclic shifts of the nonconstant positive \(Z_G\) annihilate a fixed vector. Its circulant is invertible, so all cofactors vanish and the **full** first coordinate is constant, forbidden by the missing-bin triple. The same holds for \(Z_G\); for \(X_G/Z_G\), divide by its positive first coordinate and repeat with the reciprocal as in the original [indicator-group argument](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/fced0d38ef1a170fb7d1a21eb3e11cc36e908263/proofs/dot-round-19-packet-rotation-codimension.md). Only two independent shifts are needed for this part. Each group costs \(O(FD^{o(1)})\) to enumerate for fixed known names, by choosing one index and recovering the other's cubic field and its bounded-height possibilities in the original index/field count.

Where all three Fourier coordinates on each shore are nonzero, define \(\Phi_G=\widehat Y_G/\widehat U_G\) coordinatewise. The product relation makes the two targets reciprocal with reversed indices. The [locked-pair valuation theorem](dot2-night-multiple-rotation-partial.md) shows that \(\Phi_G\) is generically finite for every fixed pair of admissible bin names and effective charts, including the case where both shores have singleton minima at a cusp. Positive-dimensional fibres therefore occur at only \(O(1)\) targets for either fixed pair of names. The bounded-degree non-quasifinite locus on a surface has only finitely many curve components contracted to points, uniformly in the names.

## Variable-partner catalogue at a fixed target

For a fixed regular target the positive aggregate satisfies \(Y=MU\), where \(M\) is a real invertible circulant Fourier multiplier. Since \(\prod_iY_i=\prod_iU_i\), the aggregate projective \(U\) is on
\[
 \prod_i(MU)_i=\prod_iU_i.
\]
This polynomial is not identically zero: a linear invertible product-preserver is monomial by factorization into the three distinct linear forms; circulant structure and real scalars with cube one then give a cyclic shift. Such a shift in \(Y_i=U_{i+k}\) makes \(Z\), \(X/Z\), or \(X\) constant, contradicting nondegeneracy of an actual group. Thus aggregate projective \(U\) ranges over a bounded-degree curve. From \([U],[MU]\), projective coordinate ratios recover the aggregate effective \([X],[Z]\) up to a bounded finite cover, using \(Y_i/U_i=Z_{i+1}/Z_{i-1}\) and the equality of products. This construction is algebraic on the relevant torus, with bounded degree for the fixed chart menu.

Fix the numerical name of ONE leg in the group, say \(A\), but leave the second name entirely free. Divide the aggregate projective effective coordinates by \(A\)'s two effective coordinates and invert the second effective chart. The partner's raw projective triples have the form \([C_i B_i(A)]\), \([D_i E_i(A)]\), where at fixed aggregate \(C,D\) are the raw-character transform of the aggregate and \(B,E\) are fixed invertible raw monomials from \(A\). They must satisfy
\[
 \det[1,\ C_i B_i(A),\ D_i E_i(A)]=0.
\]
This incidence on the aggregate curve cover times \(E_A\) has **no two-dimensional component through a valid tuple**. At a valid aggregate value, \(C,D\) can be taken positive and cannot be jointly constant, since an invertible chart would then make the aggregate jointly constant. Fix that value. On the whole irreducible raw \(A\) bin a generic positive triple has separately distinct \(B,E,E/B\). The [strong positive-permutation test](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/fced0d38ef1a170fb7d1a21eb3e11cc36e908263/proofs/dot-round-19-packet-coloop-recovery.md) rules out an identically zero determinant along the \(E_A\) fibre. This is a geometric nonidentity test on the whole ordered bin, not permission to move actual labels. Hence every valid incidence component has dimension at most one. Once the partner's projective raw triples are obtained, their two scales are uniquely determined at a valid tuple by \(1+z_i\) being the translate of \(z_i\), using the distinct raw entries. Therefore the partner's name is an algebraic bounded-degree map on this incidence curve. At most boundedly many partner numerical names give a positive-dimensional valid fibre (the curve components with constant names); every other numerical name gives a bounded fibre.

Now a pair of groups whose target fibres are both positive-dimensional is charged by a **lost name**: fix the two names of \(G\), take one of its bounded exceptional target values, and fix \(H\)'s first name. The preceding catalogue supplies only boundedly many second numerical names in \(H\). Thus there are \(O(TJ^3)\) original exceptional known block tuples, each counted by the rank-two \(F^2\) inventory. If one group has a finite target fibre, enumerate the other group at cost \(FD^{o(1)}\) and solve the finite fibre. Bounded thresholds for \"more than a fixed cap of distinct witnesses\" encode this numerical catalogue before coherent specialization, so no comparison is made across different specialized values of the same original bin. The missing-bin factor \(T\) is separate.

## Real Fourier zeros

At any valid positive tuple a vanishing nonzero Fourier mode on one shore forces that shore uniform (the two nonzero complex modes are conjugate). Say \(Y_G\) uniform after a simultaneous interchange/reflection of shores. The other \(U_G\) is not uniform because uniformity of both would make the two aggregate coordinates jointly constant. The equations imply \(U_H\) is uniform and \(Y_H\) is not. Divide each group's triples by their common positive geometric mean. Then \(Y_G=1\), \(U_H=1\), and the zero-mode equality makes \(t=\operatorname{mean}U_G=\operatorname{mean}Y_H\).

For fixed \(G\) names the uniformity \([Y_1]=[1/Y_2]\) has dimension at most one in the two ordered raw curves (both projective \(Y_i\) maps are nonconstant, with finite generic fibres). Only boundedly many \(t\)'s can support a curve fibre, by the same componentwise argument. For a fixed exceptional \(t\) and \(H\)'s first name with second name free, the projective aggregate of \(H\) now ranges in the positive normalization \(U=1,\ \prod Y=1,\ \sum Y=3t\), a bounded-degree curve. The previous aggregate recovery, positive permutation, and finite-name catalogue apply word for word. Thus Fourier-zero exceptions have the same \(O(TJ^3)\) inventory and the same final bound.

Only the original rotations and the real physical minimality are used. The rank/curve catalogue and Fourier-zero split were independently checked. No Lean certificate or full AC proof is claimed.
