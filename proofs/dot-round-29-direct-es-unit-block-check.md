# Direct sum–product: verification and sharper primitive-block thresholds

**AUXILIARY-DEPENDENT.** We independently verify the direct \(3/2-o(1)\) mechanism reported by Maf/Mia on December 18, and sharpen the two reported almost-maximal additive sum thresholds via a diagonal quotient on multiplicative product words. This deduction uses the explicitly auxiliary (U) in [Round XXVII](dot-round-27-shifts-weighted-physical-restriction.md), not either Qiu affine estimate, AC, or the completed external ES proof. Mia's full manuscript had not appeared on the GitHub refs inspected at the time of writing, so this is not an audit of every claim in that manuscript. No priority claim or full independent ES proof is made.

Let \(A\subset\mathbb Q_{>0}\), \(n=|A|\), \(K=|AA|/n\). Write \(A^{(m)}\) for the \(m\)-fold product set.

## 1. Direct inequality, all fixed orders

If a finite set \(S\) of nondegenerate ordered unit solutions of length \(k\) has all its \(m\)-fold coordinatewise products in a set of size \(V\), then the uniform collision probability is at least \(1/V\) and at most \(C_{k,m,e}^{2m}|S|^{2me-m}\) by (U). Thus
\[
|S|\le C_{k,m,e}^{2}|S|^{2e} V^{1/m}.
\]
An empty set is harmless. For any positive sum \(c\), the fiber \(\{(a_1,\ldots,a_k)\in A^k:\sum a_i=c\}\) injects into unit solutions by division by \(c\), and is nondegenerate by positivity. Its product words are contained in \(c^{-m}(A^{(m)})^k\). Since the fiber size is at most \(n^k\), for each fixed \(k,m,\eta>0\),
\[
r_{kA}(c)\ll_{k,m,\eta}n^\eta |A^{(m)}|^{k/m}.
\]
Consequently \( |kA|^{1/k}|A^{(m)}|^{1/m}\gg n^{1-\eta/k}\). The positive case of the claimed direct \(3/2-o(1)\) follows by letting the fixed orders be large **before** \(n\) grows: Plünnecke–Ruzsa gives \(|kA|\le nK_+^k\), \(|A^{(m)}|\le nK^m\) with \(K_+=|A+A|/n\). Hence \(K_+K\gg n^{1-\eta/k-1/k-1/m}\), and for each positive fixed slack \(\delta\),
\[
|A+A|\,|AA|\gg_\delta n^{3-\delta}.
\]
For arbitrary finite rational sets, retain a positive or negative part of size at least \((n-1)/2\), reflect the latter, and use monotonicity (bounded sizes are absorbed in the constant). The step from fixed orders 2,2 alone would not give this exponent.

## 2. A sharper primitive zero-block count

Fix \(l\ge3\), signs \(\epsilon_i\in\{-1,1\}\), and consider ordered actual tuples \(a\in A^l\) such that \(\sum_i\epsilon_i a_i=0\) with no nonempty proper zero subsum. Then for every fixed \(\eta>0\) the count is
\[
                         O_{l,\eta}(n^{1+\eta}K^l). \tag{1}
\]
Indeed normalize by the last coordinate. The distinct shapes
\[
s(a)=\big(-\epsilon_i a_i/(\epsilon_l a_l)\big)_{i<l}
\]
are genuine nondegenerate solutions of sum one. Each shape has at most \(n\) raw lifts, since \(a_l\in A\) recovers the entire tuple. Let \(S\) be their set. Instead of bounding products of normalized coordinates independently by a ratio-set power, note the **shared** denominator: every coordinatewise \(m\)-product of shapes is the image of a member of \((A^{(m)})^l\) under the single common-denominator map (with fixed signs raised to \(m\)). Thus \(|S^{(m)}|\le |A^{(m)}|^l\), not the typically much larger \(|A^{(m)}/A^{(m)}|^{l-1}\). Apply the uniform (U) estimate in §1 and \(|S|\le n^l\), obtaining
\[
 |S|\le C_{l,m,e}^2 n^{2le}|A^{(m)}|^{l/m}
 \le C_{l,m,e}^2 n^{2le+l/m}K^l.
\]
Choose an integer \(m>2l/\eta\) and \(0<e<\eta/(4l)\) before \(n\). Multiplying by the lift budget proves (1), uniformly over all heights.

## 3. Improved full fixed-order near-Sidon regimes

Write \(E_h^+(A)\) for the ordered \(h:h\) additive collision count. Every signed zero sum of its \(2h\) slots partitions into minimal nonempty zero blocks. Singletons are impossible since \(a_i>0\). A two-slot block must consist of opposite signs with equal values, and has exactly \(n\) possibilities. If every block is a pair, the two ordered lists have the same multiset, and the total count of such diagonal collisions is \(h!n^h+O_h(n^{h-1})\): distinct entries of the first list permit exactly \(h!\) permutations and repeated entries account for \(O_h(n^{h-1})\) first lists.

Any non-diagonal collision has at least one block of size at least three. There are finitely many indexed partitions for each fixed \(h\); for each partition bound the number of assignments by the product of the counts for its blocks, ignoring any cross-block constraints. For \(h=2\), a non-diagonal collision has a single minimal block of size four. Estimate (1) gives at most \(O_\eta(n^{1+\eta}K^4)\) such collisions. In particular for every fixed \(0<\delta<1/4\),
\[
 |AA|\le n^{5/4-\delta}\quad\Longrightarrow\quad
 E_2^+(A)=(2+o(1))n^2,\qquad
 |A+A|\ge (1/2-o(1))n^2 .
\]
For general fixed \(h\ge2\), assume \(|AA|\le n^{7/6-\delta}\) with \(0<\delta<1/6\). A block of any length \(l\ge3\) has at most \(O_{l,\eta}(n^{1+l/6-l\delta+\eta})\le O_{l,\eta}(n^{l/2-l\delta+\eta})\) choices. Take \(\eta=\delta\). Every such block saves at least \(2\delta\) from its pair-count baseline; pair blocks cost exactly \(n\) each. A finite sum over partitions with at least one large block therefore gives \(O_{h,\delta}(n^{h-2\delta})\) non-diagonal collisions. Cauchy–Schwarz yields
\[
 E_h^+(A)=(h!+o(1))n^h,\qquad
 |hA|\ge (1/h!-o(1))n^h .
\]
These improve the reported \(7/6-\delta\) two-sum threshold to \(5/4-\delta\), and the \(9/8-\delta\) all-fixed-order threshold to \(7/6-\delta\), subject to the same (U) dependency. The conclusion concerns arbitrary heights and ranks but small multiplicative doubling, not unrestricted ES. The elementary core of the improvement is retaining the common diagonal scaling of each genuine minimal zero block instead of giving every ratio a different denominator.

**Verification scope:** a finite exact enumeration of 15 family/sign-pattern instances checked the normalization lift count and common-denominator two-product support bound. These are supplementary checks only. The proof above is analytic and no new Lean certificate is claimed.
