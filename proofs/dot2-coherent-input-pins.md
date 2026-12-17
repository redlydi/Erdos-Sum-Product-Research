# Coherent input pins, long physical repair support, and a saturation barrier

Use the row-transversal version of the [exchange certificate](dot2-unit-repair-coresets.md): under all-law failure at \(\tau=N^{-2\rho m}\), put \(K=\lceil A_m N^{2\rho}\rceil\). Among any nonempty admissible family of \(K\)-point transversals, minimize genuine energy. If an exterior \(x\) can be adjoined while preserving the hereditary admissibility property (before deleting any old entry), then every swap with \(x\) is legal, and \(P_D(x)\ge E(D)/2\ge\tau/2\). Here and below \(m\) and other word parameters are fixed before \(N\to\infty\).

## Slopes: test only true slope products

Let \(P_i=(x_i,y_i)\) and \(r_i\) be the actual source coordinates. For every integer vector \(n\) on the source transversal, with \(\sum n_i=1\), \(\|n\|_1\le 2m-1\), and \(|\operatorname{supp}n|\le t\), compute its unique possible output slope \(s=\prod r_i^{n_i}\). If \(s\) is an original slope not among the support slopes, forbid \(\sum n_iP_i\) from belonging to the original line \(L_s\). This property is hereditary. On adding a point with abscissa \(x\) on a fresh line \(r\), all new forbidden tests use its coefficient \(q\ne0\); since \(s\ne r\), the incidence equation has exactly one possible solution in \(x\):
\[
 q\big((r-s)x+t_r\big)+\sum_{\rm old} n_i(y_i-sx_i)=t_s. \tag{2}
\]
There are only \(O_{m,t}(K^{t-1})\) patterns. Crucially there is no extra factor \(N\), since \(s=r^q\prod_{\rm old}r_i^{n_i}\) is determined by the pattern. This remains true when testing previously occupied slopes which are not in the support, allowing arbitrary deletion during a swap.

* If \(2\rho(t-1)<2\), the exceptional count is \(o(N^2)\) in every fresh row. Admissible \(K\)-sets exist by greed, and every nonexceptional exterior point admits a genuine relative repair but every reduced repair uses **more than \(t\) distinct source rows**. This includes \(t=300000\) for the stated \(\rho\). In the large-moment regime this is a structure theorem, not an improvement to known small fixed-moment coverage.
* For every such point the repair count is at least \(K^{m-1}/2\) indexed words since \(E(D)\ge K^{-m}\) by positional coincidences. A fixed reduced coefficient vector of \(\ell=\|n\|_1\) accounts for at most \(C_m K^{(2m-1-\ell)/2}\) words: the extra occurrences are matched opposite pairs. Thus for each such point, some odd \(\ell>t\) has at least \(c_m K^{(\ell-1)/2}\) distinct actual reduced exponent vectors realizing the same slope AND planar point; different points have disjoint vector families. The word length \(\ell\) can be made common on a fixed positive fraction of the rows and points by successive pigeonhole. These are exact sparse fibers rather than unrestricted rank information.
* Without a hypothesis on \(K^{t-1}\), take \(t=2m-1\). If no admissible \(K\)-set exists, take any smaller maximal admissible transversal. Otherwise take an admissible \(K\)-set minimizing energy. In the latter case no exterior point can be adjoined: its resulting unit repair from the old set would already contradict admissibility at the true exterior slope. Thus in either case take a palette of \(\le K\) which pins **every** exterior actual input \(x\) by (2), where \(q+\sum n_i=1\) and \(|q|+\sum|n_i|\le2m-1\). In particular a full untouched row needs \(N^2\) distinct coherent patterns, each producing a single abscissa. Sources and target rows in these patterns are true, but the output on \(L_s\) is not required by the inverse to be one of its physical points. Repeat on row complements for \(\gg_m N^{1-2\rho}\) disjoint palettes over a common untouched core. This is a reversed input-pinning obstruction, not the unit-output-repair theorem.

## Shifts: the only free one-input pin is a true homothety

The analogous word fixes the target shift \(s=\sum n_i h_i\). Hold every atom but one fixed, with exponent \(q\ne0\), source raw pair \((x,x+h)\), and a proposed target center pair. The pin equation is
\[
 A(x+h)^q-Bx^q=s,\qquad A,B>0 .
\]
For \(q>1\) this is a nonidentity polynomial (if the leading terms cancel, the next coefficient includes \(qAh\ne0\)); for \(q<0\) the poles at \(0,-h\) are disjoint, and clearing denominators gives at most \(2|q|\) roots. For \(q=1\) the only identity is \(A=B=s/h>0\), in which the mapped raw pair is literally \((s/h)(x,x+h)\). This pins the same \(x/h\) shape, not an arbitrary geometric degeneracy.

