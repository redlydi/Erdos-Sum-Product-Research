# Affine collisions over the original positive integers

**Status of the Erdős–Szemerédi conjecture for finite \(A\subset\mathbb Z_{>0}\):** **OPEN.**
This note does not prove it. It isolates an integer-native piece of the affine collision test (AC) that is strong enough for every fixed moment on a concrete subclass of Shifts configurations, and it names the smallest statement that would push the same method to every raw integer row.

The collision test and the graph reduction are those of `proofs/affine-collision-test.md` and `proofs/astra-cube-graph.md` on this branch. Throughout, \(\rho=1/300000\), the group law \(\star\) adds unrestricted coordinates and multiplies positive ones, and a law may depend on the configuration and on \(m\) and may be supported on a subfamily. Logarithms below are natural only when the symbol \(\log\) is used in an asymptotic comparison; the collision inequalities themselves are exact.

## Ledger

| Statement | Status |
|---|---|
| Short-interval rigidity for raw shifted products (Theorem 1) | **PROVEN** |
| Uniform law on a rigid integer window meets AC at every fixed \(m\) (Theorem 2) | **PROVEN** |
| Every nontrivial collision has a primitive core of length at least 3 (Theorem 3) | **PROVEN** |
| Uniform fiber bound \(\Rightarrow\) raw one-gauge one-row AC at every fixed \(m\) (Theorem 4) | **CONDITIONAL** on the fiber bound, which is **OPEN** |
| Full Shifts AC, full Slopes AC, and Erdős–Szemerédi for every finite \(A\subset\mathbb Z_{>0}\) | **OPEN** |
| Real Slopes AC; bounded-prime projective reduction at unbounded height; archimedean lacunary selection as a universal law | **REFUTED** as routes to AC (the first two already on the other branches; the third in §6) |
| Cross-gauge normalized collisions are not raw collisions | **PROVEN** by the explicit example in §5, reproduced by the script |

## 0. What was already closed

Read-only tips at the time of this note:

- `research/astra-breakthrough` equals `research/grok-independent` at `1797456148919e17e7836134fda51b8727096a0b`. Its Round XV work separates disjoint two-operation repairs from simultaneous switches. It does not prove unrestricted AC.
- `research/sum-product-investigation` at `63c3c010cdf763081f4c5d5f3943c7ad5ca0b4fc` (Round XXVI) still records unrestricted rational Slopes as open. The positive-terminal, hereditary-rank, and secant-lattice theorems there are inverses inside a closed core, not an extraction of a short chart from an arbitrary rational configuration.
- `research/dot2-algebraic-spectral` at `cfa8c2ab8243278fbded0776f522eebb19176dbd` still records unrestricted rational Shifts as open. The uniform row law is controlled through a fixed positive power of the row length (convex \(L^6\) bound, then Hölder), which reaches the original threshold only for moments up to a fixed range near \(10^6\) when \(b=1\). The normalized saving \(G_B(m)\) produced by an estimate of shape \(M^{-O(1)}\) is \(O(1/m)\), and \(\sum_t O(4^{-t})\) converges, so it does not meet the divergent dyadic profile of `proofs/dot-ac-divergent-dyadic-profile.md`.

Also already recorded, and not reopened here:

- AC over the reals is false for all sufficiently large fixed moments (`proofs/dot-ac-real-slopes-barrier.md` on the dot branches), by the Bloom–Sawin–Schildkraut–Zhelezov towers. Any proof that is valid for those real configurations cannot prove rational AC.
- Estimates I and II of Qiu, fed by the truncated height inequality, imply full rational AC (`proofs/dot-ac-round-8-full-ac-height-chain.md`). That implication is conditional on those external inputs. This note does not use them.
- Sparse valuation support, low-rank determinant coordinates, and separated projective scales already give AC on subclasses (`proofs/affine-energy-sparse.md` and the dot Slopes files). The integer work below does not repeat those arguments.
- For raw shifted products, nonpermutation collisions are impossible at \(m\le 2\). A direct proof is included as Lemma 1 because the later core decomposition needs it. The same \(m\le 2\) fact, in the low-rank language, is already in `proofs/dot-ac-rational-maps-and-local-stars.md` on the dot branches.
- The large-shift radix regime \(h>2^m T^m\) with raw points in \([1,T]\) is already in `proofs/dot-ac-shifts-twisted-center-trace.md`. Theorem 1 is the complementary regime: \(h\) fixed, the points far out, and the diameter short relative to \(X^{2/m}\).

