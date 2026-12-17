# Near-Sidon random subcubes from arbitrary coprime pools

**PROVEN.** This is an average-case result, not a uniform theorem for every binary multiplicative cube. No priority claim or external review.

Let a pool consist of \(M\ge (1+2^{320})r\) pairwise coprime integers greater than one. Sample an ordered \(r\)-tuple of distinct generators uniformly without replacement, and let \(A\) be its binary cube, of size \(n=2^r\). With probability at least \(1-2^{1-r}\), all ordered pairs whose two words have Hamming distance at least \(r/8\) have unique sum representations up to transposition, and unique difference representations as ordered pairs. In particular with this probability,
\[
  |A+A|=(1-o(1))\,n(n+1)/2,\qquad
  |A-A|=(1-o(1))\,(n(n-1)+1).
\]
In the same event, even the stronger [primitive energy conjecture](../conjectures/primitive.md) holds asymptotically at its minimal constant:
\[
  \sum_s R(s)^2=(2+o(1))3^r .
\]
The pool may consist of arbitrary pairwise coprime composite integers. No height or distribution condition on the pool is used. The absolute multiplier \(1+2^{320}\) is deliberately coarse.

## One signature block determines its product

For a fixed quadruple of words, consider its proposed equality of signed sums, moved to a relation of four monomials with two plus and two minus signs. A coordinate has a four-bit signature indicating presence in each monomial. If the first two words differ in at least \(r/8\) positions, those positions use only the eight signatures whose first two bits differ. At least \(h\ge r/64\) coordinates have one common such signature. Choose the entire block for one such signature deterministically from the words.

Let \(P\) be the product of the sampled generators in this block. Conditional on all other sampled generators, the equality is \(U P+V=0\) with coefficients independent of the block. The signature is neither entirely zero nor entirely one. If \(U=V=0\), each of the two proper groups of terms must have signs of both types, by positivity. Thus both groups have exactly two terms and each opposite-sign pair is an equality between monomials, giving only a trivial collision: for sums this is permutation, and for differences it is the same ordered pair or a zero difference. A typical pair here is distinct and has nonzero difference. Therefore for a nontrivial collision the polynomial is nonzero and there is at most one possible product \(P\). Pairwise coprimality within the original pool makes distinct subsets have distinct products. Conditional on the generators outside the block, the unordered block is a uniformly random \(h\)-subset of the available \(M-r+h\) indices. Thus the collision probability is at most
\[
  \binom{M-r+h}{h}^{-1}\le \bigl(r/(M-r)\bigr)^h\le 2^{-5r}.
\]
Union bound over at most \(2\cdot16^r\) proposed quadruples for the two signs to get the claimed probability.

## Count the typical pairs and the primitive energy

For the uniform pair of binary words the exceptional fraction is \(\Pr[\operatorname{Bin}(r,1/2)<r/8]=2^{-\Omega(r)}\). Thus the typical pairs alone give the claimed sum and difference cardinalities. For primitive pairs every coordinate is 00, 01 or 10, by pairwise coprimality. The number of exceptional primitive ordered pairs is
\[
 B_r=\sum_{j<r/8}\binom rj2^j
 \le 2^{\,r(h_2(1/8)+1/8)+o(r)},
\]
where \(h_2\) is binary entropy, and \(2(h_2(1/8)+1/8)<\log_2 3\). A typical primitive pair has only itself and its transpose representing its sum, even among all pairs. The sum of squares over sums coming from exceptional primitive pairs is at most \(B_r^2=o(3^r)\). The lower bound \(2\cdot3^r-1\) always follows by transposition, with exactly one primitive diagonal pair \((1,1)\). This proves the claimed primitive-energy result.

In particular, choosing uniform random primes from any fixed pool of at least \(Cr\) primes has these properties. It would be invalid to conclude it for every \(r\)-subcube of that pool or for a fixed arbitrary rank-\(r\) cube.

## Fixed boxes: higher additive energy

