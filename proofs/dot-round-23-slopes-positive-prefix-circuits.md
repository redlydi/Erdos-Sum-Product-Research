# Slopes XXIII: one positive terminal and all of its true one-slot punctures on common disjoint books

**PROVEN inverse.** Continue [the pin-free quadrature](dot-round-23-slopes-pinfree-terminal-quadrature.md) for the actual uniform \(U\). Write \(p_h=U^{*h}\), \(e_h=\|p_h\|_2^2\), \(e_0=1\). Suppose \(e_m\ge N^{-2\rho m}\). The aim here is more specific than an arbitrary signed representation of a single record: positive mixed \(j\)-sum representations of an original terminal AND positive mixed \(j-1\)-sum representations of **every** true puncture of the same original word. These yield an integer mixed circuit with positive multiplicities on both shores and a geometric consequence in the actual prime-valuation torus.

## At the original moment

Apply (2) in the preceding note with \(k=m\) to the whole opposite target list, and \(k=m+1\) to that whole list together with the deleted position of the first list. The free slots are exactly the remaining positive \(m-1\) draws; the known target sum pin is their true terminal \(t-z_i\). Interchange the lists as well. Since \(D_{m+1}=m+1\), the extra power in (2) is only \(N^\rho\). Thus taking \(L=\lceil N^{4\rho}(\log N)^C\rceil,\ C>3\), works at the original \(j=m\). The unconditional accuracy of every book used below is that of (1). Using one collection of round-wise disjoint books, \(1-o(1)\) of the original true collision posterior has near-full fraction of all \(K\asymp_m N/L\) rounds simultaneously approximating all \(2m\) positive prefix probabilities and the common positive terminal at relative error \(o(1)\). This latter assertion follows by averaging over rounds, not by a union bound over all possible terminal values.

## Near-optimal book exponent on a neighboring moment

Assume \(m\ge16\), take \(s=\lfloor\sqrt m\rfloor\), and set
\[
  \lambda={2\rho m\over m-s}+{2\rho m\over s(m-s+1)}
          =2\rho+O(\rho/\sqrt m).
\]
There is a \(j\in\{m-s+1,\ldots,m\}\) at which the same simultaneous positive conclusion holds with \(L=\lceil N^\lambda(\log N)^C\rceil\). The reference law here is the **original physical \(j\)-collision posterior at that \(j\)**, not the projection of the \(m\)-collision posterior, and \(j\) may depend on the input. All constants are uniform over its finitely many possible values at the given \(m\).

Indeed \(d_i=\log_N(e_{i-1}/e_i)\ge0\) is nonincreasing by Hölder log-convexity. Its sum up to \(m\) is at most \(2\rho m\). Hence for some such \(j\),
\[
 \log_N\kappa_j=d_j-d_{j+1}\le {2\rho m\over s(m-s+1)},\qquad
 \kappa_j=e_{j-1}e_{j+1}/e_j^2 .
\]
Under the original \(j\)-collision, an actual positive prefix \(v=t-z_i\) has mass \(p_{j-1}(v)q(v)/e_j\), with \(q(v)=\sum_z U(z)p_j(v+z)\) and \(\|q\|_2^2=e_{j+1}\) by Fourier. For an empirical positive prefix law \(b\) from \(j-1\) disjoint books one gets directly
\[
 {\mathbb E}_{j,\mathrm{coll}}\left|b(v)/p_{j-1}(v)-1\right|
 \le\sqrt{\kappa_j}\,\|b-p_{j-1}\|_2/\|p_{j-1}\|_2 .
\]
The right side follows by Cauchy applied to \(\sum_v q(v)|b(v)-p_{j-1}(v)|\). On the fixed good master realization of all books, telescoping as before yields
\[
  \|b-p_h\|_2/\|p_h\|_2\ \ll_m\
     \sqrt{\log N/L}\,N^{\rho m/h}
\]
for a product \(b\) of \(h\) positive books at \(h=j-1\) or \(j\): use \(e_h\ge e_m\) and (1) at \(L^{2h}\). The stated choice of \(\lambda\) absorbs both this factor and \(\sqrt{\kappa_j}\) at \(h=j-1\). For the unpunctured \(t\), its original \(p_j^2/e_j\) law costs no curvature. Markov/averaging over finitely many punctures and all rounds give the claim.

## A bounded-arity positive mixed circuit that uses no guessed source row

Fix one of the good original true \(j\)-collisions, \(t\) its common positive terminal. In each of its good rounds choose **one shared positive** \(j\)-word \(A\) representing \(t\); for every slot \(i\) of one original shore choose a positive \(j-1\)-word \(B_i\) representing its actual \(t-z_i\). The \(B_i\) can be drawn from the *same* negative-side book system, or one may allocate separate disjoint books to every mask at only a fixed factor in \(K\). Use source row names for \(A\) entirely disjoint from all \(B_i\). Then
\[
 z_i=A-B_i\quad(i=1,\ldots,j),\qquad
  (j-1)A=\sum_{i=1}^{j}B_i ,
 \tag{1}
\]
where the last equality is an equality of genuine sampled **positive** records with multiplicities on each shore, including true numerical products, not a row-index equalization. Each side has \(j(j-1)\) terms counted with multiplicity; the union of supports has size at most \(j+j(j-1)=j^2\). The \(A\)-side has coefficient exactly \(j-1\) at each of its \(j\) distinct raw row names, not zero. Thus every good round gives a nonzero signed row-incidence relation, and one such relation per round is linearly independent in the free row-address space by disjoint support. The same \(A\) also works for the opposite original shore. Arbitrary choices among the actual terminal/prefix representations can be made without changing (1).

One height-free arithmetic interpretation uses the actual lifted vectors
\[
 \Theta(z)=(x,y,(v_p(r))_{p\ \mathrm{in\ the\ finite\ input}}).
\]
Define \(D_\ell\) to be the intersection, over deletion of any at most \(\ell\) original row names, of the convex hull of all lifted records in the remaining rows. For the fixed good word, if \(B\) rounds work simultaneously then
\[
   \Theta(t)/j,\quad (\Theta(t)-\Theta(z_i))/(j-1)
   \in D_{B-1},\qquad
   \Theta(z_i)\in jD_{B-1}-(j-1)D_{B-1}
\]
for all its \(2j\) slots. Here \(\Theta(t)\) denotes the same additive valuation-coordinate lift of the group terminal. To see the first inclusions, among the \(B\) disjoint actual representations of each center at least one avoids any given \(B-1\) rows; the normalized equal-weight positive sum is a convex combination. This holds simultaneously for **all** real linear functionals on the two physical coordinates and the entire multiplicative valuation vector, not merely one prime or one height statistic. With a deterministic threshold \(\ell=\lfloor K/2\rfloor-1\), the property holds on \(1-o(1)\) posterior mass. In particular at the original moment at least \((1-o(1))N^{3-\rho}\) raw physical records must lie in \(mD_\ell-(m-1)D_\ell\), since a single-slot posterior subprobability on any original set is at most \(e_m^{-1/(2m)}\) times its uniform mass by Fourier (fix the slot and bound the other \(2m-1\) Fourier factors).

**Boundary.** The positive circuits are genuine and the rank of the raw integer relation lattice is large. An arbitrary rational specialization can nevertheless give the same multiplicative subgroup on all these disjoint raw supports. The valuation equations themselves are toric; without eliminating the free affine intercepts the planar identities are not a nonzero polynomial in slopes alone. Row-deletion centrality does not guarantee a separating functional for arbitrary data. No unrestricted proof follows.
