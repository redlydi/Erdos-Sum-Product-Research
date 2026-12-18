# Repeated gaps of actual Slopes force a large three-block dictionary

**Theorem (ordinary proof).** Let \(N\ge2\), \(0\le \sigma<1/36\) fixed, and \(\eta>0\) fixed. Suppose at least \(F\ge\eta N^{3-\sigma}\) distinct records \((r,X)\) have nonzero \(X\), use at most \(N\) nonzero directions \(r\), and use at most \(N^2\) records in each direction. Suppose that on the **same occupied cells**, with three dictionaries of real triples \((a_i,d_i,s_i),(b_j,e_j,t_j),(c_k,f_k,h_k)\), one has
\[
 X=a_i+b_j+c_k,\quad rX=d_i+e_j+f_k,\quad r=s_i t_j h_k .
\]
Then the largest dictionary has size \(n\gg_{\eta,\sigma} N^{4/3-\sigma/2}\). In particular, take a fixed actual point in each row of the [original Slopes problem](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/605e7a0d0697427c77049e6c28ab3d9982fe3093/proofs/affine-collision-test.md), and take the \(N^2-1\) nonzero gaps from it to the other points on that row. Any such simultaneous three-block encoding has largest alphabet \(\gg N^{4/3}\). Merely counting cells gives only order \(N\). In contrast to the [one-gap theorem](dot2-night-three-block-slopes.md), this counts many different gaps of the **same physical direction**.

