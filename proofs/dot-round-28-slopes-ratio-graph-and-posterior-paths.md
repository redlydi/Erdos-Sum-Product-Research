# Round XXVIII: ratio-graph restriction and genuine terminal path forecasts

This companion gives two weighted forms of the [transverse path criterion](dot-round-28-slopes-transverse-donor-walks.md). At original all-law Slopes failure, \(R\) is the original slope alphabet and the moment \(m\) and \(\rho\) are the original ones. No complete AC/ES theorem or Qiu I/II is used.

**Weighted three-color edge estimate.** On two fixed nonparallel donor lines of nonzero distinct slopes \(u,v\), choose polynomial-size finite point banks \(A,B\). One may include a fixed planar translation before taking the difference or signed sum of the two supplied points. If that difference has direction \(r\in R\setminus\{u,v\}\), write \((x,y,r)\in\mathcal E\) for the corresponding incidence in abscissa parameters, always excluding zero displacements. Then for arbitrary weights on *all three* roles
\[
 \left|\sum_{\mathcal E}p_x q_y s_r\right|
 \le N^{\rho+o(1)}\|p\|_2\|q\|_2\|s\|_2. \tag{1}
\]
The exponents in the bank size bounds and all moments are fixed; the error is uniform in the line coefficients and the translation. No common projected gap is required. This weighted estimate complements the sharper unweighted-in-\(r\) [square-root operator bound](dot-round-28-slopes-reverse-donor-poles.md).

Indeed translate the origins of the two abscissae so that the incidence becomes \(y'=f(r)x'\), \(f(r)=(r-u)/(v-r)\), possibly multiplying by \(-1\) according to orientation. For a signed sum plus \(W\) this follows by incorporating the fixed first and second coordinates as \(\alpha+\beta\) and \(u\alpha+v\beta\), solvable since \(u\ne v\). The excluded directions and the nonzero edge exclude \(x'=0\) or \(y'=0\). Split signs as needed. The nonconstant graph \((r,f(r))\) is not contained in any one-dimensional torus translate, by its nonzero finite zero at \(u\) and pole at \(v\). Its bounded-degree weighted multiplicative restriction is \(N^{o(1)}\) at **every** fixed moment by the [non-toric curve theorem](dot-round-27-nontoric-curves-and-shared-increments.md), from (U). Alternatively apply (U) to the minimal blocks of \(v f(r)-r f(r)-r+u=0\): the monomial-ratio map on the full block includes both \(r\) and \(f(r)\); the finitely many degenerate pairs have \(r=u\), \(r=v\), \(r^2=uv\), or are impossible when \(u\ne v\).

As in the [toric pattern note](dot-round-27-slopes-toric-pattern-counts.md), let \(G\) be the slope dual test of \(L^{(2m)'}\)-norm one with real Fourier coefficient \(\gamma_r\ge N^{-\rho}\) on \(R\). For any other fixed moment \(2\ell\), pair the graph Fourier sum with coefficients \(s_r/\gamma_r\) against the tensor of \(G\) and an arbitrary dual test on the \(f(r)\) coordinate. Its product-space norm in \(L^{\max(2m,2\ell)'}\) is at most one by normalized Haar and the separate stated norms. Thus
\[
       \left\|\sum_r s_r\chi_{f(r)}\right\|_{2\ell}
         \le N^{\rho+o(1)}\|s\|_2. \tag{2}
\]
This holds at arbitrarily large **fixed** \(\ell\) independent of the original failing \(m\). Fourier orthogonality for \(y'=x'f(r)\), followed by Hölder with exponents \(2\ell,\ 2(2\ell)',\ 2(2\ell)'\), bounds (1) with the extra factor \((|A||B|)^{1/(4\ell)}\): interpolate Plancherel with \(\|\hat p\|_\infty\le\sqrt{|A|}\,\|p\|_2\), similarly on \(B\). Taking \(\ell\) large for any desired power slack proves (1).

