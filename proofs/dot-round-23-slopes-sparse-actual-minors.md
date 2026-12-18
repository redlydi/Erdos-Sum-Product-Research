# Sparse true exceptional minors do not spoil the full uniform law

**Arithmetic density criterion, no global genericity assumption.** Fix the actual $N$ slope names and a moment $m$; all intercepts and physical coordinates may be arbitrary. Fix $1\le B\le N$. Form a hypergraph on the row names. A forbidden support is an **inclusion-minimal** subset supporting some genuinely nonformal vanishing minor of a bounded-word direction matrix with at most $B$ columns in each block, $\|w_i\|_1\le4m^2$, as in the [guarded deformation lemma](dot-round-22-slopes-guarded-torus-minors.md). Namely the homogeneous polynomial vanishes at the actual slopes but, after grouping terms with equal **numeric** products, the resulting coefficient list is nonempty. Only those at most $2B$ row names of the chosen square minor need be named; if a smaller forbidden subset already exists, record the smaller inclusion-minimal edge instead. This definition depends only on the arithmetic slope list, not on the yet unknown physical inputs. Write $e_t$ for its number of edges of size $t$ (there are no one-vertex edges).

For $K=B^2+1\le R_0\le N$, suppose
$$
 \sum_{2\le t\le\min(K,2B)} e_t\,\frac{\binom Kt}{\binom {R_0}t}<1. \tag{1}
$$
Then the full uniform law on any valid realization has
$$
 E_m(U)^{1/(2m)}\le (m!)^{1/(2m)} B^{-1/2}+R_0/N+N^{-2}.
$$
Indeed any $R_0$ row names admit an independent $K$-subset: sample it uniformly from those names and bound its expected number of forbidden edges by (1). Peel disjoint $B_m$ groups of $B$ labels exactly as in XXII. If $R_0$ rows still retained two points apiece, their independent $K$-subset would be represented by true bounded secant words in the remaining maximal palette of size $<B$, contradicting the guarded lemma and the absence of all its inclusion-minimal obstructions there. Thus the remaining mass is at most $R_0/N+N^{-2}$; conclude by the Fourier triangle inequality. If $B$ exceeds the number of unpeeled points, the same residual argument still applies.

For example take $0<\beta<2/5$, $B=\lfloor N^\beta\rfloor$, $R_0=\lceil N^{1-\beta/2}\rceil$. If for some fixed $\epsilon>0$ the arithmetic hypergraph obeys
$$
 \frac{e_t}{\binom Nt}\le N^{-(5\beta/2+\epsilon)t}\qquad(2\le t\le 2B),
$$
then $E_m(U)\ll_m N^{-\beta m}$ for all sufficiently large $N$. Indeed $2B\ll R_0$, $K\le R_0$ and $\binom Nt/\binom{R_0}t\le(2N/R_0)^t$, while $\binom Kt\le K^t$. Each summand is at most $(O(N^{-\epsilon}))^t$. Any $\beta>2\rho$ in this range yields the strict Slopes target, even though numerous actual exceptional equations are permitted. Inclusion-minimality matters: adding irrelevant directions to the support of a bad minor must not be counted as new independent arithmetic obstructions. The criterion does not establish this sparsity on arbitrary rational slope data.
