# Common positive terminal bins on palettes from true optimized failure

**PROVEN.** Work in the full group of true Slopes or Shifts labels, preserving the physical parent rows. Suppose all laws fail at order \(m\ge2\) with \(e\ge N^{-2\rho m}\); put \(A=N^{2\rho}\). Write \(\eta=N^{-\alpha}\) with \(2\rho m/(m-1)<\alpha<(1-2\rho)/2\). There are \(L\gg_m N\eta^2/A\) laws supported on pairwise row-disjoint original palettes, each with \(O_m(A/\eta)\) entries counted with weights/multiplicity, leaving a common untouched set of at least \(N/2\) rows. For every true target label \(g\) there, some true terminal bin \(Z_g\) has \(\gg_m L\) representations
\[
 Z_g=\sum_{1}^{m} b_i=g+\sum_{1}^{m-1}a_i
\]
with all source rows distinct within and across both shores and different witnesses. Moreover a smaller polynomial subfamily of the same originally chosen palettes has fully rectangular *quantitative* bin support: for every prescribed palette in each role on each shore, the common two bins \(Z_g,Z_g-g\) have probabilities \(\gg_m e_0\) at some \(Z_g\), with \(e_0\ge A^{-m}\). This is a fixed-\(m\) theorem about actual exact values and separate positive words, not just a signed dictionary identity.

## Constructing a plateau without a logarithmic loss

On the residual rows let \(e_t\) be the optimum and \(\mu_t\) an optimizer. Choose an empirical \(\nu_t\) of size \(s_t=\lceil C_m\eta^{-1}e_t^{-1/m}\rceil\) with \(E_m(\nu_t)\le(1+\eta)e_t\), then retire all rows it touches. Such an empirical measure exists: in expanding its expected energy partition the \(2m\) sample addresses, paying \(O_m(s_t^{-j})\) for \(j\) lost distinct addresses. At least \(2m-2j\) slots remain singleton addresses; conditioning on the others bounds the residual coefficient by \(e_t^{\max(1-j/m,0)}\) via Fourier Hölder. The all-distinct term is at most \(e_t\). The sum of the others is \(O_m(e_t/(s_t e_t^{1/m}))\) once \(s_t e_t^{1/m}\) is large. Continue until at least \(N/3\) rows retire; overshoot is \(o(N)\).

The optima increase. Group them into ratio \(1+\eta\) bins starting at \(A^{-m}\). In bin \(j\), cost per palette is at most \(1+C_m A\eta^{-1}(1+\eta)^{-j/m}\); the sum of these maxima over all bins is \(O_m(A/\eta^2+\log N/\eta)=O_m(A/\eta^2)\). The retired-row count forces one consecutive plateau of at least \(c_m N\eta^2/A\) palettes. Let \(F=\widehat\mu\) be the optimum at its start, \(e_0=\int|F|^{2m}\). Every plateau law is feasible there and has energy \(\le(1+O(\eta))e_0\).

## Compare arbitrary role lists quantitatively

For \(G=\widehat\nu\) on this plateau and \(\Delta=G-F\), stationarity and the standard second-order convexity of \(|z|^{2m}\) give
\[
 \operatorname{Re}\int |F|^{2m-2}\overline F\Delta\in[0,O_m(\eta e_0)],
 \qquad
 \int(|F|^{2m-2}|\Delta|^2+|\Delta|^{2m})\ll_m\eta e_0 .
\]
For the lower bound on the Taylor remainder, integrate the Hessian on the segment from \(F\) to \(F+\Delta\); the \(|F+t\Delta|^{2m-2}\)-average over the first half of the segment is bounded below by \(c_m(|F|+|\Delta|)^{2m-2}\) (discard a short interval around a potential zero). Thus this argument does not assume equality of repairs or independence of optimizer supports. Taking the maximum \(M\) of \(|\Delta|\) over the bounded number of selected roles preserves the bound. Expanding signed \(2m\)-products, each integrated linear term is the displayed directional derivative, and all terms of degree at least 2 are \(O_m(\eta e_0)\) by interpolation between powers 2 and \(2m\). All cross \(m:m\) collisions are therefore \(e_0+O_m(\eta e_0)\). For signed \(2m-1\) products, the Fourier \(L^1\) difference from the optimum is \(O_m(\sqrt{\eta}\,e_0^{1-1/(2m)})\), by the same expansion, weighted Cauchy at degree 1 and Hölder at the last degree. This gives repair probability \((1-O_m(\sqrt\eta\,N^\rho))e_0\) from *any prescribed* tuple of the plateau palettes at every remaining target.

