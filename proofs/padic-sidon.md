# An exact Sidon criterion for binary multiplicative cubes

**PROVEN.** Let \(p\) be prime and \(g_1,\ldots,g_r>1\) integers. Write \(w_i=v_p(g_i-1)>0\) and order indices so \(w_i\) strictly increase. For odd \(p\), suppose no two distinct weights have sum equal to another weight. For \(p=2\), suppose \(w_1\ge2\), consecutive gaps are at least 2, and no \(w_i+w_j\), \(i<j<k\), belongs to \(\{w_k,w_k+1\}\). For example, take all weights distinct odd integers for odd \(p\), or all weights distinct and \(2\bmod 4\) for \(p=2\).

The set \(A\) of all generator subproducts has \(n=2^r\) distinct members and is Sidon in the sense that \(x+y=x'+y'\) implies equality of the unordered pairs, with repetitions allowed. Consequently
\[
 |A+A|=n(n+1)/2,\qquad |A-A|=n(n-1)+1.
\]
If the generators are pairwise coprime the [primitive energy conjecture](../conjectures/primitive.md) holds here in its exact minimum form, \(\sum_s R(s)^2=2\cdot3^r-1\). There is no claim of bibliographic priority.

## Proof

For distinct index sets \(I,J\), let \(u(I)\) denote their subproducts. Factoring out the common subproduct and expanding the products in \(g_i-1\) shows
\[
 v_p(u(I)-u(J))=\min_{i\in I\triangle J} w_i .
\]
Indeed exactly one first-order term has lowest valuation and every higher-order term has strictly larger valuation. This proves injectivity.

Suppose two sums are equal but their total digits on the generators differ. Let \(k\) be the first discrepancy in increasing order of the \(w_i\). Truncate the four products to earlier indices and let \(F_0=x_0+y_0-x'_0-y'_0\) be the truncated signed sum. Let \(\Delta\in\{-2,-1,1,2\}\) be the signed total digit at \(k\), and \(d=v_p(\Delta)\). When \(p\) is odd, \(d=0\); for \(p=2\), \(d\le1\). Earlier products are \(1\bmod p^{d+1}\) and all higher factors equal \(1\bmod p^{w_k+d+1}\) under the gap conditions. Restoring the factors therefore changes \(F_0\) by \((g_k-1)\Delta\bmod p^{w_k+d+1}\), which has valuation exactly \(w_k+d\). For the full equality to hold we must have \(v_p(F_0)=w_k+d\).

Every earlier digit total is the same on the two sides. Take the common factor \(H\) of generators used twice on each side. The earlier generators used once on each side partition into four categories, according as their two locations are \((x,x'),(x,y'),(y,x'),(y,y')\). Let \(B_1,B_2,B_3,B_4\) be the respective subproducts. Then
\[
 F_0=H(B_1B_2+B_3B_4-B_1B_3-B_2B_4)=H(B_1-B_4)(B_2-B_3).
\]
If nonzero its valuation is \(w_i+w_j\) for distinct indices \(i,j<k\), by the first formula and disjointness. This is impossible by hypothesis; a zero value also contradicts the required finite valuation. All total digits must agree. Thus \(xy=x'y'\); sum and product determine the two roots of the same quadratic, as claimed. The difference assertion follows by transposing an equality of differences to an equality of sums. In the coprime case there are \(3^r\) ordered primitive pairs: \((1,1)\) alone has multiplicity 1, all others have multiplicity 2 under transposition.

## Examples and failure of the distinct-only criterion

For any listed weights, choose \(g_i=1+p^{w_i}\prod_{j<i}g_j\). The earlier generators are all \(1\bmod p\) and each new one is coprime to all earlier ones, so the hypotheses hold. If the criterion holds on \(r-o(r)\) coordinates of a larger cube, restricting to those coordinates already gives exponent \(2-o(1)\).

Distinct weights alone are **not** sufficient for exact Sidonicity. At \(p=3\), the pairwise coprime generators \((4,73,55)\) have weights \((1,2,3)\), and \(4\cdot73+1=4\cdot55+73=293\) is a collision between primitive pairs. This does not refute the asymptotic primitive energy conjecture.

## Sparse resonances: a quantitative extension

Keep the spacing assumptions, but allow forbidden sums. For each \(i\), let \(t_i\) count indices \(j>i\) for which \(w_i+w_j=w_k+d\) for some \(k>j\), with \(d=0\) for odd \(p\) and \(d\in\{0,1\}\) for \(p=2\). Then
\[
 |A+A|\ge 2^{\,2r-i-1}(3/4)^{t_i}.
\]
Choose pairs whose first single digit (total digit 1) is \(i\), and orient it into \(x\). Each earlier position may be 00 or 11; at each candidate \(j\) forbid the single digit oriented into \(y\); all other later digits are free. This gives exactly the displayed number of pairs. For a collision within these pairs the first discrepancy in total digits must be at \(k>i\). In the factorization above, the earliest single \(i\) goes into \(B_1\) and supplies the valuation of \(B_1-B_4\). If the other factor is nonzero its minimum occurs at a \(j\) in \(B_2\) or \(B_3\) and therefore the two pairs orient this single in opposite ways. For \(w_i+w_j\) to equal \(w_k+d\), this \(j\) must be a candidate, at which opposite orientations were forbidden. Thus the sum distinguishes the selected pairs. In particular it suffices to have \(i=o(r)\), \(t_i=o(r)\); for odd primes one may take \(w_1=1\) and all remaining weights even, regardless of resonances among the latter.
