# DOT-3 IV: diffuse physical laws and a Fourier valuation filter

**PROVEN (finite harmonic lemma); AUXILIARY-DEPENDENT (unrestricted collision consequence).** This note strengthens the spectral argument in [Astra 6.3, §§1–4](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/c244458c0505916c423fe8b08de74fb1d5147192/proofs/final-unrestricted-rational-slopes.md). It replaces Qiu Corollary 13.2 by a direct bound from the *same* spectral law, so no additive popularity lift or second auxiliary spectral law is needed. It also removes uniformity of the physical law. It does not replace the sampling and congruence inputs (Qiu Theorems 10.1 and 9.1). All logarithms are binary.

## 1. The filter

Let $S$ index at most $N^2$ planar records with both coordinates nonzero rational, in the product of two finitely generated rational additive groups (and any other compact dual factor on which the records have zero frequency). Write $A_S=\sum_{s\in S}\chi_s$, with multiplicity as indexed. Assume a probability measure $\sigma$ on the joint dual has density at most $N^J$ with respect to normalized Haar, and $\int\Re\chi_s\,d\sigma\ge N^{-b_*}$ for each $s$. For fixed $B_0\ge1,d>0$ and any list of at most $B_0\log N$ primes, there is a subset $S'$ of size at least
$$
 |S|N^{-d-2b_*-J/q}, \qquad q\ge1\text{ any fixed integer},
$$
on which the pair of exact valuations takes at most $K=K(B_0,d,q)$ values at every listed prime. In particular $K$ can be fixed before the prime list. For use below take $b_*=3\rho$; the claim is not restricted to initially popular translations.

**Proof.** Each rational coordinate group is cyclic; use its positive generator to identify its elements with integer frequencies in the corresponding circle. This changes every valuation in that coordinate by the same prime-dependent shift. Jensen and the density bound give $\|A_S\|_{2q}^2\ge |S|^2N^{-2b_*-J/q}$.

For a fixed prime and one circle, let $E_j$ be averaging over its cyclic rotation subgroup of order $p^j$. This is conditional expectation onto the invariant sigma-algebra; $E_j-E_{j+1}$ selects exactly integer valuation $j$. For any finite sum of distinct valuation layers, process the layers in descending order of $j$. For previous sum $M$ and next layer $D$ of depth $j$, $M$ is $E_{j+1}$-measurable and $E_{j+1}D=0$. We have
$$
 \|M+D\|_{P}^2\le\|M\|_{P}^2+(P-1)\|D\|_{P}^2,\qquad P=2q.
$$
Indeed, for $g(t)=\int|M+tD|^P$ the first derivative of $g^{2/P}$ at zero vanishes by conditional centering (and also when $M$ is identically zero). The pointwise Hessian bound for $z\mapsto |z|^P$ gives $g''\le P(P-1)\|M+tD\|_P^{P-2}\|D\|_P^2$ by Holder. In the second derivative of $g^{2/P}$ the squared-derivative term is nonpositive, giving $(g^{2/P})''\le2(P-1)\|D\|_P^2$. If $M+tD=0$ identically at some $t$, the norm squared is a quadratic in $t$ and obeys the same bound. Taylor's inequality proves the claim. Iterating bounds the squared norm of the rare-layer sum by $(P-1)$ times the sum of the layers' squared norms. The proof includes complex characters and is independent of the prime, valuation gaps and height.

Process the at most $2B_0\log N$ coordinate-prime filters as a tree on label subsets. At a node $U$, put the $K_0$ most frequent levels in one heavy child (all levels if fewer), and each remaining level in a separate rare child. A rare child has size at most $|U|/K_0$. With $\varepsilon=d/(8B_0)$ and $C=(1+1/\varepsilon)(P-1)$,
$$
 \|A_U\|_P^2\le (1+\varepsilon)\|A_{\mathrm{heavy}}\|_P^2+
 C\sum_{\mathrm{rare}}\|A_{\mathrm{rare}}\|_P^2 .
