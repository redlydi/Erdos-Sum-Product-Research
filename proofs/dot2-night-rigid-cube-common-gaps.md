# Rigid high-rank Slopes cubes can still satisfy the full moment target

**PROVEN.** A genuine rational Slopes family of rank growing as \(\log N\) can be rigid under preservation of all its actual four-letter joint collisions. Nevertheless, for most choices of its prime generators from a polynomial-sized range, it admits the required law for every fixed moment (high-probability statement at that moment). This separates faithful characteristic-zero lifting from anticoncentration on the actual cube. It does not give a law for arbitrary prime choices or general Slopes.

Let \(N=5\cdot 2^d\), \(Q=N^2\), and take distinct odd primes \(p_1,\ldots,p_d<Q/4\). The \(N\) rows are indexed by \(0\le a\le4\) and \(S\subset[d]\), with slope \(R=2^a\prod_{j\in S}p_j\). Write \(n(R)=(a,1_S)\), and let \(u_R=a+5\sum_{j\in S}2^{j-1}\), an injective linear tag. For \(T>Q\max R\) use the actual points \(P_R+k v_R\), where \(P_R=(Tu_R,Tu_R)\), \(v_R=(1,R)\), and \(0\le k<Q\). They lie on an affine row of slope \(R\); the separated tag intervals give full global distinctness in each coordinate.

## A faithful lift cannot separate independent row increments

