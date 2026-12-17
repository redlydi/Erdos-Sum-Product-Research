# Five-position sparse parity: independent slot and a three-way circuit

**PROVEN.** In a valid minimal five-position Shifts packet suppose the inherited rotation space \(W\) for the four known slots is cut out by \(v_B+v_C+v_D=0\), with \(A\)'s rotation independent. (Any single parity of support three containing the diagonal is of this form.) For any fixed finite effective \(GL_2(\mathbf Z)\) menu the nominal budget is
\[
 O(D^{o(1)}(TJ^4F+T^2J^3F^2))
     \ll D^{o(1)}\max(J,\sqrt{JTF})^5.
\]
Actual \(V\) may have smaller rank than \(W=V+\langle\mathbf1\rangle\). Use \(W\) only for inherited determinant equations, and \(V\) for field counting. Along with the previous single full-support, rank-two and coloop estimates this completes **all valid packets of size four and five**, not unrestricted Shifts.

## Independent-slot linearization

For a fixed actual finite \(A\), write its two cyclic triples as \(Y_A,U_A\). If a nontrivial Fourier mode vanishes, one shore is uniform (the other is not: both uniform imply the raw entries are all equal). Hence the opposite aggregate shore in \(B,C,D\) is uniform for each counterrotation \(r\). Multiply over the three \(r\)'s with each selected index fixed in turn (the unbraiding in [the sparse notes](dot2-night-multiple-rotation-partial.md)), to see each individual circuit shore is uniform. Each is a nonidentity bounded-degree condition on its bin by the cusp character test, so this sector costs only boundedly many points at fixed names.

Otherwise the free rotations of \(A\) give the same invertible real circulant relation \(Y_r=M_X U_r\) between the two aggregate triples of \(B,C,D\) at each counterrotation \(r\). Here \(M_X\) depends on the selected first leg \(A\) only; fix convention \((M_X)_{i,j}=m_{i-j}\) and write \((M_X^{-1})_{i,j}=n_{i-j}\). At a valid physical \(A\), neither \(M_X\) nor its inverse is monomial. Otherwise \(\prod Y_A=\prod U_A\) and positivity force a cyclic translation with scalar one, making one effective coordinate or their ratio constant, whereas a nontrivial raw monomial \(x^a(1+x)^b\) has at most two positive preimages of any value (its derivative has at most one positive zero). Generically on the irreducible ordered \(A\)-bin all \(m_j,n_j\) are nonzero: if one coordinate vanished identically, reflection of raw rows (an algebraic identity test, not an extra physical rotation) interchanges the two shores and reflects the inverse coefficients. The inverse of a circulant with exactly two nonzero coefficients \(a,b\) has cofactor coefficients \(a^2,-ab,b^2\) up to cyclic order, all nonzero. The only other option, a monomial on the whole bin, is already impossible.

In any local cusp branch, for each fixed \(r\) the minimum orders on the two aggregate shores must be equal, since \(M_X\) is invertible. This statement concerns the vectors' orders: their componentwise raw products have nonzero leading units. If all $m_j,n_j$ are nonzero, a one-term leading vector cannot map to one or two terms. A three-term leading vector can occur on one shore at the common minimum only when all three orders there are zero (centered orders), which makes the other shore all zero too. Thus generically the supports at tied minima are \(2+2\), or all six terms tie.

## One or two cusps with fixed \(A\)

A solitary nonsigned cusp is excluded by the raw leading-unit test [for four positions](dot2-night-four-slot-general-budget.md) (or the binomial/unique term and invertible \(M_X\)). A solitary signed cusp has strictly different minimal orders on the two shores, also impossible. For two cusps with one nonsigned, every relative cusp rotation occurs, and the [two-binomial/unique leading term argument](dot2-night-five-slot-general-budget.md) finds a row with at most two leading terms across both shores. Equality of minimal orders would then require a singleton to map to a singleton, impossible even when \(M_X\) is not dense. Two signed cusps of the same polarization yield unequal minimum orders for some aligned rotation, by aligning their nonempty active supports. If their polarizations are opposite, unequal pole orders again fail. For reciprocal signed charts one has a singleton leading support. Two singletons cannot match; if only one is singleton, the other shore's missing position runs over all three relative shifts, while the possible zero of a fixed circulant column is fixed relative to its singleton. Thus only opposite direct signed polarizations, both with support two and equal pole rates, can survive.

