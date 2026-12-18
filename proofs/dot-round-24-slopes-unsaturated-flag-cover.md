# Slopes XXIV: polynomial flag cover by original unsaturated packet groups

**Theorem (elementary proof; independent audit requested).** Fix a genuine physical direction dictionary on \(b\) coordinates as in Round XXIII. All its occupied rows admit a partition with at most \(b\) strata such that:
* The surviving actual rational word spans form a strictly descending chain of flats.
* At a stage with current word span of dimension \(d\), use the **ordinary unsaturated** packet group \(H_0\) of the current rows: collect and split only actual vanishing rank-\((h+1)\)-minors into genuine numerical zero packets, with any fixed choices of minimal packet decompositions. The removed stratum lies in at most \(d^2\) actual cosets of this particular \(H_0\).
* Over the complete flag there are at most \(\sum_{d=1}^b d^2\le b^3\) coset pieces. No high-order kernel is absorbed, no enlargement by signed subsums is used, and no rows are lost.

Thus one can keep the smaller ordinary defect groups, with polynomial rather than exponential cover cost, by working on an actual flag of word subconfigurations. These are **not all cosets of the same top-level \(H_0\)**. In particular this does not assert \(\#(S/H_{0,\mathrm{top}})\le b^3\).

### One step

Use the current set \(I\) of rows. One may form the actual direction matrix \(M_i=(-r_iw_i^t,w_i^t)\) in the original bounded physical word coordinates, so even after restricting to a flat the definitions use genuine original short rows. Put \(d=\dim_{\mathbb Q}\operatorname{span}\{w_i:i\in I\}\). For rank and kernel calculations both form domains restrict to this \(d\)-dimensional space, giving the same row rank. The genuine physical calibration supplies a nonzero kernel vector there, hence \(h=\operatorname{rank}M\le2d-1\). Generate \(H_0\) in the common ambient rational multiplicative group from the chosen packets of all the original-coordinate vanishing \((h+1)\)-minors of these current rows. Take a finite abelian quotient \(G\) of \(\Gamma/H_0\) separating its distinct occupied cosets (residual finiteness). At every \(\chi\in\widehat G\), all the original rank-\((h+1)\)-minors still vanish by packet homogeneity, so restricted twisted rank remains at most \(h\).

For each character choose a generic solution \(X_\chi,Y_\chi\) on the current span: all guard functionals individually achievable there are simultaneously nonzero, and choose a nonzero solution. This is possible over \(\mathbb C\) because rank is \(<2d\). Its denominator form \(X_\chi\) is not identically zero: otherwise \(Y_\chi\) vanishes on all current words, so by spanning it too would be zero. In particular some guard is achievable at every character. The two sets of form columns give spaces \(U,V\subset\mathbb C^{\widehat G}\) of dimensions at most \(d\).

Each row \(i\) of color \(g\) supplies a denominator witness \(f_i\in U\) with \(D_gf_i\in V\), supported exactly on the characters where its guard is viable. This includes the trivial character. For any one \(g\) there is one complex linear combination \(f_g\) of its witnesses whose support is the **union** of their supports (avoid finitely many proper coefficient hyperplanes). Still \(D_g f_g\in V\) since all these rows have that same twist color and \(D_g f_i=r_i^{-1}(Y_\chi(w_i))_\chi\). By the [partial-support trace inequality](dot-round-24-slopes-partial-support-integral-defect.md),
\[
 \frac1{|G|}\sum_{\chi}\#\{g:\text{some row of color }g\text{ is viable at }\chi\}
 =\sum_g|\operatorname{supp}f_g|/|G|\le d^2 .
\]
Choose one character at or below this mean. Its viable rows therefore form a stratum covered by at most \(d^2\) actual \(H_0\) cosets. Every row remaining after deleting that stratum satisfies \(X_\chi(w_i)=0\), in the same proper complex hyperplane. Its rational word span has dimension at most \(d-1\), since rationally independent words are also complex-linearly independent. Recompute the rank and ordinary packet group on the remaining actual rows and repeat. Nonempty strata and dimension decrease terminate the process. This proves the theorem.

### Shared-palette, composite-modulus consequence

Apply this independently to any \(t\) honest simultaneous physical palette dictionaries on the same row set. Their joint flag/coset partition has at most \(L=\prod_{j=1}^t b_j^3\) cells, with no row-independent witness assumption. Within each nonempty fixed cell, all actual slopes belong to a single coset of \(H_*=\bigcap_j H_{0,j,\mathrm{stage}}\) in the common integral group. These intersections may differ between cells. For \(p^a\parallel M\), let \(D_p\) be the actual image of the cell's \(H_*\) in the full rational-prime valuation lattice reduced mod \(p^a\); a socle pivot set of size \(\dim_{\mathbb F_p}D_p[p]\) detects all of \(D_p\) (use the [finite-character note](dot-round-24-slopes-finite-character-joint-carrier.md)). Take the union of such actual prime coordinates across \(p\mid M\). If at most \(r\) distinct coordinates are needed in every cell and at most \(B\) actual cell slopes have the same full exponent vector mod \(M\), the Round XXIII original submeasure with thick rows \(q_i\ge Q_0\) satisfies
\[
 \|\widehat\mu_*\|_{2m}
 \le Q_0^{-1/2}
 +(2m-1)^{r/2} Q_0^{-1/(4m)}
 B^{(m-1)/(4m)}
 (L/N)^{1/4+1/(4m)} .
\]
Here is the multiplicity change to the [XXIII weighted bound](dot-round-23-slopes-common-defect-rank.md). Normalize a nonempty cell of original mass \(\alpha\), with \(w_{\max}\le 1/(N\alpha)\). On the nonzero part of the honest same-row secant law, two additive valuation-shell queries at each pivot coordinate reveal its true integer slope exponent. Consequently each leaf \(l\) groups at most \(B\) slope names; its mass \(u_l\le B w_{\max}\). The largest individual mixed secant atom is still at most \(w_{\max}/Q_0\), since the mixed group records the full row slope and a first point plus the difference determines the second. Freezing one draw yields
\[
 \sum_l\|\widehat D_l\|_{2m}^2\le
 (w_{\max}/Q_0)^{1/m}\sum_l u_l^{2-1/m}
 \le B^{1-1/m} w_{\max} Q_0^{-1/m}.
\]
The two-copy Cauchy bound and the shell estimate as in XXIII produce the displayed \(B\)-power. Summing \(\alpha^{1-\theta}\) across cells costs \(L^\theta\), \(\theta=(m+1)/(4m)\), by Hölder. No further split of a row's points was made: its original weight and minimum retained thickness are preserved.

For a failed true law the inherited residual has norm at least \(N^{-\rho}/2\) and \(Q_0=N^{2-2\rho}\). Even with \(b_j=O_m(N^{2\rho})\), the available flag/coset cost is only \(N^{6t\rho+o(1)}\). Thus at every composite modulus having small multiplicity on the cells, some genuine cell must incur logarithmically many detecting coordinates (when \(t\) is fixed sufficiently small and the exponents give a positive margin). The conclusion no longer assumes mild Smith torsion or a narrow minor. However a different cell might account for the obstruction at each modulus, and no rank upper bound or universal contradiction is proved.
