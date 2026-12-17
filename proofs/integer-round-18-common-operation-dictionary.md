# Round XVIII: one common operation on almost every original operand

**PROVEN.** Under both support deficits |A+A|,|AA|<=n^(2-d), fixed 0<d<1/2, there is a SINGLE choice of operation op (addition or multiplication) and a SINGLE seed set B contained in A with |B|<=n^(1-d-c(d)), such that all but O(n^(1-c(d))) elements x of A have a genuine three-terminal reconstruction in that SAME operation: x=u+v-w in the additive case or x=uv/w in the multiplicative case. All three seeds are distinct and none is x. Membership of the exceptional set is not specified. This strengthens the per-root choice from [hereditary affine separation](integer-round-18-hereditary-affine-dictionary.md). It does not assert near-quadratic support size.

Use the constants e=e(d)>0, j, H1=n^(1-e), H2=n^(1-10e) there. If A has fewer than n^(d/3) H1-heavy ratios, the terminal product sampling lemma there, applied directly with R=A, gives the result. Otherwise apply Section 1 of that note only ONCE, at R=A. It gives an actual E contained in A with s=|E|>=n^(1-e)/2 and fewer than n^(d/3) internal H2-heavy differences. We promote this additive conclusion from E to almost all the ORIGINAL roots by actual A×E switches.

### Passing from internal to mixed overlaps

For H'=n^(1-4e), there are O(n^(d/3+8e)) signed differences t with at least H' actual pairs a in A, a+t in E. Indeed let U be their set and write l(a)=#{t in U : a+t in E}. Then sum l>=|U|H'; hence sum l²>=|U|²(H')²/n. Expanding, at least |U|² (H')²/(2n²) ordered pairs (t,t') have at least (H')²/(2n) common inputs (remaining pairs contribute at most half the lower bound). For each such pair its difference t'-t is internally H2-heavy on E, as (H')²/(2n)>=H2 for large n. A fixed difference has at most |U| ordered representations. This proves the claimed bound, also valid after negating all mixed labels.

### Actual asymmetric switch sampling

Sample x uniformly from A, w uniformly from E, set S=x+w, and draw (u,v) uniformly from the *full* ordered A×E fiber at S (u in A, v in E). Its low-bin probability at r(S)<T, where T=floor(n^(d-5e/2)), is <=T |A+E|/(ns)=O(n^(-3e/2)). The event w=x costs <=1/s; when w!=x, trivial or diagonal alternatives cost at most 3/T on a rich bin. Disallow the high-degree endpoints below:
- at u, codegree in w,v is at most h_E^+(u-x), the internal E difference multiplicity;
- at v, codegree in w,u is at most the number of mixed pairs u in A and w=u+(v-x) in E.

Across any single rich fiber, the number of alternatives with either indicated degree >=H' is O(n^(d/3+8e)): each such label specifies its endpoint, then its partner. Here H'>H2. Thus overall failure probability is O(n^(-3e/2)), by e<d/100. For all but O(n^(1-3e/2)) roots x, the conditional mass of admissible rich switches is at least 1/2.

Fix one such x. For each w in E keep up to T ordered eligible alternatives at x+w; this retains >=sT/2 triples overall (if r>=T then min(T,l)>=Tl/r). The tripartite hypergraph, with role sizes s,n,s for w,u,v, has maximum degree <=H' and pair codegree one. Its edge degrees count only the retained physical solutions, never a heuristic independence assumption. Apply the Janson argument of [XVII](integer-round-17-sparse-switch-dictionaries.md) with

    p = min(1,(log(2n))² max((sT)^(-1/3), H'/(sT))).

All qualifying x simultaneously have a triple among the independently retained role palettes, of total size O(np), except with negligible probability of any sampling failure and with constant success probability for the size cap. Thus with one common additive operation, on all but the stated exceptional roots,

    |B| <= n^o(1) max(n^((2-d)/3+7e/6), n^(1-d-e/2)).

The arithmetic of the exponents uses sT>=c n^(1+d-7e/2). In the other (multiplicative) branch the cost is at most n^o(1) max(n^((2-d)/3+e/6),n^(1-d-e/2)). Since e<(1-2d)/100, both give the announcement with, for example, c(d)=e/20. Multiplicative analogues of the mixed-overlap argument divide instead of subtract, so the selection can also start with many differences and obtain product compression from a hereditary ratio-sparse core. This does not let one choose the successful operation arbitrarily.

### Many disjoint dictionaries and the remaining asymmetry

The universal palette above can also be taken as any one color of a SINGLE coloring into polynomially many disjoint palettes, each of the improved size, working on the same good roots in the chosen operation. Precisely, keep the p from the realized sampling branch (the analogous p for product in the terminal branch), let q=floor(1/p), and uniformly independently color the physical elements with q colors. For each fixed root collapse the retained ordered triples to unordered physical triples. The three seeds were already distinct; multiplicity is <=6, pair codegree is <=6, maximum degree is <=3H' in the asymmetric branch (<=3H1 in the product case). Each prescribed color therefore contains an actual triple for that root except with probability exp(-c min(m/q³,m/(qH'),m/q²)), where m is the retained ordered triple count. This is the single-palette Janson bound proved in XVII, Supplement B; the two-intersection term m/q² is harmless. Here m>=sT/2, and the log² slack in p dominates the polynomial union bound over roots and colors. All palette sizes are O(n/q) with high probability. Consequently there are at least n^(d+c) mutually disjoint palettes after decreasing c if needed, each working on the same almost-full root set, with the same operation. This does not constitute a bounded-rank decomposition.