Normalize such a pair \(B,D\) after the raw signed anharmonic charts so \(B\) has forward high row 0 and \(D\) reverse high row \(r\). Write their inactive triples as \(b=(Q_B,-P_B,-1)\), \(d=(Q_D,-1,-P_D)\); the active triples are \((1,0,-1)\), \((1,-1,0)\), respectively. The finite third slot \(C\) has index \(k+r\) at row \(k\) (constant cyclic phases absorbed before writing the tests). The leading vectors across all \(r\) satisfy one common ratio of local units and the same \(M_X\). Missing row 1 in \(Y_r\) gives
\[
 m_{1-r}b_r U_C[-r]=m_{-r}b_{r+1}U_C[1-r].
\]
Since \(C\) is finite nonzero, a zero \(m_j\) would propagate to all three, impossible. Write \(s=-r\); this gives \(U_C[s]\propto m_s b_{1-s}\). Applying the inverse multiplier at the missing \(U\)-row \(r+2\) likewise gives \(Y_C[r]\propto n_r d_{2-r}\), and excludes zeros in \(n\). Thus the projective effective coordinates of \(C\) are determined up to finite reconstruction from \(X\) and the two cusp names, even at an exceptional physical \(X=A\). The raw bin reconstruction for arbitrary effective charts is the inverse torus intersection in the [general five-position proof](dot2-night-five-slot-general-budget.md).

At row zero the remaining equality reads, up to constants common across \(r\),
\[
 d_{-r}d_{2-r}n_r\ \propto\
 b_r b_{r+1}(m_{-r}^2-m_{-r-1}m_{1-r})
 =b_r b_{r+1}\det(M_X)n_r.
\]
It follows that \(d_{1-r}/b_{r+2}\) is constant across \(r\), by the nonzero products of these triples. At \(r=0\) both entries are \(-1\), hence \(P_B=P_D,Q_B=Q_D\) in the oriented names. Thus a surviving two-cusp branch charges one exact numerical name repeat, not merely an invariant equality.

## Three simultaneous cusps: constrained rotation arithmetic

Fix generic \(A\). Use \(r=0,1,2\) for the three allowed relative rotations of circuit slots, which can be assigned slopes \(s=0,1,-1\) for their row index motions. At each \(r\), write the centered order triples
\[
 F^Y_r=m_r e_{p_r},\qquad F^U_r=m_r e_{q_r},\qquad
 e_j=3\delta_j-\boldsymbol 1,\quad m_r\ge0 ,
\]
using the \(2+2\) or all-six observation. Scale the three positive rational pole orders to relatively prime positive integers \(w_s\); the \(m_r\) can be taken integral. Discrete inversion on the \(3\times3\) array gives, up to the simultaneous row convention,
\[
 y_s(k)=\tfrac13\sum_r F^Y_r(k-sr),\qquad
 u_s(k)=\tfrac13\sum_r F^U_r(k-sr),
\]
the rate-weighted raw orders of the individual cusp \(s\). The difference of their squared norms is a constant multiple of
\[
 \sum_{r<t}m_r m_t
 \bigl(\mathbf1_{p_r-p_t=-s(r-t)}-\mathbf1_{q_r-q_t=-s(r-t)}\bigr).
\]
It must be nonzero for every \(s\), because the raw chart has determinant \(\pm1\), and \(q(y_s)-q(u_s)=\pm9 w_s^2\) with \(q(z)=\tfrac32\sum z_i^2\). If some \(m_r=0\), only one pair can contribute, leaving some \(s\) with zero difference. Thus all \(m_r>0\). If both \(p,q\) are affine functions of \(r\), at most two different pair directions contribute, again leaving a zero. Write a nonaffine map of \(\mathbf F_3\) as a quadratic with nonzero quadratic coefficient.

**One affine, one nonlinear.** Reflect the roles of the shores if needed, and let \(q_r\) affine. At the missing Y-position, \(Y_r=M_X U_r\) relates the two nonzero \(U_r\) entries by
\[
 (U_r)_{q_r+1}/(U_r)_{q_r-1}=-m_{p_r-q_r+1}^{(X)}/m_{p_r-q_r-1}^{(X)}
\]
(up to inversion according to row convention; the superscript distinguishes multiplier coefficients from order magnitudes). Multiply the three equations. On the cusp slot aligned with the affine \(q_r\), the two chosen local positions are fixed and have equal local order: inversion makes its \(U\)-order triple an \(e_j\) ray. The other two slots sweep all three indices and cancel, including local leading units. Thus the product of left sides is a constant from bin names and signs alone. Since the nonlinear function \(p_r-q_r\) has value multiplicities \(2,1,0\), the right side is \(m_i^2/(m_jm_k)\) or its reciprocal for the three distinct multiplier coordinates. This is not an identity on the ordered \(A\)-curve. Indeed reflection maps \([m]\) to the reflected projective inverse \([(m_i^2-m_jm_k)_i]\). Intersecting a conic \(a^2=Cbc\) with the inverse-reflected conic cuts finitely in the torus: set \(a=1,b=t,c=1/(Ct)\). The adjugate coordinates are, up to a common factor, \(1-1/C,\ t^2-1/(Ct),\ 1/(C^2t^2)-t\). If the square is at the first one its constant square cannot match the product with nonzero \(t^3\) term; if at either other one compare the highest or lowest power. This holds for any reflection of the indices. The projective multiplier curve is nonconstant: for a nonsigned chart at least one shore is singleton at a raw cusp, whereas both shores have support at most two; a constant generic dense matrix and its inverse cannot relate them. For signed direct, the active cusp triple has zero sum and the inactive \((Q,-P,-1)\) (or its reflection) has nonzero sum \(K\), impossible through a fixed invertible circulant up to scale. For signed inverse, a constant projective multiplier would be orthogonal up to scale by the reflection/inverse relation; the singleton normalized quadratic norm is one, while the reciprocal inactive triple has nonzero sum of pair products \(K/(PQ)\) and so cannot have that normalized quadratic norm (zero sum is also impossible). Thus this conic condition confines \(A\) to boundedly many exceptional first triples.

