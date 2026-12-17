# Four-slot rank-two circuit: a one-index bound in standard positive charts

**PROVEN in the stated regime.** For three known ordered positive bins with names \((P_i,Q_i)\), let \(E_i\) be the irreducible ordered bin curve/normalization for \(x_{i,0}x_{i,1}x_{i,2}=P_i\) and \(\prod_k(1+x_{i,k})=Q_i\), with the usual six cusp permutations described below. Assume the three branches used are positive and distinct, and the effective known monomials after solving for the fourth slot are exactly \((x,1+x)\), with positive exponent in both known factors. In the rank-two circuit consider the three inherited **counterrotated** determinant tests
\[
  \det_{i=0,1,2}\left[1,\
    A_i B_{i+j}D_{i-j},\
    (1+A_i)(1+B_{i+j})(1+D_{i-j})\right]=0,\qquad j=0,1,2. \tag{1}
\]
Indices are modulo 3, \(A,B,D\in E_1,E_2,E_3\) respectively. Impose the true minimality condition that the aggregate pair \((A_iB_i,(1+A_i)(1+B_i))\) is not jointly constant. If the three values
\[
 K_i=Q_i-P_i-1,\qquad I_i=P_iQ_i/K_i^3
\]
are not all equal, then the number of solutions in lists of at most \(F\) ordered legs per bin is \(O(F)\), uniformly in the lists and names. The bounded constants come only from the fixed degrees and finitely many cyclic shifts. This is a genuine no-coloop case of the [first team's circuit exception](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/fced0d38ef1a170fb7d1a21eb3e11cc36e908263/proofs/dot-round-19-packet-coloop-recovery.md). It counts distinct actual ordered-leg tuples; any further duplication by physical labels, index-to-leg multiplicity, and the choice of missing bin require their own original bounds. One must verify (1) on truth-preserving known-only specialization before using this result; it is not permission to rotate arbitrary physical legs, change shifts or centers, or ignore arbitrary signed monomial charts.

## Boundary calculation

For one bin, with \(s=\sum x_i\) and \(u=1/s\), the roots of \(X^3-sX^2+(K-s)X-P\) at infinity, in the three cusp positions H,O,M, satisfy
\[
 (x,1+x)\sim(u^{-1},u^{-1}),\quad (-Pu,1),\quad(-1,Qu).
\]
Since \(P,Q\ne0\), the finite boundary of the ordered torus has none of \(0,-1\) without some root at infinity, and the three types above exhaust the boundary. Relabel the three known character slots so that \(I_1\ne I_3\); the rank-two character relation has the same counterrotation form (possibly reverse the cyclic generator).

Fix a positive actual \(A\). A projective component of solutions to (1) with varying \(E_2\) must meet an \(E_2\) cusp of type order H,O,M by surjectivity of its projection. If \(E_3\) is not at a cusp there, the leading term in (1), with the H-row \(p=-j\), is
\[
 A_p(1+A_{p+1})D_{-p}(1+D_{-p+1})
 = A_{p+2}(1+A_p)D_{-p+2}(1+D_{-p}).
\]
Write \(y_i=x_i(1+x_{i+1})\) for either triple. These three equalities say that \(y^{(3)}_{-p}\) is a common scalar times \(y^{(1)}_{p+2}\). But \(\sum y_i=K\) and \(\prod y_i=PQ\) exactly on a bin. Hence \(I_3=I_1\), a contradiction. This step does not use a count of intersections of image curves.

If \(E_3\) also meets a cusp, choose one of the three allowed \(j\) and reorder rows cyclically so the H's align at row zero. In order H/O/M on both bins, the leading terms in the determinant have positive coefficient \(A_0 C_1+A_2 C_0\) (where \(C_i=1+A_i\)); impossible. In opposite order the leading terms are
\[
 \frac{Q_3 A_0 C_1+P_3 A_2 C_0}{u_2}
 -\frac{Q_2 A_0 C_2+P_2 A_1 C_0}{u_3}.
\]
All displayed numerators are positive at the fixed physical \(A\), so pole orders agree, and the leading ratio \(r=\operatorname{lc}(u_2/u_3)\) is \(N_0/D_0\), the ratio of these numerators. The next counterrotation, arranging paired positions O/O, M/H, H/M, gives
\[
 r=N_1/D_1,\qquad N_1=Q_3 A_1 C_2+A_2 C_0,\quad D_1=A_1 C_0+Q_2 A_2 C_1.
\]
Thus \(\Psi=N_0D_1-N_1D_0\) must vanish on the fixed first leg (one of finitely many cyclic versions). This uses no cancellation of unequal pole orders, and holds in any finite ramification of the cusp parameters.

## Nonidentity and counting

The Laurent coefficient tests at the first bin cusps H,O,M and H,M,O show that an identically zero \(\Psi\) requires
\[
 (Q_3-P_3)(P_1+Q_2)=Q_2Q_1-P_2P_1,\qquad
 (Q_2-P_2)(Q_3+P_1)=Q_3Q_1-P_3P_1 .
\]
With \(W_i=Q_i-P_i\) these imply \(W_3=(Q_2W_1+P_1W_2)/(P_1+Q_2)\) and \(Q_3(W_2-W_1)=P_1(W_3-W_2)\). Positivity forces all \(W_i\) equal. The M,H,O coefficient similarly gives \(Q_1/(P_1+1)=Q_2/(P_2+1)\); since \(W_1>1\), it follows that \(P_1=P_2=P,\ Q_1=Q_2=Q\). Finally the O,H,M coefficient after these equalities gives \((Q_3P+P_3)(Q-1)=P(Q_3Q-1)\), which forces \(Q_3=Q,P_3=P\) since \(Q-P>1\). These four coefficients were independently checked, including with Wolfram. Thus \(\Psi\) is nonidentically zero when \(I_1\ne I_3\).

Outside \(O(1)\) exceptional first legs, there is no nonvertical solution curve. A vertical solution curve containing a valid positive tuple would, with the first two bins fixed, force the first determinant to vanish identically on \(E_3\). The first team's positive-permutation test rules this out by the not-jointly-constant aggregate and the three distinct third legs/ratios. Bounded degrees give \(O(1)\) isolated pairs for each nonexceptional first leg. At each exceptional first leg the same positive-permutation test gives \(O(1)\) third-leg choices for each fixed physical second leg, at cost \(O(F)\). Summing proves the claim.

**OPEN:** equal \(I\) for all three bins, the identical bin case, other effective signed monomials, and a valid way to iterate the savings across arbitrary high moments. In particular no full AC follows. Heterogeneous names with the same \(I\) really share the ordered cubic image \(y_i/K\) with sum 1 and product \(I\). First-order boundary terms need a separate check there; no unverified extension is included.

## Independently audited extension to equal \(I\) but nonidentical bin names

**PROVEN.** The same \(O(F)\) count holds under the original standard effective signs whenever the three bin names \((P_i,Q_i)\) are not all identical. For equal \(I\) the paired-cusp test already applies, since the four coefficient tests prove that \(\Psi\) is nonidentically zero for nonidentical names. The remaining issue is an unmatched \(E_2\) H/O/M cusp with finite \(E_3\) limit. The following first-order calculation, independently recomputed by the circuit researcher and the auditor, uses unnormalized determinants.

At the unmatched cusp define \(y_i=A_i(1+A_{i+1})\), \(u_i=A_i(1+A_{i+2})\), \(\lambda=K_3/K_1\), and let \(z\) denote the forced \(E_3\) leg vector. Its \(y\)-triple must be \(z_l(1+z_{l+1})=\lambda y_{2-l}\), by the order-zero equations. It is uniquely recovered by \(z_l=(\lambda y_{2-l}+P_3)/(1+\lambda y_{1-l})\), an exact rational inverse from \(z_l(1+z_{l+1}(1+z_{l+2}))=z_l(1+z_{l+1})+P_3\). At the physical first leg these denominators are positive. Put \(w_i=z_{-i}(1+z_{-i+2})\).

For each \(p=-j\) write \(r=p+1,s=p+2\). The derivative of the \(j\)-th scaled determinant \(u_2 D_j\) with respect to the cusp parameter \(u_2\), holding \(E_3\) fixed, is
\[
 B_p=\lambda K_2 y_p y_s-Q_2u_p w_p+P_2u_r w_s+u_s w_r .
\]
For clarity, let \(a,b,e\) be the aggregate first-leg factors \(A_i z_{i-j}\) on rows \(p,r,s\), and \(c,d,f\) the corresponding \((1+A_i)(1+z_{i-j})\). The leading equality is \(ad=ec\). In the constant coefficient of the *unscaled* determinant, the numerator terms are \(ed-Q_2af+K_2 ec+P_2bc\); in particular the last term is \(P_2bc\), not a quotient containing \(b/a\). This gives the displayed \(B_p\).

A nonzero tangent on the ordered cubic \(\sum y_i=K_1,\ \prod y_i=P_1Q_1\) is \(\dot y_i=y_i(y_{i+1}-y_{i+2})\). Its sum and logarithmic product derivatives vanish. Transfer this tangent to \(E_3\) by the displayed scaled permutation. The order-zero determinant derivative in that direction is
\[
 C'_p=\lambda(y_p\dot y_s-y_s\dot y_p)=\lambda y_p y_s(K_1-3y_r).
\]
The tangent is nonzero at the positive point because not all \(y_i\) coincide (the rational inverse would then make all \(A_i\) equal). A nonzero two-column minor for \(B,C'\) yields an isolated intersection by the analytic inverse function theorem and hence no curve through that boundary point.

If every such minor were identically zero as a rational function on \(E_1\), test at its H/O/M cusp \(t\to0\). There \(y\sim(1/t,-P_1Q_1t^2,-1/t)\), \(u\to(Q_1,-P_1,-1)\), and \(w\to(Q_3,-1,-P_3)\) by the rational inverse for the forced \(E_3\) triple. The ratio \(B_0/C'_0\) tends \(K_2/K_1\). Both \(C'_1,C'_2\) tend \(-3\lambda P_1Q_1\); \(B_1,B_2\) tend to the negatives of
\[
 Q_2P_1+P_2Q_3+Q_1P_3,\qquad
 Q_2P_3+P_2Q_1+P_1Q_3 .
\]
Consequently both sums would equal \(3\lambda P_1Q_1 K_2/K_1=3I K_1K_2K_3\). The product of the three terms of each sum is \((I K_1K_2K_3)^3\). Equality in AM–GM forces all six cross terms \(P_iQ_j\), \(i\ne j\), to be equal, hence all \(P_i\) equal and all \(Q_i\) equal. This contradicts nonidentity of the names. Some minor is therefore a nonzero bounded-degree rational function; only \(O(1)\) first legs are exceptional. This completes the extension by the same isolated-point and positive-permutation count.

**Remaining regime:** all three names identical, arbitrary effective signed monomials, and arbitrarily large moments. In the first team's explicit \(J,T,F\) accounting the genuinely identical-name standard branch has only \(O(JT^2)\) known-name choices rather than \(J^3\) and thus nominal contribution \(O(JT^3F^2)\) times the previous subpower loss, bounded by the nominal quadratic budget when \(T\le J\). This bookkeeping is conditional on that chart accounting and does not resolve other signed branches.

## Effective signs in the same unswapped standard chart

**PROVEN.** Allow each known slot to be \((x^\sigma,(1+x)^\sigma)\), \(\sigma=\pm1\), with the same simultaneous sign on both factors. Form the three tests (1) with these effective coordinates. Retain the same actual positive-bin and minimality assumptions. If the known signs include both signs, the solution count is \(O(F)\) with no bin invariant or distinct-name restriction. If all three are minus, there are only \(O(1)\) possible exceptional first legs and again \(O(F)\) solutions. Together with the previous plus case this supplies the nominal four-slot bound in the unswapped standard signed menu, including the explicit identical-name residue of the all-plus case. This is not a reduction of arbitrary \(GL_2\) menus.

**Mixed signs.** Label slot 2 negative, slot 3 positive, and write \(A_i,C_i>0\) for the actual effective first coordinates (with either sign). Take an H/O/M cusp of the raw second bin, parameter \(t\), and use \(u\) at a possible raw third cusp. In the effective second slot its three pairs lead as \((t,t),(-(P_2t)^{-1},1),(-1,(Q_2t)^{-1})\). If the third slot remains finite and away from its cusps, the unrotated determinant has a unique double pole from the O,M pair, impossible. Align the two high positions in some rotated test as before. In the same cyclic order the next rotation has row pairs O/M, M/H, H/O; the unique leading term \(A_0 C_1/(P_2Q_2 t^2u)\) cannot cancel. In opposite order the first determinant leads as
\[
  \frac{A_1C_2}{P_2Q_2t^2}
 -\frac{A_0 C_2/Q_2+A_1 C_0/P_2}{u}.
\]
It forces the same pole orders and positive leading ratio \(u/t^2\). The next rotation leads as
\[
  \frac{A_0 C_1 P_3}{P_2Q_2t^2}
 +\frac{A_1 C_0+A_2 C_1/Q_2}{u}.
\]
Both coefficients are positive, contradiction. The leading orders argument works even on complex branches: it is the first equality which forces the indicated leading ratio to be positive real. No nonvertical component is possible for any actual first triple.

**All minus.** The unmatched finite-third cusp is ruled out by the same unique double pole. In an aligned cusp with the same order the O,O and M,M pair gives a unique pole of order \(1/(t^2u^2)\). In opposite order the first determinant leads as
\(A_1 C_2/(P_2Q_2t^2)-A_2 C_1/(P_3Q_3u^2)\), so the orders are equal and the leading square ratio \(u^2/t^2\) equals \(A_2 C_1P_2Q_2/(A_1 C_2P_3Q_3)\). In the next rotation the first row is O/O, with first coordinate \(A_0/(P_2P_3tu)\); the other rows are M/H and H/M. The leading term is that first coordinate times the difference of the other second coordinates, giving \(u^2/t^2=C_2Q_2/(C_1Q_3)\). Thus \(A_2 C_1^2P_2=A_1 C_2^2P_3\) must hold. It is not a rational identity on the first bin: take the first-slot cusp with row 1 at O and row 2 at M, so the ratio \(A_2 C_1^2/(A_1 C_2^2)\) is \(\bigl[x_1/(1+x_1)^2\bigr]/\bigl[x_2/(1+x_2)^2\bigr]\to0\). This leaves only boundedly many first triples with a nonvertical component. Vertical valid components/isolated pairs are handled by the same positive-permutation argument; for the inverse third monomials their two coordinates and the ratio are all distinct on positive distinct legs as required.

These sign expansions were derived and checked in independent calculations. They apply after confirming the effective sign menu literally matches the raw bin coordinate and its translate by 1. In particular swapping/combining exponent rows by a general monomial matrix is not a legitimate reduction to this list.
