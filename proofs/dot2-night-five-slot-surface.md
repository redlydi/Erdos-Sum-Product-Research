# Five-slot Shifts: no surviving surface in the standard direct rank-three circuit

**PROVEN.** In the physical five-position standard direct chart, suppose the four **known** ordered bin legs obey the inherited cyclic determinant conditions for the full single-relation rotation space \(W\subset\mathbf F_3^4\) of rank three with no coloop and \(1\in W\). Thus its relation is \(\sum_{j=1}^4\epsilon_j v_j=0\) with all \(\epsilon_j=\pm1\), exactly two signs of each kind. Assume valid positive ordered legs with distinct raw entries in each bin and actual packet minimality. Then for fixed known names the number of ordered known quadruples drawn from lists of size at most \(F\) is \(O(F^2)\), not the old rank-three \(O(F^3)\). No comparison between the four names is needed. The bound also holds when independent affine shore swaps are encoded by the signed-bin reparameterization described below. This is **not** an \(O(F)\) known-index estimate and does not achieve the target at every chart ratio.

For clarity fix the first physical triple \(A\). All rotations compatible with \(v_1=0\) are used. For each of the other bins use its irreducible ordered projective curve with H/O/M cusps, as in the [four-position proof](dot2-night-four-slot-circuit.md). Actual constants \(P_i,Q_i\) satisfy \(Q_i-P_i>1\). The determinant equations are the collinearity of the three rows after multiplying the four known \(x\) coordinates and the four known \(1+x\) coordinates separately.

## Why a surface must have all pair projections

Take the closure of the common zero locus on the torus in the product of the three variable bin curves. Work only with components containing valid physical minimal tuples. A three-dimensional component would contain a full variable fibre. A surface whose image in a pair has dimension at most one also contains a full variable fibre: if the projected closure is a curve \(C\), the component is \(C\times E_\ell\) by dimension and irreducibility (a point image is too small). At a valid point fix the other actual triples. Their aggregate pair is not jointly constant by the actual packet minimality assumption; the [positive permutation test](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/fced0d38ef1a170fb7d1a21eb3e11cc36e908263/proofs/dot-round-19-packet-coloop-recovery.md) rules out an identically zero determinant on that fibre. Hence every surviving surface is dominant, and by properness surjective, onto each pair.

Let \(j,k,\ell\) be distinct variable slots. Over the whole curve \(\{E_j\text{ chosen H/O/M cusp}\}\times E_k\), a boundary component on the normalization still projects dominantly onto \(E_k\) (use properness and finitely many components). At its generic valuation \(E_k\) remains finite. The solitary-cusp lemma rules out an additional finite \(E_\ell\), so \(E_\ell\) also meets a cusp. At the two aligned high positions, equal cyclic orientation would give a single highest pole order with coefficient \(a_0c_1+a_2c_0\), nonidentically zero by evaluating the finite \(E_k\) leg on a positive physical arc. Thus the orientations are opposite.

## Paired boundary and the name catalogue

At an aligned high row \(p\), take the order H/O/M for slot \(j\) and H/M/O for slot \(\ell\). With local cusp parameters \(t,u\), the pairs of leading column factors before the finite legs are \(((tu)^{-1},(tu)^{-1})\), \((P_j t,Q_\ell u)\), \((P_\ell u,Q_j t)\). Let \(S\) be the remaining finite leg and put \(n=p+v_k\), its index at the aligned row. Define
\[
 y_i(X)=X_i(1+X_{i+1}),\qquad u_i(X)=X_i(1+X_{i-1}),
\]
with cyclic subscripts. Expanding the determinant gives the competing poles \(N_p/t-D_p/u\), where
\[
 N_p=Q_\ell y_p(A)y_n(S)+P_\ell y_{p-1}(A)y_{n-1}(S),\quad
 D_p=Q_j u_p(A)u_n(S)+P_j u_{p+1}(A)u_{n+1}(S).
\]
These vectors are nonzero generically in the finite leg since the terms have common sign at positive finite triples. Equal pole orders are necessary. Their leading ratio is independent of \(p\) on this same boundary valuation; the constraint on the characters gives \(n=-\epsilon_1p/\epsilon_k+c\). Consequently all cross-minors of \(N,D\) vanish identically as functions of \(S\), because the boundary maps dominantly to \(E_k\). Neither a rational graph nor a lift of the lead coefficient ratio to the base is required; the ratio is eliminated in the actual residue field. If one such minor is not an identity on \(E_1\times E_k\), fix some \(S\) witnessing that, and the bounded divisor of its rational function of \(A\) excludes a surface except for \(O(1)\) choices of first leg. The union over orientations and \(j,k\) is finite.