More generally take fixed integers \(L\ge1\), \(h\ge2\), and sample \(r\) distinct generators from a pairwise coprime pool of size at least \(C_{L,h}r\). Set
\[
 A=\{\prod_i g_i^{e_i}:0\le e_i\le L\},\qquad n=(L+1)^r .
\]
With probability \(1-\exp(-\Omega_{L,h}(r))\), the number of ordered additive equalities between two \(h\)-tuples is \((h!+o(1))n^h\), and \(|hA|=(1+o(1))n^h/h!\). In particular for binary cubes both ordinary additive energies equal \(2n^2-n+o(n^2)\), since the energy defined by equal differences equals the energy defined by equal sums.

**Proof.** Split any signed relation of \(2h\) terms into minimal nonempty vanishing signed blocks. Every block contains both signs by positivity. For a minimal block of \(t\le2h\) terms, call a coordinate varying if its exponents differ between these terms. Fix a sufficiently small \(\epsilon>0\) depending only on \(L,h\). If at least \(\epsilon r\) coordinates vary, there is a block of at least \(\epsilon r/(L+1)^{2h}\) indices with one identical nonconstant signature. Fix all other generators. The relation becomes a polynomial in the product of those indexed generators, of degree at most \(L\). The coefficient for each occurring exponent is the signed subsum of the corresponding terms divided by that same product to that exponent. At a minimal relation none of these coefficients can vanish: the associated nonempty group of terms is a proper subset since its signature was nonconstant. So there are at most \(L\) candidate products, each realized by at most one unordered subset. The same conditional sampling bound as above, and a union bound over the bounded number of signs and all at most \((L+1)^{2hr}\) exponent assignments for each possible block shape, exclude all such minimal relations with probability \(1-\exp(-\Omega_{L,h}(r))\) for large enough \(C_{L,h}\).

For the remaining minimal blocks, a size-two block has \(n\) possible equal monomials. Each larger block has at most
\[
 n\sum_{j\le\epsilon r}\binom rj (L+1)^{2hj}\le
 n\,2^{(h_2(\epsilon)+2h\epsilon\log_2(L+1)+o(1))r}
\]
possible assignments: select its varying positions, choose a common digit on the rest, and allow arbitrary digits for its terms on varying positions. A non-permutation equality partitions into at most \(h-1\) minimal blocks, because at least one uses more than two terms. There are only boundedly many partitions. Take \(\epsilon\) so the displayed exponent per block is less than \(\log_2(L+1)/(2h)\). The total non-permutation equalities are then \(O_{L,h}(n^{h-1/2})\) for large \(r\). Permutation equalities contribute \(h!n^h+O_h(n^{h-1})\), since distinct entries account for all but \(O_h(n^{h-1})\) tuples. Cauchy–Schwarz gives the lower bound on \(|hA|\), and multiset counting gives the matching upper bound.

## A deterministic selector criterion

There is a different sufficient condition which holds without any randomness or coprimality distribution hypothesis. In a pairwise coprime binary cube, select \(k=o(r)\) pivot generators and let \(P\) be their product. Let \(B\) be the complementary cube, of rank \(m=r-k\). Then
\[
 |A\pm A|\ge |B\pm PB|\ge |B|\cdot|B\bmod P|.
\]
To see this take a single representative of each residue in \(B\bmod P\); the signed sums of this set with \(PB\) are injective by reduction modulo \(P\). Thus it is enough that \(B\bmod P\) have \(2^{m-o(m)}\) elements.

In particular it suffices that the pivots carry at least \(1/3-o(1)\) of the total logarithmic weight of the generators. To check this put \(W=\log\prod_{g\text{ in }B} g\), \(\alpha=\min(1/2,\log P/W)\), so in this case \(\alpha=1/2-o(1)\). On the layer of words of weight \(j=\lfloor(\alpha-m^{-1/3})m\rfloor\), the average logarithmic value is \(jW/m\). For all sufficiently large \(m\), Markov gives a fraction at least \(m^{-1/3}\) of elements strictly below \(P\). They occupy distinct residues. The layer has \(2^{mh_2(\alpha)-o(m)}=2^{m-o(m)}\) elements by Stirling. This selector criterion says nothing if the weights are uniformly balanced and few pivots cannot distinguish the residue classes.

## Exact uniqueness from polynomial-size pools

