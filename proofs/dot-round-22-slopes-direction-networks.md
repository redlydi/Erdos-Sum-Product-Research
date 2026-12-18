# Short physical direction networks are forbidden on a failed uniform Slopes collision

**PROVEN necessary condition; not unrestricted AC.** This specializes the joint posterior estimate of [XXI](dot-round-21-slopes-adaptive-chart-posterior.md), with an important distinction: the network's numerical vertices need not be predicted, revealed, or of bounded height. Only its finite combinatorial topology is used; it may be discovered from hidden genuine repairs. This makes precise a sufficient *reuse* target for common-terminal and common-frame routes.

Let $H=N^2$, $U$ the uniform measure on the actual $NH$ Slopes labels, and $E=E_m(U)$. Fix $m$ before $N\to\infty$, $\rho=1/300000$, and assume $E\ge N^{-2\rho m}$. Sample the $2m$ signed iid slots conditional on their exact mixed collision.

## 1. Direction-network grid count

Let $G=(V,\mathcal E)$ be a finite undirected graph with ordered edges, allowing parallel edges but no loops. Remove isolated vertices. A tuple $r_e\in R$ is realizable if there are arbitrary finite planar vertices $z_v=(x_v,y_v)$ for which $x_i-x_j\ne0$ on each edge $e=ij$ and
$$
 r_e=(y_i-y_j)/(x_i-x_j).
$$
Distinct vertices outside edges need not have distinct locations. Let $c$ be the number of connected components, $v=|V|$, $k=|\mathcal E|$. The realizable tuples lie in an algebraic subset of $\mathbb C^k$ of dimension at most $\min(k,2v-3c)$ and degree bounded in terms of $G$ alone.

In each component translate the first vertex to the origin and scale both coordinates so the x-gap of a designated edge is 1. The gap is nonzero by hypothesis; translation and common scaling preserve all directions. This leaves $2v-3c$ affine parameters and a rational map given by edge differences. Its graph is the closure of the open part (nonzero gaps) of the incidence equations $(x_i-x_j)r_e=y_i-y_j$ on these normalized coordinates; it is irreducible of the stated parameter dimension before projecting to directions. The elementary bounded-degree elimination bound for a fixed number of fixed-degree polynomials (or the degree bound for generic linear sections of this graph followed by projection) bounds the degree of the image closure solely in terms of $G$. It is uniform over all sizes of vertex coordinates, which are arbitrary.

Consequently at most $C_G N^{\min(k,2v-3c)}$ slope tuples on the grid $R^k$ are realizable, by the grid-count argument in XXI §4. In particular for an overfull connected graph $k>2v-3$ one can avoid degree theory entirely: its $k$ rational edge coordinates in $d=2v-3$ variables satisfy a nonzero polynomial identity of degree at most a constant $D_G$. Indeed multiply all output monomials of degree at most $D$ by the product of the $k$ denominators to power $D$; their pullbacks are polynomials of degree at most $kD$ in $d$ variables. For large fixed $D$, $\binom{D+k}{k}>\binom{kD+d}{d}$. Linear dependence gives the promised nonzero polynomial in the ordered edge variables. The standard induction on variables (Schwartz–Zippel grid bound) counts at most $D_G N^{k-1}$ zeros. This simpler version suffices to exclude a single short overfull network.

A sharper bound may be obtained by decomposing the edge positions into disjoint nonempty sets $F_j$, allowing their vertex sets to overlap, and imposing their direction-network constraints separately. If $d_j=\min(|F_j|, 2|V(F_j)|-3c(F_j))$, the total number is at most $\prod_j C_{G[F_j]}N^{\sum_jd_j}$. Vertex overlap is immaterial for this upper bound; it discards consistency on shared vertices, does NOT assert independence of actual hidden repairs. Define the certified deficit $D_*=\max_{\text{edge partitions}}\sum_j(|F_j|-d_j)$.

## 2. Transfer to the true collision

For $k$ predesignated slot indices, fix any one ordered tuple of their row names. A restricted physical row submeasure has $L^{2m}$ Fourier norm at most $N^{-1}H^{-1/(2m)}$ (the original mass is $1/N$, and one abscissa in a balanced word on that row is fixed by all the others). In the genuine collision Fourier integral replace the $k$ factors by these specific row restrictions and use Hölder; the other $2m-k$ factors are unchanged $U$ or its conjugate. Dividing by $E$ gives
$$
 \Pr[\text{this exact tuple}\mid\text{collision}]\le
 N^{-k-k/m} E^{-k/(2m)} .
