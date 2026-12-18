# The remaining nonsigned opposite-determinant hat: \(g=4\)

**PROVEN.** In the regular true six-position Shifts orbit \((b+h,b,c,c+h,c-h)\), take one fast \(G=\widehat T_4=(x^{-1}(1+x)^4,1+x)\), other G arbitrary effective \(GL_2(\mathbb Z)\), one arbitrary **nonsigned** H, and two signed H. The contribution is \(O(D^{o(1)}TJ^5F)\). Reflection also covers \(g=-2\). Together with the [large hat theorem](dot2-night-opposite-det-hat-shifts.md), [\(g=3\)](dot2-night-hat-g3-shifts.md), and the triangular equivalences at \(g=0,2\), this covers all nonsigned charts with one unit edge, after the simultaneous homogeneous-column symmetry described in [the norm-three proof](dot2-night-nonunit-fast-g.md). The excluded \(g=1\) is signed; no general theorem about that case is inferred. This is only the already reduced regular orbit. No arbitrary-configuration extraction or global AC assertion is made.

Use \(Y_i=X_iZ_{i+1}, U_i=X_iZ_{i-1}, W_i=X_i/Z_i\), with indices in \(\mathbf F_3\). Designate the generic finite slow G by \(B\), the nonsigned H by \(H\), and the signed H legs by \(C,E\). Set \(s=-h,\ q=r-h\). For \(k=s\) the phases for (fast G, B, H, C, E) are \((0,s,q,q-s,q+s)\). All five advance one if \(k\) advances one. By \(\sim\) we mean equality up to a nonzero constant, possibly depending on the cyclic index, **not** on the generic \(B\) residue. As in earlier proofs, the ordered bin is irreducible, with all six raw cusp orientations. Dominance would lift the indicated first cusp and every subsequent place of the generic slow residue.

## Exact primary classification

The fast orders are \((-3,0,3)\), \((-2,-2,4)\). In the [exact primary checker](../research/check_dot2_hat_g4_primary.py), use the same clipping as in the large hat test, with no excess, and enumerate all orthants, signed types and nonnegative ray supports having positive fast rate. With both signed rates zero the word set is the same seven as in the large hat test. In the 0134/04/03 word the designated order determinant vanishes. In 03/04/034 and 03/04/34 the raw centered first entries are \((0,A,A+2v,-v)\), \(A>0,v\ge0\), after division by the designated positive rate. Unimodularity gives \(A=1,v=0\) (both are integers), which is a signed chart, disallowed. The duplicate 03 in 03/03/04 and duplicate 04 in 03/04/04 each force the cube of a ratio of two adjacent ratios to be 1 (compare \(Z\) and \(W\) respectively), impossible by the order-zero primitive row and positive-name calculation in the large hat proof. The 03/14/04 obstruction is exactly its finite equal-modulus calculation. The remaining zero-signed mask 03/13/04 forces raw primitive first entries \((-4,3,-3,2)\): the checker gives \(t>A,z=A-2t,x=-2t,y=A+t\), with integral \(A=z+2t>0,v=t-A>0\) and determinant \(Av\), so \(A=v=1\).

For that word multiply each binomial over \(s\) to fix common leading ratios. After integration of the cyclic ratios by the fixed products the three comparisons read
\[
 Z_C[-s]\sim Z_B[s]Z_E[s],\quad
 X_C[2-s]\sim X_B[s]X_E[s+1],\quad
 W_C[2-s]\sim W_B[s+1]W_E[s].
\]
The identity \(X_C=W_CZ_C\) now gives \(W_E[s+1]/W_E[s]\sim X_B[s+1]/X_B[s]\), hence \(W_E[s]\sim X_B[s]\). Since the two signed charts have each Laurent unit Möbius in their own raw coordinate, \(X_E[s]\) and \(Z_E[s]\), and then \(X_C[-s]\), are rational functions of the single raw \(x_B[s]\). But the second binomial at \(s-1\) expresses \(X_C[-s]\sim X_B[s-1]X_E[s]\). Transposition fixing \(s\) exchanges \(X_B[s-1]\) and \(X_B[s+1]\), not identically equal on the generic ordered bin. This contradiction eliminates the last zero-signed word.

