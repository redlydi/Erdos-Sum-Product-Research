# Slopes common palettes: exact label capacity and independent substitutions

These results concern true physical rows and optimal collision laws. They are **not** unrestricted confirmations of Slopes or AC.

## Whole-label information bound

Let \(h=2m-1\). On prescribed roles use independent laws \(\nu_j\) on original atoms with \(E_m(\nu_j)\le e_*=(1+C_m\eta)e_0\), where \(e_0\) is the optimized energy. Assume every actual root of one untouched true row is recovered by the prescribed mixed signed law at probability at least \((1-\delta)e_0\). For each role mark \(d_j\) actual atoms; expose identity if marked and just \"other\" otherwise. Suppose each exposure pattern is consistent with at most \(L\) candidate **actual labels** of the specified row. The same label may have arbitrarily many omitted completions. Then
\[
 \prod_{j}(1+\sqrt{d_j})^2 \ \ge\
 \frac{(1-\delta)^2}{(1+C_m\eta)^{h/m}}\,
 L^{-2} N^4 e_0^{1/m}.
\]
In particular under AC failure \(e_0\ge N^{-2\rho m}\) the bound is \(\gg_m L^{-2}N^{4-2\rho}\) for bounded plateau errors.

Proof: fix an exposure pattern and let \(I\) be the exposed roles with specific observed atoms. Drop the restrictions on unobserved roles. For one candidate root, their mixed signed convolution point mass is at most \(e_*^{(h-|I|)/(2m)}\) by Fourier Hölder (factors of modulus one for known signs, use Haar mass one for any leftover exponent). Sum over the at most \(L\) candidates, then over exposure patterns. This gives
\[
 \mathbb P(\text{true row})\le L\prod_j\left(\nu_j(\text{marked})+e_*^{1/(2m)}\right)
 \le L e_*^{h/(2m)}\prod_j(1+\sqrt{d_j}),
\]
since \(\|\nu_j\|_2\le E_m(\nu_j)^{1/(2m)}\) by Parseval and Jensen. Compare with \(N^2(1-\delta)e_0\). The rank of arbitrary ambient coefficient lifts is not assumed to be the physical rank: information sets for injective affine projections of one-hot lifts are only a corollary.

For genuine pairwise row-disjoint role palettes there is a complementary two-parameter pivot bound. Write \(\pi_i\) for the slope marginal of role \(i\) and \(\beta_i(r)\) for its largest conditional point atom on slope \(r\). For untouched slope \(t\), and any subset \(B_t\) of its true row, the signed repair law satisfies
\[
 D(B_t)\le
 \mathbb E_{\rm rows}\!\left[1_{\prod_i r_i^{\sigma_i}=t}
 \min\!\left\{\min_i\beta_i(r_i),\
 |B_t|\min_{i<j}\beta_i(r_i)\beta_j(r_j)\right\}\right].
\]
Indeed on the row equation one untouched point coordinate is forced by \(r_i-t\ne0\); with the output point fixed two roles have a nonzero determinant \(r_j-r_i\), and their values are forced together. This does not bound palettes concentrated on one atom in each source row.

### Why absolute common repair mass is insufficient

For fixed \(d>4/\rho\) and arbitrarily large fixed \(m\ge12d+O(1)\), put \(N=s^d+o(s^d)\). Take \(d\) disjoint lists of \(s\) distinct small primes \(O_d(s\log s)\); target slopes are all their \(d\)-fold products with one digit from each list. On slope \(r_{\mathbf p}\) take the \(N^2\) real rational points
\[
 \sum_j U_{j,p_j}+(x,r_{\mathbf p}x),\qquad 1\le x\le N^2,
\]
with generic rational base vectors \(U_{j,p}\) to avoid coordinate coincidences. Fill the remaining true rows with gadget rows and arbitrary generic points, maintaining distinct slopes and globally distinct coordinates as in the actual Slopes definition.

One can precompile \(K=\lfloor N^{\rho/4}\rfloor\) globally row-disjoint source palettes, with arbitrary independent palette assignments to any of \(m\) positive and \(m-1\) negative roles. For any ordered pair of assigned palettes precompile a fresh two-positive-slot module for each coding role and symbol: slopes \(\lambda p,\lambda^{-1}\), points \(U_{j,p}+V,-V\), so its true multiplicative/additive output is \((p,U_{j,p})\), independent of the two assigned palettes. Encode each base \(s\) digit of the \(x\) and \(r_{\mathbf p}x\) displacements by two fresh reciprocal slopes with points summing to the desired axis vector and product of slopes \(1\). At most \(2d+O(1)\) horizontal and \(3d+O(1)\) vertical digits suffice since \(r_{\mathbf p}\le (O_d(s\log s))^d\). Neutral pairs/triples with products one and vector sum zero fill unused positive and all negative slots; precompile them with fresh rows for every ordered two/three-palettes choice. The modules can use any positive rational scales away from finitely many coincidences, even for triples with fixed product, and each point can receive generic cancelling offsets. Thus there are \(O_m(sK+K^2)\) atoms per palette, \(o(N)\) rows total, independent of how the slots are assigned. All assigned positive words end at the same actual \(g\) for a prescribed target; all negative words end at \(0\) (group identity). Distinct source rows hold slot by slot. Uniform palette laws give each chosen signed word absolute mass at least \(N^{-2\rho m}\) for large \(N\).