$$
Summing over the grid bound proves
$$
 \Pr[\text{the }k\text{ true slot slopes realize }G\mid\text{collision}]
 \le C_{G,m} N^{-D_* - k/m+\rho k}.
$$
All graphs with at most $2m$ edges and no isolated vertices form a finite list up to ordering of the $k$ edges and names of vertices. All slot selections are also a finite list. Therefore even their selection using hidden coordinates, or a full family of hidden actual repairs, carries only a constant union cost. This is NOT a selection of arbitrary numerical graph coefficients. The vertices are wholly unrestricted in the definition of the realizable set.

In particular for **any** $k\le100000$ with $k\le2m$, every connected overfull network of these $k$ true slot directions is absent simultaneously with probability $1-o_m(1)$. A codimension-one loss suffices since $\rho k\le1/3$, regardless of how large the tested fixed $m$ is. More generally a collection of edge-disjoint overfull subnetworks of bounded size on a long slot list has a linear certified deficit; the inequality pays the sum, not the existence of merely one long cycle.

## 3. Pinned variants and a precise remaining task

One may pin some graph vertices to arbitrary values computed from $r_0$ specified revealed records, with a bounded list of graph constructions. Each component with one pinned vertex still has the common scale about that vertex, using a fixed nonvertical x-gap; its free parameter bound is $2v_f-1$. With two or more pinned vertices simply use $2v_f$; for no pinned vertices use $2v-3$. Take the minimum with the number of edges. For the one-pin case the scale is legitimate because only that pin must stay fixed. If a revealed pin choice is not independent public information, it must be paid for: after fixing the revealed records count the realizable hidden directions by the same uniform degree argument, then use XXI §4 with exponent $E^{-(r_0+k)/(2m)}$. Thus the loss $\rho k$ above becomes $\rho(r_0+k)$; an adaptive list of size $K$ incurs an additional factor $K$. The coefficients of the graphs or pin locations may have arbitrary heights. No hidden target is allowed to specify an arbitrary vertex pin without paying the predictor cost.

**OPEN:** obtain a single short overfull direction network using actual different slots of the failed full-uniform law. A true same-row refill supplies a polygon of signed secants with zero total, but a polygon on $k$ edges has $k$ vertices and is not overfull. Many high-rank refills need not share actual secant lengths, even with common row names; identifying equal directions with equal endpoints is not allowed. The chart-preserving matrices and shared pinned terminal rectangles in XXII give actual simultaneous arithmetic witnesses, but no proof that an overfull graph can be extracted from them. In particular, aligned chart source terminals of distinct target rows lie on distinct-slope lines in a plane, so direct coincidences can be absent after a negligible deletion. This network sieve is useful only if a genuine new synchronization produces reuse; it does not prove unrestricted Slopes or AC.

## 4. Explicit six-slot test

For the complete graph on four distinct vertex names, set \(r_{12}=a,r_{13}=b,r_{14}=c,r_{23}=d,r_{24}=e,r_{34}=f\). Normalize \(x_1=y_1=0,x_2=1\). The three edge conditions on 23, 24 and 34 give
$$
 (b-d)x_3=a-d,\quad (c-e)x_4=a-e,\quad
 (b-f)x_3=(c-f)x_4.
$$
Hence every realization satisfies the fixed, nonzero cubic
$$
 (b-f)(a-d)(c-e)-(c-f)(a-e)(b-d)=0.
$$
This follows by multiplication, not division by the displayed differences, so equal slopes are allowed. The cubic is nonzero (for example it has nonzero value at \(a,b,c,d,e,f=1,2,3,4,5,7\)). Thus any six different slots in a true collision supply the directions of a physical \(K_4\) with probability \(O_m(N^{-1+6\rho-6/m})\), even if the endpoints were chosen after all hidden records were known. The finite list of all six-slot choices is allowed.

The companion `experiments/round-22-slopes-k4-directions.js` checked the cubic exactly on 625 integer four-vertex tuples with nonzero x-gaps, and all 117649 edge tuples over \(R=\{1,\ldots,7\}\): 22579 cubic zeros, below the grid bound \(3\cdot7^5=50421\). No asymptotic inference uses the experiment.
