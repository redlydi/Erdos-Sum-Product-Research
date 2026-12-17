# Dot-2: odd walk filters and an entropy/rank bound for physical center gauges

**PROVEN.** A genuine failure forces many distinct-edge odd-walk dependencies and their short fundamental-cycle versions. A separate exact weighted criterion gives the optimized AC estimate when local gauge witnesses are sufficiently sparse. No such witnesses are known to be available in arbitrary Shifts rows, and the long-word extraction alone does not contradict the reconstructed dependencies.

## True odd-walk interpolation

For an iid physical law on a row, \(K_\chi\) denotes its actual marginal-normalized twisted operator from right to left, with true marginal probability spaces. Put \(A_\chi=K_\chi K_\chi^*\); both are contractions by weighted Cauchy–Schwarz. The function
\[
 F_j(\chi)=\langle 1,A_\chi^jK_\chi1\rangle
\]
is the characteristic function of the actual open alternating \((2j+1)\)-edge word with signs \(+,-,\ldots,+\), using stationary transitions (the initial edge has the chosen physical law). In particular \(F_0\) is the iid law's characteristic function. Singular value decomposition gives \(F_j=\int_0^1\sqrt t\, t^j\,d\Gamma_\chi(t)\), with a complex signed measure of total variation \(\le1\) by Cauchy–Schwarz on the left and right singular coefficients. For any polynomial \(P=\sum_{j\ge1}p_j t^j\),
\[
 \|F_0\|_{2m}\le \sup_{0\le t\le1}\sqrt t\,|1-P(t)|
          +\sum_{j\ge1}|p_j|\|F_j\|_{2m}.
\]
This maintains the mark of an odd actual path rather than subtracting two paths' endpoints into a large even-return law. For example \(P=1-(1-t)^J\) gives residual at most \(1/\sqrt{2J+1}\). If there are at most \(d\) nonzero spectral levels at each character, choose \(P_\chi(t)=1-\prod_{t_i>u}(1-t/t_i)\). The pointwise residual is at most \(\sqrt u\) and the coefficient sum at most \(2^d u^{-d}\). It follows that \(\|F_0\|_{2m}\le(1+2^d)(\sum_{j=1}^d\|F_j\|_{2m}^{2m})^{1/[2m(2d+1)]}\) when the sum inside is at most 1; the split does not require the nonzero levels to be bounded away from zero.

## What all-law failure forces universally

For integers \(J\ge R\ge1\) use the binomial filter \(P(t)=\Pr(\operatorname{Bin}(J,t)\ge R)\). Its first power is \(R\); the coefficient at \(j\ge R\) is \((-1)^{j-R}\binom Jj\binom{j-1}{R-1}\), bounded by \((2eJ/j)^j\). Using \(\Pr(\operatorname{Bin}(J,t)<R)\le R\,\mathbb E[(1+\operatorname{Bin}(J,t))^{-1}]\le R/((J+1)t)\), the residual is at most \(\sqrt{R/(J+1)}\). If the actual law fails the energy threshold, \(\|F_0\|_{2m}\ge N^{-\rho}\). Take \(J=\lceil16 R N^{2\rho}\rceil\). For some \(R\le j\le J\),
\[
 \|F_j\|_{2m}\ge (N^{-\rho}/4)(j/(4eJ))^j .
\]
Otherwise the coefficient-weighted sum is dominated by a geometric series after the displayed coefficient bound, contradicting the threshold. In particular with \(L=(2j+1)m\), a true collision of two lists of \(m\) iid odd paths has probability at least \((c N^{-2\rho})^L\), with \(c>0\) absolute. This conclusion concerns actual physical walks and their iid path-output law, not an iid law on the edges inside a path.