One-row Shifts is equivalent to full Shifts up to a constant factor in the exponent (`proofs/dot-ac-one-row-equivalence.md`). The obstacle inside that reduction is the normalized two-endpoint energy of a single row. Sections 2–5 stay on that row.

## 1. Which integer structure the reduction actually uses

For \(A\subset\mathbb Z_{>0}\), the finite half of `proofs/affine-collision-test.md` still produces a Slopes configuration or a Shifts configuration whenever the graph bound fails. The coordinates are not arbitrary reals, and they are not arbitrary rationals of unbounded denominator complexity in every slot at once.

**Shifts.** Endpoints that survive pruning lie in the retained bin \(D\subset A\), hence are positive integers. A shift \(h\) is a nonzero integer difference. Each endpoint is assigned one of the \(b\) multiplicative centers, themselves elements of \(A\). The label is \((h,\, x/c_{j(x)},\, y/c_{j(y)})\) with \(y=x+h\). On a single row the sum of the shift coordinates is \(mh\) on both sides, so an \(m\)-fold collision is exactly
\[
\prod u_i=\prod u'_i,\qquad \prod v_i=\prod v'_i.
\]
If every selected edge uses the same center pair \((c_L,c_R)\), these equalities are equivalent to the raw equalities \(\prod x_i=\prod x'_i\) and \(\prod(x_i+h)=\prod(x'_i+h)\), because each side contributes the same power of \(c_L\) and of \(c_R\).

**Slopes.** A bad slope is a popular ratio of elements of \(A\), and the witness points are built from popular differences. The resulting labels still take values in \(\mathbb Q^2\times\mathbb Q_{>0}\). Multiplicative independence of many slopes is already covered by the sparse-valuation theorem on this branch. The new argument below is on Shifts, where the integer relation \(y-x=h\) is rigid enough to control a short window.

Arbitrary rational Shifts configurations need not have integer endpoints, and a law that mixes center pairs need not reduce to a raw product collision. Both gaps are used in §5 and §6.

## 2. Proved: short-interval rigidity

**Lemma 1.** Let \(h\in\mathbb Z\setminus\{0\}\) and let \(a,b,c,d\) be complex numbers with \(a+h,b+h,c+h,d+h\) defined. If \(ab=cd\) and \((a+h)(b+h)=(c+h)(d+h)\), then \(\{a,b\}=\{c,d\}\) as multisets.

Indeed the second equality expands to \(ab+h(a+b)+h^2=cd+h(c+d)+h^2\). Cancel \(ab=cd\) and divide by \(h\) to get \(a+b=c+d\). The two pairs are roots of the same quadratic.

**Theorem 1.** Fix an integer \(m\ge 2\) and a nonzero integer \(h\). Let \(S\) be a finite set of integers such that \(s>0\) and \(s+h>0\) for every \(s\in S\). Write \(X=\min S\) and \(L=\max S-\min S\). If \(L=0\), or if \(L\ge 1\) and
\[
(2L)^m < X(X+h),
\]
then any two \(m\)-tuples from \(S\) with equal products and equal \(h\)-shifted products are permutations of each other.

The positivity hypotheses force \(X>0\) and \(X+h>0\), since \(X\in S\).

**Proof.** The case \(L=0\) is immediate: every entry equals \(X\), so both tuples are constant and therefore permutations of each other. The case \(m=2\) is Lemma 1, with no size restriction. Assume from here on that \(L\ge 1\) and \(m\ge 3\).

Take \(m\)-tuples \((s_i)\) and \((t_j)\) from \(S\) with equal products and equal shifted products, and write \(\alpha_i=s_i-X\), \(\beta_j=t_j-X\), so every offset lies in \(\{0,1,\ldots,L\}\). Define
\[
A(T)=\prod_{i=1}^m(T+\alpha_i),\qquad
B(T)=\prod_{j=1}^m(T+\beta_j),\qquad
D=A-B\in\mathbb Z[T].
\]
Both \(A\) and \(B\) are monic of degree \(m\), so \(\deg D\le m-1\). The product hypotheses are \(D(X)=D(X+h)=0\).

