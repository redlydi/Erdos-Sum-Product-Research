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
