# The opposite-determinant hat family in regular six-position Shifts

**PROVEN.** In the actual regular five-known \(2+3\) orbit \((b+h,b,c,c+h,c-h)\), take one G chart \(\widehat T_g=(x^{-1}(1+x)^g,1+x)\), fixed integral \(g\ge5\), and the other G chart arbitrarily in a fixed effective \(GL_2(\mathbb Z)\) menu. One H chart is arbitrary nonsigned effective \(GL_2(\mathbb Z)\), the other two signed anharmonic. Then the contribution to the inherited packet count is \(O(D^{o(1)}TJ^5F)\), with the same inventory and hypotheses as the [triangular theorem](dot2-night-arbitrary-h-triangular-g.md). The reflection of that proof sends \(g\) to \(2-g\) after its real raw reparametrization, so the same holds for \(g\le-3\). The cases \(g=0,2\) are triangular-equivalent, not new. This proof does not include \(g=1,3,4\) (and their reflected equivalents).

## Exact single-fast census

Write \(a>0\) for the fast cusp rate, \(p=(g-5)a\). On the ordered raw cusp in the frame \(x\) has orders \((-1,1,0)\), \(1+x\) has orders \((-1,0,1)\). The fast Y/U arrays are \((1-g,0,g-1)a\), \((2-g,-2,g)a\). Use the same nonnegative eight-dimensional cone certificate as the triangular theorem, replacing its two fast columns by \((-4,0,4)\), \((-3,-2,5)\) and common excess \((-1,0,1)\). The four signed homogeneous coordinates of the designated H encode its first two X/Z orders, and two nonnegative coordinates are the rates of the signed H legs. Use the same exact clipping, test every positive ray subset in each cone, and quotient masks only by cyclic rotations of the relative phase when both signed rates vanish. See [the certificate](../research/check_dot2_hat_shifts.py).

If a signed H rate is positive, both are, on opposite shores. On all active rays \(t=0,\ y\ge |z|+a\) in scaled signed coordinates, and their phases have positive spikes. Thus the designated H has positive raw rate; its integral unscaled first two Laurent orders \((x,y),(z,t)\) satisfy \(t=0,\ y>|z|\). If \(z=0\) its determinant is 0; otherwise \(|yz|\ge2\). This contradicts unimodularity. If both signed H rates are zero, the designated H must cusp, since the finite H's all together cannot tie the unique fast Y minimum for \(g\ge5\).

For the remaining seven masks write \(A=a/b>0\), with \(b\) the designated H rate, and unscaled integral triples \(X=(x,y,-x-y)\), \(Z=(z,t,-z-t)\). There are three relative phases; the table uses the lexicographically least cyclic rotation. Equate minimum term orders with
\[
  Y_H=(x+t,y-z-t,-x-y+z),\qquad U_H=(x-z-t,y+z,-x-y+t).
\]
Here digits \(0,1,2\) are the Y indices and \(3,4,5\) the U indices with 3 subtracted.
 
| Masks \(q=0,1,2\) | Extremal equalities and strict inequalities | Consequence for \(xt-yz\) |
|---|---|---|
| 0134/04/03 | \(t=0,y=0,z=A\) | 0 |
| 03/03/04 | \(t=A,z=-A,x=A(1-g/2)-y/2\) | kept for coefficient comparison |
| 03/04/034 | \(t=0,z=A,y=A(g-3)\) | \(-A^2(g-3)\), \(A\) integral |
| 03/04/04 | \(z=A-2t,\ 0<t<A\) | \(A(t-A)(g-3)\), \(A=z+2t\) integral |
| 03/04/34 | \(z=A-2t,\ t<0\) | \(A[-A(g-3)+(g-2)t]\), \(A=z+2t\) integral |
| 03/13/04 | \(z=A-2t,\ t>A\) | \(A(t-A)(g-3)\), \(A=z+2t\) integral |
| 03/14/04 | \(t=A,z=-A,x=A(1-g/2)-y/2\) | kept for coefficient comparison |

Every discarded absolute determinant differs from 1. This also follows by running the [exact symbolic substitutions](../research/check_dot2_hat_determinants.py). No numerical cap on either matrix or gauge has been used.