With the same fixed digit bound \(L\) and sum length \(h\), set \(K=(L+1)^{2h}\). From pools with \(M/r^K\to\infty\), with probability \(1-o(1)\) **every** \(h\)-term sum is unique as a multiset. The binary two-sum case already holds if \(M/r^{10}\to\infty\).

For a minimal non-permutation block, remove every common monomial factor across its terms. Then the coordinates constant within this block can be omitted from specifying it, and each of the \(t\ge1\) varying positions has a normalized signature of exponents in \(\{0,\ldots,L\}\) with minimum zero. There are at most \(\binom r t K^t\) patterns for fixed block shape. For binary four-term blocks, signatures with exactly one zero are impossible: reducing the signed equation modulo a prime dividing that coordinate's generator would leave a single nonzero term, by coprimality. There are then at most ten varying signatures, so use \(K=10\) in that case. A non-permutation equality of two two-term sums necessarily has one minimal block of four terms.

For a fixed pattern choose a signature block of \(k\ge t/K\) positions. Condition only on the other \(t-k\) sampled generators in the varying positions. Constant positions have already been factored out and are irrelevant. As before, minimality makes the polynomial in the selected product nonzero at every candidate relation, so there are at most \(L\) allowed products. The conditional probability is at most \(L\binom{M-t+k}{k}^{-1}\le L(k/(M-r))^k\). For all large \(r\), \(x\mapsto(x/(M-r))^x\) is decreasing on \([1/K,r]\), so this is at most \(L(t/[K(M-r)])^{t/K}\). With \(\binom rt\le(er/t)^t\), the union bound is at most a fixed multiple of
\[
  \sum_{t=1}^r
  \left(\frac{e K^{1-1/K} r}{(M-r)^{1/K}}\,t^{-(1-1/K)}\right)^t=o(1).
\]
The bounded number of block shapes depends only on \(h\). This exact result is still a selection theorem, not a uniform assertion about fixed cubes.

### An improved polynomial threshold when generator heights are polynomial

For binary cubes, if every pool entry is at most \(r^{C_0}\) for fixed \(C_0\), then \(M\ge r^{5+\epsilon}\) suffices for exact Sidonicity with probability \(1-o(1)\), for every fixed \(\epsilon>0\). To see this use the ten allowed varying signatures in minimal four-term relations. Identify each with its support in \(\{1,2,3,4\}\). Partition the ten signatures into five intersecting pairs
\[
 (1,14),\quad (2,23),\quad (3,34),\quad(4,24),\quad(12,13).
\]
If there are \(t\) varying positions, some pair of classes contains \(k+\ell\ge t/5\) of them. When only one class of the pair is used, apply the one-product conditional bound. Otherwise condition on all the other varying positions. With \(P,Q\) the two class products, the resultant relation has form \(aPQ+bP+cQ+d=0\). At a minimal relation \(a\ne0\): the intersecting supports supply the terms containing both products, and a zero coefficient would give a proper vanishing subsum. Moreover \(bc-ad\ne0\), since
\[
 (aP+c)(aQ+b)=bc-ad
\]
and a vanishing factor would mean that the terms containing \(Q\), or those containing \(P\), form a proper zero subsum. The nonzero integer on the right has magnitude at most \(\exp(O_{C_0}(t\log r))\), since constant positions have been divided out. The standard divisor bound \( \log\tau(u)=O(\log(2u)/\log\log(3u))\) shows there are at most \(2\tau(|bc-ad|)=r^{o(t)}\) candidate pairs of products, uniformly for \(1\le t\le r\). Each pair can be realized by at most one pair of disjoint unordered subsets, by coprimality. Its probability is bounded by the reciprocal of \(\binom{M-t+k+\ell}{k+\ell}\binom{k+\ell}{k}\), hence by \((t/(M-r))^{k+\ell}\). Union bound over \(\binom rt 10^t\) normalized patterns and then over \(t\) gives a convergent geometric upper bound tending to zero since
\[
  \binom rt 10^t\,r^{o(t)}(t/(M-r))^{t/5}
  \le \bigl(10e\,r^{1+o(1)}(M-r)^{-1/5} t^{-4/5}\bigr)^t .
\]
This numerical-height restriction is needed only for this smaller polynomial threshold, not for the linear-pool asymptotic result.