If \(D=0\), then \(A=B\), so the offsets are the same multiset and the original tuples are permutations of each other. Suppose \(D\ne 0\). A nonzero polynomial with two distinct roots has degree at least \(2\), so \(\deg D\ge 2\). The monic linear factors \(T-X\) and \(T-(X+h)\) are distinct. Synthetic division by a monic linear factor preserves \(\mathbb Z[T]\), so
\[
D(T)=(T-X)(T-(X+h))\Psi(T)
\]
for some \(\Psi\in\mathbb Z[T]\) with \(\Psi\ne 0\) and \(\deg\Psi=\deg D-2\le m-3\). Expand \(\Psi(T)=c_s T^s+\cdots\) with \(c_s\in\mathbb Z\setminus\{0\}\) and \(0\le s\le m-3\), and expand the quadratic factor as \(T^2-(2X+h)T+X(X+h)\). The lowest power of \(T\) on the right is \(X(X+h)\,c_s\, T^s\). Thus the coefficient of \(T^s\) in \(D\) has absolute value at least \(X(X+h)\). The index \(m-s\) lies in \(\{3,\ldots,m\}\).

Write \(e_k\) for the \(k\)-th elementary symmetric function and \(\Delta e_k=e_k(\alpha)-e_k(\beta)\). Then
\[
D(T)=\sum_{k=1}^m \Delta e_k\, T^{m-k},
\]
so that coefficient is \(\Delta e_{m-s}\). Each product of \(j\) offsets has absolute value at most \(L^j\), and there are at most \(\binom{m}{j}\) of them, hence
\[
|\Delta e_j|\le \binom{m}{j} L^j \le 2^m L^j \le (2L)^m
\]
for every \(j\in\{1,\ldots,m\}\), where the last step uses \(L\ge 1\). Therefore
\[
X(X+h)\le |\Delta e_{m-s}| \le (2L)^m < X(X+h),
\]
a contradiction. So \(D=0\).

**Theorem 2.** Keep the hypotheses of Theorem 1, and assume in addition that the window is long enough to matter: \(|S|=M\ge 2\). Let \(\mu\) be the uniform law on the \(M\) labels \(\lambda(s)=(s,s+h)\) in the group \(\mathbb Q_{>0}^2\), or, equivalently, on the fixed-gauge labels \((s/c_L,(s+h)/c_R)\) for any fixed positive rationals \(c_L,c_R\). Then the \(m\)-fold collision probability satisfies
\[
E_m(\mu)\le \frac{m!}{M^m}.
\]
In the original Shifts normalization, \(E_m(\mu)<N^{-2\rho m}\) as soon as
\[
M>(m!)^{1/m} N^{2\rho}.
\]
Since \(m!\le m^m\), the inequality \(M>m N^{2\rho}\) is already enough. The same bound is the one-row bound at exponent \(\rho\) with cardinality parameter \(n\) in place of \(N\).

**Proof.** By Theorem 1, and by Lemma 1's gauge-free identity at \(m=2\), two \(m\)-tuples of labels collide only when the underlying raw tuples are permutations of each other. A fixed gauge multiplies every left coordinate by \(c_L^{-1}\) and every right coordinate by \(c_R^{-1}\), so it preserves equality of \(m\)-fold products in each slot. For any first tuple there are at most \(m!\) second tuples with the same multiset. Hence \(E_m\le m!/M^m\). The comparison with \(N^{-2\rho m}\) is rearrangement. On a single Shifts row the shift coordinate equals \(h\) for every label, so it contributes the same sum \(mh\) to every \(m\)-fold product and does not affect the collision event.

Distinct integers in the window number at most \(L+1\). A rigid window with \(M\) points therefore satisfies \(M\le L+1\) and \((2L)^m<X(X+h)\), so such a row can exist only when the integers are large:
\[
X(X+h)>(2(M-1))^m
\]
for \(M\ge 2\). There is no height restriction in AC, so this is a legal subclass. It is not every row. A row supported on \(\{1,\ldots,M\}\) has \(X=1\) and fails the inequality as soon as \((2(M-1))^m\ge 1+h\).

