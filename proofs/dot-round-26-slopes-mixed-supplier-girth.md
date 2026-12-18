# Random positive-palette mixed girth and relation-rank costs

**PROVEN.** A uniform random supplier bundle has a stronger short-relation obstruction in the full physical mixed group than in the numerical product alone. It uses both actual coordinates and distinct physical slopes. This applies to every small actual relation in a chosen closed bundle or a prescribed union of disjoint bundles, including relations selected after the terminal or repair alternatives were inspected. It is not a universal Slopes bound.

Fix the original \(N\) rows with \(H=N^2\) real points each, with distinct abscissae and ordinates as in Slopes. In this note a random book of \(M=N^{\lambda+o(1)}=o(N)\) rows is sampled uniformly without replacement, and one independent true point is selected in each. Let \(q\ge2\) distinct specified sampled positions, with numerical slopes \(r_1,\ldots,r_q\) all distinct and actual coordinates \(x_i,y_i=r_i x_i+t_i\). Put \(D=\operatorname{diag}(r_i)\).

## 1. Rank cost of full mixed equations

Let \(C\) be a fixed integer matrix of size \(u\times q\), rank \(d>0\), with no identically zero column (delete unused positions first). Suppose its rows all specify exact *zero* mixed relations, i.e.
\[
 \prod_i r_i^{C_{\ell i}}=1,\quad
 \sum_i C_{\ell i}x_i=0,\quad\sum_i C_{\ell i}y_i=0
                       \quad(1\le\ell\le u).
\]
The product relation alone, by choosing \(d\) pivot columns of \(C\), determines \(d\) of the row names uniquely from all other rows, if there is any positive rational solution. This follows by the rational adjugate or clearing denominators and torsion-freeness. Conditional on the other \(q-d\) sampled names, even with no replacement, the probability of those prescribed pivot names is at most \((N-M)^{-d}\) (for just these positions one can use \(N-q\) instead). If \(d=q\), all numerical slopes would equal one, which is impossible for \(q\ge2\) actual distinct names. We can therefore assume \(d<q\) on the success event.

Given all row names, the two additive constraints are a linear system in the independent original bank abscissae \((x_i)\) with coefficient matrix \(\binom C{C D}\) (known intercept terms on its right). Its rank \(e\) fixes \(e\) pivot abscissae uniquely given the others, so point-bank success is at most \(H^{-e}\). Importantly
\[
                        e\ge d+1.                                  \tag{1}
\]
Indeed if \(e=d\), the row space \(V\) of \(C\) is invariant under multiplication by the diagonal \(D\). Since the \(r_i\) are pairwise distinct, the coordinate projections onto each of their eigenspaces are polynomials in \(D\), by Lagrange interpolation. Hence every invariant subspace is a coordinate subspace. Nonzero support in every column would force \(V=\mathbb Q^q\), contrary to \(d<q\). This proves (1), with no genericity, height or exponent-size assumption. Thus
\[
   \Pr[\text{all these zero mixed relations on specified positions}]
            \le (N-M)^{-d} H^{-(d+1)}
            =N^{-3d-2+o(1)}                                      \tag{2}
\]
for fixed \(q,u,d\). In fact use \(N^{-d-2e+o(1)}\) if the actual rank \(e\) is higher. Conditional choices of pivot columns for the additive constraints after the row names are fixed are legitimate: the uniform independent point selections then remain fresh.

One can add the saving separately on disjoint supports. If the tested relation space contains a direct sum of \(c\) nontrivial blocks on disjoint position sets, each with full support on its block, block size at least 2, total rank \(d_0\), restricting to those blocks gives \(N^{-3d_0-2c+o(1)}\). If the entire row space has this block decomposition then \(d_0=d\). A singleton zero relation may force slope one and the zero physical point; it is not counted by (1). When additional relations overlap these blocks, it is not asserted that their product and planar cost is automatically an independent extra payment. This avoids conflating independent rows of one coefficient matrix with disjoint supports.

## 2. Simultaneous random-book girth