In any original full row prune centers of physical degree less than \(N^2/4\) on either shore. At most half the row edges are lost since there are at most \(2b\) vertices. Apply the result to the uniform edge law of the retained subgraph, which is among the laws to which assumed failure applies. For \(R=N\), \(L=O_m(N^{1+2\rho})\); at any chronological step the conditional chance of choosing a previously named edge is bounded by \(2L/(N^2/4)\). A union bound shows the event of at least \(\lceil3\rho L\rceil\) repeats has probability \(o((c N^{-2\rho})^L)\). This is an unconditional path-sampling bound used to remove bad mass, not an independence statement conditioned on collision.

Consequently collision probability of the above order is supported on walks with at least \(2L-O(\rho L)\) distinct physical edges. If at most \(h_0=\lceil3\rho L\rceil\) positions repeat, the signed edge vector \(z\) has at least \(2L-2h_0\) positions on its support (each vanished edge costs repeated occurrences). The probability of any fixed such \(z\) is at most \(\binom{2L}{2h_0}(2L/(N^2/4))^{2L-2h_0}\). Fixing the \(4m\) endpoint indices costs at most \(b^{4m}\), negligible at this scale. This leaves at least \(N^{(2-12\rho-o(1))L}\) distinct signed vectors in one true raw simultaneous-product fiber. Center factors at all internal vertices telescope and the fixed endpoints determine the original boundary factors for both products. Differences of these vectors are actual raw circulations, preserving each raw endpoint product.

There is also a bounded-length fundamental-cycle version for every fixed \(B\). For any fixed \(\xi\in(0,1)\) a radius-\(l\) graph ball with \(l=O_B(1/\xi)\) satisfies \(|B_l|\le N^\xi|B_{l-1}|\), by the total vertex bound. Its induced physical graph has at least \(|B_l|N^{2-\xi}/8\) edges, since every edge at a vertex of \(B_{l-1}\) is retained. Remove a BFS tree and prune the remaining chords to positive minimum degree \(\gg N^{2-\xi}\). Reapply the odd-path extraction to this **actual chord-only** law. For example \(\xi=1/4\) leaves the probability-versus-repeat inequality valid with a slightly larger fixed repeat fraction. The difference of two words with the same endpoints is a circulation. In the full graph it is the signed sum of the corresponding fundamental cycles, because subtracting those cycles leaves a zero-boundary flow supported on a tree. Each cycle has one distinct marked chord and length \(\le2l+1\), including honest two-edge cycles from parallel edges. Thus all-law failure forces many dependencies among actual short cycle holonomies, not each cycle holonomy being identity. Repeated skeleton edges cannot be discarded without a new argument.

## Weighted reciprocal witness-price inequality (a positive certificate)

Let any weighted physical bipartite graph have edge law \(w\). Use any vertex gauge \(H_e=g_e-a_i-b_j\) on a true edge \(ij\). For every good edge \(e\) suppose there is a linear functional \(\ell_e\) with \(\ell_e(H_e)\ne0\). Put \(B_e=\{f:\ell_e(H_f)\ne0\}\) and let \(\delta_e>0\) be the largest *original conditional star mass* of \(B_e\) at any active vertex, on either shore. Let \(r_{\rm cyc}\) be the dimension over \(\mathbb Q\) of the span of true cycle holonomies (computed in the rational label space), and \(\pi(v)=\mathrm{vol}(v)/2\) with volume the original total incident weight. Then
\[
  \sum_{e\ {\rm good}}\frac{w_e}{\delta_e}\ \le\ r_{\rm cyc}+H_2(\pi).
\]
Here \(H_2(\pi)=-\sum_v\pi(v)\log_2\pi(v)\) is Shannon entropy in bits, not Rényi entropy. In particular if a positive weight of good edges has small common price \(\delta\), one gets rank \(\gg\eta/\delta-\log(2b)\) for their total weight \(\eta\). This is for the optimized law, not a claim that the input edge weights already have small energy.

