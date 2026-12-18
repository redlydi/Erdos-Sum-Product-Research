# Slopes collisions from the hypercube, and the walls around it

**Status.** Full rational Slopes-(AC) is open, and so is any new deduction of the integer Erdős–Szemerédi theorem. Shifts-(AC) is not reproved and is not used. The new statements are an exact collision formula for the small-primes hypercube, an explicit moment through which the uniform law on that palette meets the Slopes clause, a matching high-energy one-point section, and two obstructions: coordinate subcubes never meet the pivot-tree hypothesis, and neither Szemerédi–Trotter nor a sumset bound inside a polynomial box in \(\mathbb Q^2\) removes the remaining moments.

The collision test is the one in `proofs/affine-collision-test.md` on this branch. Throughout, \(\rho=1/300000\). A Slopes configuration is \(N\) distinct positive rational slopes, each with an intercept and exactly \(N^2\) points of the line, all abscissae distinct and all ordinates distinct. The label of a point \((x,rx+t_r)\) is \((x,rx+t_r,r)\) in
\[
(\mathbb Q,+)\times(\mathbb Q,+)\times(\mathbb Q_{>0},\times).
\]
Write \(E_m(\nu)=\|\nu^{*m}\|_2^2\). The Slopes clause asks: for each fixed integer \(m\ge 2\), and then for all sufficiently large \(N\), every such configuration admits a law, possibly supported on a subfamily, with \(E_m<N^{-2\rho m}\).

The small-primes hypercube of dimension \(d\) is
\[
R_d=\Bigl\{\prod_{i=1}^d p_i^{\varepsilon_i}:\varepsilon\in\{0,1\}^d\Bigr\},
\]
with \(p_1,\ldots,p_d\) the first \(d\) primes and \(|R_d|=2^d\).

## Labels

- **BORROWED** means an external theorem is used as a black box, with the hypothesis named.
- **PROVEN INDEPENDENTLY** means the argument in this note is self-contained.
- **REMAINING RESTRICTIONS & QUANTIFIERS** records the order of quantifiers and the hypotheses that cannot be dropped.
- **REFUTED** means a stated strengthening is false, with a counterexample or a strict numerical obstruction.
- **OPEN** means the gap left after the proved statements.

Commit hashes below are the revisions read for this note. The files they point to are not all on this branch.

---

## 1. Borrowed context

**BORROWED.** The weighted Shifts theorem is the one recorded in `proofs/dot-round-27-shifts-weighted-physical-restriction.md` at commit `2045eb47`. This note does not call it.

**BORROWED.** For an arbitrary rational Slopes configuration, the uniform law on all labels satisfies
\[
E_m\le N^{-5}+N^{-1-2m}\qquad(m\ge 2).
\]
This is the splitting in `proofs/dot-ac-weighted-trees-one-sided-obstruction.md` at `2045eb47`, and again in `grok-research/05-rational-ac-proof/rational-ac-mechanism.md` §3 at `a7069ff`. The product of two uniform \(m\)-tuples of slopes agrees with probability at most \(1/N\), and two distinct slopes make the two additive equations a nonsingular \(2\times 2\) system. Consequently every rational Slopes configuration satisfies the Slopes clause for each fixed integer \(m\le 749999\), once \(N\) is large. The boundary is exact for this estimate: \(2\rho\cdot 750000=5\), while \(2\rho\cdot 749999<5\). At \(m=750000\) the displayed upper bound is strictly larger than \(N^{-5}=N^{-2\rho m}\). The cutoff \(m<600000\) is the same argument with only the factor \(N^{-4}\), since \(2\rho\cdot 600000=4\). Both arithmetic checks are in the script. This note uses the fifth-power form as stated and does not treat it as a new theorem.

**BORROWED.** In the Slopes section of `proofs/dot-ac-unrestricted-growing-moment-savings.md` at `2045eb47`, a palette of \(M\) slopes in a multiplicative coset of rank \(r\) has the following estimate. After at most \(2r\) pivot-prime splits, the uniform difference law at moment \(h\) has energy at most \([(2h-1)^{2r}/M]^h\), and the point-label optimum at that moment is at most the square root of this quantity. At \(h=m\) the square root is smaller than \(N^{-2\rho m}\) precisely when
\[
(2m-1)^{2r}<M\,N^{-4\rho}.
\tag{R}
\]
Indeed \([(2m-1)^{2r}/M]^{m/2}<N^{-2\rho m}\) rearranges, for positive bases, to \((2m-1)^{2r}/M<N^{-4\rho}\). For \(M=N\) this is the rank bound
\[
r\le\frac{1-4\rho}{2\log(2m-1)}\log N,
\]
with the same base in both logarithms. The martingale estimate itself is not reproved here. Section 5 only shows that coordinate subcubes never satisfy (R).

