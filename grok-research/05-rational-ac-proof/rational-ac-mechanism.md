# Slopes collisions on the mixed group

**Status.** Shifts-(AC) is taken from Round XXVII as an external theorem and is not reproved. The new statements are about Slopes. They do not use Qiu's Estimates I or II. They also do not use truncated Vojta or Goel's fiber decomposition: the positive bounds below are elementary. Full rational Slopes-(AC), and therefore a new deduction of the integer Erdős–Szemerédi theorem, stays open for arbitrary intercepts at very large moments.

The collision test is the one in `proofs/affine-collision-test.md` on `research/astra-breakthrough` at `1797456148919e17e7836134fda51b8727096a0b`. Throughout, \(\rho=1/300000\). The Slopes label of a point \((x,rx+t_r)\) on a positive rational slope \(r\) is the group element

\[
(x,\ rx+t_r,\ r)\in G_1=(\mathbb Q,+)\times(\mathbb Q,+)\times(\mathbb Q_{>0},\times).
\]

An \(m\)-fold collision is equality of two products of \(m\) labels. Write \(E_m(\nu)=\|\nu^{*m}\|_2^2\) for a law \(\nu\), and \(U_S\) for the uniform law on a finite nonempty set \(S\). The Slopes clause of (AC) asks: for each fixed integer \(m\ge1\), and then for all sufficiently large \(N\), every admissible \(N\)-line configuration admits some law, possibly supported on a subfamily, with \(E_m<N^{-2\rho m}\).

Round XXVII already shows that a hypothetical failure of every such law forces strong restrictions on the slope palette (additive Sidon moments, rarity of projected gaps, and a ban on universal rational torus lifts that see the point coordinates). This note does not remove those restrictions by quoting them. It builds the collision bound directly.

## Labels used below

- **BORROWED** means the statement is used as an external theorem, with the hypotheses named, and is not proved in this note.
- **PROVEN INDEPENDENTLY** means the proof in this note is self-contained.
- **REMAINING RESTRICTIONS & QUANTIFIERS** records the exact order of quantifiers.
- **REFUTED** means a natural strengthening is false, with a counterexample.
- **OPEN** means the gap left after the proved statements.

---

## 1. Borrowed context, not used as a Slopes black box

**BORROWED.** Round XXVII, `proofs/dot-round-27-shifts-weighted-physical-restriction.md` at `origin/research/sum-product-investigation` commit `5bcaebec638311619b5f84b8d6dc84e74f51c677`, proves full weighted Shifts. The only external arithmetic input named there is the rank-free weighted restriction

\[
\Lambda_{2m}(S)\ll_{k,m,\varepsilon}|S|^\varepsilon
\]

for the nondegenerate rational points of a fixed-arity unit equation \(\sum_{i=1}^k x_i=1\). That restriction is deduced there from degree-one truncated Vojta and the rank-free stopping form of Goel, Corollary 4.5, Lemmas 5.2–5.3, and §5.4 Steps 1–5, together with an elementary rare-prime tree and variable drop written in that note. Under those hypotheses, every Shifts configuration satisfies

\[
E_m(U)\le N^{-1-2m+o(1)}
\]

for each fixed \(m\) and \(B\), with no height or rank restriction. This is stronger than the existential Shifts clause of (AC).

**BORROWED, as a no-go rather than an input.** The same commit's `proofs/dot-round-27-slopes-mixed-character-obstruction.md` shows that a rational map

\[
(\mathbb G_a^2\times\mathbb G_m)^L\dashrightarrow\mathbb G_m
\]

which preserves every generic \(m:m\) collision, for \(m\ge2\), is a monomial in the slope coordinates alone. A universal transcription of the Shifts walk, which needs the normalized endpoints to survive as torus coordinates, cannot see the Slopes abscissae. The theorems below do not try to build such a universal rational lift. They use \(p\)-adic separation of a coordinate that the group law already sums, or ordinary linear algebra on the two additive coordinates.

**Not used.** Qiu's Estimates I and II, the toric pattern-count theorem, and the projected-gap theorem are not inputs to Sections 2–5. Section 6 says what those Round XXVII restrictions still do not supply.

---

## 2. Multiplicative energy of a geometric palette

