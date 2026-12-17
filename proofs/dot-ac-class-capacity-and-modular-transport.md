# Rational AC: class capacity and joint modular transport

Two partial results for the [rational affine collision test](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/62c29f494c3316e99a437829571d654dd0055286/proofs/affine-collision-test.md). Neither derives the required local structure from arbitrary configurations.

## 1. Slopes: an inverse bound on the union of universal markers

Fix a moment \(m\). Let \(J\) index classes of actual Slopes labels, and let \(\mu_J\) be any law in class \(J\), of full mixed energy \(e_J>0\). Set \(a_J=e_J^{1/(2m)}\). Project the slope valuation vectors linearly over \(\mathbb Q\) into any fixed coordinate space, and subtract the same vector from all images. This does not affect balanced collision relations. Let \(T_J\) contain all coordinates which can be nonzero in class \(J\), with \(|T_J|\le s\). A coordinate is universal in \(J\) if it is nonzero for every label in the support of \(\mu_J\). The envelope need only contain the supports of these laws.

**Private-marker bound.** Take any family \(I\) of classes with a private universal coordinate in each: the marker for \(J\in I\) is outside the envelopes of every other class in \(I\). If a full collision occurs when all draws come from \(I\), no class can occur only once. Its marker would then give a single nonzero term in the projected balanced relation.

Use one iid mixture that first chooses class with probability \(\pi_J\), then draws from \(\mu_J\). Conditional on the whole ordered class tuple, the mixed collision probability is at most \(\prod_i a_{J_i}\): integrate the product of Fourier transforms on the dual of the original mixed group, take absolute values and apply Hölder with exponents \(2m\). No independence after imposing multiplicative equality is used. Put \(w_J=\pi_Ja_J\). Each partition of the \(2m\) slots into occupancy blocks of sizes \(k\ge2\) costs at most \(\prod_{\rm blocks}\sum_J w_J^k\), allowing different blocks to have the same class for an upper bound. This is at most \((\sum_J w_J^2)^m\). Therefore, writing \(C_m\) for the Bell number of order \(2m\),
\[
 E_m \le C_m\left(\sum_{J\in I}\pi_J^2a_J^2\right)^m
       = C_m\left(\sum_{J\in I}e_J^{-1/m}\right)^{-m}
       \quad\text{for }\pi_J\propto e_J^{-1/m}.
\]
Thus failure of (AC) forces \(\sum_{J\in I} e_J^{-1/m}\le C_m^{1/m}N^{2\rho}\) for **every** private-marker family.