**BORROWED.** `proofs/dot-ac-slopes-local-progression-theorem.md` at `2045eb47` gives the Slopes clause at every fixed moment when all \(N\) lines have \(N^2\)-term first-coordinate progressions, and more generally for line-dependent generalized progressions of fixed rank and polynomial index length under the exponent condition stated in that note. Configurations whose abscissae are long progressions are not the remaining case. The same note records that large additive energy does not produce a long progression: a lacunary binary encoding has many additive relations and no three-term progression.

**BORROWED, as a constraint on method.** Diophantine estimates aimed at the heights of the abscissae do not remove the rational problem. The arguments below act on the slope alphabet.

---

## 2. Exact energy of the hypercube

**PROVEN INDEPENDENTLY.** Let \(N=2^d\) and let the slope set be \(R_d\). On any configuration in which every line carries the same number \(L=N^2\) of points,
\[
E_m\le N^{-4}\Bigl(\frac{\binom{2m}{m}}{4^m}\Bigr)^d+N^{-1-2m}
\tag{H}
\]
for the uniform law on all labels and every integer \(m\ge 2\). The slope factor is exactly the collision probability of two independent uniform \(m\)-tuples of cube vectors under addition in \(\mathbb Z^d\).

**Proof.** A uniform label has uniform slope, because every line has the same number of points. The bits of a uniform element of \(\{0,1\}^d\) are independent fair Bernoulli coordinates, so the coordinate sums of an \(m\)-tuple are independent binomial random variables. Two such tuples have the same vector sum with probability
\[
\Bigl(\sum_{k=0}^m\binom{m}{k}^2\Big/4^m\Bigr)^d.
\]
The sum equals \(\binom{2m}{m}\): choosing \(m\) elements from two labeled blocks of size \(m\) is the same as choosing \(k\) from the first block and \(m-k\) from the second, and \(\binom{m}{m-k}=\binom{m}{k}\). Call the resulting probability \(E_m^\times\).

Write a collision as equal slope-products together with equal additive coordinates. If the \(2m\) slopes are not all equal, two positions carry different slopes \(r\neq s\). Treat their abscissae as unknowns and the other abscissae as already revealed. If the two positions lie on the same side of the collision, the coefficient matrix is \(\begin{pmatrix}1&1\\ r&s\end{pmatrix}\). If they lie on opposite sides, it is \(\begin{pmatrix}1&-1\\ r&-s\end{pmatrix}\). In both cases the determinant is \(\pm(s-r)\neq 0\). At most one pair of abscissae works, so the conditional probability is at most \(L^{-2}=N^{-4}\). The probability of equal products is \(E_m^\times\), and using it as an upper bound for the non-monochrome product event only enlarges the estimate. The non-monochrome contribution is at most \(N^{-4}E_m^\times\).

If all \(2m\) slopes equal a single value, the two ordinate sums are the same affine function of the two abscissa sums, because every point on that line shares the intercept. Only one additive constraint remains, with conditional probability at most \(L^{-1}=N^{-2}\). The monochrome event has probability \(N\cdot N^{-2m}=N^{1-2m}\). Its contribution is at most \(N^{-1-2m}\). Adding the two contributions gives (H).

**REMAINING RESTRICTIONS & QUANTIFIERS.** The identity for \(E_m^\times\) uses the full cube, not an arbitrary subset. The factor \(N^{-4}\) uses exactly \(N^2\) points on each line. Intercepts cancel once the slopes are known and play no further role. The script checks \(E_m^\times\) by convolution against the binomial formula for \(d=3\) and \(m\le 4\), and checks the same splitting shape on a two-line configuration with two points on each line.

---

## 3. An explicit moment up to which the hypercube satisfies the Slopes clause

**PROVEN INDEPENDENTLY.** For every integer \(m\) with \(2\le m\le 2304052\), and then for every sufficiently large \(d\), every Slopes configuration whose slope set is \(R_d\) satisfies the Slopes clause, by the uniform law.

