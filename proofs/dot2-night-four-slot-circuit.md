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

## Independent shore swaps: aggregate count by exceptional-name catalogues

The standard-menu **aggregate** bound also survives swapping the two shores independently on the known slots. This does not claim per-name \(O(F)\) in every swapped case. On a swapped slot put \(z=-1-x\); then the two entries in the swapped pair are \((-z,-(1+z))\), or their reciprocals. Constant signs can be divided out of the determinant columns. The oriented bin parameters change from \((P,Q)\) to \((-Q,-P)\); write \((p_i,q_i)\) for these signed names. The quantities \(K_i=q_i-p_i-1>0\), \(L_i=p_iq_i>0\), and \(I_i=L_i/K_i^3\) are unchanged. Each \(p_i,q_i\) is nonzero and the two within a slot have the same sign. The finite cusp and ratio formulas above are algebraic in the signed names; if a finite mate denominator has a zero or pole on the first bin, exclude its bounded-degree divisor. There is no assumption that arbitrary general integer monomial matrices admit this substitution.

* **All inverse.** The two equations for the leading square ratio and their elimination are unchanged with signed names. They use nonzero coefficients; no positivity is needed to eliminate the square ratio. The resulting equality for the first bin is still nonidentical by the O/M test. This gives per-name \(O(F)\).
* **Mixed.** Put slots 2 and 3 of opposite sign as before. After the same reparameterization, the unmatched cusp and matched same-order cusp still have unique leading poles. In matched opposite order eliminate the leading ratio between the previous two determinant equations. Their necessary polynomial at the first positive physical pair \(A,C\) is
\[
 p_3 A_0 C_1(p_2 A_0 C_2+q_2 A_1 C_0)
 +p_2 A_1 C_2(q_2 A_1 C_0+A_2 C_1)=0.
\]
The coefficient of \(p_3\) is nonzero at every such positive triple since \(p_2,q_2\) share a sign. If the function is not identically zero, use the usual bounded exceptional first points, hence per-name \(O(F)\). If identically zero, fixed first and second names determine at most one \(p_3\), by evaluating at any one positive first triple. Exchange both product columns globally and reparameterize the variable bins by \(z\mapsto-1-z\) to get the same conclusion for \(q_3\). A nonidentical condition from either orientation suffices for per-name counting. Thus only boundedly many third names can escape for each fixed first two names, across the finitely many cyclic alignments and sign/swap types. This does not require the two leading coefficients in the swapped charts to have the original all-positive signs.
* **All direct.** In an aligned matched cusp, equal H and equal O/M order still gives a unique positive leading expression because the physical first-column factors \(A_i,C_i\) share a sign after reparameterization and hence all \(A_iC_j>0\). For opposite order the first ratio has two nonzero coefficients (each within-slot \(p_i,q_i\) shares sign), and the cross-multiplied \(\Psi\) is still necessary even if either leading coefficient in the second test is zero. Its first three cusp tests now give
\[
 (q_3-p_3)(p_1+q_2)=q_2 q_1-p_2p_1,\quad
 (q_2-p_2)(q_3+p_1)=q_3q_1-p_3p_1,\quad
 (p_2+1)q_1=(p_1+1)q_2 .
\]
If \(p_1+q_2=0\) the first forces \(p_2=-q_1\) (a prescribed second name), otherwise it fixes \(q_3-p_3\). If \(q_1-p_1\ne q_2-p_2\) the second then fixes \(q_3\); if the differences are equal, the third forces the first two signed names identical since their common difference is \(>1\). This is an exceptional-name catalogue, not a positivity argument for the signed bins. For unmatched finite-third cusps, unequal \(I\) still excludes by the permutation test on \(y_i=x_i(1+x_{i+1})\) (after reparameterization); relabel as needed. When all \(I\)'s agree, the same tangent ratios as above are algebraic for the signed names. Vanishing of both minors forces the two cross-term sums equal, hence \(\det[(1,p_i,q_i)]_{i=1,2,3}=0\). For two fixed distinct signed names, the third therefore lies on their line and on \(pq=I(q-p-1)^3\). A line is never contained in this cubic: the vertical case is immediate, and \(q=ap+b\) would force \(a=1\) by the cubic coefficient, leaving nonconstant quadratic versus constant. Thus only boundedly many third names escape. A repeated first pair is itself a prescribed second name.

When the catalogue fixes one known name from the other two, its cost in the original accounting is \(O(J^2T)\) rather than \(J^3\). Use the old \(F^2\) rank-two index bound on that catalogue and \(T\) for the missing name, to get \(O(J^2T^2F^2)\), up to the previous subpower loss. Off the catalogue the new bound is \(O(J^3TF)\). Both are within \(H_*^4\) for \(H_*=\max(J,\sqrt{JTF})\). The rank-one and coloop branches are as before. Consequently the entire standard-or-swapped signed four-slot packet menu meets that nominal aggregate threshold, still with neither arbitrary monomial charts nor unrestricted larger-packet packing.

For the known chart reduction at fixed moment \(m\), this extends the conditional packet criterion from "all minimal packets have at most three slots" to "all minimal packets have at most four slots" in this menu: the mixed estimate has its preceding subpower factor times \(\max(F^{-2},T/(JF))^m\). No claim that all configurations or all fixed moments satisfy this packet hypothesis.

## Beyond four slots: a necessary synchronous-boundary condition

