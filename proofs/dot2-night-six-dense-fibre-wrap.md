# The residual 2+3 Shifts orbit: dense fixed-pair fibres and the double-wrap obstruction

**PROVEN.** In the full actual rotation rank of the five known positions \((b+h,b,c,c+h,c-h)\), take a physical regular \(G=(1,2)\) pair. Let \(M_h\) be the circulant multiplier \(Y_H=M_h U_H\) of the three counterrotated group \(H=(3,4,5)\) arrays; it is an actual conjugate table from the Fourier quotient of \(G\). If its matrices and inverses are all entrywise nonzero, then the fibre in the three ordered \(H\)-bins is bounded whenever one \(H\) effective chart is not signed direct. In the all-direct case the same conclusion holds outside an explicit two-wrap obstruction depending on \(G\) alone. There is also a classification of tables passing that obstruction below. This does **not** make the regular joint projection \(O(F)\): a two-dimensional set of possible \(G\) pairs can still contribute \(F^2\).

## No triple cusp over a fixed dense table

For each \(h\) the centered order triples of the two aggregate shores have equal minima. Density of the matrix and its inverse forbids one leading entry (its image has three lowest entries, contrary to centered minimum equality unless both arrays were identically zero in order). Thus both triples have two minima, or both are zero. Nonzero triples have equal centered norms and the same three values up to cyclic shift.

Write the effective aggregate raw order arrays \(X,Z\), so \(Y(k)=X(k)+Z(k+1),U(k)=X(k)+Z(k-1)\). A cyclic equality of \(Y,U\) on centered triples says respectively \(Z=0,\ X=0,\ X=Z\). In the third case the nonzero \(X=Z\) is the negative of a rotation of \(Y\). Hence for each \(h\) the two centered aggregate raw orders are
\[
  \lambda_h v_h d_{p_h},\qquad d_p=3e_p-\boldsymbol1,\quad
  \lambda_h\ge0,\quad v_h\in\{(1,0),(0,1),(-1,-1)\}.
\]
Absorb any fixed row phases in \(p_h\). Unbraid the three distinct phase directions by averaging: the raw effective order matrix at slot \(j=0,\pm1\) is \(B_j=\frac13\sum_h\lambda_h v_h d_{p_h-jh}\), since each other slot's centered orders sum to zero. At an actual raw cusp this matrix is \(w_j>0\) times a basis of the centered integral lattice, because raw HOM orders are a lattice basis and the chart is in \(GL_2(\mathbf Z)\). Its product with any primitive integer linear functional on the two rows is primitive after division by \(w_j\). Also
\[
  \sum_j\epsilon_j w_j^2=0,\qquad \epsilon_j\in\{\pm1\},
\]
if all three are cuspidal. Indeed \(\|Y\|^2-\|U\|^2\) is an alternating bilinear form of the two raw order rows, so a chart multiplies it by its determinant, preserving the absolute nonzero one-cusp constant (times \(w_j^2\)). Average across \((h,k)\); distinct phase directions annihilate all centered cross terms. Equal aggregate norms prove the identity.

If at most two \(\lambda_h\)'s are nonzero or \(p_h\) is affine, choose \(j\) aligning the active phases and obtain rank at most one for \(B_j\), impossible if all three slots cusp. Otherwise, each \(j\) has one isolated \(h\) and a coincident pair, with each \(h\) isolated once. If all \(v_h\) agree there is again rank one. If exactly two agree, a primitive functional killing them and taking \(\pm1\) on the remaining direction gives \(w_j=\lambda_{\rm third}/3\) for all \(j\) (the raw vector \(d_p\) is primitive), incompatible with the signed equality of three equal nonzero squares. If all three are different, their sum is zero. At each \(j\) use the primitive functional killing the isolated direction and taking opposite unit values on the repeated pair. It gives \(3w_j=|\lambda_i-\lambda_l|\) for that pair. The largest of the three positive differences is the sum of the others, so again their squares cannot have a signed zero sum. This excludes every three-cusp boundary at the fixed dense table, with no restriction on the \(H\) charts.

A solitary cusp is impossible by the unimodular cusp order test. At a paired cusp the two-binomial argument in [the general five-position proof](dot2-night-five-slot-general-budget.md) first rules out having any nonsigned chart, by some rotation with at most two total minimum terms. Signed inverse gives singleton leading support, same polarization fails at a relative rotation aligning minima, and opposite depths must agree. Thus only two opposite signed direct cusps with equal rates may remain. These conclusions concern arcs of actual fixed-field valid components, not arbitrary independently rotated physical points.

## Two missing rows, the finite leg and the wrap condition

