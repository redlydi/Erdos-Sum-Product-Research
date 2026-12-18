# Round XXVIII: long transverse walks between actual Slopes donor lines

**PROVEN.** At hypothetical all-law Slopes failure, a fixed sequence of transverse donor lines with fixed endpoints admits few walks with edges in the actual slope palette. The exponent saving is **linear in every fixed walk length**, even at arbitrary donor line heights and without a common point of concurrence. No Qiu Estimate I/II or finished ES is used. Deducing sufficiently dense true donor walks from arbitrary failure is open.

Let \(R\) denote the positive slope names, \(N=|R|\), and take the fixed failed moment \(m\). We use the [toric pattern count](dot-round-27-slopes-toric-pattern-counts.md): for any fixed-format Laurent equation in \(L\) slope variables, a numerical minimal vanishing-block pattern of within-block ratio exponent rank \(d\) has at most
\[
 O_{L,m,\eta,\mathrm{format}}(|S|^{L-d}N^{2\rho d+\eta}) \tag{1}
\]
tuples on \(S\subset R\). The coefficients may have arbitrarily large height; the proof uses the common dual score on the original slope names and the auxiliary nondegenerate unit-equation restriction (U).

Fix rational donor lines \(D_i:y=a_i x+b_i\), \(0\le i\le L\), with nonzero slopes and \(a_{i-1}\ne a_i\). They may be true physical row lines or any fixed auxiliary lines. Fix rational endpoints \(P_0\in D_0\), \(P_L\in D_L\). A walk chooses \(P_i=(x_i,a_i x_i+b_i)\) and edge label \(r_i\in S\), so that the nonzero edge \(P_i-P_{i-1}\) has slope \(r_i\). We require \(r_i\ne a_{i-1},a_i\), i.e. transversality at both consecutive donors. The incoming point is then not their intersection (the only allowed successor there would be the same point). Arbitrary restrictions to real physical point banks or to actual target secants reduce the count. One can permit any prescribed additive planar shift attached to each hop by absorbing cumulative shifts into the translated donor lines and endpoints.

**Fixed-endpoint theorem.** Every minimal zero-block pattern of the cleared endpoint equation at such a walk has
\[
                         d\ge\lceil L/2\rceil . \tag{2}
\]
In particular, for \(|S|\ge N^{2\rho}\) there are at most
\[
       O_{L,m,\eta}(|S|^{\lfloor L/2\rfloor}N^{2\rho\lceil L/2\rceil+\eta})
\]
ordered walks between the specified endpoints, with no dependence on the number, coordinates or sizes of internal point banks. For \(S=R\) the exponent is at most \((1/2+\rho)L+O(1)\). A bounded or a polynomial menu of schedules is paid at its true cardinality, not treated as public for free.

**Proof.** Each incoming point and edge label determine the next point uniquely:
\[
 x_i=\frac{(a_{i-1}-r_i)x_{i-1}+b_{i-1}-b_i}{a_i-r_i}.
 \tag{3}
\]
Therefore it suffices to count label words. Clear \(\prod_i(a_i-r_i)\) in the endpoint identity from (3). Its Laurent polynomial has bounded format for fixed \(L\) and is nonzero when there exists an admissible walk: with its actual prefix fixed, varying \(r_L\) changes the nonconstant Möbius output (the incoming point is not the donor intersection). For each minimal zero-block pattern at the given tuple consider the translate of the connected subtorus annihilating the block exponent differences. On this torus write the labels
\[
             r_i(t)=r_i\, t^{w_i},\qquad
             \operatorname{rk}_{\mathbb Q}\langle w_i\rangle=q=L-d.
\]
Every zero block remains zero, so (3) gives its same fixed final \(x_L\) as a rational-function identity. No denominator is identically zero by true transversality, and the functions can be evaluated at \(t=1\) to recover the actual walk.

Call \(i\) a gain if \(w_i\) is outside the rational span of all preceding \(w_j\). Write \(w_i=e v\) with \(v\) primitive, \(e>0\). Choose any irreducible divisor \(D:\ t^v=\zeta\) in the complex torus with \(\zeta^e=a_i/r_i\) (here \(a_i\ne0\)). On \(D\) the characters from the earlier exponent subgroup remain distinct up to nonzero constants: a collision would put a nonzero multiple of \(w_i\) in its rational span. More formally restriction embeds that subgroup's Laurent polynomial algebra into the divisor function field, since characters with distinct classes in the quotient by \(\mathbb Z v\) are linearly independent. In particular any earlier nonzero rational expression remains generically regular and nonzero on \(D\) when numerator and denominator are taken from this character algebra.

