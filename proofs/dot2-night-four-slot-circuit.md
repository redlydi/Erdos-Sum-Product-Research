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
