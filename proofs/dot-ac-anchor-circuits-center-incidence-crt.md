# Automatic pass: sparse circuits, center incidence, and CRT synthesis

Continuation of [the short-relation plateau and denominator inverse](dot-ac-approximate-plateau-denominator-inverse.md). All conclusions below are partial; unrestricted rational (AC) remains open.

## 1. Sparse short-relation graph can replace a \(B_K\) dictionary

Use additive notation for the label group and adjoin an affine coordinate 1 to both labels and anchors. On \(M\) distinct selected labels suppose
\[
 q\,\widetilde l=\sum_t a_t(l)\widetilde t,\qquad
 \sum_t |a_t(l)|\le R ,
\]
where \(q\ge1\) is common. Let the anchor graph join two anchors if they occur together in **some** inclusion-minimal signed zero-sum submultiset of anchor occurrences of length at most \(2mR\); include loops. Let \(\Delta\) bound the number of anchor neighbors of one anchor including itself, and \(D\) bound the number of selected labels whose support contains any fixed anchor. Then
\[
 E_m(\operatorname{Unif}S)\le (2m)^{2m}(R\Delta D/M)^m
\]
when \(R\Delta D\le M\), otherwise the trivial bound is enough.

To see this, expand any collision into signed anchor occurrences and partition them into minimal vanishing blocks. Each slot participates in a block meeting another slot: otherwise all blocks that contain an occurrence from that slot lie entirely inside it, so their vanishing would make \(q\widetilde l=0\), impossible by its affine coordinate. Thus in a collision each slot has a different slot whose support is adjacent in the anchor graph. On labels this is symmetric adjacency with at most \(R\Delta D\) neighbors. Prescribing one partner per slot leaves a forest with at least \(m\) edges; choose a root label in each component and use the degree bound on the other slots, as in [the rare-witness count](dot-ac-local-prime-witnesses-and-inverse-barriers.md). This uses neither global linear independence nor a plateau.

The short-relation gap has changed, not disappeared: maximal \(B_k\) only removes nontrivial balanced anchor circuits up to length \(2k\), whereas this test needs control up to the expansion length \(2mR\). A naïve quotient by exceptional anchors is not an alternative. For example \(T=\{(1,e_i)\}\) and \(J=\{(1,Qe_i)\}\) form a \(B_k\) union when \(Q>k\) by coordinatewise digit uniqueness, but quotienting by the span of the differences of \(J\) identifies all of \(T\). This abstract example does not assert such an anchor family is forced in a dense Shifts row.

## 2. A support dictionary pays in total center incidences