**Both nonlinear.** In a quadratic \(a r^2+b r+c\) the pair-direction labels are \(a\ell-b\) as the complementary index \(\ell\) runs through three values. Opposite quadratic coefficients for \(p,q\) give an affine involution with a fixed direction, hence zero difference of squared norms there. Equal coefficients and equal linear coefficient also fail. Therefore \(q_r=p_r+br+c\) with \(b\ne0\), so \(u_s\) is a cyclic shift of \(y_{s+b}\). For each \(s\), the three raw hole indices of the quadratic \(p_r+sr\) have exactly one singleton \(r_*(s)\), bijective in \(s\). Hence up to permutation \(y_s\) has entries \(S-m_{r_*}-S/3,\ m_{r_*}-S/3,\ -S/3\), where \(S=\sum m_r\). In particular \(\gcd(y_s)=\gcd(S/3,m_{r_*})\), since \(S/3\) is integral by these actual weighted orders. For the unweighted raw integer order pair the gcd of all six entries is one: its square divides 9 by the \(q\)-difference, and gcd \(3\) would make that difference divisible by 27, since each \(q\) on centered integer triples is divisible by 3. Consequently
\[
 w_s=\gcd(y_s,u_s)=\gcd(S/3,m_{r_*(s)},m_{r_*(s+b)})
                         =\gcd(S/3,m_0,m_1,m_2)
\]
for each slot \(s\). Thus the three nonzero prescribed norm differences have the same absolute value \(9 w_s^2\) around an odd cycle, impossible. This excludes the last triple sector at generic \(A\).

## Count including exceptional fixed \(A\)

For generic \(A\) and names without the oriented repeat found in the direct pair calculation, no positive-dimensional fixed-\(A\) component through valid tuples can meet a cusp: solitary, paired and all-three possibilities have been ruled out. Charts, constants and equations used to mark exceptions are bounded-complexity tests on the original numerical names, retained under coherent specialization. At any exceptional **physical** \(A\) with regular Fourier coefficients the fixed-\(A\) locus still has dimension at most one: otherwise choose two circuit factors \(B,C\) with dominant pair projection, take \(B\) to a cusp while keeping \(C\) generically finite, then solitary is impossible, paired fixes its actual projective \(Y_C,U_C\) and finitely many raw values by the calculations above, and all-three contradicts \(C\) finite. This uses properness of the pair projection and applies even when the multiplier or its inverse has some zero entries. Thus each of boundedly many exceptional fixed \(A\)'s costs \(O(F)\), and a generic physical first leg costs \(O(1)\). Fourier-zero was already handled. This is \(O(F)\) known tuples on good numerical names. A repeated pair has only \(O(TJ^3)\) original block tuples and can use \(F^2D^{o(1)}\): if actual rank is three the independent slot is a coloop, and if smaller use the prior rank bound directly. Multiply by missing-bin \(T\).

Finally in four known coordinates, rank-four \(W\) violates the three-indicator test; a rank-three parity vector with support two also violates it, support four is the earlier full-support case, and support three is this theorem. For rank two, partition the coordinates by their values on a non-diagonal generator: at most three classes, giving \(3+1,2+2,2+1+1\) (or degenerate rank). The \(3+1\) case is covered by the coloop bound or lower actual rank, while [2+2](dot2-night-five-locked-pairs-budget.md) and [2+1+1](dot2-night-five-211-general-budget.md) are now covered. If the diagonal raises a rank-one actual space to rank two, the original \(F\) estimate already suffices. These are all cases. The cusp arithmetic and paired identity were checked independently; no Lean check is claimed.
