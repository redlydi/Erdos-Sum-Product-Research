# Infinite triangular shear families in the six-position Shifts orbit

**PROVEN.** In the full genuine regular pattern \((b+h,b,c,c+h,c-h)\), take one G chart \(T_g\), the designated H chart \(T_e\), and the other two H charts signed anharmonic, where
\[
  T_a:\ (X,Z)=(x(1+x)^a,1+x),\quad g,e\in{\mathbb Z}\setminus\{0\}.
\]
The remaining G chart is an arbitrary fixed effective \(GL_2(\mathbb Z)\) matrix. The nominal one-term bound \(O(D^{o(1)}TJ^5F)\) holds if **\(g=e\)** or **\(|g|=1\) or \(|e|=1\)**. This extends [the unit-shear closure](dot2-night-six-shear-closure.md). Other pairs of exponents, the nonregular fringe, and unrestricted Shifts are not settled.

## Exact unbounded parameter test

Fixed regular G fibres are bounded for any nonsigned H and two signed by the [fixed-offset argument](dot2-night-six-shear-closure.md#fixed-physical-g-constant-sparse-offset-excuses-no-field-ambiguity). To exclude dominance use the fast-G-only arc, with its companion B generic finite. For positive \(p\) the \(T_p\) Y and U raw cusp order arrays are \(( -p-1,2,p-1),(-p,0,p)\); for \(T_{-p}\), after one cyclic shift, they are \((-p-1,p-1,2),(-p,p,0)\). Both have the common unique minimum at index 0 and the U minus Y order minimum is 1. Thus the usual common H minimizing rows give \(Ew=\mathbf1\). On the positive diagonal and on either sign of axes where one exponent is \(+1\), the difference of the two H shore orders at each slot has no parameter term: the coefficient of p in the designated H slot is the same on both shores. Consequently E is constant on the integer halfline \(p\ge1\).

Use independent H orientations, normalizing the common rotation by r. A feasible polyhedron at any p has a vertex (there is no line because \(w\ge0\)), cut out by a row basis of E and enough independent coordinate axes or pair-min comparison hyperplanes from the nine correlations. The row coefficients of each such extra hyperplane are affine in p in only the first rate column, and the right-hand side is affine in p. Therefore its determinant is affine, the first Cramer numerator is affine, and the other two are at most quadratic. After choosing each sign of the nonzero integer determinant and clearing it, nonnegativity and all six-term comparisons in each row are integer polynomial tests of degree at most two. Enumerate exact integer intervals using linear inequalities or completed-square comparisons with an integer square root of the discriminant, plus exact equality at the real roots that are integers. No search cutoff in p or bound on heights is used.

The [quadratic certificate](../research/check_dot2_shear_triangular.py) finds no surviving vertex when one exponent is \(+1\) and the other is negative or a distinct positive integer. On the positive diagonal, for all \(p\ge1\), it finds only the reflected H shear at the same rate, with the other two H legs finite: \((w_0,w_1,w_2)=(1,0,0)\). The primary support masks always equal those at \(p=1\) on this diagonal: for \(r=h\) the sole minimum on both shores is \(k=-h\); for \(r=h-1\) it is \(k=-h\) on Y and \(1-h\) on U; for \(r=h+1\) both minima sets are \(\{-h,-h-1\}\). These follow by substituting the displayed raw orders (all gaps on the complement are positive for \(p\ge1\)). Near the candidate vertex the E basis forces any feasible nontrivial tangent to be a positive multiple of \((0,1,1)\), exactly the forbidden lexicographic tangent of the [fast-only test](../research/check_dot2_shear_fast_only.py) in all 144 sign/rotation patterns. Thus the isolated boundary remains the only possibility.

## Matched positive exponent: leading coefficients exclude the boundary

On the isolated fast \(T_p\) cusp replace the leading G triples in the previous proof by
\[
  Y=(u^{p+1},-PQ/u^2,-Q^p u^{1-p}),\qquad
  U=(Qu^p,-P,-Q^p/u^p).
\]
The H shear has the reflected arrays with its \(u',P',Q'\). In the \(r=h\) and \(r=h-1\) binomials multiply over the three s indices to get
\[
 \theta=(u/u')Q'/Q,\quad\theta^3=1,\quad
 ((u/u')^{p+1}P'/P)^3=1.
\]
Write \(t=Q/Q'>0\), so positivity of \(P'/P\) gives \(u/u'=\theta t\), \(P'/P=t^{-(p+1)}\) and second normalization \(\theta^{p+1}\). The finite \(Z_C\) projective factors are unchanged from the unit-shear proof, and the powers in \(W_C[-s]\) are now \(\theta^{-(p+1)s}W_B[s]W_E[s-1]\) projectively. The same \(\alpha_s,\beta_s,\zeta_s\) notation as in the unit proof yields finite factors \((\theta^p\alpha_s\zeta_s/\beta_s,1,\theta^{p+1}\zeta_s,\theta\alpha_s)\) in the \(r=h+1\) four-term equality. They were checked symbolically modulo \(\theta^3=1\) in all three residue classes of p. Fast ratios respectively are \((\theta^{2p} t^{p+1}/Q,1,\theta^{2p-1}t^p,1/(Q\theta))\). Thus
\[
 \alpha_s(1-t^{p+1}\zeta_s/\beta_s)=Q(1-t^p\zeta_s).
\]
If E moves, multiply over s and use its signed-chart cusp exactly as before: the left product has pole exactly order 6 and the right at most order 3. If E is constant, generic \(\alpha_s\) forces \(t^p\zeta_s=t^{p+1}\zeta_s/\beta_s=1\); products give \(t=1\), then the constant moduli of effective E coordinates, contradicted by the original positive cubic names. Thus even the remaining diagonal boundary is impossible.

## Negative pairs and unit-modulus axes

Simultaneously reverse all cyclic indices and (h,r), and replace each effective leg by \(X'_k=X_{-k}/Z_{-k},\ Z'_k=1/Z_{-k}\). Its Y and U triples reflect and acquire the **same** legwise scalar \(1/\prod Z\); the true equations are unchanged. This maps \(T_{-p}\) to \(T_p\) up to a common harmless X sign on the Möbius raw parameter \(y=-x/(1+x)\), \(1+y=1/(1+x)\). More generally it changes every triangular exponent's sign, preserves the signed menu up to constant factors and keeps the remaining G chart unimodular. The transformed ordered raw bin is Möbius-isomorphic to the old irreducible one. Its new names have \(P_y=-P_x/Q_x<0\), \(Q_y=1/Q_x>0\). On the negative diagonal both fast names \(P_y,P'_y\) therefore have positive ratio, which is all the unit-root comparison needs. Their transformed cusp orientations remain available, and in the constant E case invert the effective composed chart to its *original positive* raw coordinates to use the strict AM–GM name obstruction. This proves the matching negative diagonal via the positive analysis; the axis tests transfer directly by the same reflection. Bounded fixed-G fibres then give the claimed regular \(O(D^{o(1)}TJ^5F)\) count through the original bounded-degree name inventory.

No general Lean certificate. The finite computations and exact interval checks are supporting certificates, not a proof of full rational AC.
