# Dot-2: four-block physical dictionaries with sharp size and tunable girth

**PROVEN.** A positive rational Plücker construction beats the previous private three-block compression: \(\Theta(\sqrt M)\) dictionary size for a full \(M\)-edge four-block row, with many disjoint rainbow dictionaries. Two independent high-girth supports keep arbitrary constant-scale girth while preserving compression. Neither construction is an AC counterexample or reaches the failure-specific dictionary budget.

Order four blocks \(a>b>c>d\). On actual quadruples set
\[
 X=\frac{(a-b)(c-d)}{(a-d)(b-c)},\qquad
 Y=\frac{(a-c)(b-d)}{(a-d)(b-c)}=1+X .
\]
For each pair across the blocks use a private prime via CRT: modulo that prime squared require the designated vertices' difference to have valuation exactly one, with all other pair gaps prime-unit. Then order the blocks by adding multiples of the modulus. Both raw endpoints are positive and distinguish all quadruples, even across shores: markers of AB and CD recover both input pairs from \(X\), AC and BD similarly for \(Y\), and the available numerator-marker types distinguish the two shores. If several shifts are needed, give every row its own private marker list, choose marker primes larger than \(N\) and scale by positive distinct shifts \(1,\ldots,N\); marker supports still separate all endpoints. Choose one center of factor 1, common normalized covering set the union of endpoints.

The exact integer simultaneous relation lattice is zero pair marginals for **all six** pairs of coordinates. Necessity follows from marker valuations of the two products, sufficiency from the displayed factorization. The alternating third discrete difference in any three varied coordinates is therefore identically zero in the true multiplicative-pair group (written additively for this calculation). The dictionary of tuples with at most two nonanchor coordinates has cardinality \(1+4(n-1)+6(n-1)^2\) on an \(n^4\) box. It spans all actual labels by the usual pair-interaction anchored formula
\[
 g(t)=\sum_{|S|=2}g(t_S)-2\sum_{|S|=1}g(t_S)+3g(t_\emptyset).
\]
Here \(t_S\) retains target coordinates only on \(S\). It is exact minimum among arbitrary signed raw dictionaries of physical edges: the six pair-margin linear map has rank \(1+4(n-1)+6(n-1)^2\) via the direct tensor decomposition into constants, single-coordinate contrasts, two-coordinate contrasts, and the kernel of all terms of order at least three. In particular this is \(\Theta(\sqrt{M})\) when \(M=n^4=N^2\).

For a distinct-edge version, switch the first three coordinates to anchor alternatives using one vanishing third difference, obtaining seven signed terms. Four already have at most two target coordinates. The other three have three target coordinates; switch each of those three coordinates to a fresh branch-specific anchor using another third difference. This gives \(4+3\cdot7=25\) distinct actual edges, with coefficients \(\pm1\), sum one. Distinctness follows since each expanded branch has at least one of its dedicated secondary anchors, and has the unique first substitution as well, while the unexpanded terms have no such secondary coordinate. For any one of \(r=n^{c}\) disjoint constant-size anchor palettes on each axis, its dictionary consists of tuples with at least two of that palette's anchors, remaining coordinates from that palette or the common target pool (all anchors excluded). Thus dictionaries are disjoint, size \(O(n^2)\), and a \(1-o(1)\) fraction of targets has a true fixed-length replacement via every dictionary. With one pair of physical centers, alternate signs to order as a genuine endpoint-compatible trail. The same-row uniform law still has raw-x collision energy at most \((m!)^2/M^m\) by recovering both AB and CD multisets, so this is not failure.

## Two base graphs: arbitrary girth and compression simultaneously

Restrict \(ab=e\in E(G)\), \(cd=f\in E(H)\) for simple bipartite base graphs, and use the same four-block labels on \(E(G)\times E(H)\). Write \(P_G,P_H\) for their unsigned vertex-edge incidence matrices. For an integer coefficient matrix \(K\), the exact relation is
\[
  K\mathbf1=0,\quad\mathbf1^\top K=0,\quad P_G K P_H^\top=0 .
\]
These are exactly the AB and CD marginals plus the four cross marginals. The rank on the full generator space (including constant total degree) is
\[
  |E|+|F|-1+(v_G-c_G-1)(v_H-c_H-1),
\]
where \(v,c\) count vertices and components, ignoring isolated vertices harmlessly. On the row/column-zero subspace the last map is the tensor of the incidence restrictions to total-zero edge vectors, each of rank \(v-c-1\). This proves the rank formula.

The smallest nonzero reduced signed length is exactly \(2\min(g_G,g_H)\) when both graphs have cycles and each has at least two edges. If some row of \(P_GK\) is nonzero it is a circulation on \(H\) and its \(\ell^1\) norm is at least \(g_H\); other rows on the same shore of \(G\) sum to its negative, giving \(\|K\|_1\ge2g_H\). If none is nonzero, each column is a \(G\) circulation and at least two must be nonzero since the row sums vanish. The opposite circulation in two columns along a shortest base cycle (or its transpose) attains the stated length. This includes repeated words after free cancellation.

Let \(S,T\) be spanning forests of the base graphs containing chosen \(e_0,f_0\). A minimum-size integral dictionary is the union of \(E\times\{f_0\}\), \(\{e_0\}\times F\), and \((S\setminus\{e_0\})\times(T\setminus\{f_0\})\). Its cardinality is the rank above. Alternating signed forest routes \(p_e,q_f\) have coefficient sum one and the same vertex incidence as \(e,f\). Then
\[
 e\otimes f\ \equiv\ p_e\otimes q_f+(e-p_e)\otimes f_0+e_0\otimes(f-q_f)
\]
in the actual label group, since the difference is
\((e-p_e)\otimes(f-f_0)+(p_e-e_0)\otimes(f-q_f)\) with vanishing required marginals. This also proves integral, not just rational spanning.

For many disjoint bounded-length dictionaries, take identical-size independent copies of the [positive-degree high-girth colored graphs with common-length rooted routes](dot2-exact-circulation-dictionary-barrier.md). In color \(j\) use the interior routes of this color on both base graphs and separate reserved target-to-target anchor edges \(e_j,f_j\). With all other anchors excluded from the corresponding strips, each dictionary uses the rectangle of its two route supports and the two anchor strips; different dictionaries are disjoint. The same identity with \(e_j,f_j\) gives all common target pairs \(e,f\) not involving reserved anchors. All terms are actual, distinct: the product rectangle uses no anchors, each strip uses its own one, and neither route/target term hits the other strip's anchor. The replacement length is \(\ell_G\ell_H+\ell_G+\ell_H+2=O_g(1)\), identical on all designated targets. Here \(G,H\) can have \(v\asymp n\), \(|E|=|F|\asymp nd\), \(d=n^{1/(8g)}\); the row has \(M=|E|^2=N^2\). Dictionary size \(O_g(n^2+|E|+|F|)=O_g(M/d^2)\) beats the earlier \(M/d\) example, still far above \(N^{2\rho+o(1)}\). For common near-full targets the distinct cross-pair markers already force \(\Omega(n^2)\) dictionary entries. The uniform AC law is excellent by the private AB/CD projections, as above. These examples rule out qualitative shortening principles inside a broad structured class, but do not reach the numeric all-law failure regime.