The same holds, for all large \(N\), when the slope set merely contains some coordinate subcube of dimension \(\lfloor\log_2 N\rfloor\). Restrict the uniform law to the lines of that subcube.

On this one palette the exponent is stronger than the shape-free fifth power. Write \(\beta(m)=-\log_2\bigl(\binom{2m}{m}/4^m\bigr)\) for the one-dimensional exponent, so that \(E_m^\times=N^{-\beta(m)}\). For \(m>1\) the bound proved next gives \(\beta(m)>\frac12\log_2(3m+1)\ge\frac12\log_2 7>1\), since \(7>4\). Thus (H) is \(O(N^{-4-\beta(m)})\), which is \(o(N^{-5})\). The range \(750000\le m\le 2304052\) lies past the moment where \(N^{-5}\) stops beating \(N^{-2\rho m}\).

**Proof of the binomial bound.** For every integer \(m\ge 1\),
\[
\binom{2m}{m}\le\frac{4^m}{\sqrt{3m+1}},
\]
with equality at \(m=1\) and a strict inequality for every larger \(m\). The ratio of consecutive central binomials is
\[
\binom{2m+2}{m+1}=\binom{2m}{m}\cdot\frac{2(2m+1)}{m+1}.
\]
The inductive step, starting from the inequality at \(m\) and aiming at \(m+1\), rearranges to
\[
(2m+1)\sqrt{3m+4}\le 2(m+1)\sqrt{3m+1}.
\]
Both sides are positive. Squaring produces the polynomial comparison
\[
4(m+1)^2(3m+1)-(2m+1)^2(3m+4)=m.
\]
The two products expand as
\[
(4m^2+8m+4)(3m+1)=12m^3+28m^2+20m+4,
\]
\[
(4m^2+4m+1)(3m+4)=12m^3+28m^2+19m+4.
\]
Their difference is \(m\). The script expands the same polynomials as coefficient vectors and checks the numerical gap on \(1\le m\le 200\). The gap \(m\) is nonnegative, and it is positive for \(m\ge 1\), so the squared inequality is strict at every inductive step. Equality holds at \(m=1\) and fails afterwards.

Therefore \(\beta(m)\ge\frac12\log_2(3m+1)\), strictly for \(m>1\). Display (H) is at most \(N^{-4-\beta(m)}+N^{-1-2m}\).

For \(2\le m\le 600000\) one has \(2\rho m\le 4\). Since \(\beta(m)>0\), the exponent \(4+\beta(m)\) is strictly larger than \(2\rho m\), and the monochrome term \(N^{-1-2m}\) is of strictly smaller order. For large \(N\) the sum is \(<N^{-2\rho m}\).

For \(600000<m\le 2304052\) it is enough to know
\[
4+\frac12\log_2(3m+1)>\frac{m}{150000}=2\rho m,
\]
because the true exponent \(4+\beta(m)\) is larger still. This rearranges to
\[
3m+1>2^{m/75000-8}.
\]
Raising both sides to the \(75000\)-th power, and using that \(3m+1\) is odd and therefore not a power of two, this is the integer comparison
\[
(3m+1)^{75000}>2^{m-600000}.
\]
The script compares the bit length of the left side with the exponent on the right and records that the inequality holds at \(m=2304052\) and fails at \(m=2304053\). Thus for every such \(m\) there is a fixed \(\delta(m)>0\) with
\[
N^{-4-\beta(m)}\le N^{-2\rho m-\delta(m)}.
\]
The monochrome term does not cancel the gap. For large \(N\) the sum is \(<N^{-2\rho m}\).

For a general large \(N\), let \(d=\lfloor\log_2 N\rfloor\) and let \(M=2^d>N/2\). The uniform law on a coordinate subcube of dimension \(d\), each line still carrying \(N^2\) points, has slope-collision probability \(M^{-\beta(m)}\). The main term is at most
\[
N^{-4}M^{-\beta(m)}<2^{\beta(m)}N^{-4-\beta(m)}.
\]
The factor \(2^{\beta(m)}\) depends only on the already fixed \(m\). The monochrome contribution is at most
\[
M^{1-2m}N^{-2}<(N/2)^{1-2m}N^{-2}=2^{2m-1}N^{-1-2m},
\]
which is \(o(N^{-2\rho m})\) because \(1+2m>2\rho m\). For large \(N\) the sum is again \(<N^{-2\rho m}\).

