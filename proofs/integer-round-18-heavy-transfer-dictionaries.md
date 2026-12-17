# Round XVIII: small dictionaries for heavy transfers and one-shore chart escape

Let A be n positive rationals (integers are included). Write h_x(q)=|{a in A: qa in A}| for a positive ratio q and h_+(t)=|{a in A:a+t in A}|. The subscript x in h_x denotes multiplication, not a base point. All claims below are finite combinatorial statements unless an asymptotic is explicitly stated. No full sum–product theorem or Affine Collision theorem is used.

## Proper-label walk bound (PROVEN)

Work in either abelian group, using additive notation. In a finite set D, the B_h property means equality of two ordered h-term sums from D forces equality of the two multisets (repetitions allowed). This property passes to lower equal lengths by padding, and is invariant under translation. For positive rationals under multiplication, translate means scale.

Let U,V be two finite sets of elements of the group, |U|,|V|<=n. Draw one edge (u,v) for each pair with v-u in a B_h set D, with label v-u; equivalently v/u in the multiplicative group. The number of edges satisfies
$
 e <= 4hn+4(h!)^{1/h} n^{1+1/h}.
$
This holds for all integers h>=1. All applications can take any fixed h rounded up as needed.

Proof: if e>0, iteratively discard vertices of current degree <e/(4n). As at most 2n vertices can be discarded this removes at most e/2 edges. Start at one surviving vertex of the surviving graph and follow h edges, disallowing every label previously used along the walk. Labels at any one vertex are distinct (the graph is bipartite with physical elements on the two separate shores). If delta=e/(4n)>h there are at least (delta-h)^h such walks. On fixing the terminal vertex, two walks W and W' have the same alternating sum of labels, with the same initial sign and length. Transpose the negative terms to make an h:h group identity. Therefore their signed multiplicities are the same by B_h. Every walk was rainbow, so the signed multiplicities determine ALL its labels and their signs. There are at most h! permutations of those labels, and starting vertex plus ordered labels uniquely prescribes the walk. There are at most n possible last vertices. Comparing yields the inequality; when delta<=h it already follows. Paths need not have distinct vertices. There is no assumption of independence, bounded ambient height, bounded rank, or no short cycles without the rainbow condition.

## Compress both heavy opposite-overlap escapes, globally (PROVEN)

Fix H>=1 and h>=2. There is one palette D_x of actual ratios with h_x(q)>=H and one D_+ of actual differences with h_+(t)>=H, each of size <=[4hn+4(h!)^{1/h} n^{1+1/h}]/H. The same palettes work simultaneously for EVERY base bin, anchor, opposite switch and aligned rectangle in A. Every high-overlap ratio q satisfies
$
 q^j=\prod_{d\in D_x} d^{e_d},\qquad
 1\le j\le h,\quad \sum e_d=j,\quad \sum |e_d|\le 2h-j.
$
Every high-overlap difference t satisfies j t=sum e_d d with the same restrictions over D_+. In particular a code includes an integer root/division index, not an assertion that q is an unpowered word. In Q_{>0}, the positive jth root, when present, is unique.

Proof: choose a maximal B_h subset of all high-overlap labels in the respective group. Its incidence graph on the two copies of A has >=H times its cardinality edges. For any omitted label a a nontrivial h:h identity exists upon adding a. Cancel terms common to both sides. If the imbalance of a had been zero, the remainder would violate B_h on the palette already (or the original relation would have been trivial). Put its j remaining copies on the left and rearrange the other terms. Palette labels themselves use j=1. The proof works in either operation with no coupling assumption. For example H=n^(1-epsilon), h>1/epsilon give palettes O_h(n^(epsilon+1/h)), regardless of the total number of heavy directions. Taking h=ceil(log n) gives palettes O(n log(2n)/H), with word length O(log n). Individual alphabet size and word length are a tradeoff; a bounded-length word over a polynomial alphabet is NOT a bounded-rank chart.

In the notation of [Round XVII sparse switch dictionaries](integer-round-17-sparse-switch-dictionaries.md), the original heavy endpoint z in a true alternative at fixed x,w carries exactly this extra code for z/x or z-x. For a product transition, once one endpoint is oriented z=qx the other is w/q; for a sum transition the two are x+t,w-t. Thus a single compact high-direction menu is valid throughout the synchronized rectangles of that paper, including all their shifted incidences sharing that same direction. If one allows the two endpoints to exchange positions, the high-direction conclusion is independent of the orientation originally sampled.

## Actual charted operands almost never pay the heavy-overlap cost (PROVEN)

Fix a true product bin P, and let C_P be the physical endpoints whose true trace z+P/z is covered by one of J rational affine GAPs of fixed rank and side lengths at most n^K, K fixed. The GAPs can depend on P. By [Round XVII coloring](integer-round-17-squareclass-chart-coloring.md), the distinct endpoints in each chart are covered by n^{o(1)} multiplicative AND additive B_h sets for fixed h. Both orientations may be included with factor two. For any nonzero rational lambda and rational shift b the affine image lambda C_P+b is therefore covered by J n^{o(1)} additive B_h sets; any positive scaling or scaled inversion of C_P is covered by this many multiplicative B_h sets. Applying the walk bound separately to each color gives
$
 \sum_{z\in C_P} h_x(z/x) \le J n^{1+1/h+o(1)},\qquad
 \sum_{z\in C_P} h_+(z-x) \le J n^{1+1/h+o(1)}