It remains to check when the minors can all be identities. The H/O/M cusp of either finite leg has \(y\)-residues \((1,0,-1)\) and \(u\)-limits \((Q,-P,-1)\). Place the independent \(A,S\) high rows as follows, using equal uniformizers or the coefficient of their product inverse.

* When \(n=p+c\), put \(A\)-H at 0 and \(S\)-H at effective row 1; the double-pole coefficient vector of \(N\) is \((-Q_\ell,-P_\ell,0)\), while \(D_2\to Q_jP_k-P_jQ_1\), so this limit must vanish. With \(S\)-H at effective row 2 the coefficient vector is \((-P_\ell,0,-Q_\ell)\), forcing \(D_1\to Q_jP_1-P_jQ_k=0\).
* When \(n=-p+c\), put \(A\)-H at 0 and \(S\)-H at \(n=c\); now the double-pole vector is \((Q_\ell+P_\ell,0,0)\), and \(D_1,D_2\) give the same two identities.

Thus for each choice of ordered \(j,k\) the alleged identities force \(P_k=P_jQ_1/Q_j\), \(Q_k=Q_jP_1/P_j\). With all pair projections dominant, these constraints for all ordered \(j,k\) force all four names identical. Now choose a \(k\) with \(\epsilon_k=-\epsilon_1\), so \(n=p+c\), and align the finite H's. For the common name \((P,Q)\) the top \(N\) vector is \((Q+P,P,Q)\), while \(D\) tends \((Q^3+P^3,QP^2+P,Q+PQ^2)\). Proportionality forces \((Q-P)^2=1\), impossible. Therefore surfaces are excluded for generic first leg, uniformly in the names.

With independently swapped shores set \(z=-1-x\) on each swapped leg and remove the constant row-independent column factors. The signed names become \((-Q,-P)\); both entries of each name still have the same sign and \(Q-P>1\) in the oriented names. The finite physical factors within each slot have a common sign on both columns, so the nonvanishing leading tests used above still apply by evaluation on the actual positive raw arcs. All the residue identities hold in the oriented names. This is not a reduction of general \(GL_2\) monomials.

## Count and unresolved budget

For each generic first actual triple, the valid components have dimension at most one and bounded degree. Project each curve onto one variable on which it is nonconstant; there are \(F\) list entries and bounded fibres, so \(O(F)\) candidates. At the \(O(1)\) exceptional first legs choose two remaining legs (\(F^2\)); the positive permutation test at a valid minimal configuration bounds the last fibre. Thus total \(O(F^2)\). These arguments and the Laurent residue checks were independently audited. For known name count \(J\), final name multiplicity \(T\), this supplies the conditional five-position cost
\[
 D^{o(1)}\min(J^5 F,\ TJ^4F^2).
\]
At \(J=TF\) it still exceeds \(\max(J,\sqrt{JTF})^5=J^5\) by \(F\). The gain is real but insufficient for the nominal square-root budget in all parameter regimes, let alone all fixed moments or arbitrary centers. Other sign menus require separate cusp tests; no general assertion about independent cyclic rotations of rational physical legs is made.