Work over any characteristic-zero field with arbitrary new points \(P'_{R,k}\), with each row on an affine line, with nonzero first-coordinate steps and its own distinct nonzero slope \(r'_R\). Suppose the lift preserves the real original joint equalities of four-letter words (hence lower orders by common padding). Same-row progression identities imply \(P'_{R,k}=P'_R+k v'_R\). At \(k=0\) equal row-exponent pair sums give true joint two-letter relations. This shows both \(P'_R=P'+aU_0+\sum_{j\in S}U_j\) and the analogous multiplicative grid relation for the slopes: separate \(a\) from \(S\) using the relation against 0, split disjoint \(S\), and use neighbors in the \(a\) progression.

For each allowed multiplication edge \(R\to pR\), \(p=2\) or an unused \(p_j\), the actual identity
\[
 v_{pR}-p v_R+(p-1)(2v_1-v_2)=0
\]
is an original **four-letter** joint equality: use the same four rows \(pR,R,1,2\) on each side and distribute the positive and negative k-coefficients. All their magnitudes are \(<Q\). Repeated row names cause no issue because sampled roles can repeat; bases and slope products cancel identically. With \(A=2v'_1-v'_2\), \(B=v'_2-v'_1\), the same relations inductively yield \(v'_R=A+RB\). The lifted slope is a Möbius function \(f(z)=(a_0+b_0 z)/(c_0+d_0 z)\) at \(z=R\), with nonzero determinant by distinctness. The true two-letter equalities give \(f(1)f(z^2)=f(z)^2\) at \(z=2,4\). Clearing denominators factors the difference, up to sign, as
\[
 (z-1)^2(b_0c_0-a_0d_0)(a_0c_0-b_0d_0 z^2).
\]
Characteristic zero forces \(a_0c_0=b_0d_0=0\). Nondegeneracy then forces \(r'_R=CR\) or \(C/R\) for all rows, with \(C\ne0\). After removing the permitted linear additive shear in exponent vectors, increments remain in the common rational span of \(A,B\). Thus a lift preserving these true low-order collisions cannot create independent additive row blocks even when the original multiplicative rank is growing.

## Typical primes: a genuine law with near-permutation collisions

Fix \(m\ge2\) before \(d\) grows. Choose the primes uniformly without replacement from \([N,N^2/4)\); the number of available primes is \(N^{2+o(1)}\) by the prime number theorem. Choose deterministically a binary code \(\mathcal C\subset\{0,1\}^d\) with minimum Hamming distance \(D_m=2^{2m}(m+1)\) by greedy deletion of balls of radius \(D_m-1\). This gives \(|\mathcal C|\ge 2^d/O_m(d^{D_m-1})=N^{1-o(1)}\). Take the actual labels at \(a=0,k=1\) for \(S\in\mathcal C\).

Consider a possible minimal nonempty signed additive relation among \(t\le2m\) of their monomials \(\prod_{j\in S}p_j\), with repeated slots allowed. Minimal means no nonempty proper zero subsum. If it involves two distinct codewords, their differing columns have at least \(D_m\) occurrences; among their at most \(2^t\) slot-membership patterns, a nonconstant pattern repeats in at least \(m+1\) distinct columns. Fix \(m+1\) of them deterministically and freeze all other primes. The relation has the form \(A_1\prod_{\ell=1}^{m+1}p_{j_\ell}+B_1=0\) with frozen coefficients. On the minimal-relation event \(A_1\ne0\), since the active slots form a nonempty proper subsum. By unique factorization there is at most one unordered set of the remaining \(m+1\) primes satisfying the equality. Conditional probability is \(N^{-2(m+1)+o(1)}\) or zero. Union bound over all \(t\le2m\) and the \(O_m(N^{2m})\) signed words gives \(O_m(N^{-2+o(1)})\) failure probability. Homogeneous minimal relations are just a plus/minus pair of one label. Consequently every additive relation of at most \(2m\) terms splits into such pairs.

In a joint equality in the chosen actual labels, equal slope products give equal total prime-exponent vectors by factorization, so the additive bases cancel. Equal y-sums then give the signed additive relation among the monomials. Both lists are therefore permutations of the same selected labels. The actual iid uniform law has \(E_m\le m!|\mathcal C|^{-m}=N^{-m+o(1)}<N^{-2\rho m}\) for sufficiently large N. This is a fixed-moment typical-family theorem for arbitrary large fixed m, not a simultaneous increasing-moment estimate and not a counterexample to AC. No Lean certificate.


## Common gaps with arbitrary fibres and intercepts

The prime argument is uniform over subsets of binary rows. For fixed \(k\) run the same union bound over *all* signed words of length \(\le2k\) on the binary cube that contain a pair at Hamming distance \(\ge D_k\). Thus with probability \(1-o_k(1)\), every subset of \(N^\delta\) binary rows (even chosen after the prime draw) contains an additive \(B_k\) subset of size \(N^{\delta-o(1)}\) in the monomial values: greedily remove close rows. This already certifies Slopes for many non-progression rows as follows.

Suppose arbitrary actual Slopes on those fixed directions have, on at least \(N^\delta\) binary rows, one actual pair at a common nonzero x-gap \(g\), where \(\delta>8\rho\). The intercepts and all other points can be arbitrary. On such a row the planar pair difference is \((g,gR)\), giving an actual difference law \(\nu\) from a \(B_k\) selection of monomials with \(E_k(\nu)\le N^{-\delta k+o(1)}\).

To transfer this to the prescribed original moment m, assume all original laws fail. The [original AC minimax converse](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/605e7a0d0697427c77049e6c28ab3d9982fe3093/proofs/affine-collision-test.md#converse-check-using-i-and-ii), up to marginal projection (without any use of I or II), gives a probability \(P\) supported on at most \((m+1)N^{3m}\) states whose overlap with every original label translate is at least \(p=N^{-2\rho}/4\). Push forward \(P\otimes P\) by group difference, then by planar projection, to \(Q_0\), on at most \((m+1)^2N^{6m}\) states. For each tested physical pair difference, compare to the product of the two respective label shifts of \(P\) before pushing forward. Pointwise minima multiply as a lower bound, and pushforward cannot decrease overlap, so the resulting overlap is at least \(p^2\).

Let \(K\) be the average partial translation matrix from \(\nu\) on the finite support of \(Q_0\). Its action has \(\langle K\sqrt{Q_0},\sqrt{Q_0}\rangle\ge p^2\), because the geometric mean bounds the minimum. Thus \(\mathrm{tr}((KK^\top)^k)\ge p^{4k}\). Its expansion counts alternating closed walks; for any chosen balanced word at most \(|\mathrm{supp} Q_0|\) starts can contribute, and no unbalanced word contributes. Therefore
\[
 E_k(\nu)\ge (m+1)^{-2}4^{-4k}N^{-6m-8\rho k}.
\]
Pick fixed \(k>6m/(\delta-8\rho)\) before N grows. Contradiction. The resulting law is an original one-iid law at moment m by negating all-law failure; it is not the planar difference law.

Concrete sufficient condition: on every binary row the x coordinates, after its own translation, are integer multiples of one common nonzero rational step and have scaled diameter at most \(N^{3-\delta_0}\), with \(\delta_0>8\rho\). There is a nonzero adjacent scaled gap \(\le 2N^{1-\delta_0}\) on each row by averaging. Pigeonhole gives some common gap on \(\gg N^{\delta_0}\) rows, at least \(N^\delta\) for any fixed \(8\rho<\delta<\delta_0\) and sufficiently large N. Neither the row translations nor the common step need have bounded height. This result is uniform over the allowed choices of fibres after fixing a generic prime instance, but not over arbitrary directions.