At a fixed shift, consider any selected subgraph of \(M\) raw edges with a total of \(b_0\) occupied center vertices on the two sides. Suppose normalized valuation pairs lie in one translate of a rational subspace of dimension \(d\). For any fixed integer \(\ell\ge2\),
\[
 M\le C_\ell\exp(C_\ell(d+1))\, b_0^{\,\ell/(\ell-1)} .
\]
At a common center, the ratio of two adjacent raw endpoints has the same valuations as the ratio of the two normalized endpoints on that side. The two projection spans of the valuation differences together therefore give a rational multiplicative group of rank at most \(2d\) for junction ratios. Prune vertices below degree \(M/(2b_0)\), losing at most half the edges. Start at a fixed oriented surviving edge and take \(\ell\) junction steps. Each next endpoint is the previous endpoint multiplied by the chosen junction ratio and then shifted by \(h\) or \(-h\) depending on direction. At each step discard the at most \(O_\ell(1)\) ratios producing a nonempty zero subsum in this expansion, as in [the unit-equation walk](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/62c29f494c3316e99a437829571d654dd0055286/proofs/astra63-shifts.md#2-a-shifts-consequence). The distinctness of the raw endpoints makes different departures different ratios. Thus there are at least \((M/(C b_0)-O_\ell(1))^\ell\) legal walks if this base is positive. For a fixed terminal edge, the nondegenerate endpoint equation in the ratio suffix products has at most \(\exp(C_\ell(d+1))\) solutions by [Evertse–Schlickewei–Schmidt](https://arxiv.org/abs/math/0409604); the solution determines the walk. There are at most \(M\) possible terminal edges. Rearrange the inequality, treating bounded \(M/b_0\) separately, to obtain the displayed estimate. No height restriction or sign condition on \(h\) beyond \(h\ne0\) is used.

Consequently, a full \(bN^2\)-edge row with \(b\le N^B\) cannot be explained by too few constant-width support words, even if the atoms are arbitrarily dependent. If each valuation pair is an offset from one of \(K\) offset types plus a rational combination of at most \(s\) atoms from a dictionary of \(L\) atoms, with fixed \(s\), each support/offset class has rank at most \(s\). Summing the bound gives
\[
 K\max(1,L)^s\gg_{\ell,s}N^{\,2-B/(\ell-1)} .
\]
As usual this means that exponent \(2-o(1)\) is a necessary lower bound in the sense of choosing a **fixed** \(\ell\) for each desired slack, not using constants uniformly in \(\ell\). Moreover if each center-side vertex occurs in at most \(R_0\) offset/support classes then the same bound implies \(R_0\gg_{\ell,s}N^{2-B/(\ell-1)}\): use \(\sum_i b_i\le 2bR_0\) and \(b_i\le2b\) for the individual classes. This isolates an incidence obstacle that does not require the approximate plateau.

## 3. Manufacture denominator witnesses by CRT, and recover the obstruction

Apply a common nonzero integer multiplication to put the two additive coordinates of a finite label family in \(\mathbb Z^2\). For each prime \(p\) in a finite pool, prescribe a proper affine congruence line \(L_p:\ A_p x+B_p y+C_p=0\bmod p\). Set \(P=\prod p\) and choose integers \(A,B,C\) with the prescribed residues on all primes. Then the common affine projection
\[
 (x,y)\longmapsto (Ax+By+C)/P
\]
has \(p\) in its denominator **exactly** at the points off \(L_p\). It has no other denominator primes. Balanced additive collisions imply collisions after this projection, since the common offset cancels.

For actual rich-line Slopes, say \(L_p\) fully carries a fiber if all its points reduce onto \(L_p\). Suppose every \(L_p\) fails to fully carry at most \(D\) slope fibers, and at least \(M\) slopes are active (each has some point off its witnessing \(L_p\)). Choose one such actual point per active slope. Each has a designated denominator prime, and the exception set for that prime has mass at most \(D/M\) under the uniform active law. The rare-witness graph gives \(E_m^\mathrm{joint}\le C_m(D/M)^m\), **without** a bound on how many congruence lines one selected point misses. Thus (AC) failure implies \(M\le O_m(DN^{2\rho})\) for every such family of congruence lines. Unlike a test of original denominators, this inverse applies even to fully integral coordinates.

As a check, take integer multiplicative-cube slopes, private primes \(p_r\), and let \(P=\prod_r p_r\). Choose each abscissa block as multiples of \(P\), and choose each integer intercept congruent to 1 at \(p_r\) and to 0 at all other private primes. Separate the horizontal and vertical blocks by large translations in the allowed residue classes. The modular line \(y=0\) at \(p_r\) carries every other fiber, and misses its own fiber. The projection \(y/P\) creates private denominators despite the original labels being integral and the slope-product projection having high energy.

There is also a geometric limit to this method. If an affine rational form on integer points introduces a denominator at \(p\), write it locally as \(p^{-a}(Ux+Vy+W)\), \(a>0\), at least one of \(U,V,W\) a unit. All points with integral values must lie on \(Ux+Vy+W=0\bmod p\) (or the set is empty). Thus a rare introduced prime requires near-universal modular collinearity. For \(p\) larger than the absolute values of all nonzero integer triangle determinants of the selected points, such a carrier must be genuinely collinear: every triangle in it is zero modulo \(p\) and hence exactly zero.

Even on rich lines near-universal full-fiber carriage is not automatic, **even for any prescribed distinct positive rational slopes**. Group the slopes in triples, with at most two left over. For a triple \(r_1,r_2,r_3\) take a positive integer \(t\) clearing the denominators. Set \(w=(t,tr_1)\), \(g=\gcd(tr_2-tr_1,tr_3-tr_1)>0\), \(c_i=(tr_i-tr_1)/g\). Then \(c_1=0\) and \(\gcd(c_2,c_3)=1\). Choose integers \(z_i\) with \(z_1=0\) and \(c_2z_3-c_3z_2=1\) by Bézout. A simultaneous shear \(z_i\mapsto z_i+Kc_i\) makes the three \(z_i\) distinct. Let \(L\) exceed all pairwise differences of the three \(c_i\)'s and the three \(z_i\)'s, and set
\[
 P_{i,j}=(c_i,z_i)+jL(t,tr_i)+T,\qquad 1\le j\le N^2.
\]
Within the triple, first and second coordinates separately occupy distinct mod-\(L\) classes across fibers, and strictly increase along each fiber. A common block translation \(T\) ensures global separation between triples. At each fixed \(j\), these three points are the translates by \(jLw+T\) of \((I+jLg\,e_y e_x^\top)(c_i,z_i)\); the shear has determinant 1, so the triangle is unimodular. Every modular line at every prime misses one point of each such triangle, and fails to fully carry at least \(\lfloor N/3\rfloor\) fibers. One may use an integer multiplicative cube as the prescribed slope set so that the slope-only marginal still has high energy. One may simultaneously ensure that full joint (AC) holds: the common horizontal translations of the triples can make one chosen abscissa per triple superlacunary with successive ratios \(>\log_2N\). For any fixed \(m\) and large \(N\), these abscissae are \(B_m\), so the uniform transversal passes joint (AC). This is an obstruction only to near-universal carriers on the whole family, not to the CRT method on restricted selections.
