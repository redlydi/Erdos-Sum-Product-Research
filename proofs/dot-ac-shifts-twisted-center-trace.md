# Shifts: twisted center trace and sparse raw collisions

This gives a full-density certificate for [rational Shifts (AC)](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/62c29f494c3316e99a437829571d654dd0055286/proofs/affine-collision-test.md), without constraints on the sizes or ranks of the covering factors. The extra hypothesis is on simultaneous collisions of the raw endpoints, not on the centers.

## 1. Closed center words remove the covering factors at all moments

Fix one Shifts row with \(M=bN^2\) physical edges. Its bipartite center graph has at most \(b\) vertices on each side, one edge for a physical pair \((x,x+h)\) with assigned centers \(c_L,c_R\), and edge label \(g_e=(x/c_L,(x+h)/c_R)\) in the multiplicative endpoint group. Parallel physical edges are allowed. An alternating closed walk uses every left center equally often on odd and even steps, and does the same for right centers. If also the odd and even normalized label products coincide, then both raw products coincide:
\[
 \prod_{\rm odd}x_e=\prod_{\rm even}x_e,\qquad
 \prod_{\rm odd}(x_e+h)=\prod_{\rm even}(x_e+h).
\]

For any selected subgraph of \(M'\) physical edges on \(L,R\) actual vertices, use the law choosing a physical edge uniformly and returning its label. Write
\[
 A_\chi=\frac1{M'}\sum_e\chi(g_e) E_{c_L,c_R}
\]
on the character group of the finitely generated subgroup of endpoint labels, with Haar probability measure. The scalar Fourier transform of the law is the sum of the entries. Constant vectors, the Schatten bound, and orthogonality give
\[
 E_m\le (LR)^m\int \|A_\chi\|^{2m}\,d\chi
       \le (LR)^m\int\operatorname{tr}((A_\chi A_\chi^\ast)^m)\,d\chi .
\]
The remaining terms are exactly the alternating closed words with a normalized collision, each weighted by \(1/(M')^{2m}\). We may start on the side with fewer vertices, since the nonzero singular values agree.

## 2. A raw-collision certificate

Suppose any simultaneous equality of the two raw products on \(m\) against \(m\) draws uses at most \(m+s\) *distinct physical edges* in total. No claim is made that equal products force equality of multisets if \(s>0\). For any selected cell of the graph with max incident physical degree \(\Delta\), there are at most \(C_m\min(L,R)\Delta^{m+s}\) surviving words. Choose the starting vertex, a pattern recording when each physical edge is first visited and which earlier edge is used at every repeat, and choose a physical edge among at most \(\Delta\) incidences at each first visit. Once an edge is specified, the current vertex determines the endpoint if it is incident at all.

Bin left and right vertices by their original dyadic degrees. A cell retains \(M'\gg M/\log^2(2M)\) edges. Its max incident degree \(\Delta\) is at most \(2M/\min(L,R)\), using the lower endpoint of the corresponding original degree bins. Thus
\[
 \frac{LR\Delta}{(M')^2}\ll\frac{\log^4(2M)}{N^2}.
\]
Putting this into the trace bound yields one iid law with
\[
 \boxed{ E_m\le C_m\,b\,(\log(2M))^{4m}N^{-2m+(B+2)s}}
\]
with a larger constant depending only on \(m\), using \(\Delta\le M\le N^{B+2}\). If center-pair multiplicity is at most \(N^\gamma\) on the row, the cell also satisfies \(M'\le N^\gamma LR\); this gives \(\Delta\ll N^\gamma b\log^2(2M)\). In that case the exponent loss can be replaced by \(\min(B+\gamma,B+2)s\), with an additional polylogarithmic factor depending only on \(m\) (one may cap \(s\) at \(m\)). In particular \(s=0\) gives (AC) whenever the fixed \(m>B/(2-2\rho)\) and \(N\) is large. More generally the displayed exponent including the factor \(b\) must strictly beat \(-2\rho m\).

The case \(s=0\) holds if the raw shifted endpoints form a multiplicative \(B_m\) set. One explicit regime: after a common rational scaling and possibly reversing the endpoints, all raw \(x\) are integers in \([1,T]\) and the shift \(h\) is a positive integer \(>2^mT^m\). In \(\prod_i(h+x_i)\), the elementary symmetric coefficients are nonnegative integers \(<h\). Radix uniqueness recovers them all and hence recovers the raw multiset. The regime can hold even when \(T\) and the covering factors have unbounded height relative to \(N\). For an all-large-fixed-moment application the raw sparsity hypothesis must hold at those moments; it is not automatic merely from full row density.

## 3. Moment two: a C4-free return-witness lift, but genuine six-cycles

At \(m=2\), the two raw products determine the raw multisets without any size restriction. Subtract the \(x\) product from the shifted product to recover the raw sum since \(h\ne0\), then apply the quadratic with that sum and product. Each raw \(x\) identifies its physical edge. Thus any surviving four-word uses equal odd/even physical multisets.

A finite witness \(W\) in the endpoint group lifts the center graph to vertices \((c,w)\) on both sides, with an edge \((c_L,w)\to(c_R,wg_e)\) whenever both states lie in \(W\). The lifted graph is simple: fixed lifted endpoints determine the label, and the same left center and normalized left value identify the physical edge. A simple four-cycle would force equal odd/even physical multisets; this entails an immediate repeat of a physical edge, which by invertibility of its translation repeats a lifted vertex. So there is no such cycle. If \(p\) is the average return fraction \(|W\cap Wg_e|/|W|\) over all physical edges, the lifted graph has \(p\,bN^2|W|\) edges. Counting common neighbors in a \(C_4\)-free bipartite graph with both sides of size at most \(n=b|W|\) gives at most \(n(1+\sqrt n)\) edges. Hence \(|W|\ge(pN^2-1)^2/b\) when \(pN^2>1\). This only gives a fixed size exponent, insufficient by itself for the witness sets at arbitrarily large collision moments.

There really can be a simple lifted six-cycle. Use \(h=1\) and put the raw first endpoints \((4,27,44)\) on the odd edges of a center hexagon, and \((6,8,99)\) on the even edges. Both raw products are \(4752\), and both shifted products are \(6300\); all 12 raw endpoints are distinct. Choose six distinct positive rational centers for the vertices and normalize each endpoint by its incident center. The covering factors balance, so the normalized products also match. A finite \(W\) containing the successive walk states gives a lifted cycle, simple because the center hexagon was simple. Other required edges and rows can be padded using fresh positive endpoints and the same center list (enlarge the normalized endpoint set). Hence no universal girth improvement follows from the raw product identities.

## 4. Rare witnesses on the raw endpoints

A different sufficient condition does not require sparse raw product relations. On a selected part of a row with at least \(c\,bN^2\) physical edges for a fixed \(c>0\), suppose every edge has a centered homomorphic witness on its **raw** endpoint pair, nonzero at that edge and nonzero on at most \(Q\) selected physical edges (include the edge itself). A typical witness is \(v_p(x)-j\) or \(v_p(x+h)-j\) on one side at a specified prime and baseline depth. The bound concerns raw edges, even if normalization erases a useful valuation.

Join a physical edge to the exceptions of its own witness. Remove edges with directed indegree greater than \(2Q\), losing at most half the edges, and use the undirected neighborhood relation on the remaining edges. Its degree including self is at most \(3Q\). Dyadically select a center-degree cell of this pruned graph as before; still \(M'\gg_c bN^2/\log^2(2M)\). A surviving twisted walk is a balanced raw collision by §1. Every slot must have a witness-neighbor slot because otherwise its nonzero centered value would be a lone term. Enumerate neighbor choices on the slots, choose a spanning forest with \(j\le m\) components, and expose the walk in chronological order. When first reaching a component, its first edge has at most \(\Delta\) choices at the current center. Immediately assign all other edges of that component along the witness spanning tree, at most \(3Q\) choices per edge whether or not they will later be feasible. Already assigned edges introduce no choices on reaching their positions. This bounds surviving walks by \(C_m\min(L,R)\Delta^j(3Q)^{2m-j}\), hence by \(C_m\min(L,R)(3Q\Delta)^m\) when \(\Delta\ge3Q\). For smaller \(\Delta\), the trivial \(\min(L,R)\Delta^{2m}\) bound is already at most the latter. The same trace and binning estimates give
\[
 E_m\le C_{c,m}\, b\left(\frac{Q\,\log^4(2M)}{N^2}\right)^m.
\]
Thus \(Q\le N^{2-2\rho-\epsilon}\) suffices for sufficiently large fixed \(m>B/\epsilon\). In an integral raw interval of length \(T\), a prime divisor \(p\ge P\) of either raw endpoint gives at most \(1+T/P\) selected exceptions on that side at baseline zero; this is useful if such prime divisors occur on a dense portion of the row and \(T/P\) is small enough. No such prevalence or low-occupancy witness is proved for arbitrary rational rows.

## 5. A separate local refinement: log transport with a depth gain

This extends the [joint modular transport](dot-ac-class-capacity-and-modular-transport.md#2-shifts-simultaneous-local-linearization-and-center-matching). Fix \(x_0,y_0>0\) with \(y_0=x_0+h\), and write \(\kappa=x_0/y_0\) with \(\ell=v_p(\kappa)\ge0\). Suppose the raw ratio \(x/x_0=1+z\) lies in \(1+p^s\mathbb Z_p\). Choose \(u_0c_{L0}=x_0,\ v_0c_{R0}=y_0\), and require all four ratios \(u/u_0,v/v_0,c_L/c_{L0},c_R/c_{R0}\) to lie in the \(p\)-adic log domain \(1+p\mathbb Z_p\) for odd \(p\), or \(1+4\mathbb Z_2\) for \(p=2\). The raw closeness may result from multiplication of factors neither of which is at depth \(s\).

Since \(y/y_0=1+\kappa z\), the log series gives
\[
 v_p\!\left(\log(y/y_0)-\kappa\log(x/x_0)\right)\ge 2s+\ell-\epsilon_p,
 \quad \epsilon_2=1,\quad \epsilon_p=0\ (p\text{ odd}).
\]
The terms from degree \(n\ge2\) have valuation at least \(\ell+ns-v_p(n)\); the linear terms cancel. Thus to any precision \(H\le2s+\ell-\epsilon_p\) there is transport \(Y-X\equiv\psi\bmod p^H\), with
\[
 X=\kappa\log(c_L/c_{L0}),\qquad Y=\log(c_R/c_{R0}),\qquad
 \psi=\kappa\log(u/u_0)-\log(v/v_0).
\]
The log is additive on these unit domains, so \(\psi\)-collisions are necessary for normalized product collisions just as before. The extra \(\ell\) can be large without extra right-center precision requirements. If exchanging the two sides to arrange \(\ell\ge0\), the raw closeness condition must hold on the new left side; it cannot be assumed unchanged. Even this larger range does not show that arbitrary full rows have a low-energy modular observable.