**REMAINING RESTRICTIONS & QUANTIFIERS.** The moment is fixed first and is at most \(2304052\). The integer \(N\) is then large, depending on \(m\). The slope set must be the full cube of dimension \(\log_2 N\), or must contain a coordinate subcube of dimension \(\lfloor\log_2 N\rfloor\). An arbitrary \(N\)-element subset of a larger cube is not covered. The even-weight subset of \(\{0,1\}^d\), for \(d\ge 2\), contains no coordinate edge, so the subcube reduction does not apply to it. Past moment \(749999\) such a subset falls back to the borrowed fifth-power bound, which no longer reaches.

The integer \(2304052\) is the last moment at which this elementary lower bound on \(\beta(m)\) exceeds \(2\rho m-4\). It is not a claim that the true binomial exponent fails at \(2304053\). The true exponent is slightly larger than \(\frac12\log_2(3m+1)\), and this note gives no separate certificate for it.

---

## 4. The affine section: every law on those \(N\) labels fails past an explicit moment

**PROVEN INDEPENDENTLY.** Choose integers \(a_i=2^i\) and \(b_i=3^i\). On the slope \(r(\varepsilon)=\prod p_i^{\varepsilon_i}\) put the single point
\[
x(\varepsilon)=\sum_i\varepsilon_i a_i,\qquad y(\varepsilon)=\sum_i\varepsilon_i b_i,
\]
and set \(t(\varepsilon)=y(\varepsilon)-r(\varepsilon)x(\varepsilon)\). The \(N=2^d\) abscissae are distinct and the \(N\) ordinates are distinct, because both sequences are base-\(2\) and base-\(3\) place-value systems. For every law \(\mu\) on these \(N\) labels and every integer \(m\ge 1\),
\[
E_m(\mu)\ge\Bigl(\frac{\binom{2m}{m}}{4^m}\Bigr)^d=N^{-\beta(m)}.
\]
For every integer \(m\ge 1702438\) and every large \(d\), this is at least \(N^{-2\rho m}\). No law supported on this transversal meets the numerical bound in the Slopes clause.

**Proof.** The group sum of an ordered \(m\)-tuple is determined by the count vector \(c\in\{0,\ldots,m\}^d\), where \(c_i\) is the number of selected vectors with \(i\)-th bit equal to \(1\). The abscissa sum is \(\sum_i c_i a_i\) and the ordinate sum is \(\sum_i c_i b_i\). The product of the slopes is \(\prod_i p_i^{c_i}\), which determines \(c\) by unique factorization. Different count vectors therefore give different group elements, and equal count vectors give the same group element. Collision of labels is exactly collision of count vectors. The script checks this equivalence on all ordered pairs of pairs for \(d=3\), and checks that the uniform group energy equals the binomial probability for \(m=2\) and \(m=3\).

It remains to minimize the count-vector energy over laws on the cube. Identify each label with its exponent vector in \(\{0,1\}^d\subset\mathbb Z^d\). On the dual torus \((\mathbb R/\mathbb Z)^d\),
\[
E_m(\mu)=\int|\widehat\mu|^{2m},
\]
because the characters separate integer sums. The integrand is convex in \(\mu\) for \(m\ge 1\): the Fourier transform is linear, and \(z\mapsto|z|^{2m}\) is convex on \(\mathbb C\). For each coordinate \(i\), the reflection \(\varepsilon_i\mapsto 1-\varepsilon_i\) replaces every count \(c_i\) by \(m-c_i\), on both \(m\)-tuples at once. Two tuples have equal counts if and only if their reflections do, so every reflection preserves collision probability. These \(2^d\) reflections are the translations of the cube by \((\mathbb Z/2\mathbb Z)^d\). They act transitively, and the average of any law over the group is the uniform law. Convexity gives \(E_m(\mathrm{uniform})\le E_m(\mu)\). The uniform value is the binomial probability of §2.

For the numerical threshold, the matching lower estimate
\[
\binom{2m}{m}\ge\frac{4^m}{2\sqrt m}
\]
holds for every integer \(m\ge 1\). It is equality at \(m=1\). The inductive step squares to
\[
(2m+1)^2-4m(m+1)=1,
\]
which is \(4m^2+4m+1-4m^2-4m=1\). The script checks this coefficient vector as well. Hence
\[
\beta(m)\le U(m):=1+\frac12\log_2 m.
\]
Whenever \(U(m)\le m/150000\), one has \(\beta(m)\le 2\rho m\), so \(E_m(\mu)\ge N^{-\beta(m)}\ge N^{-U(m)}\ge N^{-2\rho m}\). The inequality \(U(m)\le m/150000\) is
\[
(4m)^{75000}\le 2^m.
\]
The script records that this holds at \(m=1702438\) and fails at \(m=1702437\).