$
for EVERY positive physical anchor x, uniformly in P,x and the chart parameters. The two inequalities separately allow arbitrary such changes of variables. In particular for every fixed eta>0 the exponent 1+1/h+o(1) may be replaced by 1+eta for sufficiently large n (first choose h). Distinctness of transformed labels matters. No chart information at any shifted bin, counterpart anchor, or sum bin is needed.

For the large-overlap product-bin rectangle of Round XVII, write Z for its selected base operands (with |Z|>=r(P)/4), and I=sum_{z in Z}(h_x(z/x)-1) for the actual anchor-incidence list before choosing tuples. The portion whose base trace is chart-covered is at most J n^{1+1/h+o(1)}. Since b_z=P/z has the SAME trace as z, this directly counts incidences covered at either endpoint WITHIN THE BASE BIN, without assuming coverage in the shifted bin. Thus when r(P)H >> J n^{1+eta}, fixed eta>0, asymptotically all incidences are uncovered at the base, and the number of base-covered heavy columns is at most J n^{1+1/h+o(1)}/H. E.g. if r(P)>=n^(d-o(1)), H=n^(1-epsilon) with epsilon<d, J=n^o(1), almost all heavy columns are base-uncovered, by a power saving. This is stronger than the prior transfer requiring coverage on two shores of an alignment. It is not a claim about unrelated bins or the unconditional uniform distribution on labels.

## Uniform chart-compatible compression at a root (PROVEN)

For focus take the product operation. Sample w uniformly in A, then (z,b) uniformly in all ordered solutions of zb=xw. Call the alternative covered if its true trace in bin xw is covered. For EVERY x, given any r(xw)>=T, the probability of a covered alternative with either heavy endpoint (h_x(z/x)>=H or h_x(b/x)>=H) is at most 2J n^{1+1/h+o(1)}/(HT). This follows by the preceding count within that one actual bin, since in each orientation an endpoint specifies its partner. Trivial and diagonal alternatives for w!=x cost <=3/T.

Consequently, if a root x has covered-switch probability at least alpha over w and its switch, restricted to r(xw)>=T, its good (nonpopular-switch in the terminology of XVII) probability is at least alpha-1/n-3/T-2J n^{1+1/h+o(1)}/(HT). The lower bound is uniform over all per-bin menus. For example suppose |AA|<=n^(2-d), J=n^o(1), T=n^(d-o(1)) rounded down, and alpha is a fixed positive constant. Choose H=max(T,n^(1-d+epsilon)), h fixed with 1/h<epsilon/2. Then for sufficiently large n the Janson sampling of XVII yields one true triple-operand dictionary for ALL these roots of size at most
$
 n^{\max((2-d)/3,\,1-2d+\epsilon,\,0)+o(1)}.
$
Indeed use p=max((nT)^(-1/3),H/(nT)) times a polylogarithmic slack, since the nonpopular mass at these roots is bounded below. For fixed 0<d<1/2, by choosing epsilon small this is a strict improvement over the pure-compression exponent 1-d. A positive charted pair mass can be converted by averaging into a positive proportion of qualifying roots, since the switched pair marginal is uniform when x,w are uniform. If only unrestricted covered mass is supplied, choose T=n^(d-o(1)) with T n^(-d)=o(1) (e.g. divide n^d by log n), then discard low-bin mass. No implication from small |AA| to chart coverage is assumed here.

## Sharp-scale integer fixture with fully synchronized two-operation rectangles (PROVEN)

Fix integers m>=3, H>=2. Choose distinct primes q_1,...,q_m>4m, let x=1, w=product(q_i), and t_i=2i for 1<=i<=m. Include in A the roots 1,w, the base product endpoints q_i,w/q_i and base sum endpoints 1+t_i,w-t_i. Take H further positive integer anchors a_1,...,a_H. Include the anchors, the full multiplicative array a_j q_i, and the full additive array a_j+t_i. The anchors can be chosen so that all distinct formal one-parameter entries outside the base are physically distinct and all the following formal cross-row sums and products remain distinct. Indeed treat the anchors as independent indeterminates, then choose a positive integer point avoiding the finite product of the nonidentity coincidence polynomials. For j<l the forms a_j q_i+a_l q_k determine j,l and the ordered q_i,q_k by coefficients. Likewise (a_j+t_i)(a_l+t_k) determines j,l by its quadratic monomial and then t_i,t_k by its linear coefficients. Therefore |A| is comparable to Hm, and BOTH support sizes are comparable to |A| squared.

Nevertheless, at the exact same base pair (1,w) the m genuine product alternatives (q_i,w/q_i) and the m genuine sum alternatives (1+t_i,w-t_i) admit ALL H common anchors in both operations. The true product bins w,a_j w retain the very same columns w/q_i, and the true sum bins 1+w,a_j+w retain the very same columns w-t_i. Both arrays have no missing cells. Each h_x(q_i)>=H and h_+(t_i)>=H. Any global multiplicative palette from which positive integer powers of all the q_i can be generated needs >=m generators, by the rank of their independent prime valuation vectors. Thus the n/H dependence in the global palette bound cannot be generally replaced by o(n/H), even on one genuine rectangle in the presence of a second fully aligned escape on exactly the same rows. This example has no support deficits and no chart-cover assertion. It refutes using the mere existence of aligned bin rectangles, even with both operations and common rows, as a contradiction; it is not evidence against the underlying conjecture.

## What is not proved

The compact heavy-direction code can still have polynomially many generators; independently charting every bounded-length word does not yield subpolynomially many charts. An actual bin can have many heavy columns precisely on its uncharted part. The one-shore exclusion and global heavy palette put separate restrictions on the two real branches, but do not show either impossible under both support deficits. In particular this is not an independent proof of the unrestricted integer conjecture.
