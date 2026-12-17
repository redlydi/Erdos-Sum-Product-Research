# Relative repair capacity and a near-optimal common-bin obstruction

Both results below concern actual repair laws. The negative construction is on one physical Slopes row or a designated Shifts transversal, **not** a counterexample to AC or a claim about being globally optimal on the padded full input.

## Relative error as a capacity bound

Let \(p=2m,\ h=p-1\), and let \(F=\widehat\mu\) be an optimizer of energy \(e\) on the true target support. Let \(H\) be any signed \(h\)-fold product of Fourier transforms of admitted near-optimal palette laws on that support, and \(H_0\) the corresponding optimizer stationarity gradient. The near-optimizer second-order estimate from [the plateau construction](dot2-night-common-positive-bins.md) gives, with \(M\) the maximum modulus difference over the selected factors,
\[
 \int (|F|^{p-2}M^2+M^p)\ll_m \eta e .
\]
Expand the product difference pointwise and bound it by \(C_m(|F|^{p-2}M+M^{p-1})\). Hölder at the dual exponent \(p/(p-1)\) instead of \(1\) now gives
\[
 \|H-H_0\|_{p/(p-1)}\ll_m\sqrt\eta\, e^{1-1/p}.
\]
For the first term split the product as \((|F|^{(p-2)/2} M)|F|^{(p-2)/2}\) with exponents \(2\) and \(2p/(p-2)\); the second term follows from \(\int M^p\). Consequently for every genuine target law \(\theta\),
\[
 |D_H(\theta)-D_{H_0}(\theta)|
 \le C_m\sqrt\eta\, e\,(E_m(\theta)/e)^{1/p}.
\]
The same bound with an extra factor two holds for the weighted absolute rootwise deviation, by applying it to the restrictions of \(\theta\) to the positive and negative error sets and using the homogeneity of their energies. No absolute rootwise bound with the same scaling is asserted.

Let \(S_\delta\) consist of actual roots where \(D_H(g)<(1-\delta)e\). Optimizer stationarity gives \(D_{H_0}(g)\ge e\). Hence if this bad set is nonempty,
\[
 e(S_\delta)\ge e(\delta/(C_m\sqrt\eta))^{2m}.
\]
Also any target law of energy \(E\) puts at most \(C_m(\sqrt\eta/\delta)(E/e)^{1/(2m)}\) mass there. For the union of \(T\) bad sets, partition overlapping memberships arbitrarily: positivity of the collision coefficients gives \(E(\theta)\ge\sum_i w_i^{2m}e_i\), so the lower capacity bound for the union loses only \(T^{1-2m}\).

In physical Slopes, if this bad set contains \(Q\) genuine points on each of \(M\) true rows, it supports a uniform law of energy at most \(1/(M Q^2)+M^{1-2m}/Q\). Condition first on the chosen slopes. Product equality has probability at most \(1/M\) because all but the last slope determine it. Outside the all-identical-slope event, two coordinates of distinct slopes are forced by the two additive equalities (nonzero direction determinant), costing \(Q^{-2}\); on the all-same event, of probability \(M^{1-2m}\), one coordinate is forced. Comparing the physical law with the bad-set lower bound is a true rectangular exclusion at *relative* scale. This does not exclude arbitrary nonrectangular bad sets.

## Full relative repair need not make a short common positive bin

For fixed \(m\ge3\) and infinitely many \(M\) there exist polynomially many mutually disjoint empirical palette laws on the actual interval \(S=[1,M]\subset\mathbf Z\), each of energy \((1+o(1)) e(S)\), such that:
1. for every ordered prescription of the \(2m-1\) signed roles, possibly repeating a palette, every \(g\in S\) has genuine signed repair probability at least \((1-o(1))e(S)\);
2. the \((m-1)\)-fold positive sumsets from any sufficiently many mutually disjoint lists of distinct palettes have no common point.

