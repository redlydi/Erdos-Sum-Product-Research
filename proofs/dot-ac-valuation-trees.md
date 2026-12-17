# Affine collision test: weighted valuation trees and low doubling

Scope: certificates for a fixed moment of [Astra's collision test (AC)](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/49b2a83833b4fff0481165cdec04f0bc37db64c9/proofs/affine-collision-test.md), with \(\rho=1/300000\). The general test and the sum–product conjecture are OPEN. All positive conclusions below are unconditional within their stated hypotheses, not a proof of unrestricted (AC).

## 1. Weighted valuation tree for Slopes

Let \(S\) be the original label set. Choose a subset \(R'\) of the slopes. For each \(r\in R'\) choose two points on its line. Their difference in the two additive coordinates is \(D_r=(d_r,rd_r)\), with \(d_r\ne 0\). The set \(D\) of these vectors is a homomorphic image of a subset of \(S^2\): take the difference of the two additive components and discard the multiplicative component. Let \(e_m(U)\) denote minimum collision energy over laws on \(U\).

We use \(e_m(S)^2\le e_m(D)\). For completeness, on any finitely generated torsion-free group the moment \(E_m(\mu)\) is the integral of \(|\widehat\mu|^{2m}\) on the dual, hence convex. At a minimizer the potential
\[
F_\mu(u)=\langle \delta_u*\mu^{*(m-1)},\mu^{*m}\rangle
\]
is at least \(E_m(\mu)\) at each allowed point, by the directional derivative toward \(\delta_u\). This first-order condition is sufficient by convexity. For product minimizers the potentials and energies factor, and are nonnegative, so \(e_m(S\times S)=e_m(S)^2\). Lift any law on \(D\) using one pair per value: every collision before mapping is a collision afterwards. This proves the claimed transfer even for correlated pairs.

A decision tree identifying \(R'\) asks at each internal node for one actual prime valuation \(v_p(r)\), with primes allowed to depend on previous answers. Let \(t_r\) be its leaf depth and put \(C_m=4^m\). Then
\[
 e_m(S)\ \le\ \Big(\sum_{r\in R'} C_m^{-2t_r}\Big)^{-m/2}. \tag{T}
\]
In particular a weighted leaf sum greater than \(N^{4\rho}\) proves (AC).

To prove (T), clear a common denominator of all frequencies \(D_r\). For any finite Fourier sum on these integer frequencies, splitting one frequency coordinate by exact \(p\)-valuation gives the square-norm inequality \(\|F\|_{2m}^2\le C_m\sum_j\|F_j\|_{2m}^2\). Indeed, add layers of valuation \(j\) in descending order. Averaging over translations by multiples of \(1/p^{j+1}\) in that torus coordinate fixes preceding layers \(G\) and kills \(F_j\), so the linear terms in the integrated expansion vanish. Write \(A=\|G\|_{2m}\), \(D'=\|F_j\|_{2m}\). Hölder bounds the rest by \(4^m A^{2m-2}(D')^2\) if \(D'\le A\), or by \(4^m(D')^{2m}\) otherwise. Thus the updated \(2m\)-norm to the power \(2m\) is at most \((A^2+C_m(D')^2)^m\); iteration gives the inequality. A query on \(v_p(r)\) is simulated by splitting twice, first on the valuation of the first frequency coordinate, then the second. The difference is \(v_p(r)\). Keep the finer partition, applying the corresponding child query tree separately within each piece. Leaves consist of one frequency each, and hence
\[
 \big\|\sum a_r e(D_r\cdot\theta)\big\|_{2m}^2\le\sum C_m^{2t_r}a_r^2.
\]
Use the common-denominator frequencies in the exponential. For nonnegative \(a_r\) of total mass 1 the right-hand side is minimized by \(a_r\) proportional to \(C_m^{-2t_r}\), by Cauchy–Schwarz. Raise to the \(m\)-th power and use tensor transfer.

The certificate is not restricted to sparse sets. Take \(j=1,\ldots,N\), \(q=\lfloor N^{1/4}\rfloor\), and \(r_j=\prod_{i=1}^{q}p_i^{j^i}\). The first prime distinguishes every slope, so the bound is \((C_m/\sqrt N)^m\) at every fixed moment. In contrast, choose any rational basis (even in a larger space) and any center. Among its coordinate forms choose \(q\) that restrict independently to the intrinsic span of the curve. Each centered form is a nonconstant polynomial in \(j\) of degree at most \(q\), with at most \(q\) roots. Thus \(L\) vectors having support size at most \(s\) would give \(L(q-s)\le q^2\). For \(s=O(\log N)\) this gives \(L<N^{1/2}\) for large \(N\), so the original sparse hypothesis does not apply.

## 2. Low-doubling certificates without rank restrictions

**Slopes.** For every fixed \(m\), let \(\epsilon=\min(1/4,1/(8\log_2 C_m))\) and \(\eta=\epsilon/8\). If the set \(R\) of all \(N\) slopes has \(|RR|\le N^{1+\eta}\), then (AC) holds. Apply [Pálvölgyi–Zhelezov, Theorem 1.1](https://arxiv.org/abs/2003.04648) to its integer prime-valuation vectors: their additive doubling is at most \(N^\eta\). It gives a subset of size at least \(N^{3/4}\) identified in depth at most \(\epsilon\log_2 N\). The sum in (T) is at least \(N^{3/4-2\epsilon\log_2 C_m}\ge N^{1/2}\). In particular, if the family of configurations has slope doubling \(N^{o(1)}\), this gives (AC) for every fixed \(m\) for all sufficiently large \(N\) for that family. There is no height, ambient rank, or sparsity bound.

**Shifts.** Let \(C_0\) consist of all normalized endpoints under the assigned covers, so \(|C_0|\le 2bN^3\le N^6\) for large \(N\) if \(b\le N^{2-\delta}\). Fix \(8\rho/3<\delta\le 2\) and \(m\ge2\). If \(b\le N^{2-\delta}\) and \(|C_0 C_0|\le N^\eta|C_0|\) for sufficiently small \(\eta=\eta(m,\delta)>0\), then (AC) holds. Indeed, fix one nonzero shift \(h\) and pigeonhole the ordered center pair \((j,k)\) among its \(bN^2\) edges. The retained fiber has \(L\ge N^2/b\ge N^\delta\) distinct first endpoints. Write \(a=x/c_j\) and \(u=h/c_j\ne0\). The normalized second endpoint is \((c_j/c_k)(a+u)\), and a constant factor cancels in equal-length product collisions. Therefore the energy of the uniform law on this fiber equals the mixed multiplicative energy of \((a,a+u)\) for uniform \(a\) on a subset of \(C_0\). Apply [Hanson–Roche-Newton–Zhelezov II, Theorem 3.6](https://arxiv.org/abs/1806.01697) to \(C_0\), with \(\gamma=\delta/48\), \(C=C(\gamma,m)>0\), and \(\eta=\delta/(8C)\). In their convention \(\Lambda_m\) bounds the weighted mixed energy to the power \(1/m\) for weights of squared sum 1. Put weights \(L^{-1/2}\) on the retained first endpoints and zero elsewhere. Their theorem gives \(\Lambda_m(C_0;u)\le N^{\eta C+6\gamma}=N^{\delta/4}\), and rescaling to probability weights gives collision energy at most \((N^{\delta/4}/L)^m\le N^{-3\delta m/4}<N^{-2\rho m}\). The chosen fiber has positive endpoints, so no shifted factor vanishes. The lower bound on \(\delta\) is only the slack in this formulation; this estimate does not handle arbitrary polynomially many centers.

## 3. Remaining boundary

The above does not show that an arbitrary failure witness has low doubling or admits a valuation tree with enough weighted leaves. In particular prime-valuation queries on the slopes of a full binary cube are all binary. For the slope marginal alone, the \(m\)-fold product support of a cube of \(N=2^q\) slopes has size \((m+1)^q\), so for every law its energy is at least \(N^{-\log_2(m+1)}\). For arbitrarily large fixed \(m\) this exceeds the desired threshold. This obstructs a proof using only that marginal, not (AC) with its additive coordinates.