The inequality persists for every larger integer. Let \(n=75000\). For every integer \(m\ge 2n\),
\[
(m+1)^n=\sum_{k=0}^n\binom{n}{k}m^{n-k}\le m^n\sum_{k=0}^n\Bigl(\frac{n}{m}\Bigr)^k<m^n\sum_{k=0}^\infty\Bigl(\frac{n}{m}\Bigr)^k=\frac{m^{n+1}}{m-n},
\]
where the first estimate uses \(\binom{n}{k}\le n^k\), and the geometric sum is strict because every term is positive and the sum is infinite. Thus \((m+1)^n<2m^n\) as soon as \(m/(m-n)\le 2\), i.e. \(m\ge 2n=150000\). A fortiori the ratio is strictly less than \(2\) for every \(m\ge 1702438\). If \((4m)^n\le 2^m\), then
\[
(4(m+1))^n=(4m)^n\Bigl(\frac{m+1}{m}\Bigr)^n<2^m\cdot 2=2^{m+1}.
\]
By induction the bound holds for every integer \(m\ge 1702438\).

**REMAINING RESTRICTIONS & QUANTIFIERS.** The lower bound applies to laws on these \(N\) labels. An admissible configuration has \(N^2\) points on each line.

**REFUTED.** This transversal is not a counterexample to the Slopes clause. The clause quantifies over configurations with \(N^2\) points on each line, and the law may use those extra points. In the window \(1702438\le m\le 2304052\) the two statements sit side by side without contradiction: every law on the transversal is at least \(N^{-2\rho m}\), while the uniform law on a completed \(N^2\)-point bank of the same slopes is strictly below \(N^{-2\rho m}\) for large \(N\). The factor \(N^{-4}\) from the \(2\times 2\) minor is what creates the gap. The transversal has only one point on each line, so that factor is absent.

**PROVEN INDEPENDENTLY, as a separation failure.** The same count vector and the same sum of slope values do not determine the multiset once four terms are allowed. If \(p=2q-1\), then
\[
(1-r)(p-2q+1)=0
\]
rearranges to
\[
1+p+2qr=2q+r+pr.
\]
The multisets \(\{1,\,p,\,qr,\,qr\}\) and \(\{q,\,q,\,r,\,pr\}\) therefore have the same sum. They also have the same prime exponents, with no restriction on \(p\): each of \(q\) and \(r\) occurs twice and \(p\) occurs once. For \(q=2\), \(p=3\) and any prime \(r\neq 2,3\), both multisets lie in \(R_d\) as soon as \(d\) contains \(r\). Adding the same integer to every abscissa of the affine section preserves both the count vector and the sum of the slopes, so these two multisets still collide. A constant abscissa offset does not restore unique sums.

The sum identity is checked in the script for \((q,p,r)=(2,3,5),\ (2,3,7),\ (2,3,11),\ (3,5,7)\). The nearby triple \((2,5,7)\), where \(p\neq 2q-1\), has unequal sums. The script also checks that \(\{1,3,10,10\}\) and \(\{2,2,5,15\}\) share the sum \(24\), the product \(300\), and the exponent vector \((2,1,2)\) on the primes \((2,3,5)\).

Surviving collisions of this shape do not, by themselves, push the energy of an offset section above \(N^{-2\rho m}\). Each such pair is one fiber. A sparse set of fibers need not dominate the \(L^2\) mass.

---

## 5. No subcube meets the rank-tree hypothesis

**PROVEN INDEPENDENTLY.** Let \(S\subset R_d\) be a coordinate subcube of dimension \(r\ge 1\), and let \(m\ge 2\). Then
\[
(2m-1)^{2r}>|S|.
\]
Hypothesis (R) is therefore false for every such subcube, every \(m\ge 2\), and every \(N\ge 2\).

**Proof.** A coordinate subcube has \(|S|=2^r\). For \(m\ge 2\) one has \(2m-1\ge 3\), so
\[
(2m-1)^{2r}\ge 9^r>2^r=|S|.
\]
Since \(N^{-4\rho}<1\), the same strict inequality holds against \(|S|\,N^{-4\rho}\). The script checks the numerical form on a rectangle of moments and ranks; the comparison \(9>2\) is the whole argument.