Process remaining good edges in increasing \(\delta_e\), in initially one vertex cluster. If both endpoints of the next \(e\) can be joined in its current cluster without edges of \(B_e\), close this path by \(e\). Its own functional detects the holonomy and all previous successful functionals vanish by deletion of their bad supports. Thus these cycles give triangular independent holonomies. Delete \(B_e\) globally in this step; the sum of \(w_f/\delta_f\) charged to remaining good edges is at most 1 since the deleted weight is at most \(\delta_e\). Otherwise split the current cluster into two sets separated by an internal cut contained in \(B_e\). Delete the cut edges, paying at most the smaller original vertex volume of the two sets, since \(\delta_f\ge\delta_e\) for the remaining good edges. The cuts cost at most \(H_2(\pi)\) altogether, by summing the binary Shannon increments and \(h_2(t)\ge2\min(t,1-t)\). Every step deletes its chosen good edge; the successful steps number at most \(r_{\rm cyc}\). Vertex contributions telescope on all cycles, even if the calibration itself has large rank.

The bound is sharp in its two natural regimes. For the abstract bipartite \(d\)-cube with \(g=0\), take gauge differences \(\pm e_i\) and their coordinate witnesses, then \(\delta_e=1/d\), \(r_{\rm cyc}=0\), \(H_2(\pi)=d\). This is not a physical Shifts counterexample. In a true one-center row with \(N^2\) distinct private primes for its left endpoints, uniform edges and the private valuations give \(\delta_e=1/N^2\), \(r_{\rm cyc}=N^2-1\) and entropy one, attaining equality.

If \(\sum w_e/\delta_e\) is larger than \(N^{2\rho}\) by a fixed power, the true-label span has comparable rank, and selecting a common independent physical subset gives \(E_m\le m!/\mathrm{rank}^m\) for every fixed \(m\). Conversely, define the stable span of a gauge as the intersection of spans of calibrated labels surviving **each** allowed deletion of at most \(\delta\) original star weight at every vertex. Precisely an edge outside this common span has a witness with price at most \(\delta\), by separation from one survivor span. Thus under all-law failure almost all calibrated labels must lie in this deletion-stable span at \(\delta=N^{-2\rho-\varepsilon}\). The stable span need not itself have low rank; absence of cheap witnesses is not a contradiction.

### Individual gauges and intrinsic prices

The reciprocal-price inequality remains true if **each** witness is its own scalar edge test
\[
  F_e(f)=\ell_e(g_f)-A^{(e)}_{i(f)}-B^{(e)}_{j(f)},\qquad F_e(e)\ne0,
\]
with its own potentials and linear functional, and \(B_e=\{f:F_e(f)\ne0\}\). In the triangular cycle induction each test's two potentials telescope separately. Thus there is no compatibility requirement on the proposed gauge family. The optimal price is intrinsic to the lifted columns \(X_f=(\partial f,g_f)\): a subset \(B\ni e\) can be the support of such a witness, or contain it, precisely when \(X_e\notin\operatorname{span}_{\mathbb Q}\{X_f:f\notin B\}\). One can optimize each price separately and use \(r_{\rm cyc}=\operatorname{rk}(X)-\operatorname{rk}(\partial)\). With connected components as the initial clusters, the entropy term can be their mean conditional vertex entropy.

### Approximate sparse witnesses certify the chosen fixed law

There is a different sufficient criterion that applies to the **given** edge law, and allows approximate zeros. Suppose \(F_e(e)=1\) for each of the above scalar tests, and connect edges \(e,f\) whenever either \(|F_e(f)|>N^{-2\rho-\kappa}\) or \(|F_f(e)|>N^{-2\rho-\kappa}\), for some fixed \(\kappa>0\). Include each edge as its own neighbor. Suppose for each \(e\) this symmetric neighborhood has conditional mass at most \(\delta=O(N^{-2\rho-\epsilon})\) in **every** active star on either shore. Then the given iid law satisfies AC for every fixed \(m\).