This is a partial higher-arity result, not a counting improvement. Suppose there are \(t\ge4\) known rotation slots with a single character relation \(\sum_i\epsilon_i v_i=0\) over \(\mathbb F_3\) (all \(\epsilon_i\ne0\)); the tests for every allowable rotation hold. Fix the first leg at a physical positive distinct standard triple and fix \(v_1=0\). Consider a varying **effective positive standard** slot 2 meeting its H/O/M cusp. Every other slot cannot stay noncuspidal at that boundary, even when those finite slots have independent bounded monomial charts.

Indeed set \(Z_i(U,V)=U_iV_{i+1}/(V_iU_{i+2})\) on each finite leg, with \(\prod_i Z_i=1\). These ratios are nonzero off the cusps for monomials. At the H row \(p=-v_2\), the leading determinant requires
\[
  Z^{(1)}_p\prod_{i=3}^t Z^{(i)}_{p+v_i}=1.
\]
Writing \(a_i=p+v_i\), the allowable constraint is \(\sum_{i\ge3}\epsilon_i a_i=p\sum_{i\ge2}\epsilon_i\). If its right coefficient is zero, the same choices of the other indices work for each \(p\); the first ratio triple is constant. Otherwise the three \(p\)'s cover all hyperplanes. Reparameterize by \(b_i=\epsilon_i a_i\). Since there are at least two finite slots \(i\ge3\), changing any two \(b_i,b_j\) by opposite amounts shows each function \(Z^{(i)}(\epsilon_i b_i)\) has the same constant successive multiplicative ratio \(\zeta\). Hence \(\zeta^3=1\), and the product-one normalization makes all these values cube roots of unity. The displayed equality again gives \(Z^{(1)}_p=1\) by positivity. Both cases contradict a positive distinct standard first triple: \(Z_i=y_i/y_{i+2}\) with \(y_i=x_i(1+x_{i+1})\), and constant \(y_i\) would make all \(x_i\) equal by the rational inverse. This proof can relabel to any varying standard positive slot and its chosen H/O/M cusp.

For example, with four known standard positive bins (a five-slot circuit), after fixing the first actual leg, a valid surface component cannot be a rational graph over any two of the other elliptic bins. A rational map from their product to the remaining elliptic curve extends and decomposes as a translation plus a sum of the two elliptic homomorphisms by [abelian-variety rigidity](https://www.jmilne.org/math/xnotes/AVs.pdf). At a chosen cusp in the first varying factor, the condition just proved forces the image of the whole other elliptic factor into finitely many cusps, so that homomorphism is zero. Now fix the first varying factor at a physical value where the image is noncuspidal (there is a valid physical tuple by hypothesis) and take a cusp in the second varying factor: the image stays finite, contradicting the same boundary condition. Positive-dimensional curves with simultaneous cusp arrivals and surfaces that project by a nontrivial correspondence are **not** ruled out. No five-slot \(O(F)\) count is claimed.

## A finite, exact tropical certificate for additional monomial matrices

A checkable subclass of genuinely nonstandard \(GL_2(\mathbb Z)\) pairs also admits the per-name \(O(F)\) count. Hold the first positive finite triple fixed (arbitrary invertible monomial pair there). Write \(M,N\) for the effective exponent matrices on the other two bins. Cusp order vectors of \((x,1+x)\) are \(H=(-1,-1),O=(1,0),M_0=(0,1)\). For the second bin choose the H/O/M cusp. Compute the six determinant orders \(a_{ij}=\langle M_1,v_i\rangle+\langle M_2,v_j\rangle\) for \(i\ne j\), \(v=(H,O,M_0)\), with \(M_1,M_2\) the matrix rows. If these have a unique minimum, a finite noncuspidal third bin is excluded. For each permutation \(w\) of the cusp vectors of a third bin, and each required counterrotation \(l\), define \(b_{ij,l}=\langle N_1,w_{i-2l}\rangle+\langle N_2,w_{j-2l}\rangle\) (cyclic subscripts, reindex by the second rotation). If for every real \(\lambda>0\) at least one of the three six-term lists \(a_{ij}+\lambda b_{ij,l}\) has a unique minimum, simultaneous cusps are impossible. This is purely a leading-order test; it neither assumes signs of complex local parameters nor discards repeated physical indices.

The test is finite and exact: for each permutation gather the positive breakpoints where two of the six linear functions meet, across all \(l\), and test each breakpoint plus a rational representative of every complementary interval. A nonvertical algebraic solution component would meet the chosen cusp by surjectivity; its positive ratio of pole orders would violate this test. Any vertical component containing a physical solution is excluded by the existing positive permutation lemma and minimality: an invertible monomial matrix provides nonconstant independent monomials with nonconstant ratio. Thus at every actual first leg there are boundedly many completions, as before.

As a reproducible finite check, among the 104 integer \(2\times2\) matrices with entries in \([-2,2]\) and determinant \(\pm1\), 7,216 of the 10,816 ordered pairs pass the stated **counterrotation** predicate for the selected H/O/M cusp. This was computed with reduced positive rational breakpoints, exact cross multiplication, and mediants as samples (for the final ray take the last endpoint plus 1). Example passing pair:
\[
 M=\begin{pmatrix}-2&-1\\-1&-1\end{pmatrix},\qquad
 N=\begin{pmatrix}-2&-1\\-1&0\end{pmatrix}.
\]
Failure of the predicate is inconclusive (in particular tied leading terms may force impossible algebraic cancellation, as in the direct standard-chart proofs). The statistic does not imply the remaining matrices, same-rotation tests, or all larger packets are covered. It supplies a concrete next finite check for any actual fixed atlas rather than a blanket statement about \(GL_2\).