**What Theorem 2 gives inside AC.** Let a Shifts configuration contain a gauge cell whose raw positive integer endpoints form a set \(S\) as in Theorem 1, with \(M>(m!)^{1/m}N^{2\rho}\). The uniform law on that cell satisfies AC at this fixed \(m\). In particular this applies to an entire one-gauge row of \(bN^2\) distinct integer endpoints whenever those endpoints occupy one rigid window. For each fixed \(m\) and all large \(N\), \(bN^2>(m!)^{1/m}N^{2\rho}\) holds automatically. The height cost of fitting \(bN^2\) distinct integers into a rigid window is \(X\gg_m (bN^2)^{m/2}\).

This is a power of \(N\) in the exponent of \(E_m\), linear in \(m\) after taking logarithms: \(-\log E_m\ge m\log(M/m)\). On this subclass the dyadic profile \(G(m)\) is bounded below by a positive constant depending only on how large \(M\) is as a power of \(N\), which is more than the divergent-sum requirement. The subclass is proper.

## 3. Proved: primitive cores

**Theorem 3.** Let \(h\in\mathbb Z\setminus\{0\}\) and let two finite multisets of integers, of equal cardinality \(m\ge 2\), have the same product and the same \(h\)-shifted product, with no term equal to \(-h\). Remove from both the largest common submultiset. The two remainders are either empty, or they are nonempty, disjoint, of some common cardinality \(k\) with \(3\le k\le m\), and themselves form a shifted-product collision. In particular there is no primitive collision of length \(2\).

**Proof.** If a value \(x\) occurs in both multisets, delete one copy from each. Both products and both shifted products remain equal. Repeat. Lemma 1 says the remainders cannot have cardinality \(2\) unless they are equal as multisets, in which case they would have been removed. Cardinality \(1\) forces the two remaining integers to be equal. So a nonempty remainder has length at least \(3\).

Consequently every nontrivial collision of length \(m\) is a primitive core of some length \(k\in\{3,\ldots,m\}\) with a common padding multiset of length \(m-k\). The script's core histograms on \(\{1,\ldots,40\}\) at \(m=4\) and on \(\{1,\ldots,25\}\) at \(m=5\) record only cores in that range; those counts are checks, not the proof.

## 4. Conditional: a uniform fiber bound finishes raw rows

**Uniform fiber bound (UFB).** For fixed \(m\ge 1\) and \(h\in\mathbb Z\setminus\{0\}\), there exists an integer \(F=F(m,h)\) such that for every pair of nonzero integers \((P,R)\) there are at most \(F\) multisets of \(m\) positive integers with product \(P\) and \(h\)-shifted product \(R\).

At \(m=1\) the bound holds with \(F=1\). At \(m=2\) it holds with \(F=1\) by Lemma 1. For \(m\ge 3\) it is **open**. It is not a formal consequence of Siegel's theorem on integral points: after eliminating one variable the equation \((x_1+h)\cdots(x_m+h)=R\) with \(x_1\cdots x_m=P\) cuts out a variety whose genus and integral-point bound may depend on \(P\) and \(R\). A genus \(0\) component with a polynomial parametrization would make \(F\) infinite. No such component was identified in the computations of §7, and those computations do not rule one out at larger height.

**Theorem 4.** Assume UFB for this \(m\) and \(h\), with constant \(F\). Let \(S\) be any finite set of \(M\) positive integers with \(s+h>0\) for every \(s\in S\), and let \(\mu\) be the uniform law on \(\lambda(s)=(s,s+h)\) in \(\mathbb Q_{>0}^2\), or on the corresponding fixed-gauge labels. Then
\[
E_m(\mu)\le \frac{F\cdot m!}{M^m}.
\]
Thus every fixed-gauge raw integer row satisfies the one-row test, and the original Shifts test, at exponent \(\rho\) for this fixed \(m\) and all sufficiently large cardinalities: the factor \(F^{1/m}\) tends to \(1\) and \((m!)^{1/m}\le m\).

**Proof.** Group ordered \(m\)-tuples by the pair \((P,R)\) of products. By UFB each pair arises from at most \(F\) multisets, and each multiset contributes at most \(m!\) ordered tuples. If \(r(P,R)\) is the number of ordered tuples from \(S\) with those products, then \(r(P,R)\le F\cdot m!\) and \(\sum r=M^m\), so
\[
\sum r(P,R)^2 \le (F\cdot m!)\, M^m.
\]
Dividing by \(M^{2m}\) gives the energy bound. The fixed-gauge reduction is the same cancellation as in Theorem 2. The comparison with \(N^{-2\rho m}\) is then the same rearrangement, with \(M>(F\cdot m!)^{1/m} N^{2\rho}\).