If BOTH the global H1-heavy ratio and difference menus have size >=n^(d/3), both orientations of the hereditary construction apply, yielding BOTH flat codes on almost every original vertex from the union of two improved seed sets; no simultaneous-color claim across the two different values of p is needed. If BOTH global menus are below n^(d/3), separate direct applications of the terminal sampling lemma give the same conclusion. Thus only an asymmetric menu-size case (one large, the other small) can evade the two-flat-code conclusion by this argument. That case is not ruled out merely by the pair of support deficits.

### Uniform transfer on every genuine heavy direction

In the rich-ratio branch the preceding choice of the mixed-bin cutoff is intentional. The actual flat-coded root set C has |A outside C|=O(n^(1-3e/2))=o(H1). Therefore for EVERY ratio q with h_A(q)>=H1, all but at most 2|A outside C| of its actual pairs (a,qa) have both endpoints in C. No distribution over q, coverage at a shifted bin, or concentration of a reweighted pair law is being assumed. Choose any two different good color palettes B_i,B_j (the global coloring works for every good root). In each of >=h_A(q)-O(n^(1-3e/2)) actual pairs the source has a representation a=u+v-w from B_i, and its image satisfies qa=u'+v'-w' from B_j. The resulting six seeds are distinct (within each triple by construction, across the triples by the colors) and obey

    q (u+v-w) = u'+v'-w'.

Different a give distinct six-slot tuples since the first triple determines a. Thus each one of the genuine large-overlap directions has many exact physical certificates in EVERY prescribed pair of distinct palettes, not just occasional certificates in an unrelated sampling law. The bound also applies to the actual anchor lists of an aligned bin carrying that q, when the list is the entire overlap domain or misses few eligible anchors. It does not guarantee positive density on an arbitrary tiny sublist.

With rich differences first, the corresponding common product-coded set captures all but O(n^(1-3e/2)) edges of EVERY H1-heavy shift t, yielding genuine identities (u'v'/w')-(uv/w)=t with the same distinct-color and multiplicity conclusions. If neither operation has many H1-heavy directions, the terminal flat-code bounds alone suffice; these latter bounds are not claimed to have a small error relative to each heavy direction.

### Both top operations, at depth two

Let C be the actually coded core above, of mass 1-O(n^(-c)). The OTHER operation also has an actual reconstruction at one additional gate depth: sample (x,w) uniformly on A² and a uniform full-fiber switch (u,v) in that other operation. The resulting (u,v) is itself uniform on A², since a fiber is selected with weight its cardinality. The chance a member of w,u,v lies outside C is O(n^(-c)). Discard bins of size <floor(n^(d/2)), trivial and diagonal switches as before, at further cost O(n^(-d/2)+1/n). Except for O(n^(1-c)) roots by Markov at one-half, some genuine switch remains with ALL three operands in C. Substitute their actual three-seed codes. Thus almost every root has the successful flat code and the OTHER top operation applied to three flat codes in the first operation, at most nine leaf slots total. Repeated leaves across the three codes are allowed. The identity gives more than an unspecified mixed formula, but it does not yield both operations as flat three-leaf representations.

The common-operation theorem is a power improvement in a joint structural conclusion, not an iteration to constant rank. The necessary near-invariance or a bounded-parameter chart sufficient to close the original conjecture has not been forced.