**REFUTED.** Passing from the hypercube to a coordinate subcube and quoting the rank bound does not prove the Slopes clause. The subcube that is large enough to be useful is too high-rank for (R), and the subcube that is low-rank enough for (R) is too small. The two constraints do not meet.

Any subset of \(R_d\), coordinate or not, injects into a coordinate subcube of dimension equal to its rank, by projecting onto a separating set of coordinates. The largest subset of rank \(r\) has size \(2^r\). The obstruction is not an artifact of insisting on a coordinate-aligned subset.

---

## 6. Popular differences project to the plane, and Szemerédi–Trotter does not forbid them

**BORROWED.** Suppose the Slopes clause fails for one configuration at a fixed \(m\). The converse paragraph of `proofs/affine-collision-test.md` produces a probability \(\pi\), supported on the set \(W_0\) of all group products of at most \(m\) labels, such that for every label \(h\)
\[
\sum_z\min\bigl(\pi(z),\pi(h^{-1}z)\bigr)\ge\eta,\qquad\eta=N^{-2\rho}/4.
\]
The same paragraph records that overlap does not decrease under a coordinate projection. The joint-plane form below is the same Lipschitz fact, written for the map used here.

**PROVEN INDEPENDENTLY.** Let \(\psi(x,y,r)=(x,y)\), and let \(\nu=\psi_*\pi\). If \(p\) is the plane component of a label \(h\), then
\[
\sum_w\min\bigl(\nu(w),\nu(w-p)\bigr)\ge\eta.
\]

**Proof.** The identity \(\psi\circ\tau_h=\tau_p\circ\psi\) says that pushforward intertwines the two translations. For an arbitrary signed measure, pushforward does not increase the \(\ell^1\) norm, because the absolute value of a sum over a fiber is at most the sum of the absolute values. Hence \(\|\nu-\tau_p\nu\|_1\le\|\pi-\tau_h\pi\|_1\). Overlap equals \(1-\frac12\|\cdot\|_1\) of that difference, so it does not decrease. The script checks two rational examples: a plane-disjoint translate, where both overlaps are \(0\), and a purely multiplicative translate, where the group overlap is \(1/2\) and the plane overlap is \(1\).

**PROVEN INDEPENDENTLY.** Let \(A\) be a finite multiset in \(\mathbb Q^2\) of cardinality \(M\), and let \(\varphi(x,y)=y-rx\). Suppose \(P\) is a set of vectors lying on the line \(y-rx=t\), and every vector in \(P\) occurs as a difference of elements of \(A\) at least \(k\) times. Then some fiber of \(\varphi\) contains at least \(k|P|/M\) points of \(A\), and \(|P|\le M\max_u|F_u|/k\).

**Proof.** A difference lies on that line if and only if the two points have \(\varphi\)-values differing by \(t\). The number of such ordered pairs is \(\sum_u|F_{u+t}|\,|F_u|\), which is at least \(k|P|\) and at most \(M\max_u|F_u|\).

**PROVEN INDEPENDENTLY.** Assume the clause fails at a fixed \(m\ge 2\). Let \(W=|W_0|\). There are at most \(N^{3j}\) ordered products of \(j\) labels, so
\[
W\le\sum_{j=0}^m N^{3j}\le(m+1)N^{3m}.
\]
Clear denominators of the projected measure as follows. Set
\[
D=\Bigl\lceil\frac{8W}{\eta}\Bigr\rceil.
\]
Replace each atom by the greatest multiple of \(1/D\) underneath it, then return the leftover units, at most \(W\) of them, to atoms of the same support. The resulting probability \(\nu'\) has denominator \(D\) and \(\|\nu-\nu'\|_1\le 2W/D\le\eta/4\). Changing a measure and its translate by a combined \(\ell^1\) distance of at most \(\eta/2\) changes the overlap by at most \(\eta/2\), so the overlap of \(\nu'\) against any of the \(N^3\) plane labels is at least \(\eta/2\). Realize \(\nu'\) by a multiset \(A\) of size \(M\le D\). For each label plane-vector \(p\),
\[
\sum_w\min\bigl(n(w),n(w-p)\bigr)\ge\frac{\eta}{2}M,
\]
where \(n\) is the multiplicity function. The number of ordered representations is at least this large, because \(n(w)n(w-p)\ge\min(n(w),n(w-p))\). The fiber lemma, applied to the \(N^2\) distinct points of one line, gives a level set of \(\varphi\) carrying at least
\[
\frac{\eta}{2}N^2=\frac18 N^{2-2\rho}
\]
elements of \(A\), counted with multiplicity. The same holds for every one of the \(N\) slopes. Since \(1/\eta=4N^{2\rho}\) and \(W\le(m+1)N^{3m}\),
\[
D\le 32(m+1)N^{3m+2\rho}+1.
\]