UFB is a statement about all positive integers, not about a low-rank subgroup. It is strictly stronger than an S-unit count and strictly weaker than asking every fiber to be a singleton. Theorem 1 proves the singleton conclusion inside a rigid window, which is the case \(F=1\) under a geometric hypothesis rather than under UFB.

## 5. Proved obstruction: gauges do not come for free

A law supported on several center pairs is not controlled by Theorems 2 and 4. The script produces the following \(h=1\), \(m=2\) witness. Edges are written \((x,c_L,c_R)\).

- Edges \((1,1,1)\) and \((1,1,2)\). Raw products \(1\cdot 1=1\) and \(2\cdot 2=4\). Normalized products \((1/1)(1/1)=1\) and \((2/1)(2/2)=2\).
- Edges \((1,1,1)\) and \((2,2,3)\). Raw products \(1\cdot 2=2\) and \(2\cdot 3=6\). Normalized products \((1/1)(2/2)=1\) and \((2/1)(3/3)=2\).

The normalized \(2\)-fold products agree and the raw products do not, so Lemma 1 does not apply to this pair of \(2\)-tuples. Any proof of mixed-gauge AC has to account for cancellations between the center monomials and the raw integers.

On a legal Shifts row there are at most \(b^2\) gauge cells and \(bN^2\) edges, so the largest cell has size at least \(N^2/b\). The reduction allows \(b\le N^B\) for an arbitrary fixed \(B\). When \(B>2\) the pigeonhole lower bound \(N^{2-B}\) can lie below \(N^{2\rho}\). A theorem that uses only the largest cell therefore misses the worst integer rows the reduction is allowed to output. This is the quantitative form of the cross-gauge gap. It is not a counterexample to AC: the witness above has tiny cardinality.

## 6. Refuted universal laws

**Archimedean lacunary selection.** From an arbitrary finite \(S\subset\mathbb Z_{>0}\), greedily choose \(t_{k+1}>t_k^m\). The largest element of any \(m\)-tuple is then visible in the size of the product, and Theorem 3's padding is unnecessary because both the raw and the shifted products determine the same largest element once it exceeds \(|h|\) and the product of all smaller candidates. The subset is permutation-only, but its cardinality is \(O(\log\log H/\log m)\) up to height \(H\). Then
\[
E_m\le \frac{m!}{(\log\log H)^{m}}\,,
\]
up to adjusting the base of the logarithm. For \(H\) polynomial in \(N\) this is \(\exp(-m\log\log N+O(m))\), while the AC threshold is \(\exp(-2\rho m\log N)\). Since \(\log\log N=o(\log N)\), the lacunary law misses the threshold for every fixed \(\rho>0\) and all large \(N\). The same comparison kills a private-prime subset whose size is only \(O(\log M)\), which is all that an S-unit bound of shape \(\exp(O(r))\) can force: each selected integer consumes a private prime, and the integers whose prime factors lie among the \(r\) already used primes are solutions of an \(S\)-unit equation \(y-x=h\). This note does not re-prove that \(S\)-unit bound; the shape is the one already used on these branches. Under that shape the resulting law is not an AC law.

**Real configurations and a single modulus.** Both are already refuted on the dot branches, in `proofs/dot-ac-real-slopes-barrier.md` and `proofs/dot-ac-shifts-all-prime-power-obstruction.md`. They were not reworked. They do explain why Theorem 1 has to use integrality of the elementary symmetric functions: the same formal identity over a real tower does not bound the number of real points in a short window.

**Moment-free convex saving.** The bound \(E_m\ll_\varepsilon M^{-3+\varepsilon}\) for a single real convex row, recorded on the dot2 branch, remains true for an integer row and remains too weak once \(2\rho m>3\). Theorem 2 replaces that fixed power by \(M^{-m}\) on the rigid subclass only. It does not improve the convex exponent on a long interval of small integers.

## 7. Computations

The script `grok-research/02-ac-proof-integers/scripts/verify_integer_ac_lemmas.py` performs exact finite checks. A run on this workspace produced:

- On \(\{1,\ldots,20\}\) with \(h=1\), the number of ordered quadruples with equal products and equal shifted products but distinct pair-multisets is \(0\). This matches Lemma 1 and does not reach beyond \(20\).
- Eighteen rigid windows, with \(m\in\{3,4,5\}\), \(h\in\{1,2\}\), and \((X,L)\) among \((30,2),(80,3),(200,4),(500,5),(1000,6)\) whenever the inequality of Theorem 1 holds, contain \(0\) nonpermutation pairs. Several candidate windows are skipped because they fail the inequality; the script is not a search for the first collision outside the bound.
- The four collisions \((6,14,15)\sim(7,9,20)\), \((2,7,9)\sim(3,3,14)\), \((2,7,9,10)\sim(3,4,5,21)\) and \((5,12,14,15)\sim(7,8,9,25)\), all at \(h=1\), have offset polynomials whose difference is exactly divisible by \((T-X)(T-X-h)\). The non-collision \((100,101,103)\) against \((100,102,104)\) does not.
- Every nondecreasing positive triple with product at most \(10^6\) was enumerated (\(18{,}493{,}546\) triples). The largest number of triples sharing both the product and the \(h=1\) shifted product is \(3\). There are \(9{,}370\) keys with fiber \(2\) and \(21\) keys with fiber \(3\).
- Core lengths on \(\{1,\ldots,40\}\) at \(m=4\): \(816\) cores of length \(3\) and \(58\) of length \(4\). On \(\{1,\ldots,25\}\) at \(m=5\): \(855\) of length \(3\), \(34\) of length \(4\), \(5\) of length \(5\).
- The cross-gauge witness of §5.

These counts are consistent with UFB at \(m=3\), \(h=1\) and with \(F\le 3\) up to product \(10^6\). They are not a proof of UFB.

## 8. Slopes

No new Slopes theorem is claimed. For \(A\subset\mathbb Z_{>0}\) a bad slope is a ratio of elements of \(A\), so its reduced numerator and denominator are integers, but an arbitrary finite set of such ratios can still generate a multiplicative group of rank as large as the number of slopes. The sparse-valuation theorem already yields AC when many of those valuation vectors lie in a coordinate subspace of dimension \(o_m(\log N)\). The integer constraint does not by itself forbid the complementary regime, in which every large subfamily has rank \(\gg_m \log N\) and the exponent vectors are additively unstructured enough that \(m\)-fold products collide. That regime remains **open**, exactly as it is for rational Slopes. The positive-integer origin of the ratios does not remove the real-tower obstruction either: a proof still has to use a property those towers do not have, and mere integrality of a cross ratio is not such a property once heights are unrestricted (`proofs/dot-ac-real-slopes-barrier.md`, §2).

## 9. The minimal obstruction

The following statement is sufficient for raw one-gauge Shifts AC at every fixed moment, and it is not proved.

> **UFB.** For each fixed \(m\ge 3\) and each fixed nonzero integer \(h\), the number of positive integer \(m\)-multisets with a prescribed product and a prescribed \(h\)-shifted product is bounded by a constant that depends only on \(m\) and \(h\).

Theorem 4 is the deduction of AC from UFB. Theorem 1 is the same deduction in the special case where the constant equals \(1\) because the integers lie in a short window. The computations of §7 show that up to product \(10^6\) the \(m=3\), \(h=1\) constant is at most \(3\), which would be a legal value of \(F(3,1)\) if it persisted at every height.

Everything past that point is a separate obstruction, not a consequence of UFB:

1. **Mixed gauges.** Even after UFB, a row whose center-pair cells are all smaller than \(N^{2\rho}\) is untouched. The §5 witness shows that normalized collisions can be created by the centers alone. A law that mixes cells needs a fiber bound for the joint data \((\prod x_i/\prod c_L,\, \prod(x_i+h)/\prod c_R)\) as the centers vary over a set of size \(N^B\).
2. **Slopes.** UFB does not speak about additive collisions of points on rational lines. The open medium-rank regime of §8 is unchanged.
3. **The graph reduction.** AC on every rigid window does not contradict a hypothetical sum-product counterexample whose extracted Shifts row is a long interval of small integers, or whose centers split every rigid piece below size \(N^{2\rho}\). Those are the configurations this argument does not reach.

A proof of UFB, or a single mixed-gauge substitute that still produces a subset of size \(N^{2\rho+\varepsilon}\) with fiber \(N^{o(1)}\), would finish one-row integer Shifts at the original \(\rho\). Neither is available here, and neither would by itself finish Slopes or the full integer conjecture.
