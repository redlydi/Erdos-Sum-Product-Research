# Slopes XXVI: a genuine positive row terminal with closed books and almost-independent siblings

**A boundary example, not a failed Slopes rate.** Unlike the full maximal-ray fixture (whose individual positive terminals are narrow), this example gives one actual mixed terminal with every row present, many closed disjoint books, and low *row-only* pair-square statistic. The price is exactly that only one physical point on each row occurs at that terminal; the full-record square statistic and the all-order row square hierarchy are not those of failure. It isolates the use of the positive two-coordinate physical point supply.

Fix large \(j\ge5\); let \(d\) tend to infinity through primes. On the edges of the complete graph of \(j\) ordered roles put disjoint pools of \(d\) distinct rational primes \(p_{e,a}\) indexed by \(a\in\mathbb F_d\). Choose a different fresh prime \(q_u\) for each role. Fix any orientation of every edge, with \(\epsilon_{ue}=+1,-1\) at its two ends. Role \(u\) has all \(d^{j-1}\) distinct actual positive rational slopes
\[
 r_{u,a}=q_u\prod_{e\ni u} p_{e,a_e}^{\epsilon_{ue}},
                \qquad a\in\mathbb F_d^{j-1}.
\]
Thus \(N=j d^{j-1}\). At the product \(T=\prod_u q_u\) a positive \(j\)-word must have exactly one of each role, and its two end choices on each edge must coincide, by prime exponents. Conversely any assignment \(\omega\in\mathbb F_d^{\binom j2}\) produces that positive product.

It is possible to implement this as a true mixed terminal \(t=(0,0,T)\), not just an abstract product. Give each row one designated point with abscissa and ordinate equal respectively to \(\sum_{e\ni u}\epsilon_{ue} A_{e,a_e}\) and \(\sum_{e\ni u}\epsilon_{ue} B_{e,a_e}\), using generic rational (or integer) weights for each alphabet. The coefficient patterns differ between distinct rows, so independent finite avoidance gives globally distinct first and second coordinates separately. Give that row its own rational intercept making this point lie on the true line of slope \(r_{u,a}\). With matching indices all signed edge contributions cancel in both coordinates. Complete each line to \(N^2\) original records with both coordinate lists still individually injective; choose every new abscissa greater than \(j\) times the largest absolute designated abscissa plus one. No positive \(j\)-word at this \(t\) can use any added point by positivity of the dominating abscissa. Thus the original positive conditional law at this specific mixed \(t\) is *exactly* a uniform permutation of roles and independent uniform edge indices.

On actual **row names**, each marginal is uniform. At ordered \(h\) slots, the number of possibilities is \((j)_h d^{h(j-1)-\binom h2}\), all equally likely. The corresponding row square statistic is
\[
         N^h\sum P_t^{\rm rows}(\vec r)^2
                  ={j^h\over(j)_h}d^{\binom h2}.
\]
In particular the pair statistic is only \(j d/(j-1)=N^{1/(j-1)+o(1)}\), arbitrarily mild for large \(j\), despite the strong sharing around a complete word. For \(h=j\) it is \(N^{j/2+o(1)}\). On full **physical record** addresses the statistic gains a factor \(N^{2h}\), so even the required one-slot physical flatness fails. This is a fixed specific terminal, not a claim of typicality under the true mixture.

### Many actual disjoint closed positive bundles

For a default edge assignment \(\alpha\), take in each role the Hamming ball of radius one about its \(j-1\) incident default entries and include its corresponding genuine designated records. This bundle has \(j[1+(j-1)(d-1)]=O_j(d)\) records, one per row. The all-default word anchors \(t\). For any target row at \(u\), put its own entries on every edge incident to \(u\) and leave every other edge at default. The other \(j-1\) rows each have at most one override, so are in the bundle and give an entirely internal positive repair of that actual target record. No independence of repairs across roles has been assumed.

For genuinely disjoint defaults choose different field arguments for the \(\binom j2\) edges and evaluate every polynomial of degree at most \(j-4\) on them. Two different such defaults differ at at least three positions among the \(j-1\) incident to *each* role. Their radius-one balls are disjoint, hence all the bundles are mutually row-disjoint. There are \(d^{j-3}=N^{1-2/(j-1)+o(1)}\) bundles. Thus the desired book/support **row combinatorics** at rate \(\lambda\) can occur when \(\lambda>2/(j-1)\) without any assumption of high energy.

### Numerical arithmetic rank and where all-order expansion fails

For one fixed default bundle and a uniform positive word, with probability \(1-O_j(1/d)\) every edge has a nondefault index. For a target at \(u\), any positive repair within this bundle then *must* use the row at each \(v\ne u\) whose unique override is at edge \(uv\), using the target's index. All other coordinates of this supplier must be default since the radius is one. Thus this is a statement about all actual repair choices at that default, not just one formal word.

For \(h\) targets on this word, the resulting supplier slopes projected onto the prime positions of the sampled nondefault edges span at least \(h(j-1)-\binom h2\) dimensions: each used row projects to a signed elementary vector of exactly one incident edge, and every edge touching those \(h\) roles appears. Nevertheless the rank of the union over **all \(j\) targets** is at most \(\binom j2+j\). Every such supplier valuation is its role's default valuation plus or minus \(e_{p_{uv,\omega_{uv}}}-e_{p_{uv,\alpha_{uv}}}\), and there are only \(\binom j2\) shared edge differences and \(j\) default vectors. At the bundle's actual rate \(\log_N |P|=1/(j-1)+o(1)\), rank times rate is therefore at most \(j/2+j/(j-1)+o(1)\), not near \(j\) as required under the all-slot actual arithmetic expansion. The fixed-\(j\) incidence sharing that barely affects two marginal rows becomes extensive across the full word. This complements rather than refutes the XXV all-puncture and full-physical theorems.
