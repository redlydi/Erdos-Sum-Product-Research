# Dot-2: a conditional intercept-list transport for true Slopes

**PROVEN.** A list-size transport avoids the square-root loss from passing to differences of two actual points. It works for toric slopes and for locally distinct projective profiles with arbitrary true intercepts, provided a conditional model-output list is small. A precise geometric-progression fixture shows that global syndrome compression is not automatic even then.

## Transport uses a single physical law

For an \(m\)-tuple drawn iid from a law on actual labels, let \(U\) be its true group product, \(V\) an idealized model product of the same selected labels, and \(q(u,v)\) their joint distribution. They need not take values in the same group. Let \(L_m\) be the largest number of possible \(v\)'s over a true \(u\). Then
\[
 E_m(U)=\sum_u(\sum_v q(u,v))^2
       \le L_m\sum_{u,v}q(u,v)^2
       \le L_m E_m(V).
\]
Here \(E_m(U)\) means the equality probability between two independent true \(m\)-word outputs and similarly for \(V\). If a projected true product equals \(V\) plus an error from a fixed \(m\)-fold syndrome set, then \(L_m\) is at most that *one-sided* set size, not the size of its difference set. Using the full true product \(U\) in the inequality makes its fibers smaller still. Also if \(U\) is sampled with square-biased probability proportional to \(\Pr(U=u)^2\), then the mean conditional collision probability of the model value in that true fiber is \(\sum q(u,v)^2/E_m(U)\le E_m(V)/E_m(U)\). These exact coupling inequalities do not assume independence of the errors. If the true energy is large and the model energy is small, many effective model values must lie in typical true collision fibers, not just in the global image.

## A physical model with heterogeneous local projective coordinates

Choose one actual point per each of \(M\) retained lines of slope \(r\), and finitely many prime pivots. For each tested prime \(p\) allow a separate invertible linear change with \(p\)-adic coefficients:
\[
 (X_p,Y_p)=(A_p x+B_p y,\ C_p x+D_p y),\qquad
 s_p(r)=\frac{C_p+D_p r}{A_p+B_p r}.
\]
Do not test zeros/poles of these local slopes on retained lines. Choose common per-prime anchors \(a_p,b_p\) and actual points with \(X_p\ne a_p\). Fix cutoffs \(H_p>v_p(s_p(r)(X_p-a_p))\) for all selected labels. The model uses actual slope \(r\), exact local \(X_p-a_p\), and \(s_p(r)(X_p-a_p)\) modulo \(p^{H_p}\mathbb Z_p\). Assume that the joint vector \((v_p(s_p(r)))_p\) distinguishes the selected slopes. These hypotheses do not require a fixed low-rank group of slopes across all the local coordinates.

At each pivot first split the valuation shells of the exact first coordinate and then those of the ideal second. A unique least shell cannot cancel even modulo the cutoff since its depth is strictly below \(H_p\). The [repeated-minimum Fourier argument](dot2-newton-shell-charts.md) gives a squared-norm cost at most \(B_m^2\) for the two splits (\(B_m=\binom{2m}{2}\)). The levels recover \(v_p(s_p(r))\); all pivots together identify the actual row, and there is one chosen point per row. Hence the uniform model has \(E_m(V)\le B_m^{2m k}M^{-m}\), where \(k\) is the number of tested primes. The ordinary low-rank toric case is recovered by taking identity matrices and multiplicative-rank pivot primes.

Project the true products onto the local exact first coordinates and the actual \(Y_p-b_p\)'s modulo the same cutoffs, retaining actual slope if desired. The difference between projected and model output is the sum of error syndromes
\[
 \left(\frac{(A_pD_p-B_pC_p)t_r}{A_p+B_p r}+s_p(r)a_p-b_p
                       \pmod {p^{H_p}}\right)_p .
\]
For each prime we may additionally subtract any additive homomorphism in the multiplicative slope ratios (for example a linear functional of their prime valuations) from the syndrome, because its sum is fixed over a true product fiber. If \(k=o(\log N)\) and \(M\ge N^\beta\), the theorem certifies the required energy when \(L_m\le N^{(\beta-2\rho-\xi)m}\) for some \(\xi>0\) at arbitrarily large fixed moments. An unconditional case is when the syndromes range over bounded-rank progressions of polynomial **index volume**: their \(m\)-fold sums have polynomial exponent independent of \(m\). Large, even high-rank actual intercepts can also be invisible modulo the chosen local cutoffs. The result requires a small list, not p-adic smallness of the entire physical intercept set.

## Toric components may be isolated without factoring

A Laurent polynomial in two variables with \(K\) terms has at most \(K\) one-dimensional positive torus-coset components (at most \(K-1\) if the support is collinear). For a primitive lattice direction \(v=(a,b)\) of the monomial defining such a component, group the support exponents modulo \(\mathbb Z v\); vanishing along \(X^aY^b=\lambda>0\) forces every group polynomial in \(\lambda\) to vanish. Some nontrivial outer support edge parallel to \(v\) must exist, else an extreme fiber is a singleton. On that edge there are at most \(t-1\) possible positive \(\lambda\)'s for \(t\) terms by Descartes. Sum over directions using distinct edges; the sum of \(t-1\) over all boundary edges is the boundary support size. In the collinear case use the single one-variable Laurent polynomial. Thus the previous pure multiplicative implicit-chart theorem applies to any selected complement of the toric components, even if they exist: the only dangerous exact fixed fibers are precisely the toric points that were deleted. No generic lower bound on the number of points in that complement follows. The syndrome transport handles toric samples when their actual additive intercept lists cooperate.

## Large raw syndromes can coexist with excellent actual energy

For any fixed \(m\), take slopes \(r_i=2^i\), \(1\le i\le M\), and nonnegative integer \(B_m\) intercepts \(t_i\) with \(m\max t_i<2^T\), \(T=O_m(\log M)\). Such intercepts are obtained by packing \((i,i^2,\ldots,i^m)\) in sufficiently large radix, via Newton identities. Fill every actual line with positive odd integer first coordinates avoiding every earlier raw \(x\) and \(y\). Keep a selected family of \(L\gg T\) slopes. For the identity local coordinates at 2, put \(q=v_2(a)\) for any common anchor \(a\), and require \(H>\max_i v_2(2^i(x_i-a))\) as in the certificate. Split indices into \(i+q<0\), \(i+q\ge T\), and the at most \(T\) middle indices. In the low block \(q<0\); differences between distinct \(m\)-subsets of syndrome values \(t_i+2^ia-b\) are distinguished modulo \(2^H\) by their unique least differing \(i+q<0\), since the intercept terms are integral. In the high block \(H\ge T\) when the block has \(L/2-O(T)\) elements: if \(q<0\) its own depths give the bound, otherwise some \(i\ge T\) and \(x_i-a\) is integral. The syndromes reduce there to \(t_i-b\bmod2^T\), whose distinct \(m\)-subset sums do not alias. The case \(a=0\) uses only the high block. Thus some block of \(\gg L\) slopes gives \(\gg_m L^m\) distinct syndrome sums for every such anchor/cutoff. But for the actual law on slopes \(i\ge T\), the genuine second coordinate is \(y_i\equiv t_i\pmod{2^T}\); this directly forces the same multiset of slopes in a collision and gives tiny energy. Its conditional model list is 1, despite huge global syndrome size. Hence a complete method must exploit the true additive leg in the large-syndrome regime, not simply assume global compression or infer actual failure from large syndrome support.