**Union bound, not just a hitting set.** Let \(U\) be the union of the universal coordinates over all classes, and put \(W_c=\max_{J:\,c\text{ universal in }J}e_J^{-1/m}\). For each \(c\in U\) choose a maximizing class \(J(c)\). Put a directed edge from \(c\) to \(d\ne c\) in \(U\) if \(d\in T_{J(c)}\). Its outdegree is at most \(s-1\). Every induced undirected subgraph has average degree at most \(2(s-1)\), hence the graph has a proper coloring with at most \(2s-1\) colors if \(s\ge1\). Each color gives distinct classes (two marks choosing the same class would conflict), all with private universal markers in that color. Failure implies
\[
 \boxed{\ \sum_{c\in U}W_c\le(2s-1)C_m^{1/m}N^{2\rho}.\ }
\]
The bound does not count coordinates that occur only on part of a class. A maximizing class is chosen separately for every universal coordinate; there is no assumption of a common determinant basis. In particular for local laws with \(e_J\le K L_J^{-m}\), the weight is at least \(K^{-1/m}L_J\). One may obtain such a local bound from the [multivariate determinant criterion](dot-ac-multivariate-divisors-and-marginal-barrier.md#2-bounded-same-sign-sums-in-both-determinant-coordinates-suffice-for-slopes), directly on the slope projection, or via a different projection in each class, since every local bound controls full energy. The inverse above counts the resulting weighted coordinates, not only the number of labels in the largest class.

**Diffuse overlapping markers.** If only one universal marker \(f(J)\) is chosen per class, symmetrically join classes whenever either marker occurs in the other's envelope, including loops. For a test law \(\lambda\) on classes let \(\eta=\Pr_{\lambda^2}(J\sim K)\). Retain classes of neighbor mass at most \(2\eta\) and normalize the restriction \(\lambda'\); every resulting neighbor mass is at most \(4\eta\). Now choose actual class law \(\pi_J\propto\lambda'_J/a_J\). The conditional Fourier bound times the ordered class probability becomes \((\sum_J\lambda'_J/a_J)^{-2m}\prod_i\lambda'_{J_i}\). A collision forces every slot to have another adjacent slot. As in the weighted-circuit forest count, enumerate choices of one neighbor per slot, retain a spanning forest with at least \(m\) edges, and expose its vertices from the roots. This gives
\[
 E_m\le\frac{(2m)^{2m}(4\eta)^m}{(\sum_J\lambda'_J/a_J)^{2m}} .
\]
If \(4\eta\ge1\), the class-event bound is trivial. The marker must be nonzero throughout the selected local law, but its value can vary.

**A genuine transversal where both separate projections lose.** Set \(M=L=\lfloor N^{1.5\rho}\rfloor\) and take distinct odd primes \(p_j\). For \(1\le j\le M,\ 1\le i\le L\), designate one label with
\[
 r_{j,i}=p_j2^i,\qquad x_{j,i}=j+B_0^{-i},\qquad y_{j,i}=jL+i
\]
where the integer \(B_0\) tends to infinity and \(B_0\ge2\). Choose the intercepts to realize these points, extend each line greedily to \(N^2\) rational points with distinct coordinates, and fill remaining slopes arbitrarily. The designated \(x\)'s and the designated \(y\)'s are separately distinct. On this transversal the multiplicative \(m\)-fold image has size at most \(\binom{M+m-1}{m}mL\), and the additive two-coordinate image has size \(O_m(M^2 L^{m+1})\): record the sum of the \(j\)'s and multiset of \(i\)'s for \(x\), then bound the range of integer \(y\)-sums. For either projection alone, Cauchy–Schwarz bounds the energy of every law below by the reciprocal of its image size, larger than \(N^{-2\rho m}\) for all sufficiently large fixed \(m\) and then large \(N\). But class \(j\) has private mark \(p_j\); within that class the \(x\)-projection is additive \(B_m\) for \(B_0>m\) by radix uniqueness. Thus \(e_J\le m!L^{-m}\) and the joint mixture gives \(E_m=O_m((ML)^{-m})\). The marginal obstructions concern only this transversal, not all the extra points on the full lines.

## 2. Shifts: simultaneous local linearization and center matching

Work at one shift \(h\) and a prime \(p\); congruences are in \(\mathbb Z_p\). Fix \(H,s_0\) with \(1\le s_0\le H\le2s_0\). On some selected edges write
\[
 u=u_0(1+\alpha),\quad v=v_0(1+\beta),\quad
 x_0=u_0c_{L0},\quad y_0=v_0c_{R0},\quad
 X=u_0(c_L-c_{L0}),\quad Y=v_0(c_R-c_{R0}).
\]
Assume \(x_0,y_0\in\mathbb Z_p\), \(\alpha,\beta\in p^{s_0}\mathbb Z_p\) and \(X,Y\in p^{H-s_0}\mathbb Z_p\). The equation \(c_Rv-c_Lu=h\) gives
\[
 Y-X \equiv h-y_0+x_0+\psi,\qquad
 \psi=x_0\alpha-y_0\beta\pmod{p^H}.
\]
Products of cross-errors vanish modulo \(p^H\). Also \(t\mapsto t-1\bmod p^H\) is additive under multiplication on \(1+p^{s_0}\mathbb Z_p\), since \(2s_0\ge H\). Thus every original mixed collision among these labels implies an additive \(\psi\)-collision. The same observable describes translations on the actual bipartite center graph, with left potential \(X\) and right potential \(Y\). The constant cancels around any alternating closed walk. Distinct center vertices need not have distinct potentials.

For each observable \(d\in\mathbb Z/p^H\mathbb Z\), let \(M_d\) be the maximum matching size of its raw-edge subgraph. Choose one such matching per value. For any law \(\nu\) on the represented values, form the sum \(A\) of their partial-permutation matrices, weighted by \(\nu(d)\), with both sides padded to \(b\) vertices. The normalized constant vectors give \(\|A\|\ge\sum_d\nu(d)M_d/b\). On the other hand, \(\operatorname{tr}((AA^\top)^m)\le b\,E_m(\nu)\), because each closed word implies a balanced \(d\)-collision and, once the word and a starting vertex are fixed, matchings give at most one walk. Therefore
\[
 E_m(\nu)\ge b^{-1}\left(\sum_d\nu(d)M_d/b\right)^{2m}.
\]
Any positive weights \(w_d\) giving the independent upper estimate \(E_m(\nu)\le(\sum_d\nu(d)^2/w_d)^m\) imply
\[
 \sum_d w_d M_d^2 \le b^{2+1/m}
\]
by choosing \(\nu(d)\propto w_dM_d\). For example, partition the represented values into additive \(B_m\) classes of residues, give them positive weights \(q_j\) summing to one, and use \(w_d=q_j/(m!)^{1/m}\) in class \(j\). To check the upper estimate, Fourier Minkowski bounds the \(2m\)-norm by the sum of single-class norms, and each single-class norm is at most \((m!)^{1/(2m)}\|\nu|_j\|_2\); weighted Cauchy–Schwarz finishes. This argument uses actual matchings and remains valid with repeated residues or parallel physical edges. A law on observable values can be lifted by choosing one label per value, so a sufficiently low upper bound on the quotient energy is also a valid certificate for the original joint energy.

## 3. Near-translation incidence without matchings

At one shift the center relation is \(c_R=rc_L+t\), with \(r=u/v,\ t=h/v\). If \(v_p(c_L-c_0)\ge A\) and \(v_p(r-1)\ge H-A\) on selected edges, then
\(c_R-c_L\equiv t+(r-1)c_0\bmod p^H\). More generally assume \(c_R-c_L\equiv d_e\bmod p^H\) for the chosen rational increment of each edge. Fix spacing \(L_0\ge1\) and admit only depths \(v_p(d_e)\le H-L_0\). Assume at any vertex at most \(D\) **physical edges** occur at the same depth. At a given depth distinct signed increments must have distinct unit residues modulo \(p^{L_0}\), with sign included; repeated copies of the same increment are allowed. Assume at most \(G\) physical edges are incident at a vertex for each exact increment.

Split depths modulo \(L_0\). For each class with \(F\) edges, prune to minimum degree at least \(F/(4b)\), then count length-\(k\) walks from a starting vertex avoiding repeated depths. At most \(kD\) edges are forbidden at a step. Two such walks to the same fixed endpoint have the same signed increments: if the signed depth records first differ at depth \(v\), all matching lower depths cancel, and all higher depths vanish after division by \(p^v\) and reduction modulo \(p^{L_0}\), whereas the differing depth survives. Thus there are at most \(k!G^k\) physical walks to each destination. There are at most \(b\) destinations on the prescribed side, and summing the resulting bounds gives
\[
 F_{\rm total}\le 4L_0 b\left[kD+G(bk!)^{1/k}\right].
\]
In the special case \(c_0=0\) with \(d_e=h/v\), \(G\) can be bounded by the maximum number of actual centers in one residue class modulo \(p^H\). Given an incident center and \(d_e\), possible opposite centers lie in one specified residue class, and a fixed ordered center pair gives at most one physical edge with that \(d_e\) (it fixes \(v\), then \(y\) and \(x\)). For a general shifted increment \(t+(r-1)c_0\) this shortcut can fail, so the physical-edge condition on \(G\) is essential. For subpolynomial \(L_0,D,G\) and fixed \(B\), taking an arbitrary fixed \(k>B\) makes the selected mass \(o(bN^2)\). It is not shown that an arbitrary dense row has this local structure.

## Next gap

For Slopes, the union bound requires local laws with small energies and a sparse envelope after **one common** slope projection. For Shifts, modular transport requires crossing error products to vanish on the selected subgraph. There is no proof that unrestricted joint failure forces either structure. These are rational partial results, not a proof or a counterexample to unrestricted (AC).