**PROVEN INDEPENDENTLY.** Let \(A\subset\mathbb Z\) be finite, \(|A|=N\ge1\), and let \(m\ge1\). The uniform law on \(A\) satisfies

\[
E_m^+(U_A)\le\frac1N.
\]

Indeed, for each integer \(s\) let \(r(s)\) be the number of ordered \(m\)-tuples from \(A\) with sum \(s\). Fixing the first \(m-1\) entries determines at most one value of the last entry, so \(r(s)\le N^{m-1}\). Therefore

\[
\sum_s r(s)^2\le N^{m-1}\sum_s r(s)=N^{2m-1},
\]

and dividing by \(N^{2m}\) gives the claim.

**PROVEN INDEPENDENTLY.** Let \(\sigma\in\mathbb Q_{>0}\setminus\{1\}\) and let \(R=\{\,r_*\sigma^j:j\in A\,\}\) for some \(r_*>0\) and the same \(A\). Then \(E_m^\times(U_R)\le1/N\). Equality of products is equality of exponent sums, and \(j\mapsto\sigma^j\) is injective.

**REMAINING RESTRICTIONS & QUANTIFIERS.** The bound is for the uniform law on the whole palette. It is sharp in \(N\) up to a constant: an arithmetic progression of exponents has \(m\)-fold sumset of size \(O_m(N)\), so the energy is \(\gg_m 1/N\). No claim is made for an arbitrary subset of \(\mathbb Q_{>0}\).

---

## 3. Two-coordinate minor bound

Let each slope \(r\in R\), \(|R|=N\), carry a line with exactly \(L\ge1\) labels, and write \(\mu_r\) for the uniform law on that line. Let \(\mu=N^{-1}\sum_r\mu_r\), the uniform law on all \(NL\) labels.

**PROVEN INDEPENDENTLY.**

\[
E_m(\mu)\le \frac{E_m^\times(U_R)}{L^2}+\frac{N^{1-2m}}{L}.
\tag{M}
\]

In the admissible Slopes configuration one has \(L=N^2\), so

\[
E_m(\mu)\le N^{-4}E_m^\times(U_R)+N^{-2m-1}.
\]

**Proof.** Expanding the convolution gives

\[
E_m(\mu)=N^{-2m}\sum_{\rho,\rho'\in R^m}I(\rho,\rho'),
\]

where \(I(\rho,\rho')\) is the probability that independent uniform points on the \(2m\) named lines have equal abscissa sums and equal ordinate sums. The slope product is constant on each pair \((\rho,\rho')\). If the products differ, then \(I=0\).