In particular every joint probability law supported on these actual incidences satisfies
\[
    2H(X,Y,R)\le H(X)+H(Y)+H(R)+2\rho\log N+o(\log N). \tag{3}
\]
Apply (1) with the square roots of the three marginals and Jensen to their product divided by the joint mass; the logarithm of its expectation dominates \(H(X,Y,R)-\tfrac12\sum H\). One can condition on arbitrary side information which fixes the two donors, translation and banks, because the estimate is uniform. In particular at one genuine ray-label terminal, freeze the **aggregate** of all other additive inputs and the names of two varied source lines and ask for the direction of their translated sum. Its three remaining role variables satisfy (3). It is incorrect to charge the unknown resulting direction as if both varied abscissae remained independent. No positive lower bound for their conditional independence is asserted.

**True posterior path palette exclusion.** Consider the original iid uniform mixed law on physical Slopes, conditioned on an \(m:m\) collision, where \(E\ge N^{-2\rho m}\). (All-law failure is still assumed for the separate slope-dual arithmetic.) Fix \(s\) revealed slots and \(L\) other marked slots. From the reveal choose any menu of at most \(N^\gamma\) permissible rational donor line schedules and endpoint pairs as in the main theorem, each prescribed independently of all \(L\) hidden row names after the reveal. The probability in the following bound is under the full collision-conditioned law, averaged over the revealed data. It is not a uniform bound conditional on each particular reveal. By the [reverse-pole theorem](dot-round-28-slopes-reverse-donor-poles.md), the actual probability that the hidden row-name vector is any target walk in the menu obeys
\[
                 \ll N^{\,\gamma-L/2+\rho(s+L)+o(1)}. \tag{4}
\]
Here \(s+L\le2m\); row choices are independent and uniform *only before conditioning*. For each fixed assignment of the \(s+L\) slots, the probability of the required residual mixed group equality on the independent remaining slots is at most \(E^{(2m-s-L)/(2m)}\) by Fourier Hölder, regardless of the signs or the residual group element. Before conditioning, average the raw success indicator: each menu permits at most \(N^{L/2+o(1)}\) row words per schedule, each with raw probability \(N^{-L}\) after the reveal. Divide by the true full energy. This gives (4) without any free hidden point values.

**Typical-reveal version and the extraction budget.** Write \(C\) for the original signed collision, \(D\) for the revealed records, and \(W\) for a menu hit. At a fixed reveal \(d\) with positive conditional collision probability, the same residual Fourier estimate gives
\[
 \Pr(W\mid C,D=d)
 \ll \frac{N^{\gamma-L/2+o(1)} E^{1-(s+L)/(2m)}}{\Pr(C\mid D=d)} .
\]
This numerator uses the unconditioned hidden row choices after fixing the revealed slots, not the posterior choices. For every fixed \(a>0\), integrating the local probability over the reveals where it is below \(EN^{-a}\) shows that these reveals have mass at most \(N^{-a}\) under \(D\mid C\). Thus off this exceptional posterior set, (4) holds pointwise with an added \(a\) in the exponent.

Alternatively, on any retained event \(F\) with \(\Pr(F\mid C)\ge N^{-b}\), the aggregate (4) bounds \(\Pr(W\mid C,F)\) with an added \(b\) in the exponent, by \(\Pr(W\cap F\mid C)\le \Pr(W\mid C)\). In particular, if some genuine retained core guarantees a menu hit with probability \(N^{-o(1)}\) under \(C,F\), then its menu must have \(\gamma\ge L/2-\rho(s+L)-b-o(1)\). A core constructed at a different moment, or on a one-sided or a two-copy terminal law, cannot be used in that deduction without proving a transfer to this very posterior and paying for its mass. Many distinct completions of projected binary choices alone do not prove the required menu capture.

For example, the revealed information may choose at most \(N^\lambda\) genuine donor row names and allow all \(L+1\) names to be chosen from them. If both endpoints may be anywhere on their actual chosen donor banks of size \(N^2\), pay \(\gamma=(L+1)\lambda+4\); if the actual endpoint pair is already included with the schedule, omit the 4. Constant-factor ordering alternatives are harmless at fixed \(L\). Thus a long target word cannot traverse genuinely transverse connections in such a *cheaply specified* donor family at appreciable true posterior mass when the displayed exponent is negative. No proof extracts such paths from the general positive-repair core; its simultaneous many-supplier replacements are not one-donor hops.
