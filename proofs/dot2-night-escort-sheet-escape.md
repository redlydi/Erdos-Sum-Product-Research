# Exact Shifts lifts: weighted height cores and escape from affine sheets

**PROVEN.** A fixed-height ST estimate with true monochape multiplicities yields a weighted numerical-core alternative in the exact optimizer. Separately, a uniform physical law gives a genuinely dense same-law lift whose escort cannot concentrate on a small predefined affine-sheet atlas per name, irrespective of total ambiguity. These are simultaneous geometric restrictions on any failure, not an unrestricted solution.

## Weighted fixed-height incidence and combinatorial core

Use the exact original unprojected slice coordinates \(W=H+BV-AU\), \(x=AU,\ y=BV\). Fix one left numerical height \(H\), group its states by the point \(P=(A,B)\), and let a right state with \(h=W-H\ne0\) project to the line
\[
 -(U/h)A+(V/h)B=1 .
\]
This projection coalesces right states with the same projective coefficients, even across distinct shifts. If \(P\) has multiplicity \(p_P\) and the projected line multiplicity \(r_\ell\), each geometric incidence \(P\in\ell\) supports at most \(\min(j_H p_P,r_\ell)\) actual edges, when \(j_H\) caps retained edges sharing a raw shape at one exact left state of this height. Indeed along the dyad \(x/h=A U/h\) is fixed. For any exact right state and this geometric left point, the raw \(x,h\) determine the ID, whose centers determine the exact preceding state. This is a true cap, not multiplication of aliases.