If all \(2m\) names equal a single \(r\), the ordinate relation \(y=rx+t_r\) makes the two additive equations equivalent, so only the abscissa sums matter. For each sum \(s\), at most \(L^{m-1}\) ordered \(m\)-tuples from the line realize \(s\), since the first \(m-1\) points determine at most one last point. Writing \(r(s)\) for that count,
\[
\sum_s r(s)^2\le L^{m-1}\sum_s r(s)=L^{2m-1}.
\]
Thus \(I\le L^{-1}\). There are \(N\) constant pairs \((\rho,\rho')\). Their contribution is at most \(N^{-2m}\cdot N\cdot L^{-1}\).

Now suppose at least two distinct slopes occur in the pair of words. The linear forms

\[
f=\sum_{i=1}^m x_i-\sum_{k=1}^m x'_k,\qquad
g=\sum_{i=1}^m r_i x_i-\sum_{k=1}^m r'_k x'_k
\]

are linearly independent. A \(2\times2\) minor on two positions with slopes \(r\neq s\) equals \(\pm(r-s)\). Both positions may lie on the left word, or one on each word; the sign pattern contributes only the global sign. The ordinate equations differ from \(f\) and \(g\) by a constant depending on the named slopes and intercepts, not on the chosen points. Fix any \(2m-2\) positions. The remaining \(2\times2\) affine system has at most one solution. Hence at most \(L^{2m-2}\) point tuples collide, and \(I\le L^{-2}\).

The number of ordered pairs of slope words with equal products is \(N^{2m}E_m^\times(U_R)\). Multiplying by \(L^{-2}\) and by \(N^{-2m}\) bounds every equal-product contribution, including the monochromatic pairs already estimated. Adding the two estimates yields (M). The monochromatic pairs are covered twice; that only enlarges the upper bound.

**REMAINING RESTRICTIONS & QUANTIFIERS.** The lines in a single word are sampled independently, so two positions with the same slope may carry different points. The bound uses no hypothesis on heights, intercepts, or the multiplicative rank of \(R\). It is an upper bound for one explicit law, the uniform law on every label.

**Corollary, proved from the two preceding statements.** If \(R\) lies in a single geometric progression and \(L=N^2\), then

\[
E_m(\mu)\le N^{-5}+N^{-2m-1}.
\]

For each fixed integer \(m\) with \(2\rho m<5\), that is \(m\le749999\), one has \(E_m(\mu)<N^{-2\rho m}\) for all sufficiently large \(N\). Thus every geometric Slopes configuration, with arbitrary intercepts and arbitrary point banks, satisfies the Slopes clause of (AC) at every such moment, by the uniform law.

**Why the cutoff is sharp for this method.** A geometric palette has \(E_m^\times\gg_m N^{-1}\). The saving \(L^{-2}=N^{-4}\) is exactly the two additive equations. The product \(N^{-5}\) does not improve when \(m\) grows. Once \(2\rho m>5\), \(N^{-5}\) is larger than \(N^{-2\rho m}\) for large \(N\). The cube reduction in `proofs/affine-collision-test.md` demands arbitrarily large fixed moments, far beyond this cutoff, so the corollary does not by itself feed that reduction.

The finite checks compare (M) with exact energies for every labelled configuration in `scripts/verify_slopes_mechanism.py` with \(N\le4\), \(L\le3\), and \(m\le2\), including nonzero intercepts, and they check \(E_m^\times\le1/N\) on geometric exponent sets.

---

## 4. A separated coordinate is a Sidon coordinate

**PROVEN INDEPENDENTLY.** Fix a prime \(p\) and an integer \(m\ge1\). Set

\[
\Delta=\lfloor\log_p m\rfloor+1,
\]

with the convention \(\lfloor\log_p 1\rfloor=0\). Let \(S\) be a set of \(K\ge1\) labels on distinct slopes, and suppose either every abscissa is nonzero and the abscissa valuations \(v_p(x)\) differ by at least \(\Delta\), or the same holds for the ordinates. Then the uniform law on \(S\) satisfies

\[
E_m(U_S)\le m!\,K^{-m}.
\]

Only permutation collisions occur.

**Proof.** It is enough to treat abscissae; ordinates are identical. Let the abscissae be \(x_1,\ldots,x_K\). A multiplicity vector is an element of \(\{0,\ldots,m\}^K\) with coordinate sum \(m\). If two such vectors \(n,n'\) produce the same abscissa sum, their difference \(d=n-n'\) satisfies \(\sum d_j x_j=0\), each \(|d_j|\le m\), and \(d\neq0\). Among the indices with \(d_j\neq0\), choose \(j_*\) minimizing \(v_p(d_j x_j)\). Then \(v_p(d_{j_*})\le\lfloor\log_p m\rfloor=\Delta-1\), so

\[
v_p(d_{j_*}x_{j_*})\le\Delta-1+v_p(x_{j_*}).
\]

Every other nonzero term has \(v_p(x_j)\ge v_p(x_{j_*})+\Delta\), hence valuation at least \(v_p(x_{j_*})+\Delta\). That is strictly larger than the \(j_*\) term. A sum with a unique lowest term is nonzero. Different multiplicity vectors therefore have different abscissa sums, and the group products differ. For any fixed ordered \(m\)-tuple there are at most \(m!\) ordered tuples with the same multiset, so the collision probability is at most \(m!/K^m\).

Signs are irrelevant: \(v_p(-1)=0\). The zero rational is excluded because it has no valuation.

**REMAINING RESTRICTIONS & QUANTIFIERS.** The lemma does not produce the separated set. It converts separation into an energy bound. If \(K\ge2m\,N^{2\rho}\), then \(m!/K^m<N^{-2\rho m}\) for large \(N\), since \((m!)^{1/m}\le m\). A multiplicative Sidon subpalette of that size, with one arbitrary point on each selected line, gives the same bound for a different reason: equal slope products already determine the multiset of lines, hence the labels. That Sidon lift is also elementary and is checked on four prime slopes.

---

## 5. Zero intercepts on a geometric palette, at every moment

**PROVEN INDEPENDENTLY.** Let \(\sigma=u p^\kappa\) with \(p\) prime, \(\kappa\ge1\), and \(u\in\mathbb Q^\times\) a \(p\)-unit. Let \(J\subset\mathbb Z\) have \(N\) elements and set \(r_j=r_*\sigma^j\). Suppose the intercept on every selected line is \(0\), and every line has at least one nonzero abscissa. Then for every \(m\ge1\) there is a subfamily of

\[
K\ge\sqrt{|J_q|}
\]

lines, one nonzero point on each, whose uniform law satisfies \(E_m\le m!\,K^{-m}\). Here \(q=\lceil 3\Delta/\kappa\rceil\) and \(J_q\) is a largest residue class of \(J\) modulo \(q\), so \(|J_q|\ge N/q\) and therefore \(K^2\ge N/q\).

In particular, for each fixed \(m\), this energy is \(<N^{-2\rho m}\) for all large \(N\). Every zero-intercept geometric Slopes configuration satisfies the Slopes clause at every fixed moment.

**Proof.** The constant factor \(r_*\) multiplies every ordinate by the same positive rational and shifts every ordinate valuation by the same integer. Neither operation changes valuation gaps or the injectivity of sums. The unit \(u^j\) does not change \(v_p\). Thus one may compute valuations as if \(\sigma=p^\kappa\) and \(r_*=1\), while the actual ordinate is still \(y=r_*\sigma^j x\).

By hypothesis every index has a nonzero abscissa. On each index \(j\) choose any such abscissa \(x_j\). Set

\[
\lambda_j=v_p(x_j),\qquad \eta_j=v_p(y_j)=\kappa j+\lambda_j.
\]

Let \(S\) be a maximal subset of these indices whose \(\lambda\)-marks differ by at least \(\Delta\). Greedy selection in increasing mark order is maximal: an unselected index at distance \(\ge\Delta\) from every selected mark would have been eligible when it was visited. Consequently every index of the class lies at distance at most \(\Delta-1\) from some selected mark. Grouping each index with one such host covers the class. If \(C\) is a largest group, the groups may overlap, and the sum of their sizes is still at least \(|J_q|\), so \(|S|\,|C|\ge|J_q|\).

If \(|S|\ge|C|\), keep the lines in \(S\). Their abscissa valuations differ by at least \(\Delta\), so Section 4 applies to the abscissae.

If \(|C|>|S|\), keep the lines in \(C\). Any two of their abscissa valuations differ by at most \(2(\Delta-1)\), and any two indices differ by at least \(q\). Hence their ordinate valuations satisfy

\begin{align*}
|\eta_j-\eta_k|
&\ge\kappa|j-k|-|\lambda_j-\lambda_k|\\
&\ge\kappa q-2(\Delta-1).
\end{align*}

The spacing was chosen so that \(\kappa q\ge3\Delta\), and therefore the right-hand side is at least \(\Delta+2\). Section 4 applies to the ordinates.

In both branches the retained set \(K\) satisfies \(K^2\ge|J_q|\). Section 4 gives the energy bound.

For the comparison with \(N^{-2\rho m}\), note \(q\le 3\Delta/\kappa+1\) and \(\Delta\le\log_p m+1\). Then

\[
m!\,K^{-m}\le m!\Bigl(\frac qN\Bigr)^{m/2}.
\]

The elementary inequality \((m!)^{1/m}q^{1/2}<N^{1/2-2\rho}\) holds for all large \(N\), because \(1/2>2\rho\). Raising both sides to the \(m\)-th power finishes the argument.

**REMAINING RESTRICTIONS & QUANTIFIERS.**

- Intercepts are identically zero. The identity \(v_p(y_j)=\kappa j+v_p(x_j)\) is false when a nonzero intercept moves the ordinate.
- The palette lies in a single geometric progression.
- \(m\) is fixed first. Then \(N\) is large. The implied threshold depends on \(m\), \(p\), and \(\kappa\).
- The law depends on the configuration: it is the uniform law on the selected subfamily.
- No height bound is required. Valuations of arbitrary nonzero rationals are admissible, including negative abscissae and negative indices.

The script checks the selection rule on unit abscissae, on \(x=\sigma^{-j}\), on random bounded powers, on a non-interval index set, and on \(\sigma=12=3\cdot2^2\) with negative indices. For each selected family with at most six lines and \(m\le4\), it enumerates every multiplicity vector and checks injectivity.

---

## 6. What was refuted, and what stays open

**REFUTED.** On a geometric palette, an arbitrary one-point section need not meet (AC) at large moments. For \(r_j=2^j\), \(x_j=j\), and \(t_j=j-j\cdot2^j\), the label is \((j,j,2^j)\). Every group product is determined by the sum of the indices. The uniform energy equals the additive energy of \(\{1,\ldots,N\}\) and is at least \(1/(m(N-1)+1)\). Once \(2\rho m>1\), this is larger than \(N^{-2\rho m}\) for large \(N\). The same lower bound holds for every law supported on this particular section, because the image of every \(m\)-fold product has size at most \(m(N-1)+1\). The script checks the exact identity for \(N\le8\) and \(m\le4\).

This section uses only one of the \(N^2\) available points on each line. It does not violate the configuration rules, and it does not by itself kill every law on a completed \(N^2\)-point bank.

**REFUTED as a sufficient repair without a theorem.** Replacing the section by \(x_j=j+1\), still with the same intercepts, gives \(y_j=2^j+j\). On a \(q\)-spaced index set with \(q=\lfloor\log_2(mN)\rfloor+2\) and at most six lines, the script checks that every multiplicity vector of weight \(m=3\) has a distinct group image. That is a finite illustration that a different point on the same lines can restore separation. It is not a proof for an arbitrary point bank.

**REFUTED.** The uniform law on the one-point section \((j,j,2^j)\) does not become \(N^{-cm}\) as \(m\) grows. For \(N=7\) the exact energies at \(m=2\) and \(m=3\) are both \(>1/(4N)\), and their ratio is larger than \(1/N\).

**OPEN.** Arbitrary intercepts on a geometric palette, at moments \(m\ge750000\). Section 3 gives the uniform law the bound \(N^{-5}+N^{-2m-1}\), which loses to \(N^{-2\rho m}\) exactly when \(2\rho m>5\). Section 5 removes the moment restriction only when every intercept vanishes. The missing statement is an analogue of Section 5 for \(y=rx+t_r\) with \(t_r\) arbitrary: a selection, among the \(N^2\) points on each line, of a subfamily whose abscissae or ordinates are valuation-separated, or whose joint \((\sum x,\sum y,\prod r)\) images are permutation-only, at size \(N^{\delta}\) for some \(\delta>2\rho\).

**OPEN.** Palettes that are not geometric. Section 4 applies as soon as a separated coordinate subfamily of size \(\gg m N^{2\rho}\) exists, and the Sidon lift applies to a multiplicative \(B_m\) subpalette of that size. No argument in this note produces either subfamily from an arbitrary rational configuration. Round XXVII's toric count and projected-gap theorem restrict a hypothetical all-law failure, but this note does not extract from that failure a bounded-format high-rank determinant packet, a rich projected word gap, or an economical cofactor menu. Those three extractions remain the obstructions named in `proofs/dot-round-27-status.md`.

**OPEN.** Full Slopes-(AC), the conjunction of Slopes-(AC) with the borrowed Shifts theorem, and any new deduction of the integer sum-product theorem through the graph reduction. The reduction requires the Slopes clause for arbitrarily large fixed \(m\), on every admissible configuration, including nonzero intercepts.

---

## 7. Consequences that are actually proved

**PROVEN INDEPENDENTLY, from Sections 2 and 3.** Every geometric Slopes configuration obeys the Slopes clause of (AC) for each fixed \(m\le749999\), by the uniform law on all labels, for all large \(N\).

**PROVEN INDEPENDENTLY, from Sections 4 and 5.** Every zero-intercept geometric Slopes configuration obeys the Slopes clause for every fixed \(m\), by an explicit subfamily law, for all large \(N\).

**BORROWED.** Every Shifts configuration obeys the Shifts clause for every fixed \(m\) and \(B\), in the sense and under the hypotheses of Round XXVII.

No combination of these three statements is the full rational affine-collision conjecture, and none of them is offered as an Erdős–Szemerédi theorem.