Take such a pair \(D,E\), \(D\) active on \(Y\), \(E\) on \(U\), with missing rows \(p_h,q_h\), respectively. Their phases are distinct affine functions of \(h\). Put \(r_h=p_h-q_h\), \(t_h=q_h+s_C h\), where \(s_C\) is the distinct phase slope of the third finite slot \(C\). In the convention \((M_h U)(k)=\sum_r a_{h,r}U(k-r)\), evaluating at \(p_h\) gives
\[
 \frac{U_C(t_h+1)}{U_C(t_h-1)}
 =
 \frac{a_{h,r_h+1}}{a_{h,r_h-1}}\,
 \frac{u_D(q_h-1+s_D h)}{u_D(q_h+1+s_D h)} .
\]
Here \(u_D\) is the finite oriented inactive triple of \(D\) from its name. The two active \(E\) coefficients are opposite up to common scalar, which cancels, including ramified arcs. This derives from precisely two nonzero input terms at the missing row. Interchanging shores and using \(M_h^{-1}\) gives the analogous formula for \(Y_C\) at \(p_h+s_C h\). If \(C\) has a non-direct chart, it cannot vary along any positive-dimensional fixed-\(G\) component (a varying ordered bin reaches a cusp and the other cusp patterns were excluded). Hence its finite values are the original physical ones at the regular starting point. The two formulas give both cyclic ratios in the fixed \(G\) field because named coefficients are in the common base. The **actual** automorphism \(c\) with \(b=h=0\) fixes \(G\) and cycles \(C\), so each ratio equals its cyclic translates; by positivity and product one it is one. Uniform \(Y_C,U_C\) force both effective coordinates, and hence the raw triple, to be constant, illegal. Thus in this case no valid positive-dimensional fibre can exist. The claim needs actual full \(V\) (or a proved equivalent automorphic lift), not merely \(W=V+\langle\boldsymbol1\rangle\).

In the all-direct case, multiply each displayed ratio over \(h\). Both the finite \(C\) ratios and inactive \(D\) ratios telescope, since each phase runs through all three rows. Thus \(\prod_h a_{h,r_h+1}=\prod_h a_{h,r_h-1}\), and conjugating in \(h\) gives equality of all three cyclic diagonals of slope \(r_h\). The inverse table has the same condition with the opposite slope. Outside these identities the bounded-degree fixed-\(G\) fibre has dimension zero. The test is not a universal algebraic identity: direct raw tuples \((1,2,4)\), \((1,3,5)\) yield nonzero rational coefficients with their cyclic wrap products unequal (modulo 101 all denominators were invertible; forward checks for the two slope orientations gave \(45,6,23\) and \(24,42,26\), inverse \(13,42,6\) and \(9,30,66\), in the respective row/convolution convention). This diagnostic does not establish properness in every pair of independently fixed numerical names.

## Algebraic form of the genuine double-wrap exception

For any such table of nonzero real kernel coefficients \(a_{hr}\), normalize each row by the real cube root of its product. Write the new table \(l_{hr}\). Reindex \(h\) so the forward wrap means all products on \(r-h=\mathrm{constant}\) are one; each row product is also one. In the affine plane \(\mathbf F_3^2\), the four lines through a cell partition the other eight cells, hence
\[
 l_{hr}=B_r C_{r+h},\qquad
 B_r^3=x_r=\prod_h l_{hr},\quad C_s^3=y_s=\prod_{r+h=s}l_{hr},\quad
 \prod x=\prod y=1 .
\]
The three \(x_r\)'s are fixed by the genuine order-three automorphism and the \(y_s\)'s cycle (both use the same common product normalizer). One can descend that common real cube root whenever needed: it is the real cube root of an invariant number, and the automorphism of the totally real field fixes it or extends by fixing it if it is not already in the field.

The adjugate circulant coefficients are, up to reversing indices and a common row factor, \(l_{hr}^2-1/l_{hr}=(l_{hr}^3-1)/l_{hr}\). Opposite wrap on the inverse is thus equality over \(K\) of the sums \(\sum_i(x_i y_{K-i}-x_i^{-1}y_{K-i}^{-1})\); this uses product one in each compared diagonal and \(\prod(z_i-1)=\sum(z_i-z_i^{-1})\) when \(\prod z_i=1\). If both \(x,y\) are nonconstant, transform at nontrivial frequency to obtain
\[
 F(y)=F(1/x),\qquad F(z)=\widehat{(1/z)}(1)/\widehat z(1).
\]
For a real nonconstant triple \(z\) of product one write \(z_j=s+t\omega^j+\bar t\omega^{-j}\). Then \(w=F(z)=\bar t^2/t-s\); with \(a=\Re w,b=\Im w\), product one gives
\[
 1=(3a^2-b^2)s+2a(a^2+b^2).
\]
Indeed \(t^3=|t|^2(s+\bar w)\) and \(|t|^2=|s+w|^2\). Except at \(w=\frac12\pm i\frac{\sqrt3}{2}\), this fixes \(s\) and \(t^3\), hence the triple up to cyclic permutation. Then \(y\) would be a cyclic permutation of the fixed triple \(1/x\), inconsistent with a nonconstant genuine cubic orbit. At the two exceptional values, Fourier inversion says \(1/z_i+z_{i\pm1}\) is constant. The associated fractional linear map has projective order three, and product-one forces the constant to be \(-1\); the triple is, up to the indicated orientation, \((u,-(1+u)/u,-1/(1+u))\). Thus the double wrap permits only one uniform factor (two projective table degeneracies), or this explicit Möbius order-three form simultaneously for \(y\) and \(1/x\). It is not excluded by positivity of the row sums: use \(y_0=2\cos(2\pi/7)\), its orbit under \(u\mapsto-(1+u)/u\), and \(1/x=(1,-2,-1/2)\). The real cube-root table above has all row sums nonzero, and rescaling each row makes all zero-frequency modes positive without affecting either wrap. This realizes an abstract circulant table, not a physical \(G\) factorization.

The dense triple-cusp lattice argument and the actual-field step were independently audited. No full nominal regular count, no Lean certificate.