Here is a constructive existence proof. Let \(T\sim M_0^{1-a}\), \(0<a<1/(4m^2)\). The interval optima are decreasing with \(1/(mM)\lesssim_m e_M\le1/M\); sliding a fixed \(T\) window across \(M\in[M_0,2M_0]\) and telescoping logarithms gives some \(M\) with \(e_{M-T}\le(1+O_m(T/M))e_M\). Convolve its optimizer with the uniform distribution on \([0,T]\) to get \(\psi\) of energy no larger and maximal atom \(O(1/T)\). Interior signed repairs are mixtures of translates of the original gradient and are at least \(e_M\) by stationarity. To handle the two strips of width \((h+2)T\), add a uniform endpoint interval of length \(C_m T\) at each end with mixture weight \(w=C'_m(T/M)^{1/h}\). The signed \(h\)-fold uniform word has coefficient \(\gg_m1/T\) throughout the relevant short strip, including its endpoint (the \(m-1\) negative roles put those labels in the interior of the word support; one may restrict \(h-1\) draws to subintervals and solve the last). Thus the endpoint-only term can contribute \(2e_M\) there, and elsewhere retain \((1-2w)^h e_M\). Minkowski costs at most \(O_m(w(M/T)^{1/p})=o(1)\) relatively in \(L^p\) norm, and the final law \(\nu\) still has max atom \(O_m(1/T)\).

For each palette sample \(L=\lceil\log^4 M\rceil\) independent batches of \(s=\lceil M^{1/m+a}\rceil\) points from \(\nu\), and take the uniform multiset on its batches. Choose \(K=\lfloor M^\kappa\rfloor\) palettes for \(\kappa>0\) sufficiently small depending on \(a,m\). All supports are disjoint with probability \(1-o(1)\), since \((KLs)^2/T=o(1)\). Each palette is near-optimal simultaneously: the expected empirical excess above \(e_M\) is \(O_m(M^{-a/(ph)}+M^{-a})e_M\) by the earlier expected-energy address partition (smooth-law loss plus \(s e_M^{1/m}\to\infty\)); Markov and union bound allow a much smaller positive \(\kappa\).

For prescribed \(h\) roles and \(g\), discard \(O_m(1/L)\) batch tuples using the same batch twice. The signed target coefficient estimated from a distinct-batch tuple has variance \(O_m(T^{-2}/s+T^{-1}/s^h)\): compare two addresses, using independence for none shared; for fewer than \(h\) shared, after fixing shared draws both coefficients have probability at most \(C_m/T\); all shared costs one such factor. The variance is \(o(M^{-2})\) polynomially. For a given signed prescription and root, the fraction of bad batch tuples for error threshold \(1/(M\log M)\) is small in expectation by Chebyshev and simultaneously \(o(1)\) for all tests by bounded differences: changing one batch changes that fraction by at most \(h/L\); at threshold of order \(1/\log M\) the tail is \(\exp(-c\log^2 M)\). Multiply by only polynomially many roots/prescriptions. Keeping good contributions and positivity proves the all-root relative repair claim even for repeated palette indices.

Finally for a list of \(l=m-1\) distinct palettes and a fixed terminal \(z\), the probability \(z\) lies in its positive set is at most \((sL)^l C_m/T=M^{-\gamma+o(1)}\) with \(\gamma=1/m-ma>0\). Lists with disjoint palettes are independent. Union over \(O_m(M)\) terminals and \(K^{kl}\) choices of \(k\) prescribed disjoint lists; choose \(\kappa\) small and \(k(\gamma-\kappa l)>1\). With high probability every such intersection is empty. This construction lies literally on a full physical Slopes row via \(g\mapsto(g,rg+b,r)\), or on a designated Shifts transversal of labels \((h,1,1)\) with raw edges obtained by separate centers and padded above/below to enforce true endpoint distinctness. It does not assert proximity to the full padded input optimum or repair of other padded rows. It shows why an energy-independent common-bin selection theorem cannot rest solely on near-optimality plus full relative repair on the optimized support.
