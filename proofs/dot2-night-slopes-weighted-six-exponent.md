# Two weighted incidence steps for the same uniform Slopes law

**PROVEN.** With the original rational Slopes data, the uniform law on all \(N^3\) genuine labels itself works at every fixed integer \(2\le m\le899999\), for \(\rho=1/300000\) and sufficiently large \(N\). No thinning, empirical law, rank or height condition is required for this improved finite range. In fact there is an iterative uniform-law exponent tending to \(6\) along separated fixed moment scales. This is not a bound linear in \(m\).

Write the Slopes group as product coordinate \(r\) and two additive coordinates \(x,y\). Let \(e_l\) be order-\(l\) energy of the uniform law \(\sigma\), so \(e_1=N^{-3}\) and \(e_l\) is nonincreasing by Fourier. The following recurrence explains the numerical gain. For fixed \(1\le j\le m-1\), if \(e_j\le N^{-b+o(1)}\), then
\[
 e_m\le N^{-a+o(1)},\qquad a=9/2+b/4,
\]
provided \(a(j+1)/(2m)<1\). More generally the guaranteed exponent is the minimum of this \(a\) and \(2m/(j+1)\), interpreted via any strictly smaller exponent for the proof. Only the original common iid law is used.

## Tuple slicing and the first incidence step

Write \(e=e_m\). Designate one actual target letter \(g\) and \(j\) signed source slots in a balanced \(2m\)-word, moving the latter to the target side with the appropriate signs. Let \(\nu\) be the resulting \(j\)-fold signed source aggregate law and \(\kappa\) the remaining \(2m-j-1\)-fold signed law. Fourier gives
\[
  \|\nu\|_2^2=e_j,\quad \|\kappa\|_\infty\le e^{1-(j+1)/(2m)},\quad
  \|\kappa\|_2^2=e_{2m-j-1}\le e,\quad
  {\bf E}_{g\sim\sigma,S\sim\nu}\kappa(g-S)=e .
\]
The product marginal \(\alpha_u\) of \(\nu\) has \(\max_u\alpha_u\le1/N\), since a fixed row slope is drawn uniformly and a product equation then determines the remaining row slope. Put \(\delta=e^{(j+1)/(2m)}\). All level decompositions below have \(O_m(\log N)\) nonempty dyadic classes, since the finite measures have integer multiples of powers of \(N^{-3}\) for their atom values.

Choose one level \([\lambda,2\lambda)\) of the \(\kappa\) values with a \(\gg_m1/\log N\) share of the collision expectation; write \(q=\Pr\{\lambda\le\kappa(g-S)<2\lambda\}\). Then \(q\gg_m e/(\lambda\log N)\gg_m\delta/\log N\). Choose a dyadic class \([c,2c)\) of source atom masses retaining \(\gg_m q/\log N\) of that success probability. In each source product slice \(u\) let \(M_u\) be the number of planar points in this dyadic class. We have
\[
 M_u\le\frac1{Nc},\qquad c^2\sum M_u\le e_j,\qquad
 c\ll_m e_j\log N/q .
\]
The last follows from the mass of the selected class being at least its retained success.

