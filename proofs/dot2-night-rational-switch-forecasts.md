# Arbitrary bounded-degree forecasts for actual product switches

**PROVEN.** Fix \(d,C\). For any finite \(A\subset\mathbf Q_{>0}\), \(|A|=n\), any choice of rational-coefficient rational functions \(R_q\) of degree at most \(d\), independently for each actual quotient \(q\), and \(C_q=A\cap q^{-1}A\), the count
\[
  \sum_q\#\{(x,y)\in C_q^2:y/x=R_q(w)
       \text{ for some algebraic }w\text{ of absolute multiplicative height }\le n^C\}
  \le n^{2+o_{d,C}(1)}
\]
is uniform in all coefficients and in \(A\). Use only defined finite values at the input, taking reduced rational functions. In particular this extends the [projective forecast theorem](dot2-night-projective-switch-forecasts.md) to all bounded-degree algebraic reparametrizations of one input (while the forward forecast is a rational function). The physical ratio or, by composition, the ratio of actual sums for \(q\ne1\) may be forecast. It does not show both global deficits force these forecasts.

## Bounded parameter variety

For each quotient use the bipartite graph on two copies of \(C_q\) as in the projective proof. A constant forecast costs \(|C_q|\) pairs. For every other eligible positive rational ratio choose one input color \(w\) giving it. Since the reduced \(R_q\) is nonconstant rational-coefficient of degree at most \(d\), that \(w\) solves a nonzero equation over \(\mathbf Q\) of degree at most \(d\). There is no need to impose a separate degree cap on the allowed algebraic inputs. Each vertex of the graph has at most one incident edge of each color.

Fix a walk length \(k\). Regard the numerators and denominators of \(R_q(T)\) as polynomial expressions \(A(T),B(T)\) with coefficient parameters in fixed affine dimension \(2d+2\). Every equality of two \(k\)-edge alternating words which actually holds between any chosen pair of words is, after clearing denominators, a polynomial equality in those coefficients. Each equation uses \(O(k)\) colors of algebraic degree at most \(d\) and logarithmic height at most \(C\log n\); its degree is bounded and its coefficients belong to a number field of bounded degree with heights \(O_{d,k,C}(\log n)\). Select a linear basis of these equations over \(\overline{\mathbf Q}\) consisting of original equations. There are boundedly many since the number of parameter monomials is bounded, so the composite coefficient field still has bounded degree. Their common zero set contains the actual coefficient point. Choose a geometric irreducible component \(V\) containing it. No eligible \(A(w),B(w)\) vanishes identically on \(V\), because at the original coefficient point each is nonzero.

We use the standard fixed-degree small-point consequence of [arithmetic Bézout](https://www.numdam.org/item/ASENS_2013_4_46_4_549_0/): a geometric component of a fixed-dimensional system of bounded-degree equations of logarithmic coefficient height \(H\) over bounded-degree number fields has a point of degree \(O(1)\) and logarithmic height \(O(1+H)\) outside any bounded list of proper hyperplane sections of the same degree/height. Indeed replace the equations by a bounded linear basis when necessary; ordinary and arithmetic Bézout along the bounded list give bounded degree and height \(O(1+H)\) for each projective component of the intersection, hence for the projective closure of \(V\). Choose generic affine hyperplane slices from a bounded integer grid to make the intersection zero-dimensional and avoid the proper sections and infinity. Bad choices lie in a bounded-degree proper closed locus (by the incidence degree/elimination bound), so such a bounded grid suffices. Bézout again bounds the height of the resulting points. Their degrees are bounded since the coefficient field and number of possible Galois conjugate components (bounded by degree) are bounded, as are the degrees of the slices. This step selects a point of this particular component, not a possibly unrelated point satisfying the same words on another component.

## Private valuation deviations, not private literal zeros

On the projective normalization of \(V\), let \(\nu\) run over prime divisors. Define the generic baseline
\[
 b_\nu=\min_i\nu(a_i)-\min_j\nu(b_j)
 \quad\text{for }A(T)=\sum a_iT^i,\ B(T)=\sum b_jT^j .
\]
Ignore identically zero coefficients. For any one \(\nu\), cancellation of the leading coefficients in \(A(w)\) or \(B(w)\) can occur at at most \(2d\) distinct constant colors, by reducing the individually rescaled polynomials modulo the valuation. Thus \(\nu(R(w))=b_\nu\) for all but those colors; constant \(w\) has trivial divisor valuation. Call \(w\) good if there is at least one actual deviation, and choose one witnessing divisor. Draw a directed edge to each other color with a deviation on the same divisor. Bounded out-degree implies the undirected graph has bounded degeneracy (in every induced subgraph the average degree is bounded), so divide the good colors into boundedly many classes with no such pair.

In any comparison of two equal-length alternating words all signed multiplicities sum to zero. The polynomial equality is genuinely an identity of rational functions on \(V\). On the chosen divisor of a good color in one class, subtract the common generic baseline from the valuation of every term. The only possible deviation in that class belongs to that color, so its signed multiplicity must agree in the two words. Thus two rainbow walks in one class with the same true endpoints use the same signed set of colors. As in the projective case, minimum-degree pruning and counting rainbow walks gives \(O_{d,k}(|C_q|^{1+1/k})\) good-color edges on the row, and summing gives \(O(n^{2+1/k})\).

If bad colors occur, choose one \(w_0\) of them. For every other bad \(w\), the ratio \(R(w)/R(w_0)\) has divisor zero on the projective normal variety, hence is a constant rational function there, also in dimension zero. Its value at the actual coefficient point is rational and positive. Independently for this \(w\), choose the preceding small algebraic point avoiding the four hyperplanes \(A(w)B(w)A(w_0)B(w_0)=0\), an admissible avoidance since every factor is nonidentically zero. Substitution then gives logarithmic height \(O_{d,k,C}(\log n)\) for the value of the ratio. This bound is uniform even though the small point may differ from one color to another. Thus on each row all bad output ratios lie in one polynomial-height ball times the possibly unbounded scale \(R_q(w_0)\). The scaled two-copy packing of the projective theorem and the restricted true ratio-energy bound then give \(n^{2+2/l+o(1)}\) bad-color switches for fixed auxiliary packing length \(l\). Choosing \(k,l\) separately large for any requested exponent error proves the theorem.

## What this rules out under genuine global product compression

The information consequence and deterministic simultaneous chart removal persist for bounded-degree forecasts. With \(|AA|\le n^{2-d_1}\), draw a uniform true ordered product switch and write \(Q\) for its quotient, \(R\) for its ratio. An adaptive forecast \(Y\) that hits the ratio with probability \(p\) obeys
\[
  I(R;Y\mid Q)\ \ge\ p(d_1-o(1))\log n-h_2(p).
\]
To see this, conditionally decouple \(R,Y\) given \(Q\): selecting one independent forecast per quotient and averaging the uniform theorem gives reference success at most \(n^{-d_1+o(1)}\). Data processing on the success event gives the inequality. A forecast conditioned on the full starting operand pair can trivially win since \(R=Q b/a\); the bound quantifies what must be paid for those extra bits rather than forbidding such adaptation.

The same counting exclusion allows polynomially many forecasts per quotient before deleting conflicts in the true sum–product incidence graph; see the independent whole-pair cycle reduction. Neither global deficit has yet been shown to force a winning low-information forecast. No Lean certificate.