If not, use \(R=\lceil(\log N)^2\rceil\) in the odd-walk filter and let \(L=(2j+1)m\). Take two independent collided pairs of path lists, and require their same \(4m\) endpoint indices in order. This event has probability at least \(E_m(\eta_j)^2/b^{4m}\) by Cauchy–Schwarz across endpoint profile, where \(\eta_j\) is the true odd-path law. The difference of their signed lists makes every scalar test balance, since actual collisions annihilate \(\ell_e\) and matching endpoints telescope each test's own potentials. If some position had no symmetric neighbor, its contribution to its own test has magnitude one while all \(4L-1\) other contributions are at most \(N^{-2\rho-\kappa}\), totaling \(o(1)\). Impossible. In forward or reversed chronological order at least \(2L\) of the \(4L\) positions therefore have an earlier neighbor. Both orders are valid stationary sampling with the opposite walks reversed, and both star hypotheses apply. A union bound gives probability at most \(2\binom{4L}{2L}(4L\delta)^{2L}\). Taking the \(1/(2L)\)-root of the lower bound and using the filter estimate gives at least a constant times \(j/J\): the \(b^{-O(m/L)}\) endpoint price tends to one, and the factor \(N^{-\rho}\) at starting power costs only \(N^{-O(1/j)}\). Thus \(\delta\gg_m1/J\asymp N^{-2\rho}/\log^2N\), contrary to \(\epsilon>0\). This is a true fixed-law statement; it is not automatic from low rank or from closeness of unlabelled endpoint laws.

The weighted rank certificate, binomial-filter and approximate witness comparison were independently checked. In a separate exact Wolfram enumeration of tiny lifted matrices with cubes or parallel edges, computed optimal prices matched the sharp rank-plus-entropy examples. No part of the proof relies on those finite computations.

## Independent-set norm estimate on the original law

Write \(x_e=w_e/\delta_e\) for edges marked by the local tests and \(H=H_2(\pi)\) as in the preceding weighted rank certificate. Applying its deletion proof in any edge subset \(A\), keeping the original masses, gives \(x(A)\le\operatorname{rk}(g(A))+H\). Maximize total mass of \(0\le y\le x\) in the matroid independence polytope on the rational vectors \(g_e\). Every coordinate with \(y_e<x_e\) belongs to a tight rank constraint. Tight sets are closed under unions by submodularity, so their union accounts for all the discarded mass and \(\sum(x_e-y_e)\le H\). Decompose \(y\) into a convex combination of independent-set indicators by the matroid greedy theorem. For each independent set \(I\) the \(m\)-fold sums agree only for identical multiplicity vectors; the multinomial bound gives
\[
 \left\|\sum_{e\in I}\delta_e\chi(g_e)\right\|_{2m}
 \le (m!)^{1/(2m)}\left(\sum_{e\in I}\delta_e^2\right)^{1/2}.
\]
Minkowski and Jensen give the same estimate with \(\sum_e y_e\delta_e^2\) for the retained measure. The residual norm is at most \(H\max\delta_e\), or \((H\sum_e\delta_e^2(x_e-y_e))^{1/2}\) by Cauchy–Schwarz. Thus for the **fixed** i.i.d. law with all positive-mass edges marked,
\[
 E_m(w)^{1/(2m)}
 \le (m!)^{1/(2m)}\sqrt{\sum_e w_e\delta_e}+H\max_e\delta_e,
 \qquad
 E_m(w)^{1/(2m)}
 \le \sqrt{\big((m!)^{1/m}+H\big)\sum_e w_e\delta_e}.
\]
Add the unmarked mass to the right if only part of the law is marked. There is no optimization over new sampling laws in this estimate. Independently checked; existence of suitably sparse tests on unrestricted Shifts remains open.

**Prior work distinction.** The other team's [true collision laws](dot-ac-local-collision-laws-and-walks.md) and [one-row equivalence](dot-ac-one-row-equivalence.md) already give exact tensorization of the minimum energy. In an all-law failure this yields synchronous position-by-position lower bounds for correlated paths too. The odd-path filter here gives a different transfer from high energy of **one fixed law**, which is not the all-law hypothesis. The repeat-count and arithmetic circulation conclusions use actual edges, not merely endpoint laws.