Write \(q=\mu^{*m}\), \(r=\mu^{*(m-1)}\), with \(q_I,r_J\) the corresponding mixed positive-only role convolutions. Then
\[
 \|q_I-q\|_2^2\ll_m\eta e_0,\qquad
 \|r_J-r\|_2\ll_m(\eta e_0)^{(m-1)/(2m)}.
\]
The first follows directly from cross-collision comparisons. For the second, square the product expansion and bound each term by a constant times \(|F|^{2m-2-2j}M^{2j}\). This is the \((m-1)/m\) power of the corresponding \(2m\)-degree monomial with power \(2jm/(m-1)\) of \(M\), between 2 and \(2m\); apply Jensen and the established bounds. These formulae use each list's independent draws, not independence of different choices of lists.

## True positive bins and row-disjoint witnesses

For each root \(g\), tilt terminal bins by \(q(z)r(z-g)/D_g\), \(D_g\ge e_0\) by stationarity. Under this probability, \(q_I<q/2\) has mass \(O_m(\sqrt\eta\,N^\rho)\) by multiplying the deficit against \(r\) and using Cauchy; \(r_J<r/2\) has mass \(O_m(\eta^{(m-1)/(2m)}N^\rho)\). The event that either reference coefficient is below \(c e_0\) costs at most \(2c\). Choosing \(K\) of the \(L\) palettes with \(K^m\sqrt\eta N^\rho+K^{m-1}\eta^{(m-1)/(2m)}N^\rho=o(1)\), union over all role assignments gives a true bin for every \(g\), with both required coefficients \(\gg_m e_0\) for every assignment. This does not claim that \(Z_g\) itself is the same for all \(g\).

To keep almost all \(L\) palettes, average over the role tuples rather than taking their union. Markov under each root tilt yields a bin at which a fixed overwhelming fraction of all \(m\)-tuples and all \((m-1)\)-tuples give the appropriate true bin with both probabilities large. In tuples of \(2m-1\) palette indices, repeated indices and either failing list cost only a small fraction. Greedy choice avoiding all previously used palettes gives \(\gg_m L\) disjoint good tuples (each chosen index spoils at most \(O_m(L^{2m-2})\)). Choose an actual word on each shore; the palettes ensure all source rows are distinct within and across all witnesses. This gives the theorem and a physical obstruction: a small row hitting set for either of the two relevant positive-word families at every candidate bin for some root would rule out all-law failure.

**Limit.** Near-linear disjoint positive words to a fixed bin, even simultaneously on both shores for one fixed root, are realizable in genuine one-center Shifts; exact rational conic-pair and neutral four/five-word examples were checked separately. Neither one-root bin multiplicity nor a formal support grid proves failure of AC. The distinguishing necessities here are the true relative masses, universal root scope, and how the role palettes are chosen.

## A one-root barrier even with every shift positive

A strengthened foil avoids negative or neutral shifts entirely. For each fixed \(m\ge5\), one can realize \(\Omega_m(N)\) true synchronized witnesses \(Z=g+\sum_{1}^{m-1}a_i=\sum_1^m b_i\), all source rows/endpoints distinct within and across witnesses, in a genuine \(b=1\) configuration with **positive** shifts. Both bins and the one root are fixed. This is purely an existence barrier, not the simultaneous relative probability conclusion above.