Fix constants bounding the support sizes \(q\), relation ranks and all integer coefficients under consideration (they may depend on the fixed large moment \(m\)). For a specified \(q,d\), there are only \(O_m(1)\) possible distinct full-support integer relation row spaces spanned by bounded coefficients; choose a basis for a possible row space. Union bound over the at most \(M^q\) ordered distinct sampled positions gives
\[
        \Pr[\text{some such full-support mixed rank }d\text{ on }q
                    \text{ sampled labels}]
          \le C_m N^{\lambda q-3d-2+o(1)} .                          \tag{3}
\]
For \(B\le N^{\gamma+o(1)}\) specified sampled sets (including unions of finitely many disjoint books from one common uniform row permutation), add \(\gamma\) in the exponent. Thus outside \(o(1)\) no such relation exists whenever \(\lambda q+\gamma<3d+2\) with any fixed strict margin. For \(c\) specified disjoint relation blocks the same gives \(\lambda q+\gamma<3d_0+2c\). Coefficients in a bounded catalog are allowed to be selected after all sampled points are observed; arbitrary unbounded adaptive coefficient choices are not free in this statement. The [hereditary actual product-rank lemma](dot-round-26-slopes-hereditary-bundle-rank.md) handles unbounded multiplicative coefficients in a different way, at low rank after a peel.

For a single zero relation, this improves the generic simple support-count probability from \(N^{-3}\) to \(N^{-5}\), precisely because the physical row direction is known after sampling names and two distinct true row slopes give independent planar constraints. On one random book there is no nontrivial balanced \(h\)-sum identity (so the book is a true mixed \(B_h\) set) whenever \(2h\lambda<5\), with fixed \(h\). Indeed cancel equal labels on the two shores; if remaining there are at most \(2h\) distinct support positions, with bounded nonzero coefficients and at least two positions (balanced degree excludes the singleton). The same statement holds on every one of \(\le N^\gamma\) specified sets if \(2h\lambda+\gamma<5\). It is important that the book selects at most one actual point on each distinct row; otherwise the improvement (1) may fail for some relation patterns.

## 3. Application to actual positive closed repair bundles

At a good terminal \(t\), the [closed core construction](dot-round-25-slopes-closed-positive-terminal-cores.md) fixes its retained word family and then samples a uniform global row permutation with independent true points within its rows. Its simultaneous completeness property has failure \(o(1)\) in this sampling. Therefore the exact same realization can be chosen to satisfy (3), and also the hereditary product-rank conclusion, by intersection of the high-probability sampling events. This statement remains for each admissible fixed deletion because the conditional completeness proof is done after fixing that deletion; no uniform union over possible deletions is used.

For any target label \(z\) and two different unordered actual positive repair words inside one bundle, their signed difference is an exact nontrivial zero mixed relation, even if the terminal and the repairs are chosen after seeing all the bundles. Terms of the same physical label cancel. In particular with one-point-per-row books, the symmetric difference of any such two repairs must have total support \(q\) satisfying \(\lambda q+\gamma\ge5-o(1)\), at any fixed positive slack from the threshold. Equivalently a repair cannot be modified by exchanging fewer than approximately \((5-\gamma)/(2\lambda)\) of its addresses to obtain another distinct unordered repair of the same point. With all \(N^{1-\lambda-o(1)}\) bundles tested simultaneously, one may take \(\gamma=1\), giving about \(2/\lambda\) exchanges. For all pairs, \(\gamma=2\) is safe, and the same applies to equal positive repairs in their unions. In counting two disjoint repair sets that have the same terminal but different physical target points, one must include the target records or the appropriate normal/product projection; their mixed sums need not be equal.

If a fixed family of repair differences has rank \(d\) on a common small support of \(q\) addresses, (3) uses the rank, not just the presence of one relation. Disjoint families with disjoint source supports use the additive \(2c\) gain. This is a genuine bound on actual full mixed relation codes inside randomly obtained closed cores. It does not show enough independent mix-relations arise on too small a common address set: repair lengths and the high-rank source palette can grow with the fixed chosen moment. No full Slopes proof follows.