With both signed rates positive, the exhaustive classes are: both U-active and both signs negative, designated \(X=0\) centered, incompatible with a chart cusp; U/U both positive, designated shape proportional to \((-1,1,-1,0)\), necessarily signed when primitive; or mixed shores with both positive signs, designated \(x=t=0,y\ge z>0\), which only allows \(y=z=1\) in primitive orders, also signed. The count of cones admitting the respective types is 4, 10, 40. With exactly one signed rate positive (140 cones), the designated H is finite, one signed slot is finite, and the remaining slot is positive U-active of rate exactly the fast rate. This leaves two genuine phase assignments, not interchangeable by just reversing \(h\).

For a fixed \(s\), the leading Y term is always \(k=s\); the U candidates are \(k=s,s+1\), one suppressed when its active signed phase is in the spike. The same-index binomial occurs with that phase 2, the cross-index binomial with phase 0, and a trinomial with phase 1. Multiply the equations in either binomial family over \(s\). All finite ratios telescope by fixed products. The G pole unit is fixed on the chosen cusp; the active U pole unit appears to a nonzero power, so it too is fixed at the generic residue. Thus every coefficient in the first-boundary equations is constant when comparing terms after restricting to their primary minima.

## When E is U-active

For \(q=-s\) cross, \(q=2-s\) same, and \(q=1-s\) trinomial, the two binomial systems integrate to
\[
 W_H[i]\sim W_B[1-i]W_C[1-i],\qquad
 Z_H[i]\sim Z_B[2-i]Z_C[1-i].
\]
For example, the cross ratio for the finite B, H, C triple is \(W_B[s]/W_B[s+1]\cdot W_H[-s]/W_H[1-s]\cdot W_C[s]/W_C[s+1]\). For the trinomial divide by Y0. Substituting these identities gives
\(U0/Y0\sim(Z_B[s-1]/Z_C[s-1])^3\)
and \(U1/Y0\sim(W_C[s-1]/W_B[s])^3\), where fixed products have been absorbed into constants. At any secondary \(B\) cusp of rate 1 this requires, for each \(t=s-1\), a repeated minimum in
\[
       (0,z_B[t]-z_C[t],w_C[t]-w_B[t+1]).
\]
Moreover \(z_H[i]=z_B[2-i]+z_C[1-i]\), \(w_H[i]=w_B[1-i]+w_C[1-i]\). The signed C shapes are the six simultaneous raw permutations of \(z_0=(-1,0,1),w_0=(0,1,-1)\), multiplied by a fixed sign and a variable nonnegative rate. All six raw orientations of B are required, one may sort the \(z_B\) triple initially.

The [secondary exact checker](../research/check_dot2_hat_g4_secondary.py) eliminates the signed rate by considering all breakpoints of the affine comparisons and 0, for each of the six C orientations. A feasible min cell in the nonnegative rate line has a least point, necessarily zero or a breakpoint of two lines with different slopes; thus testing existence at the breakpoints is exact even when the solution is an interval. Apply the cone clips in the four \(B\) order variables across all six B cusp orientations for the same C sign. Negative sign leaves only zero determinant cones. Positive sign leaves the following possibly nonzero determinant cones, with coordinates \((z_0^B,z_1^B,w_0^B,w_1^B)\), and their rays:
\[
 \operatorname{cone}\{(-2,1,2,-1),(-1,0,1,-1)\},\qquad
 \operatorname{cone}\{(-1,-1,1,1),(-1,0,0,1)\}.
\]
In each cone the two ray coefficients \(A,B_0\) are integers if the B rows are integral (use the first and second coordinates), and the determinant is \(\pm B_0(2A+B_0)\), hence \(A=0,B_0=1\) by unimodularity. The only possible sorted B pairs are \(z_B=(-1,0,1)\) with \(w_B=(0,1,-1)\) or \((1,-1,0)\).

In the first sorted case the three minimum tests at this orientation give C rate 0 (any permutation), or any positive rate \(c\) with reversed permutation \((2,1,0)\). This can be seen by checking the affine breakpoints and the signs on the adjacent intervals. At 0, the resulting H rows are equal and nonzero. At \(c>0\), they are \(z_H=(1,c,-1-c),w_H=(1+c,-c,-1)\). For \(c=r/t>0\) in lowest terms, the integer rows after multiplication by \(t\) are jointly primitive and have determinant \(-r(r+2t)\), of absolute value at least 3. In the second sorted B case only \(c=1\), permutation \((0,2,1)\) is feasible; it gives \(z_H=(2,-1,-1),w_H=(-2,1,1)\). In all cases H has nonzero orders but they are not proportional to a unimodular matrix. Thus this active side is impossible.

