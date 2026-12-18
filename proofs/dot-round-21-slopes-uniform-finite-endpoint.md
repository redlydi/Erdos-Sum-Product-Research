# Slopes: a same-row atom gain and a uniform finite endpoint

**PROVEN from the cited independent partial inputs, not unrestricted AC.** For the original rational Slopes data the physical law uniform on all \(N^3\) points satisfies \(E_m(U)<N^{-2\rho m}\) at every fixed integer \(1\le m\le900023\), for all sufficiently large \(N\) depending on \(m\), \(\rho=1/300000\). The previous [Dot-2 uniform/incidence analysis](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/4a9cd24f59d10263ee7013c8d4610c0a7ac5bfab/proofs/dot2-night-slopes-uniform-growing-and-arithmetic.md) reported the *existence* endpoint 900022 and the earlier [weighted ladder](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/4a9cd24f59d10263ee7013c8d4610c0a7ac5bfab/proofs/dot2-night-slopes-weighted-six-exponent.md) the uniform endpoint 899999. We use both notes' specified incidence and rank extraction estimates; this is not a new proof of those inputs. The change is a factor from the genuine product collision and a second factor from the physical subatom inside the secant terminal fibers. The hereditary transfer argument is **not new**: see [the existing quantile theorem, §5](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/f0714c912586555e95f71ec02c09bb67a2d1a29c/proofs/dot2-ac-focused-uniform-law.md). The tiny numerical improvement is incidental; the reusable estimate is (1).

## Low-rank physical slice, two extra factors

Take \(M\) rows of rank at most \(r\) in an affine coset in rational prime valuation space, \(Q\) points on each, and their uniform physical law \(U_S\). Let \(C=2h-1\) for the fixed tested moment \(h\ge2\). The same \(r\) pivot primes distinguish all slopes: choose independent coordinate projections on the difference span. Split the nonzero part of the mixed secant law \((u,su,s)\), with \(s\) the sampled slope and \(u=x-x'\), by the two actual additive depths at each prime, as in [the paid-tree estimate](dot-round-21-slopes-sparse-prediction.md). Each leaf contains only one slope, hence its absolute mass is \(w_l\le1/M\). Its maximal mixed atom is at most \(a_l=1/(MQ)\), since one abscissa and the difference determine the second. For any positive measure of mass \(w\) and max atom \(a\), fixing the other \(2h-1\) draws gives unnormalized collision mass \(\le aw^{2h-1}\). Consequently
\[
 \sum_l E_h(D_l)^{1/h}
 \le (MQ)^{-1/h}\sum_l w_l^{\,2-1/h}
 \le M^{-1}Q^{-1/h}\sum_l w_l
 \le M^{-1}Q^{-1/h}.
\]
The true slope-only energy is \(\le1/M\) by freezing all but one draw. The two-copy inequality \(E_h(U_S)^2\le E_h(\nu)E_h(D)\), the zero-difference contribution of mass \(Q^{-1}\), and the \(C^{2r}\) cost of the additive depth tree now give
\[
 \boxed{\quad E_h(U_S)\le M^{-1/2}
 \left[Q^{-1}+C^r M^{-1/2} Q^{-1/(2h)}\right]^h .\quad} \tag{1}
\]
In particular the nonzero-difference term compared with the earlier slice bound has two extra factors \(M^{-1/2}Q^{-1/2}\) in energy. They arise from different inequalities; no assumption of independence inside a secant is made.

## Quantitative application

Let \(n\) be the number of slopes in an arbitrary input, \(Q=n^2\), and \(\tau=79/500000=0.000158\). Follow the two cases of [the Dot-2 finite-endpoint proof](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/4a9cd24f59d10263ee7013c8d4610c0a7ac5bfab/proofs/dot2-night-slopes-uniform-growing-and-arithmetic.md#crossing-the-exponent-six-finite-endpoint), with \(c_2\) the actual slope-only uniform order-two energy.

* If \(c_2\le n^{-1-\tau}\), the cited two-incidence argument gives \(a_{j'}\ge9/2+a_j/4+3\tau/4\) for the full uniform energy exponent at \(j'=4(j+1)\), \(j\ge4\), and the gain is only \(\tau/2\) on the first step from \(a_2=5\). The change in \(\tau\) is allowed: these gains follow by substituting the bound on \(c_2\) in the two marginal factors; the cited \(P\)-linear check uses \(n^{-1/2+\tau}\operatorname{polylog}n=o(1)\), and \(a<7\) on the entire nine-step ladder so its density requirement remains valid. The ninth step is \(j'=873812\). **Keeping the initial half gain** gives \(a_9\ge6+\tau-(1+2\tau)/4^9=6.000154184097\ldots\). Here and below a fixed-power bound with this limiting exponent permits \(o(1)\) on the exponent.
* If \(c_2>n^{-1-\tau}\), the cited Reiher–Schoen plus explicit weak integer PFR input gives actual \(M\ge n^{1-880.5\tau-o(1)}\) slopes in a coset of rank \(r\le(320\tau+o(1))\log_2 n\). Its bounds depend on this input threshold through \(K=n^\tau\), not on the old numerical choice of \(\tau\). Use (1) at \(h=67\), \(C=133\). The nonzero-term guaranteed exponent is
\[
 1+\tfrac12(1-880.5\tau)
 +\tfrac{67}{2}\bigl[1-(880.5+640\log_2 133)\tau\bigr]>6.35.
\]
Indeed \(133^{50}<2^{353}\) gives \(\log_2 133<7.06\). The other term has exponent at least \(2h\), and constants in expanding the fixed power do not affect exponents. Monotonicity carries this actual slice law to all larger fixed moments.

At each fixed \(873812\le m\le900023\), both cases therefore supply a law supported on original labels with energy at most \(n^{-a+o(1)}\), where \(a=6+\tau-(1+2\tau)/4^9\). The inequality
\[
 2\rho\cdot900023=900023/150000<a
\]
is strict. It holds in every original \(n\)-row instance; no Shifts parameter \(B\) plays any role.

## Applying hereditary uniformization at the same moment

For clarity the old quantile argument applies at this **same** moment because of the strict power margin. Fix any \(a'\) strictly between \(900023/150000\) and \(a\), and set \(s=a'/(2m)<1/3\). Every sufficiently large \(n\)-row, \(n^2\)-point-per-row original configuration has some physical law with \(L^{2m}\) Fourier norm \(\le n^{-s}\) by the preceding two cases. For any norm-one dual function give every record its real character pairing as a score, of absolute value \(\le1\). The top fraction \(t\ge N^{-1/3}\) of the physical records contains an original \(n=\lfloor tN/3\rfloor\) subinstance: otherwise fewer than \(n\) rows have \(n^2\) retained points, totaling at most \(nN^2+Nn^2<tN^3\). Distinct physical coordinates and slopes are inherited, and the witness law in this subinstance then bounds the lowest score among the top fraction by \(n^{-s}\). Integrating the upper quantile and taking the supremum over dual functions proves \(\|\widehat U\|_{2m}\ll_m N^{-s}+N^{-1/3}\), hence \(E_m(U)\ll_m N^{-a'}\). The strict power margin absorbs the fixed constant. The earlier uniform bound through 899999 overlaps this range; \(m=1\) is immediate from the \(N^3\) distinct records.

This is a finite endpoint. It does not show strict AC for arbitrarily large fixed \(m\), nor allow extrapolating the new power margin linearly in \(m\). No complete external ES theorem or Lean verification is used here.