For each slice \(u\), apply the planar rich-line bound of [Szemerédi–Trotter](https://trotter.math.gatech.edu/papers/38.pdf) to these points and the \(N\) possible target directions \(t\). A bin of projected mass \(>D\) on a line \(\Delta Y-t\Delta X=\text{constant}\) has at least \(D/(2c)\) points. Summing dyadically above that richness shows total probability lost by removing such bins, with \(t\) uniform, is at most
\[
 O_m\left(\frac{c^3\sum_u M_u^2}{ND^2}+\frac{c\sum_u M_u\log N}{N}\right)
 \ll_m \frac{e_j}{N^2D^2}+\frac{\log N}{N}.
\]
The loss bound ignores the target's abscissa and is therefore valid even on the selected \(\kappa\) level. Take \(D=(\log N)^{C_m}\sqrt{e_j/(N^2 q)}\). The choice \(D/(2c)\gg1\) follows from \(e_j\le N^{-3}\), the upper estimate on \(c\), and \(q\gg N^{-1}\) by a fixed power. The lost mass is \(o_m(q/\log N)\) under that same fixed-power condition; when proving a strict target exponent below the claimed cutoffs it follows from \(\delta=e^{(j+1)/(2m)}\).

## The second incidence step and cancellation of the level height

Pick one surviving dyadic projected-bin class \([w,2w)\), \(w\le D\), carrying \(\gg_m q/(\log N)^2\) of the original success probability with \(g\) drawn from all \(NQ\) true targets, \(Q=N^2\). Form output product slices \(R=t/u\) of prefix points and the true translated target lines (slope \(t\), intercepted by the selected projection bin). For a point on a fixed output line each source atom in the bin determines at most one actual target abscissa, so the mass incidence per geometric point/line dyad is at most \(2w/(NQ)\). In each \(R\) the sum of the source masses of its distinct selected lines is at most one: \(R\) fixes \(t\) from \(u\). Hence if \(M_R'\) counts these lines, \(M_R'\le1/w\), \(\sum_R M_R'\le N/w\). If \(P\) is the number of prefix values in the chosen \(\kappa\) level, the second ST application and Hölder give
\[
 \frac{qNQ}{w(\log N)^{O_m(1)}}
 \ll_m P^{2/3}(N/w^2)^{1/3}+P+N/w .
\]
The last term is negligible. The \(P\)-linear term implies a stronger lower bound on \(P\) than the nonlinear term because \(w q Q\le DqQ=(\log N)^{C_m}N\sqrt{e_j q}\ll1\). Thus
\[
 P\gg_m \frac{q^{7/4} N^{9/2} e_j^{-1/4}}{(\log N)^{O_m(1)}}.
\]
Use the number of remaining slots \(2m-j-1\ge m\): interpolating the \(\kappa\) norms gives \(\sum_z\kappa(z)^{7/4}\le e^{3/4}\). Consequently \(P\le e^{3/4}/\lambda^{7/4}\); with \(q\gg_m e/(\lambda\log N)\), the level height cancels, giving
\[
   e_m^{-1}\gg_m N^{9/2} e_j^{-1/4}/(\log N)^{O_m(1)}
\]
whenever the stated fixed-power condition holds. For an exponent strictly below the asserted recurrence bound its putative failure satisfies the required condition on \(\delta\), which proves the \(o(1)\)-form of the recurrence.

A product-sensitive version may instead use \(\beta_j=\|\alpha\|_\infty\) in the source stage and the exact slope-only order \(j+1\) energy \(c_{j+1}\) in the target stage: \(\sum_R(M_R')^2\le w^{-2}N^2 c_{j+1}\), since \(\sum_{t}\alpha_{t/R}/N\) is the signed multiplicative convolution with one uniform slope. The nonlinear bound then replaces \(N^{9/2}e_j^{-1/4}\) by \(N^{15/4}(\beta_j e_j)^{-1/4}c_{j+1}^{-1/2}\); one must retain the separate \(P\)-linear branch if that stronger expression exceeds it. This is a genuine marginal refinement, not a guarantee of growth in the worst slope profile.

## Numerical guarantee and limitation

Start with \(e_2\ll N^{-5}\) (condition slopes, using the two independent physical pivot axes if distinct). Successive moments
\[
 2,\ 12,\ 52,\ 212,\ 852,\ 3412,\ 13652,\ 54612,\ 218452,\ 873812
\]
use \(m=4(j+1)\), so the condition on \(\delta\) is uniform by \(a\le6\). Their exponents are \(6-4^{-r}\) at step \(r\), and the last exponent \(6-4^{-9}=5.999996185\ldots\) exceeds \(2\rho\cdot899999=5.999993333\ldots\). Monotonicity of the **same** uniform law extends each rung through the next threshold; at the small end \(e_2\) suffices and at the large end the earlier rungs cover all gaps. Thus every integer in the displayed finite range works. The last step beats 899999 strictly, but never meets the endpoint \(m=900000\) by this argument. More importantly the exponent tends to a fixed 6, not \(2\rho m\) as \(m\) grows.

A pointwise source-bin improvement is not automatic: with one true target slope \(t=1\), other slopes \(r_i=2^i\), choose widely separated integers \(L_i\) and actual \(x_{ik}=L_i+k/(r_i-1),y_{ik}=x_{ik}+k\), \(1\le k\le Q\). For any sampled atom per source row and \(j\) disjoint linear-size source row lists, the aggregate has only \(O_j(N)\) product exponents and \(O_j(Q)\) projected intercept values for this one target slope. Consequently typical tuples at this target have multiplicity \(\gtrsim_j N^{j-3}\) in those projected bins. All actual abscissae and ordinates are distinct with the spacing, and padding the genuine \(t=1\) row is harmless. This does not refute AC; it explains why averaging the first incidence step over all true target directions matters. No Lean certificate.