**REFUTED.** Szemerédi–Trotter does not forbid one line of \(K\) distinct rational points in each of \(N\) distinct slopes, for \(K=\lfloor N^{2-2\rho}/8\rfloor\). On the line of slope \(r_i\) through the origin, put the points \((j,r_i j)\) for \(1\le j\le K\). Points on different lines are distinct because \(y/x\) recovers the slope. This pencil has \(NK\) points and \(NK\) incidences. For every constant \(C\ge 1\),
\[
NK\le C\bigl((NK)^{2/3}N^{2/3}+NK+N\bigr),
\]
so every form of the inequality that places an absolute constant in front of the usual three terms is compatible with the pencil. Beck's alternative does not forbid it either: a line with \(K\) points is the rich-line side of that alternative.

The size cap from \(W_0\) does not push the pencil out of range. For \(m\ge 2\) and large \(N\), \(NK\le N^{3-2\rho}/8\) is smaller than \(32(m+1)N^{3m+2\rho}\), because \(3-2\rho<3m+2\rho\). A lawful arrangement of this many incidences therefore fits inside the multiset the overlap argument is allowed to produce. The fiber bound itself counts multiplicity, which is a weaker constraint than \(K\) distinct points; a multiset supported on the pencil meets it as soon as the multiplicities add up. Either reading, the incidence theorem does not contradict failure of every law.

The script checks the fiber inequality on a \(2\times 3\) grid: every nonzero horizontal difference vector satisfies \(k|P|\le M\max|F_u|\).

**What this does not say.** The pencil shows that the popular-difference fiber in \(\mathbb Q^2\), read through Szemerédi–Trotter or Beck's alternative, is not a contradiction. It does not say that every incidence argument on the slope alphabet is useless.

---

## 7. The plane dimension wall

**BORROWED example, with the constants proved here.** The bounded-height configuration in `proofs/dot-ac-transversals-weighted-popularity.md` at `2045eb47` is \(r_i=1+i/N\) and the points
\[
\bigl(2iN^2+j,\ 2iN^2+(1+i/N)j\bigr),\qquad 1\le i\le N,\ 1\le j\le N^2.
\]
That note records the map \((x,y)\mapsto(x,N(y-x))\) and the consequence that additive \(m\)-sums number \(O_m(N^6)\). The next paragraph makes the box and the sumset cap exact.

**PROVEN INDEPENDENTLY.** The displayed map is injective, and its image lies in the box \(\{1,\ldots,H\}^2\) with \(H=2N^3+N^2\). If \(S\) is any subset of that image, then \(|kS|\le(kH+1)^2\). For every fixed \(c>0\) and every integer \(k>6/c\), the right side is \(<N^{ck}\) once \(N\) is large. In particular \(|kS|\ge N^{ck}\) is false for every \(ck>6\) and all large \(N\). A lower bound \(|2S|\ge N^{6-16\rho}\), whether or not it holds for this set, is compatible with the cap, because \(6-16\rho<6\). It cannot be upgraded, inside this plane model, to linear growth in the number of summands.

**Proof.** The abscissa blocks \(\{2iN^2+j:1\le j\le N^2\}\) are disjoint, so the abscissae are distinct and \(x\) determines \((i,j)\). The second coordinate of the image is \(N(y-x)=ij\), which is an integer between \(1\) and \(N^3\). Different points give different images. Ordinates on one line increase with \(j\). Between line \(i\) and line \(i+1\),
\[
\min y_{i+1}-\max y_i=N(N-i)+1+\frac{i+1}{N}>0,
\]
so the ordinate blocks are disjoint as well. The slopes \(1+i/N\) are distinct. The configuration is admissible. Both image coordinates are at most \(H\). The \(k\)-fold sumset of a subset of \(\{0,\ldots,H\}^2\) is contained in \(\{0,\ldots,kH\}^2\), which has \((kH+1)^2\) points. For \(N\ge 1\) and \(k\ge 1\),
\[
kH+1=k(2N^3+N^2)+1=2kN^3+kN^2+1\le 4kN^3,
\]
because \(kN^2\le kN^3\) and \(1\le kN^3\). Hence \((kH+1)^2\le 16k^2N^6\). If \(ck>6\), then \(16k^2N^6<N^{ck}\) for all large \(N\), with \(k\) and \(c\) already fixed. The script checks the embedding for \(N=4\): there are \(N^3=64\) points, all images distinct, inside the predicted side, and the resulting cap is smaller than \(N^{7k}\) for \(k=2\) and \(k=7\).