Let \(C\) be the numerical center palette, \(Q_m=\max_{1\le|q|\le2m}|C\cdot C^{-q}|\), where \(C^{-q}=\{c^{-q}:c\in C\}\). Forbid short exact coherent incidences into any target center pair which are nondegenerate in **every** active source atom. If a freshly added point participates in such a pattern, the values of \(A,B\) compatible with its source and target centers number \(\le Q_m^2\) for fixed other atoms. Thus the new forbidden points per row are \(O_{m,t}(Q_m^2 K^{t-1})\). When this is \(o(bN^2)\), greedy admissible \(K\)-sets exist, and all but this many points per exterior row have true relative repairs. Among these, any repair using \(\le t\) distinct sources must be degenerate at some input and hence the actual target has shape \(x/h\) of a source label. There are at most \(K\) such points in each row. This gives genuinely broad source support on all other eligible points, in particular for \(b=1\) and \(2\rho(t-1)<2\). It does not claim that the count is small for unrestricted polynomial \(b\).

## Saturation alone can hold on coherent small transversals with excellent AC

**Exact obstruction.** Fix \(k>1/\rho\) and \(m\ge2k\). Use even \(N\), dyad slopes \(a_i=g^{2i}\), \(g a_i\), with integer \(g\) much larger than \(m\). Choose \(k\) groups of \(L=\lceil N^{2/k}\rceil\) positive digits \(\delta_{j,d}\), all distinct powers of an integer base large enough to have no signed relation with individual coefficients bounded by \(2m\). Take any \(N^2\) different sums \(w\) choosing one digit per group. These are distinct from the single digits and 0. Parametrize the two true rows of dyad \(i\) by
\[
 P_{i,0}(w)=(X_i+w/a_i,Y_i+w),\quad
 P_{i,1}(w)=(X_i+U+w/a_i,Y_i+V+g w).
\]
For *any prescribed rational intercept table*, choose
\[
 X_i=\frac{V-g a_i U-(t_{i,1}-t_{i,0})}{(g-1)a_i},
 \qquad Y_i=t_{i,0}+a_iX_i .
\]
All endpoint distinctness follows by choosing generic rational \(U,V\): the coefficients of \(V\) in \(x\) distinguish dyads and those of \(U\) separate a pair; the coefficients of \(U\) in \(y\) distinguish dyads and those of \(V\) separate a pair. An actual \(m\)-fold first-coordinate equality must have matching dyad multisets since the coefficient of \(V\) is the dyad count sum weighted by \(1/a_i\), with unique bounded signed base-\(g^2\) expansion. Thus uniform \(E_m\le m!(N/2)^{-m}\).

Allocate pairwise disjoint palettes having one dedicated dyad for each digit and a base dyad, using one true point on each occupied row. In each dedicated dyad replace one common ordinary \(w\) on both rows by that digit, or by 0 on the base dyad. Retain all other ordinary points, so each row is full. A digit dyad difference gives \((U,V+(g-1)\delta)\) with slope factor \(g\). Summing the \(k\) digit differences and subtracting \(k-1\) base differences gives \((U,V+(g-1)w)\) with factor \(g\), exactly the step from the low to the high physical point in ANY exterior dyad. Inverse the signs for the reverse pin. Exterior sentinel \(w=\delta\) or 0 uses only its one matching digit or base dyad. Including the pinned point with coefficient \(+1\), the full absolute length is at most \(4k-1\le2m-1\), and the output is an actual point of the partner line, outside the palette. Thus every such sparse palette is saturated: no exterior point can extend its full coherent-avoidance property.

Finally these palettes themselves satisfy that property. For a proposed forbidden word with signed count \(1\), let \(C_i\) be the total signed count of dyad \(i\), \(B'\) the signed count of all high rows, and \(s=g^\epsilon a_\ell,\ \epsilon=0,1\), its exact proposed slope outside the support. The coefficient of \(V\) in \(\sum n_i(y_i-sx_i)-t_s\) is
\[
 \big(1+(g-1)B'-s\sum_i C_i/a_i\big)/(g-1).
\]
For it to vanish, the bounded signed Laurent expansion in base \(g\) requires \(C_i=\mathbf1_{i=\ell}\) and \(B'=\epsilon\): the left-hand dyad exponents all have parity \(\epsilon\), while the other expression has only digits \(1-B'\) in degree zero and \(B'\) in degree one. Otherwise generic \(U,V\) exclude incidence. Since the target row is not in the word, in dyad \(\ell\) only its partner can have coefficient 1; each other dyad contributes a multiple \(a_i'\) of its own high-minus-low difference. Their signed sum must be \(+1\) or \(-1\), and the vertical condition requires \(\sum a_i' w_i=+w_\ell\) or \(-w_\ell\) with the same sign. If \(w_\ell\) is a private digit this contradicts bounded dissociation because it is not among the other dyads; if it is the base digit 0, dissociation forces all other coefficients zero, contradicting their signed sum. Hence every palette is coherent and consists of one point per source row. There are \(\gg_k N^{1-2/k}\) disjoint palettes, each using \(O_k(N^{2/k})\) source points, strictly below the failure-scale bound \(N^{2\rho}\).

This refutes deriving AC simply from impossibility of coherent input saturation, even if the whole intercept table is arbitrary and pins reach actual partner points. It does NOT supply the simultaneous **relative repair** inequality of the exchange theorem, and does not refute AC.