Nevertheless the true target transversal meets AC: choose a common value \(x\) and a uniform target digit word. By unique prime factorization the product of slopes fixes the histograms in the \(d\) independent lists, so \(E_m\le(m!)^d s^{-dm}=N^{-m+o(1)}\). For any one of these small palettes with law \(\nu\) supported on at most \(N^{\rho+o(1)}\) atoms, \(E_m(\nu)\ge|\operatorname{supp}\nu|^{-m}\). The mixed signed stationarity average against the successful transversal is at most \(E_m(\theta)^{1/(2m)}E_m(\nu)^{1-1/(2m)}\) by Hölder. Therefore some untouched actual root has relative repair probability \(D_g(\nu)/E_m(\nu)\le N^{-(1-\rho)/2+o(1)}\). The universal tiny palettes and absolute coefficients cannot substitute for the relative near-optimizer hypotheses.

## Unrelated role transport with a sharp mixed-moment threshold

Fix an anchored spectral weight \(W=\prod|\widehat\nu|^2\) for \(m-k\) paired roles and a common filler \(f\), and \(D=\int W|f|^{2k}\). Suppose the true first-insertion stationarity bounds are \(\gamma_j=D^{-1}\operatorname{Re}\int W\bar f |f|^{2k-2}\widehat\theta_j>0\). Let \(s_j=D^{-1}\int W|f|^{2k-2}|\widehat\theta_j|^2\). On the probability space \(d\mathbb P=W|f|^{2k}/D\) put \(V_j=\widehat\theta_j/f\) on the support of \(f\). Then \(\mathbb E|V_j|\ge\gamma_j,\ \mathbb E|V_j|^2\le s_j\). For \(0<t_j<\gamma_j\) Cauchy gives \(\mathbb P(|V_j|>t_j)\ge(\gamma_j-t_j)^2/s_j\). Consequently the fully independent mixed energy satisfies
\[
 \frac{\int W\prod|\widehat\theta_j|^2}{D}
 \ge \left(\prod t_j^2\right)\left[1-\sum_j
 \left(1-\frac{(\gamma_j-t_j)^2}{s_j}\right)\right]_+ .
\]
This is positive when \(\sum_j(1-\gamma_j^2/s_j)<1\), without uniform full-energy bounds on the unrelated true laws. For balanced exact first-insertion means \(\gamma_j\ge1\) it allows \(s_j<k/(k-1)\) for all roles. At zero sets only discarded nonnegative contributions are lost. At the abstract boundary choose indicators on sets of measures \(\gamma_j^2/s_j\) with empty common intersection; this proves sharpness from just these moment data.

There is also a sharp example with an **exact** optimizer on a real torsion-free label support that embeds as a true Slopes transversal. Use \(k=m\) marker coordinates and a private \(d\)-cube coordinate group in each of \(k\) blocks. Labels have marker \(e_j\) for their block and one \(v\in\{0,1\}^d\) there. Permuting blocks and flipping a private bit by \(v_\ell\mapsto \mathrm{marker}_j-v_\ell\) are integer linear automorphisms, so the uniform law \(\mu\) is an exact optimizer by group averaging and convexity. For occupancy counts \(n_j\) a term of squared terminal mass equals the squared occupancy probability times \((\prod_j c_{n_j})^d\), where \(c_a=4^{-a}\binom{2a}a,\ c_0=1\). For positive \(a,b\), \(c_a c_b<c_{a+b}\) (independent signed binomial differences can cancel without each being zero). Hence the mixed-block terminals contribute only \(O_m(\lambda^d)\) of the optimized energy, for a fixed \(\lambda<1\). Condition \(\theta_j\) off block \(j\). First means have \(\gamma_j=1\) by symmetry and \(\frac1k\sum\theta_j=\mu\); prefixing one \(\theta_j\) multiplies the other pure-block terminal masses by \(k/(k-1)\) and vanishes on its own. Therefore \(s_j=k/(k-1)+O_m(\lambda^d)\), while the all-independent law has no pure terminal and energy \(O_m(\lambda^d)\) times the optimum. Embed the free abelian group via one prime per coordinate and generic rational additive forms; choose one true point on each distinct row and pad. Optimization need not survive the padding.

A distinct fixture gives a genuine **full-input** obstruction to unrestricted substitutions. For fixed \(m\ge4\), \(N=mn\), use \(m\) blocks of \(n\) slopes. Internally take slope \(t=1,\ldots,n\), \(Q=N^2\) points \(x=(t-1)Q+j,\ y=(t-1)nQ+tj,\ 1\le j\le Q\); both coordinates individually distinct. In block \(i\) rescale \((x,y,r)\mapsto(B^i x,B^i p_i y,p_i r)\) with distinct primes \(p_i>n\), and \(B\) large enough for no carrying and global coordinate separation. On a single block the support of the \(m\)-terminal has size \(O_m(n^{m+7})\) (sum-coordinate ranges \(O_m(n^3),O_m(n^4)\), slope product at most \(n^m\) before scaling), so every global law has energy \(\gg_m n^{-(m+7)}\) from a block of weight at least \(1/m\). The independent uniform laws on distinct blocks give an injective \(x\)-terminal by positional digits and energy \((nQ)^{-m}=o(n^{-(m+7)})\). Thus a general mixed-substitution lower bound from ordinary iid optimization alone fails even on the full true Slopes input.