## When C is U-active

Here \(q=s\) is the cross binomial, \(q=s+2\) is the same-index binomial, \(q=s+1\) is the trinomial. They give
\[
 W_H[i]\sim W_E[1-i]/W_B[i],\qquad
 Z_H[i]\sim Z_E[1-i]/Z_B[i+1].
\]
The trinomials after dividing by Y0 have ratios \(U0/Y0\sim(Z_B[s+1]Z_E[2-s])^{-3}\) and \(U1/Y0\sim(W_B[s+1]W_E[2-s])^3\). We show the position explicitly: at \(s=0,q=1\), the finite \(Y0/U0\) factors are
\((Z_{B,1}/Z_{B,2})(Z_{H,2}/Z_{H,0})(Z_{E,2}/Z_{E,0})\);
substitution of \(Z_H\) gives \((Z_{B,1}Z_{E,2})^3\) up to fixed products. The \(U1/U0\) ratio similarly reduces to \((X_{B,1}X_{E,2})^3\); reindexing all finite frames gives the displayed formulas.

Set \(E'[t]=E[-t]\) and \(t=s+1\). Secondary necessary conditions are that
\(\min(0,-z_B[t]-z_{E'}[t],w_B[t]+w_{E'}[t])\) tie for all \(t\), and
\[
 z_H[i]=z_{E'}[i-1]-z_B[i+1],\qquad
 w_H[i]=w_{E'}[i-1]-w_B[i].
\]
There is a direct finite classification. The condition that \(\min(0,p,q)\) tie says that \((p,q)\) lies on one of the three nonnegative rays generated by \(R_0=(1,0),R_1=(0,1),R_2=(-1,-1)\). As the three pairs indexed by \(t\) sum to zero, they are all zero, or are one from each ray with the same rate \(r\ge0\). Thus the array \((-z_B,w_B)\) is \(r\) times a permutation of this tripod minus \(\sigma c\) times a second permutation (\(\sigma=\pm1,c\ge0\)). Normalize the first permutation to the identity. If the second is the identity, B is signed by unimodularity. If different, the \(4\)-by-\(2\) matrix of the two arrays (first two pairs suffice) has a \(2\)-minor equal to \(\pm1\), checked directly with the three tripod generators; \(r,c\) are integers. The determinant for a transposition is \(r^2-c^2\), and for a 3-cycle \(r^2+\sigma rc+c^2\), up to a common sign. Absolute value 1 forces one rate zero, or \(\sigma=-1,r=c=1\) for a 3-cycle. In this last case \(R_i+R_j\) with \(i\ne j\) is the negative of the unused ray. All cases force B itself to be signed.

Choose the available raw orientation with \((z_B,w_B)=\tau(z_0,w_0)\), \(\tau=\pm1\). The individual tripod tests now show: if \(\tau=1\) then \(E'\) is a scalar \(\gamma\ge-1\) times B (including zero); if \(\tau=-1\) then either \(E'=\gamma B\) with \(\gamma\le-1\), or \(E'\) is a nonidentity cyclic permutation of B at rate 1. Indeed a sum of two positive distinct tripod rays is never on a tripod ray, and the difference of two distinct rays is never on a tripod ray when both rates are positive. The negative of a positive sum of distinct rays can lie on the third ray only for equal rates. This also accounts for all zero-rate cases.

For \(E'=\gamma B\), the implied H triples, up to simultaneous sign, are
\((\gamma,-\gamma-1,1)\) and \((-\gamma,-1,\gamma+1)\). With \(\gamma=r/t\) in lowest terms, scale by \(t>0\). They are jointly primitive and have determinant \(-r(r+2t)\). Its absolute value is 1 only when \(r=-1,t=1\). Then \(Z_H,W_H,X_H=Z_H+W_H\) are all elementary units, incompatible with the designated nonsigned chart. In the negative-B cyclic cases the only row pairs are \(((1,1,-2),0)\) or \((0,(-1,2,-1))\), nonzero but rank deficient. This excludes the last active side.

All primary dominant cusp patterns are excluded. As in the preceding nominal results, the old bounded physical fixed-G regular fibres finish the regular one-term count. The decisive phase cancellations and determinant computations are exact. Lean checks the last primitive determinant implication only; neither this theorem nor the full chart classification is claimed Lean formalized.