Layer-cake at integer levels \(k\) and [Szemerédi–Trotter](https://trotter.math.gatech.edu/papers/38.pdf) yield for a single height
\[
 I_H\ll j_H^{1/3}(p_H r_H)^{2/3}+j_H p_H+r_H ,
\]
where \(p_H,r_H\) count the respective exact states eligible in that pool. Indeed the numbers of threshold points/lines are at most \(\min(1,j_H/k)p_H,\min(1,1/k)r_H\); sum their \(2/3\)-power product, splitting at \(k=j_H\). The linear terms sum exactly the appropriate multiplicities. At one left state, a fixed shape gives a genuine scalar link \((h,x/c_i)=(h,s h/c_i)\) over distinct shifts, with no center-coordinate approximation. Thus \(j_H\le N\) or any smaller actual such link bound under failure. The dual inequality at a right numerical height is identical.

Build the simple numerical graph of **used** height pairs \((H,W)\) in the exact slice. Give each opposing height its actual cap \(j_H,j'_W\). Repeatedly delete any height whose sum of opposing cap weights over its remaining *distinct* numerical neighbors is at most \(K\), and orient its removed edges outward. In the pool \(W\to H\), every exact right state is eligible for left-sheet costs summing at most \(K\). Therefore \(\sum_H j_H r_H^2\le K n_R^2\), and Hölder on the nonlinear terms gives \(K^{1/3}(n_Ln_R)^{2/3}\). Use the mirror argument for the other pool. Linear terms are \(O(N(n_L+n_R))\) since the cap per state and the number of opposing shifts are at most \(N\). Integrating with the actual ambiguity bounds \(\int n_s^2\ll bD_s\), \(\int n_s=O(b)\) shows: if \(\sqrt{D_LD_R}\) is sufficiently smaller than \(a^3/K\) in the dense optimized core (\(a\gg N^{3-2\rho}\) under failure), there is \(\gg ba\) actual mass lying over the remaining numerical graph in which **every** height has opposing-cap sum \(>K\). For constant caps \(J\) this is a minimum numerical-degree threshold \(K/J\). This is not a rectangle, not the ambient complete difference graph, and cannot be replaced by an ordinary low-degree claim about exact states. The simpler \(J,N\) substitution without peeling forces \(\sqrt{D_LD_R}\gg a^3/(JN)\) if the edges in shape-incidence caps \(\le J\) carry \(\gg ba\); otherwise there is equivalent mass on genuinely long constant-shape scalar stars.

## A uniform physical law still gives a dense lift

Use the uniform law on all actual edges of the chosen original input (or its positive-sign half as in the actual frame construction), push to tested labels and keep physical multiplicity. For any law, put \(f_j=\mu^{*j}, E_j=\|f_j\|_2^2, P_j=f_j^2/E_j,\gamma_j=E_j/E_{j-1}\). The Hellinger affinity of \(P_m,P_{m-1}(\cdot-x)\) is \(A_x=D(x)/\sqrt{E_m E_{m-1}}\) with \(D(x)=\sum f_m(z)f_{m-1}(z-x)\). Always \(\mathbf E_\mu A_x=\sqrt{\gamma_m}\), since \(\sum_x\mu(x)D(x)=E_m\). Their overlap is at least \(A_x^2/2\) by Hellinger–total variation, so the **average** overlap is at least \(\gamma_m/2\). For this uniform law it is \(\int I/M\) on the same homogeneous exact lift, with \(M\asymp bN^3\). Thus under failure there is a uniform-physical same-law lift with \(\int I\gg ba\), \(a=N^3\gamma_m\), and normal core pruning works. Pointwise KKT and the optimal escort *upper* arguments are not claimed for this uniform law.

## Dimension descent under the same law

Jensen before integration gives for every finite test set \(S\)
\[
 \gamma_j P_j(S)\le \mathbf E_{w\sim P_{j-1}}\mu(S-w).
\]
Here subtraction means multiply by the inverse on multiplicative coordinates. \(P_0\) is a point mass. For the uniform original physical law, largest point mass \(\alpha\ll N^{-3}\) and largest of the three coordinate masses \(\eta\ll N^{-1}\). Indeed each h row has \(\le bN^2\) IDs, whereas a fixed normalized multiplicative leg gives at most one original endpoint per appropriate covering center. This also handles duplicate tested labels.

A constant-coordinate line \(L\) gives \(P_j(L)\le\eta/\gamma_j\). If all three coordinates vary, write its equations \(U=A(H-a), V=B(H-b)\), \(A,B\ne0\). As \(w\) varies the pullbacks \(L-w\) have slopes \(A/w_U,B/w_V\) and poles \(a-w_H,b-w_H\), and are distinct affine lines for distinct \(w\). Cauchy and the preceding Jensen pullback give for \(j\ge2\)
\[
 (\gamma_jP_j(L))^2
  \le {\bf E}_{w,w'\sim P_{j-1}}\mu((L-w)\cap(L-w'))
  \le \alpha+\|P_{j-1}\|_2^2
  \le \alpha+\alpha/\gamma_{j-1}.
\]
The first term uses point atoms only, the second is exact equality of \(w,w'\), bounded by the maximum predecessor point mass from Jensen. If the constant coordinate is U or V the earlier estimate uses \(O(N^{-3})\) instead of \(\eta\) in this application.

For an affine terminal sheet \(S:H=t+dU+cV\), with \(dc\ne0\), the pullback is a true incidence between \(x=(h,u,v)\) and predecessor coefficient point \((d w_U,c w_V,t-w_H)\), given by \(h=u d w_U+v c w_V+t-w_H\). This parameter map is invertible affine. Cauchy on the \(P_{m-1}\)-side conditions on two independent one-letter \(x\)'s; equal ones cost \(\alpha\), distinct compatible ones impose two independent affine equations on the coefficient point and hence restrict \(w\) to a line. Therefore
\[
 (\gamma_mP_m(S))^2
   \ll \alpha+\frac{\eta+\sqrt{\alpha/\gamma_{m-2}}}{\gamma_{m-1}}
       \qquad(m\ge3).
\]
If one coefficient vanishes, either it is a single coordinate sheet or two distinct compatible projected points instead fix the two active predecessor coordinates; this gives no worse a bound (equal projected pairs have probability \(O(N^{-3})\) by the active normalized leg). With \(m\ge3\) fixed and failure, \(\gamma_j\ge E_j^{1/j}\ge N^{-2\rho m/j}\) at these lengths by Fourier log-convexity. Hence
\[
 \sup_{\text{affine sheets }S}P_m(S)
 \ll N^{-1/2+2\rho+\rho m/(m-1)} .
\]
For the other shore at \(m\ge4\), use \(j=m-1\) and invert both multiplicative coordinates (energies unchanged), giving exponent \( -1/2+\rho m[2/(m-1)+1/(m-2)]\). Relevant exact named geometric sheets are obtained by absorbing the fixed name's nonzero gauge scalars into their coefficients. In particular a *predetermined* atlas of \(K\) terminal affine sheets per name can carry substantial integrated mass \(\gg ba\) only if \(K\gg N^{1/2-4\rho-\rho m/(m-1)}\) (use the \(\Delta=N^3\) degree cap times the summed \(P_m\) sheet masses). An atlas that changes freely in every block must pay for its union, not take this assertion as a prohibition on those changing atlases.

There is a sharper version when the largest one-letter ray atom \(\delta_r=\sup_r\mu(u/v=r)\) is small. A nontrivial predecessor line in the dual above has constant \(H\) only if the two letter rays \((u,v)\) are proportional (rank-one determinant). Thus the \(N^{-1}\) constant-height term in the last bound can be replaced by \(O(\delta_r/N)\); constant-U or constant-V contributes \(O(N^{-3})\) as noted. In the uniform law \(\delta_r\ll\min(1,b/N^2)\), since fixed two gauges and a normalized ray prescribe the raw ratio, then at most one actual pair at each shift. For \(b\lesssim N^{3/2}\) this makes sheet escape essentially \(N^{-3/4+O(\rho)}\) instead of \(N^{-1/2+O(\rho)}\).

These statements bound prescribed sheets and numerical core pressure even for arbitrarily large whole-state ambiguity. They do not prove that failure forces a small atlas, nor forbid the remaining large-core alternative. No Lean certificate.