We use only the planar [Szemerédi–Trotter theorem](https://trotter.math.gatech.edu/papers/38.pdf): for \(P\) points and \(L\) lines the incidence count is \(O((PL)^{2/3}+P+L)\); hence the number of lines containing at least \(t\ge2\) of \(P\) points is \(O(P^2/t^3+P/t)\). Constants below need not be uniform as \(\sigma\uparrow1/36\). Choose a single cell per distinct record and merge identical *full* triples within each alphabet. Such a merger cannot identify different records, since a cell determines \((r,X)\). Discard unused indices, so all factors are nonzero.

## 1. Peeling actual flags, with a bound on the discarded mass

Treat the third axis as the singled-out dictionary. Write \(v=s_i t_j,\ \alpha=a_i+b_j,\ \beta=d_i+e_j\). As in the preceding three-block argument form the point and plane
\[
 P_k=(h_k,h_k c_k,f_k),\qquad \Pi_{ij}:\ z=v y+v\alpha x-\beta .
\]
There are at most \(n\) distinct points and \(M\le n^2\) distinct planes. Every occupied cell is an actual flag. Conversely the geometric flag determines \(v,\alpha,\beta,h_k,c_k,f_k\), because \(v,h_k\ne0\); it therefore pins \(r=vh_k\) and \(X=\alpha+c_k\). Thus geometric deduplication never merges different records. In particular geometric plane degrees count distinct actual points even with repeated directions. At a fixed factor \(h\) the map from its dictionary to \((c,f)\) is injective; it is **not** necessary that planar points from *different* factors be distinct.

Set \(D=N^{1/3}\) and fix a sufficiently small absolute \(\gamma>0\). Work with the remaining actual flags, not the incidental geometric ones. A peeling pass does the following for each nonempty plane:

* If it contains at most \(D\) remaining actual points, discard them as bad. Their total is at most \(MD\).
* If no line contains \(\gamma d\) of its \(d>D\) actual points, discard them as bad. Across these planes the total is \(O(n^{3/4}M^{3/4}+nM^{1/2}+M)\).
* Otherwise choose one line with at least \(\gamma d\) actual points. Remove just the actual flags on this chosen line, marking them good if its first coordinate is constant, and bad otherwise.

Here is the second bound, including the actual-subgraph issue. In a plane with no such rich line, \(\gg d^2\) distinct lines are determined by its actual points. Indeed the unordered-pair count on lines of richness between a sufficiently large constant \(t_0\) and \(\gamma d\) is \(O(d^2/t_0+\gamma d^2)\), by dyadic summation of planar rich-line counts times squared richness. All remaining pairs are on lines of bounded richness. Consequently \(\gg d\) of the actual points are viewpoints seeing \(\gg d\) distinct lines to the other actual points, since the total number of point/spanned-line incidences is \(\gg d^2\) but each viewpoint contributes at most \(d-1\). For a viewpoint \(p\) in the global set, project directions through \(p\) to their real projective plane: each geometric line through \(p\) supplies one direction point, each geometric plane through \(p\) one projective line, different planes give different lines. A generic affine chart puts all the finitely many direction points in the affine plane and avoids having any of the relevant projective lines as its line at infinity. The other global points give at most \(n-1\) projected points; coinciding directions are counted only once. A plane for which \(p\) is a good viewpoint is a line with \(\gg d\) *distinct* projected points. ST, followed by summation over \(p\) and division by \(\gg d\) good viewpoints per plane, gives \(O(n^3/d^4+n^2/d^2)\) planes of degree in \([d,2d)\). Summing dyadically with the trivial \(M\) bound gives the claim (split each of the two terms at its crossover with \(M\)). Bounded degrees cost \(O(M)\).

For the nonconstant-first-coordinate lines in the third case, write such a line \(y=m_1 x+b_1,\ z=m_2 x+b_2\). For a given \(v\), a containing plane of the prescribed form has uniquely determined \(\alpha,\beta\) by equating its coefficient of \(x\) and constant. Hence the \(w_\ell\) distinct planes assigned to a chosen line \(\ell\) have distinct \(v\). At each actual point \(P_k\) on this line the *actual* selected flags among them have different \(r=vh_k\). There are at most \(\min(w_\ell,N)\) of these flags, regardless of how many geometric planes pass through \(P_k\). The sum of the effective weights is at most \(M\). Project the finite lines and points generically to the plane, preserving distinctness of the points and of the lines and avoiding collapsed lines; any additional incidences can only enlarge the upper bound. For \(0<t\le N\) apply ST to lines of effective weight at least \(t\) and integrate. Their integrated number is at most \(M\), and the integral of its \(2/3\)-power is at most \(M^{2/3}N^{1/3}\) by Hölder. Nonconstant chosen lines therefore cost
\[
 O(n^{2/3}M^{2/3}N^{1/3}+nN+M)
\]
bad flags in one pass.

Finally, on a chosen line with constant first coordinate \(h\), a containing plane has \(f=vh c+v\alpha h-\beta\). Since \(h\ne0\), its \(\ge\gamma d\) distinct actual points project to \(\ge\gamma d\) distinct points of that **same color** \(h\) on a planar line of the actual slope \(r=vh\). In this last case \(r\) is of course repeated: these are precisely the flags marked good. No conclusion that their directions are different was used.

Write \(n\le c_* N^{4/3-\sigma/2}\) towards a contradiction. Each pass discards as bad at most
\[
 C\big(n^2D+n^{9/4}+n^2+n^2N^{1/3}+nN\big).
\]
The two terms \(n^2D,n^2N^{1/3}\) are at most \(c_*^2N^{3-\sigma}\); similarly \(n^{9/4}\le c_*^{9/4}N^{3-9\sigma/8}\). The remaining terms are lower order. Each pass removes at least a \(\gamma\)-fraction of every surviving plane's current flags (whether good or bad). Choose a fixed number of passes \(L\) making \((1-\gamma)^L<1/100\), then choose \(c_*>0\) sufficiently small relative to \(L,C,\eta\). After these passes fewer than \(F/10\) records are either bad or unclassified. Run this classification on the *original* table separately for each of the three possible singled-out axes; the equations are symmetric. By a union bound, \(\gg F\) records are good in **all three roles at once**. For each of their indices, the corresponding planar point belongs to a line of slope \(r\) containing at least \(T=\gamma D\) original dictionary points in its own multiplier color. Round \(T\) harmlessly to an integer; it grows unboundedly. No geometric witnesses have to be independent.

## 2. Simultaneous color counts and pinning the third index

Partition the original multiplier colors of each axis dyadically by their number of canonical dictionary points. Among the simultaneously good records, retain a subtable of \(F'\gg F/(\log N)^3\) in which the occupied colors in axis \(\ell\) each have original size in \([q_\ell,2q_\ell)\). Crucially the rich line through a remaining colored point need only be rich in that *original color*, not in the newly restricted occupied records. Set
\[
 p_\ell=\log_N(N^{4/3}/q_\ell), \qquad x_\ell=\min(p_\ell,2/3).
\]
As \(n\le N^{4/3}\), the number of eligible colors on that axis is \(\le N^{p_\ell}\), with \(p_\ell\ge0\). At least \(F'/N^2\) distinct directions remain. The product rule \(r=s_i t_j h_k\) yields
\[
 \sum_\ell p_\ell\ge 1-\sigma-o(1).
\]

For each \(r\), let \(A_\ell(r)\) count the eligible canonical indexed points on *any* \(T\)-rich line of slope \(r\) in their own color; \(L_\ell(r)\) is the largest size of a single line of slope \(r\) in any one eligible color (without the richness threshold). With \(n_h\) points in a color \(h\), \(\sum_h n_h\le n,\ \sum_h n_h^2\le 2nq_\ell\). Applying planar rich-line ST separately in those colors gives
\[
 \sum_r A_\ell(r)\ll nq_\ell/T^2+n\log(2n),\qquad
 \#\{r:L_\ell(r)\ge t\}\ll nq_\ell/t^3+n/t\quad(t\ge2).
\]
The first estimate sums line incidences dyadically from \(T\) upwards, overcounting a point when necessary. The second selects a witnessing line per direction and then sums over colors. Differences between colors do not identify their indexed points.

At least \(F'/(2N^2)\gg N^{1-\sigma}/(\log N)^3\) directions have at least \(F'/(2N)\) remaining records, by the caps of \(N\) directions and \(N^2\) per direction. Among these directions we can choose one with **all six** bounds
\[
 A_\ell(r)\le N^{\,1-x_\ell+\sigma+o(1)},\qquad
 L_\ell(r)\le N^{\,5/9-x_\ell/3+\sigma+o(1)} .
\]
For \(A\), divide its summed upper bound by \(N^{1-\sigma}/(\log N)^{10}\), then apply Markov. Substituting \(q_\ell=N^{4/3-p_\ell}\), \(T\asymp N^{1/3}\), the exponents are at most \(\max(1-p_\ell,1/3)+\sigma\). For \(L\), choose \(t\) a sufficiently high polylog factor times the larger of \((nq_\ell/N^{1-\sigma})^{1/3}\) and \(n/N^{1-\sigma}\) and 2. The exponents are at most \(\max(5/9-p_\ell/3,1/3)+\sigma\). Each exceptional set is \(o(N^{1-\sigma}/(\log N)^3)\), so a union bound suffices.

Fix this \(r\). Once the other two actual indices are specified, both the multiplier color of the missing index and the intercept of its planar point at slope \(r\) are specified: for example
\[
 h_k=r/(s_i t_j),\qquad f_k-r c_k=-(d_i-r a_i)-(e_j-r b_j).
\]
Thus the number of remaining records at \(r\) is at most \(\min_j L_j(r)\prod_{\ell\ne j} A_\ell(r)\), where the minimum is over the entire product. Selecting \(j\) with the smallest \(x_j\), its exponent is at most
\[
 \frac{23}{9}-\sum_\ell x_\ell+\frac23\min_\ell x_\ell+3\sigma+o(1).
\]
If one \(p_\ell\ge2/3\), then \(\sum x_\ell-\tfrac23\min x_\ell\ge2/3\). Otherwise this quantity is at least \(\tfrac79\sum p_\ell\ge (7/9)(1-\sigma)-o(1)>2/3\). There are therefore at most \(N^{17/9+3\sigma+o(1)}\) records at the chosen direction. This contradicts its lower bound \(F'/(2N)\ge N^{2-\sigma-o(1)}\), since \(4\sigma<1/9\). The theorem follows.

## 3. Application to actual palette repairs, and its limit

The estimate applies to a joint code, not to an arbitrary choice of three independent laws. For one concrete interface see [Dot1, randomly supported physical saturation, §1, at fced0d38](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/fced0d38ef1a170fb7d1a21eb3e11cc36e908263/proofs/dot-round-19-slopes-random-physical-palettes.md). Under its optimized-failure hypothesis, write \(H=N^2,\ s\asymp_m N^{2\rho}\). There are \(\gg_m(NH)^2/s\) actual oriented inter-row edges, each with \(\gg_m J/s\) certificates from \(J\) disjoint prefixes, with common nonzero target coefficients \(a,c\). Averaging their incidences gives a single prefix carrying \(\gg_m(NH)^2/s^2\) edges; averaging again fixes one physical second endpoint \(P_*\) with \(\gg_m NH/s^2\) different first endpoints \(P\). The conclusion uses no independence of certificates or of their points.

In each nonempty first-endpoint row fix one such neighbor \(P_0\). Dropping these at most \(N\) base points, the planar differences \(P-P_0=(X,rX)\) give \(\gg_m N^3/s^2\) distinct \((r,X)\) with at most \(N^2\) in each direction. If \(b_j,b'_j\) are the chosen signed source coefficients for the edges to \(P,P_0\) in this same prefix, the two joint relations give
\[
 P-P_0=a^{-1}\sum_j(b_j-b'_j)P_j,\qquad
 r=r_*^{-c/a}\prod_j r_j^{b_j/a}.
\]
Thus a simultaneous three-part code of the two signed coefficient lists really has the form in the theorem, by summing the gap contributions and multiplying the \(b_j\)-contributions in each part; absorb the fixed factor into any one block. The multipliers in this encoding can be positive reals (roots), as permitted in the incidence proof; all *original* points and slopes are still rational. With \(\sigma=4\rho\) the largest dictionary must have size \(\gg_m N^{4/3-2\rho}\). This does **not** prove that any such code available under unrestricted failure actually has small alphabets. In particular its lengths depend on the fixed moment \(m\); neither a contradiction for arbitrarily large fixed \(m\) nor an improved universal moment cutoff follows.

## 4. A rational upper fixture for the dictionary exponent

There is a genuine physical configuration with all three alphabets \(O(N^{3/2})\). Let \(r_i=2^i,\ 1\le i\le N,\ q=\lceil\sqrt N\rceil,\ J=\lceil N^2/q\rceil\), and take an integer \(Q>2^{J+N+1}\). The dictionaries, in planar-then-factor order, are
\[
 (\ell Q,r_i\ell Q,r_i)\quad(0\le\ell<q),\qquad
 (2^j,0,1)\quad(1\le j\le J),\qquad
 (0,2^k,1)\quad(1\le k\le J+N).
\]
Use \(k=i+j\). Every row has \(qJ\ge N^2\) distinct gaps \(X=\ell Q+2^j>0,\ Y=r_i X\): the intervals for successive \(\ell\) are disjoint. Choose any \(N^2-1\), add the zero-gap base point, and translate each row by a rational planar anchor. Choose the anchors successively off the finitely many vertical and horizontal lines which would identify an axis coordinate with an earlier row; the within-row coordinates are already distinct in each axis. These are precisely admissible Slopes fibres. This brackets the possible universal exponent between \(4/3\) and \(3/2\); it is not an AC counterexample. No Lean certificate or unconditional resolution of AC is claimed.