$$
Choose $K_0\ge2$ an integer with $\log K_0\ge 4\log C/d$. On any path to a nonempty leaf, at most $2\log N/\log K_0$ rare steps are possible. The heavy multiplicative charge is at most $N^{2B_0\log(1+\varepsilon)}\le N^{d/2}$, and the rare charge is at most $N^{d/2}$. The partition into leaves consequently gives
$$
 \|A_S\|_P^2\le N^d\sum_{\mathrm{leaves}\ U}|U|^2
 \le N^d |S|\max_{\mathrm{leaves}\ U}|U|.
$$
Apply the lower bound. On a leaf, at most $K=K_0^2$ pairs per prime remain. Repeated primes may be discarded, and the bound is on exact levels, not approximate digit bins. This completes the filter.

## 2. Transfer from a diffuse original law

Fix $m,C_0\ge1$ ($m$ integral). On at most $N$ positive rational slopes let $\nu$ be a law on at most $N^{C_0}$ distinct numerical labels of genuine points $y=rx+t_r$; aggregate all repetitions of the same label. Suppose $\max_r\nu(r)\le N^{-0.995}$ and, for every positive-mass row, $\max_{P}\nu(P\mid r)\le N^{-4\rho}$ with $\rho=1/300000$. For every sufficiently large $N$ depending only on $m,C_0$, the same law satisfies $e_m(\nu)<N^{-2\rho m}$ under the stated Qiu 9.1 and 10.1 inputs. No separate global coordinate injectivity or height bound is assumed. The original Slopes layout and its uniform physical law are a special case.

For the proof assume the opposite and set $p=N^{-\rho}$. The original convolution vectors and telescoping norm ratios are exactly those of Astra §1, now using $\nu$ instead of the uniform law. Let good labels have translation correlation $\ge p/2$. They have total mass at least $p/(2-p)$. Rows with conditional good mass at least $p/4$ have total mass at least $p/4$, hence at least $N^{0.995-\rho}/4$ distinct row names. Under the conditional distribution of good labels on one such row the diagonal collision probability is at most $4N^{-3\rho}=o(p^2)$. Averaging real secant characters against the original $\sigma=|\widehat f|^2\,d\chi$ therefore gives a nonzero genuine secant $V_r=(h_r,k_r)$ with $\int\Re\chi(V_r)d\sigma\ge p^2/8\ge N^{-3\rho}$. The slope cancels in a same-row difference and both secant coordinates are nonzero. This is selection from the original law, not replacement of that law by a secant law in the failed collision statement.

We only need the multiplicative popularity lift: as in Astra §1, projecting the overlap of $(f^2+g^2)/2$ to the multiplier group gives overlap $\ge p^2/16$ for every good $r$, rounding to denominator $\lceil 2N^{C_0m+2}\rceil$ loses at most $2N^{-2}$, and equal indices in the multiplicity lift give a set $Z$ on which $r$ and $r^{-1}$ are popular at cost $\theta=10^{-5}$. Both $|Z|$ and the density of $\sigma$ are at most $N^J$ for $J=10(C_0+1)(m+1)$. For clarity the group for the Fourier step can be the product of the generated coordinate groups; the original collision event is unchanged.

Apply the predictable table of Astra §2 with $a=1/50$, $\theta=10^{-5}$, $J$ as above. Before the small table parameter $\beta$ is chosen, $B_0$ is fixed, and we choose the digit bound in §1 of this note with $d=1/50$ and $q>2J/d$. The filter applies to the actual table-retained secants on the prescribed list, since the *same* spectral bias holds for every selected row, even after the table is fixed. It retains at least $N^{-5a}$ of those rows (in fact $d+6\rho+J/q<5a$). No circular dependence on $\beta$ or changes to its predictable tests occur. The final set has size at least $N^{.875-\rho}/4$, and on spectral mass at least $N^{-4\rho}$ its absolute Fourier sum is at least $N^{.875-4\rho}/8>N^{.87}$. All subsequent thresholds, residue fibers and Haar list costs from Astra §§2–4 apply verbatim, ending with $N^{-4\rho}\le N^{J-.40D}$ for any fixed chosen $D>10(J+1)$. This contradicts large $N$. The integer auxiliary moments depend on the fixed original $m$, and do not grow with $N$.

**Dependencies.** The filter is finite and independent of Qiu, Vojta and the Jacobian inputs. The diffuse extension uses the original norm-ratio and signed triangular proof rather than Qiu Estimate I or II. The independent audit and exact external arithmetic status are recorded separately.