There is a rational positive two-edge module for any fixed \(0<u<v\): use \(1<t<v/u\),
\[
 x=(v-tu)/(t^2-t),\quad y=t^2x,\qquad
 (x,y),\ (u^2/x,v^2/y).
\]
Its product coordinates are \((u^2,v^2)\), both shifts are positive, and their sum is \(2(v-u)\) since \(y+v^2/y-x-u^2/x=2(v-u)\). The endpoints and both shifts vary nontrivially with \(t\), and all unwanted collisions can be avoided by excluding finitely many rational parameter values.

For a three-edge positive module choose rational positive triples \((x_1,x_2,x_3)\) of sum \(28\) and product \(450\), and take \(y_i=2x_i\). Infinitely many such triples occur near \((10,15,3)\), where all raw endpoints are distinct and also away from \(18,36\). To check this, for sum \(S\) and product \(P\) put \(w=-4P/x_1,\ v=4P(x_2-x_3)/x_1\); the curve is \(v^2=w^3+S^2w^2+8SPw+16P^2\), with rational inverse on the indicated positive arc. With \(S=28,P=450\), the short Weierstrass coordinates \(X=9w+3S^2,Y=27v\) give
\[
 Y^2=X^3-8430912X+9180426816.
\]
Use the point \((-3048,-81000)\) corresponding to the permutation \((3,10,15)\) of the stated triple. Direct rational addition gives \(2P_*=(20496,2906280)\) and \(X(3P_*)=-16030788/11881\), not an integer. The curve is nonsingular and the [Nagell–Lutz theorem](https://dummit.cos.northeastern.edu/teaching_fa23_7359/7359_notes_lec1-6.pdf) excludes torsion. The identity component of a real elliptic curve is a circle; the even multiples of this non-torsion point are dense there, so their translate by \(P_*\) returns arbitrarily close to \(P_*\). Each fixed coordinate excludes only finitely many curve points, giving arbitrarily many mutually independent positive physical endpoint and shift choices.

For the \(m-1\) shore start with a two-edge module \(u=5,v=10\) and for the \(m\) shore start with the three-edge module just described. Their terminal difference is exactly the raw root \((h,x,y)=(18,18,36)\): compare the two-edge bin with the formal triple \((5,5,18)\) whose sum/product define the three-edge module, without using that non-distinct triple as actual edges. Then append independently realized modules of the same sizes and bins on both shores, using \(m-3=2a+3b\) for \(m\ge5\). Every cross-word coincidence can be excluded by prior finite avoidance. Pad each of these true singleton rows to \(N^2\) real pairs without endpoint coincidences, choosing the remaining shifts positive and distinct. Wolfram checked the displayed group-law computation exactly. This rules out a proof based only on few proper positive-shift witnesses for a single chosen root and bin; it does not address the simultaneous quantitative result for all roots and their original palettes.

## Tensor substitution and an exact entropic criterion

On the original near-optimal plateau let \(\theta\) be *one arbitrary target law* on its untouched true labels. For \(1\le k\le m\), fix any positive palette roles \(\nu_1,\ldots,\nu_{m-k}\) and a plateau filler \(\psi\), and put \(A(\chi)=\prod_i|\widehat\nu_i(\chi)|^2\). The signed one-root comparison, averaged over \(\theta\), gives
\[
 \left|\int A\,\overline{\widehat\theta}\widehat\psi|\widehat\psi|^{2k-2}\right|
 \ge (1-\delta)e_0,\qquad \delta=O_m(\sqrt\eta\,N^\rho).
\]
The cross-terminal estimate gives \(\int A|\widehat\psi|^{2k}\le(1+O_m(\eta))e_0\). Weighted Hölder in the measure \(A\,d\chi\) yields
\[
 E(\theta^{*k}*\nu_1*\cdots*\nu_{m-k})
 \ \ge\ \frac{(1-\delta)^{2k}}{(1+O_m(\eta))^{2k-1}}\ e_0 .
\]
Thus a single explicit law whose insertion in \(k\) paired positions disperses that mixed true terminal below this level is a valid conditional AC-success criterion. The argument does not insert \(k\) unrelated off-plateau laws. Such a blanket replacement is false abstractly: on \(([n]\times\{0\})\cup(\{0\}\times[n])\subset\mathbb Z^2\) every single law has energy \(\gg_m n^{-1}\) by looking at the weight-\(\ge1/2\) axis and its support of \(m\)-fold sums, but a mixed word with positive numbers of uniform draws on each different axis has energy \(O(n^{-2})\).

There is also an exact minimum entropy statement with all original slot roles retained. Let \(\mathbb P\) be the independent word-pair law with designated positive palette roles and terminals \(Z,W\). For any target law \(\theta\) define the coupling by sampling \(g\sim\theta\) and then taking the original independent sampling conditioned on \(Z-W=g\). With \(D_g=\mathbb P[Z-W=g]\), its divergence from \(\mathbb P\) is exactly
\[
 -H(\theta)-\sum_g\theta(g)\log D_g
 \ \le\ \log(1/[(1-\delta)e_0])-H(\theta).
\]
This is also the divergence of its two terminals from their \(\mathbb P\)-product law, since the likelihood depends only on the terminal difference. The divergence decomposes as terminal mutual information plus the two marginal divergences; at the slot level it is the sum of marginal divergences and total correlation. It is the minimum over all couplings realizing \(\theta\), by the conditional KL chain rule. This is a quantitative reduction to entropic costs on prescribed true slots, not a bound forcing those costs to be large in arbitrary Shifts.

## Even one quantitative true root in each row is insufficient

For a genuine \(b=2N+1\) Shifts fixture, designate one raw positive pair on each shift \(h=1,\ldots,N\), and take its separate two raw endpoints as covering centers; the true designated normalized label is \((h,1,1)\). Pad the remaining \(bN^2-1\) pairs per shift using center 1 and distinct private primes in the denominators of the first endpoints. Choose numerators to avoid all previous prime divisibilities (and all endpoint coincidences) and future primes to avoid all earlier values and shift denominators. Each padding label is the unique first-coordinate nonunit at its private prime, so has no signed repair from other rows; the uniform padding law has only diagonal collisions. All physical endpoints are distinct.

Yet take a random permutation of \([N]\) and partition half the indices into disjoint palettes of size \(s=\lfloor N^\alpha\rfloor\), using the designated labels only. Choose a cyclic group of order \(P>2mN\) with \(P=O_m(N)\) to count the shift sums without wrapping at the desired bins. For the interval law \(u\) and every palette law \(\nu\), sampling without replacement and a union over all frequencies and palettes gives
\(\|\widehat\nu-\widehat u\|_\infty\ll\sqrt{\log N/s}=t\).
For a mixed list of length \(l=m\) or \(m-1\), expanding products and Fourier-inverting bounds its difference from \(u^{*l}\), uniformly in entries and role choices, by
\[
 O_m(t/N+t^{l-1}\log N/N+t^l).
\]
Here \(\mathbb E|\widehat u|\ll\log N/N\) by the geometric series and \(\mathbb E|\widehat u|^j\ll1/N\) for \(j\ge2\) by Parseval. If \(\alpha>2/(m-1)\) the error is \(o(1/N)\). At the common shift bin \(\lfloor m(N+1)/2\rfloor\) and its difference by **any** untouched designated shift \(h\), the respective interval convolutions have mass \(\gg_m1/N\), by choosing \(l-1\) entries in a small central interval around the target divided by \(l\) and solving for the last. The other coordinates are exactly \((1,1)\). For \(m>1/(2\rho)\) this meets the true AC threshold with one root per untouched row and all prescribed palette roles. The same fixture has no such repair for almost every actual edge. This contrasts the full all-label condition with a single good representative per row, and makes no claim that these palettes approximate the global optimum.