The numerator in (3) restricts at step \(i\) to
\[
                (a_{i-1}-a_i)x_{i-1}+b_{i-1}-b_i .
\]
This earlier rational expression is nonzero since at the actual word \(P_{i-1}\notin D_{i-1}\cap D_i\). Its restriction is therefore nonzero. The denominator vanishes simply along the chosen divisor, so \(x_i\) has a pole there. If there is no later nonzero \(w_j\) parallel to \(w_i\), then for every later hop both \(a_j-r_j(t)\) and \(a_{j-1}-r_j(t)\) are generically nonzero on \(D\): a nonparallel character is nonconstant there; a constant one avoids both values by transversality. The later multiplicative coefficients in the affine recursion (3) are thus units in the divisor's local ring and all its additive terms regular. The pole survives all remaining steps, contradicting the constant \(x_L\). Hence each gain needs a later nonzero parallel \(w_j\). This later index is not itself a gain. The \(q\) gain vectors are linearly independent, so their required later indices are distinct. Hence \(L\ge2q\), proving (2). Apply (1) and sum over boundedly many patterns. This reasoning does not assume all nonzero directions have size at least two; the argument only needs that property for the prefix gains.

**Real graph consequence.** Between two fixed nonparallel true donor lines let the two banks have at most \(M\le N^C\) addresses each, one per planar point on that line. Form the bipartite graph of genuine transverse connections in \(S=R\) (it is permissible also to require each difference to be an actual target secant). Its adjacency operator has
\[
                         \|A\|_{2\to2}\le N^{1/2+\rho+o(1)}. \tag{4}
\]
Indeed \(\operatorname{tr}((AA^*)^k)\) counts alternating closed walks of length \(2k\). For each of at most \(M\) possible starting points the line schedule and identical ending point are fixed. Equations (1)–(2) bound the walks by \(O_{k,m,\eta}(N^{(1+2\rho)k+\eta})\); backtracking and repeated labels were not excluded in (2). The largest singular value to power \(2k\) is at most this trace. Given the desired power slack take an arbitrarily large *fixed* \(k\) after \(C\), then \(N\) large. This uses the fixed failed \(m\) throughout (1). In particular any induced \(d\)-regular physical bipartite bank must have \(d\le N^{1/2+\rho+o(1)}\); the bound on arbitrary vertex weights is stronger than an average-degree condition.

### Fixture: all true target directions are hit, but there is no dense walk

Even the **same slope-only dual score** and coverage of every target row by a real cross-bank secant do not force actual donor-graph density. For \(N\) large use donor lines of slopes \(1,3\) through zero. Choose the other \(N-2\) targets as \(r_i=2^{i+2}>3\) over consecutive indices. On the two donor lines put matched points \(P_i=(s_i,s_i)\) and \(Q_i=(t_i,3t_i)\) with \(t_i=(r_i-1)s_i/(r_i-3)\). Their (nonzero) difference is positive of slope \(r_i\). Cross-pair \((P_i,Q_j)\) has target slope \(r_\ell\) precisely if \(t_j=(r_\ell-1)s_i/(r_\ell-3)\). For \(i\ne j\) these are finitely many proper linear equalities on the free \(s_i\); choose positive rational values away from them, also excluding all unwanted abscissa and ordinate coincidences. Within one matched pair neither abscissa nor ordinate repeats. Add other generic positive rational donor points up to \(N^2\) on each, avoiding all previously prohibited cross-bank pairs. Neither donor's own slope occurs between two distinct points from the different lines.

On each of the \(N-2\) target lines through zero place one actual physical pair with exactly the displacement \(Q_i-P_i\) (choose its starting abscissa freely), then add generic points to reach \(N^2\). All original axis-disjointness conditions are imposed successively by excluding finitely many equalities. Thus every target slope is represented by a true cross-bank connection which is actually a same-row secant on that target. The donor graph on the two full banks and the palette of target directions is precisely a matching, with degree at most one. For any law on this palette enlarged by the two donor slopes, all \(m\)-products are \(2^e3^j\) with \(O_m(N)\) choices; by Cauchy–Schwarz the multiplicative collision probability is \(\gg_m N^{-1}\), so the multiplicative moment root is \(\gg_m N^{-1/(2m)}\) and so beats \(N^{-\rho}\) from below at each fixed \(m>1/(2\rho)\). Convex duality therefore provides the indicated common slope-only witness. The *original mixed law need not fail*: for any fixed \(m\) the unused generic points on one donor can be chosen as a planar \(B_m\) set by excluding finitely many nontrivial linear relations. The uniform law on those \(\gg N^2\) points passes AC. This fixture is not a counterexample to Slopes.

**Remaining extraction.** An all-law failure with many **super-square-root local walkers** between two real bank lines, or an overabundance of fixed-endpoint words along a cheap donor schedule, is now excluded. Existing positive repairs often move many supplier records simultaneously: the partial sums need not belong to one donor line from a cheap schedule. A large number of secants globally, pointwise richness along each separate target direction, or mere support of each individual target direction in a donor pair does not establish this missing step.