**BORROWED consequence of the same box.** The transversal note deduces that any additive \(B_m\) subset has size \(O_m(N^{6/m})\). For each fixed integer \(m>900000\), \(6/m<2\rho\), so this size is \(<N^{2\rho}\) for all large \(N\). Additive extraction inside the box therefore does not produce a subset larger than \(N^{2\rho}\). This does not decide the Slopes clause for the configuration. The group image can be larger than the plane sumset, so Cauchy–Schwarz on the plane image alone does not force every law above \(N^{-2\rho m}\), and a law may use the slope coordinate.

---

## 8. What remains open

**OPEN.** The Slopes clause for the full hypercube at moments \(m>2304052\). The certificate in §3, which lower-bounds \(\beta(m)\) by \(\frac12\log_2(3m+1)\), stops at that integer. Display (H) is not known, by this certificate, to lie under \(N^{-2\rho m}\) for any larger moment. The affine section of §4 is already at least \(N^{-2\rho m}\) for every law on those \(N\) labels once \(m\ge 1702438\), but those labels are not an admissible \(N^2\)-point configuration.

**OPEN.** An arbitrary \(N\)-element subset of a larger cube, including the even-weight set, for moments past \(749999\). The fifth-power bound still applies through \(749999\). The subcube reduction does not.

**OPEN.** Whether a point bank that nearly saturates the \(2\times 2\) minor on a positive-density set of equal-product words must be progression-rich. If it must, the borrowed progression theorem finishes those banks at every moment. If it need not, a hypercube whose lines are not long progressions is a genuine remaining configuration past \(m=2304052\). This note does not decide which. Completing the affine section by \(N^2-1\) further points on each line, in such a way that every law stays above \(N^{-2\rho m}\), is the same open question. An arithmetic-progression completion is not a counterexample: the borrowed progression theorem supplies some law below the threshold.

**OPEN.** Full rational Slopes-(AC), its conjunction with the borrowed Shifts theorem, and any new deduction of the integer sum-product theorem. The graph reduction in `proofs/affine-collision-test.md` needs the Slopes clause at arbitrarily large fixed moments. A theorem that stops at an absolute moment, including \(2304052\), does not supply those moments.

No counterexample to the Slopes clause is claimed.

---

## 9. What the script certifies

`scripts/verify_slopes_ag.py` uses `fractions.Fraction` for every group law, overlap, and linear identity, and uses integer bit length for the two thresholds. It certifies:

- the coefficient vectors of both binomial induction identities, and the numerical gaps on \(1\le m\le 200\);
- \((3m+1)^{75000}>2^{m-600000}\) at \(m=2304052\) and not at \(m=2304053\);
- \((4m)^{75000}\le 2^m\) at \(m=1702438\) and not at \(m=1702437\);
- \(2\rho\cdot 750000=5\), \(2\rho\cdot 749999<5\), and \(2\rho\cdot 600000=4\);
- exact convolution energy of the cube of primes \(2,3,5\) at moments \(1,2,3,4\);
- equality of affine-section energy with slope energy at moments \(2\) and \(3\), and the count-vector criterion on all pairs of pairs;
- the offset identity for four triples with \(p=2q-1\), its failure for \((2,5,7)\), and the shared exponent vector of \(\{1,3,10,10\}\) and \(\{2,2,5,15\}\);
- injectivity of the bounded-height embedding at \(N=4\), distinct abscissae and ordinates there, and the ordinate-gap identity for \(2\le N\le 6\);
- the subcube comparison on a sample rectangle, as a check of the inequality proved in §5;
- the overlap comparison on two rational measures;
- the fiber inequality on one finite grid;
- the splitting upper bound on one two-line configuration.

Passing the script certifies these finite statements. The quantifiers "for all large \(N\)" are the written arguments in §§2–7.