## The two leading-coefficient obstructions

Take the slow G \(B\) generic finite and the two signed H \(C,E\) finite on the lifted arc. They have nonzero raw \(x_i,1+x_i\) since the two numerical products are fixed and nonzero. Let \(R_J(i)=Y_J(i)/U_J(i)=Z_J(i+1)/Z_J(i-1)\) denote ratios of leading coefficients (including the appropriate Puiseux powers when considering orders). Use \(q=r-h,\ s=-h\); at \(k=s\) the phases for \(A,B,H,C,E\) are \(0,s,q,q-s,q+s\), and all phases shift together when \(k\) increases.

* **03/03/04.** At the first two phases the binomial is same-index \(k=s\). Multiply each of their equations over \(s\) independently. The \(B,C,E\) cyclic ratios each telescope, and the same fast \(R_A(0)\) occurs in both. Consequently the cube of \(R_H(0)/R_H(1)\) is 1. The equality of orders of these two ratios similarly gives that the remaining raw \(Z_H(2)\) has order zero, since all three orders sum to zero. The quotient (up to inversion) is \(Z_H(2)^3/\prod Z_H\) in leading units. Its comparison is against a cube root of unity, not simply 1 unless realness is established.

  A primitive Laurent row \(Z_H\) whose order is zero at one raw cusp is a nonzero constant times \(1+x\), \(x/(1+x)\), or \(-x\), up to inversion. Indeed order zero at \(x=0\) means its \(x\)-exponent is zero; at \(\infty\) the two exponents sum to zero; at \(-1\) its \(1+x\)-exponent is zero. Divide by the nonzero unit at that cusp, which cancels out in the quotient. On the original positive raw physical triple the product of those normalized factors is real and is respectively strictly larger than 1, strictly between 0 and 1, or negative, allowing inverses. Thus the reciprocal product cannot be any cube root of unity. This uses the actual positive names, not an assumed positivity of arbitrary complex residues.
* **03/14/04.** Compare the same-index binomial at \(q=0,s+1\) with that at \(q=1,s\) (where \(k=s+1\)). Their phases \((A,B,H,C,E)\) are \((0,s+1,0,2-s,s+1)\) and \((1,s+1,2,2-s,s+2)\). All \(B,C\) factors cancel and the \(A,H\) leading ratios depend only on the fixed phases. Thus \(R_E(s+1)/R_E(s+2)\) is one constant for all \(s\), necessarily a cube root of unity. The product of \(R_E\) is 1, so their moduli are all 1, and all three \(Z_E(i)\) have the same modulus.

  For a signed anharmonic leg \(E\), \(Z_E\) is proportional to \(x\), \(1+x\), or \(x/(1+x)\), up to inverse and sign. Let \(P=\prod x_i,\ Q=\prod(1+x_i)\) be its positive raw names from the original real triple. The strict physical inequality \(Q^{1/3}>1+P^{1/3}\) persists as a statement of the fixed names. If all \(|x_i|\) are equal, triangle inequality gives \(Q^{1/3}\le1+P^{1/3}\); if all \(|1+x_i|\) are equal, triangle inequality gives \(|x_i|\ge Q^{1/3}-1\) for every \(i\), again a contradiction. In the remaining case \(|x_i/(1+x_i)|=(P/Q)^{1/3}=:r_0<1\). Then \(|1+x_i|\le1+r_0|1+x_i|\), so \(Q^{1/3}(1-r_0)\le1\), also a contradiction. The proof holds for the finite complex leading residue, not only positive residues.

The two arguments rule out a dominant component on both G bins. The inherited [fixed regular G fibre theorem](dot2-night-six-shear-closure.md#fixed-physical-g-constant-sparse-offset-excuses-no-field-ambiguity) for one nonsigned H remains valid without a new assumption. Combining the absence of dominance and fixed-degree bounded regular fibres with the existing grid counting gives the one-term nominal bound. These are restrictions on one already reduced regular orbit. No arbitrary-configuration extraction or iteration is claimed.

The two coefficient arguments and modulus signs were independently checked, as were the integral determinant cases and cone census. Lean checks the local rational telescoping identity, not dominant projection nor the tropical certificate.
