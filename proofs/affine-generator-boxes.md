# Quadratic signed sums for boxes with affine generators

**PROVEN.** A deterministic class of bounded-span affine generators has many signed sums even when the generators have nearly identical logarithms. The method is polynomial leading-coefficient recovery, not dominance of a few generator heights. It uses a theorem of Borwein, Erdélyi and Kós; no priority or formal verification is claimed.

Let \(a_1,\ldots,a_r\) be distinct integers in \([0,W]\), \(c\ge1\) and \(b\) integers, \(k\ge2\), and define
\[
 g_i(x)=c(x+a_i)+b,\qquad
 A_x=\Big\{\prod_i g_i(x)^{e_i}: e_i\in\{0,\ldots,k-1\}\Big\}.
\]
Fix a number of summands \(h\ge2\) and any signs. Require
\[
 x>1+2h\big(c(1+W)+|b|\big)^{(k-1)r}
\]
and \(g_i(x)>0\) (the explicit lower bound already implies positivity). Then \(|A_x|=k^r\). Set \(D=\lceil C\sqrt{W(1+\log k)}\rceil\) for a sufficiently large absolute constant. If \(D=o(kr)\), then
\[
 |\sigma_1 A_x+\cdots+\sigma_h A_x|\ge |A_x|^{h-o(1)}.
\]
If \(D=O(k\sqrt r)\), then the right side improves to \(\gg_h |A_x|^h\), with the implicit constant also depending on the bound for \(D/(k\sqrt r)\). In particular binary cubes (\(k=2\)) have a positive quadratic proportion for \(W=O(r)\), including consecutive offsets, and exponent \(2-o(1)\) for \(W=o(r^2)\).

## Recover a word from leading coefficients

Write \(P_e(T)=\prod_i(c(T+a_i)+b)^{e_i}\) and \(d(e)=\sum_i e_i\). If two words of the same degree agree on coefficients of \(T^{d(e)},\ldots,T^{d(e)-D}\), they are equal; coefficients at negative exponents can be taken as zero. Indeed divide out the common leading factor \(c^{d(e)}\), apply Newton's identities to the multisets of offsets \(a_i+b/c\) counted with multiplicities \(e_i\), and translate the resulting power sums back to the offsets \(a_i\). This gives
\[
 \sum_i(e_i-e'_i)a_i^\ell=0\qquad (0\le \ell\le D).
\]
For \(D>d(e)\) the entire polynomials have already agreed, and equality follows from the distinct roots. Otherwise the displayed power sums imply that \(Q(U)=\sum_i(e_i-e'_i)U^{a_i}\) vanishes at \(1\) to order at least \(D+1\), by expressing falling factorials as polynomials in \(a_i\). If \(e\ne e'\), strip the lowest nonzero power of \(U\); the remaining polynomial has degree at most \(W\), constant coefficient of absolute value at least one, and coefficients of absolute value at most \(k-1\). The upper bound for \(\kappa_\infty(W,L)\) at \(L=1/(k-1)\) recorded in the introduction of [Borwein–Erdélyi–Kós, Acta Arithmetica 159 (2013)](https://kosgeza.web.elte.hu/publications/387-396.pdf) forbids order \(D+1\). Their Theorem 2.1 at \(L=1\) also suffices in the binary case.

Now choose \(h\) disjoint ascending bands of degrees with gaps bigger than \(D\). Each role in an ordered tuple is assigned its own band. In an equality of signed polynomial sums the largest band's terms must have the same degree, since no lower band can cancel the leading coefficient. The next \(D\) coefficients are unaffected by lower bands. Recover the largest word, subtract, and repeat. Distinct tuples in this restricted domain therefore give distinct signed polynomial sums, for every fixed choice of signs.

There is no loss upon integer evaluation beyond the stated threshold. Each linear factor has sum of coefficient absolute values at most \(K=c(1+W)+|b|\); any difference of two signed \(h\)-term polynomial sums has that norm at most \(2hK^{(k-1)r}\). Its coefficients are integers and its leading coefficient has absolute value at least one unless the difference is zero. The usual Cauchy root bound excludes a real root \(x>1+2hK^{(k-1)r}\). The same bound applied to differences of individual products, which are nonzero by distinct roots, gives \(|A_x|=k^r\). No coprimality is needed for injectivity at such \(x\).

## Elementary numerical bound for binary words

For \(k=2\), the multiplicity input has a short self-contained proof, with \(D=2\lceil\sqrt{2W}\rceil-2\). In fact after removing the initial monomial from a nonzero \(Q\), suppose its first coefficient is \(\pm1\), all the others have absolute value at most one, and its moments through degree \(D\) vanish. Put \(m=\lceil\sqrt{2W}\rceil\). For \(0\le j\le W\) write \(\cos\theta=1-2j/W\) and define
\[
 F(j)=\left(\frac{\sin(m\theta/2)}{m\sin(\theta/2)}\right)^4,\qquad F(0)=1.
\]
The squared sine ratio is the normalized Fejér kernel, a polynomial of degree \(m-1\) in \(\cos\theta\) (expand the square of a finite geometric sum). Thus \(F\) is a polynomial of degree at most \(2m-2\) in \(j\). For \(j\ge1\), \(\sin^2(\theta/2)=j/W\), so
\[
 \sum_{j=1}^{W} F(j)\le (W/m^2)^2\sum_{j\ge1}j^{-2}<1/2.
\]
The constant term of \(\sum_j [U^j]Q\,F(j)\) contributes \(\pm1\), and the rest have total magnitude less than \(1/2\), contradicting moment cancellation. Multiplying or dividing \(Q\) by a power of \(U\) preserves the vanishing order at one, justifying the stripping step. The case \(W=0\) has at most one generator and needs no estimate.

For two summands one can use **all** ordered pairs with \(d(e)-d(e')\ge D+1\), not just fixed bands: the degree of the output reads the larger degree, its top coefficients recover that word, and subtraction recovers the other. The sharper evaluation bound works on this whole family because any two representations with the same larger degree both have their other term at least \(D+1\) degrees below it. For binary words the number of such pairs is exactly \(\sum_{j\ge r+D+1}\binom{2r}{j}\) by complementing the second word. The full cube need not be Sidon: consecutive affine generators satisfy \(g_1+g_4=g_2+g_3\) whenever \(r\ge4\).

The larger Cauchy evaluation bound also works for generators \(c_i(x+a_i)\) with separate positive integer slopes: take \(K=\max_i c_i(1+a_i)\) in that bound. After identifying equal degree and equal leading coefficient, divide by the latter before applying the same moment argument. No bound on \(c_i\) is used for the word count, but the stated sharper evaluation bound with common slope is not asserted in this case.

## Counting words in the bands

If \(D=O(k\sqrt r)\), choose \(h\) bands of width a fixed multiple of \(k\sqrt r\) near the mean degree \(r(k-1)/2\), separated by gaps larger than \(D\). A sum of \(r\) iid uniform digits from \(\{0,\dots,k-1\}\) has standard deviation comparable to \(k\sqrt r\); the standardized third absolute moment of one digit is bounded uniformly in \(k\). Berry–Esseen therefore gives each band positive limiting lower probability, uniformly for the indicated bounds on \(D/(k\sqrt r)\).

For \(D=o(kr)\), let \(m=\lceil(D+8k\sqrt r+1)/(k-1)\rceil\), \(w=(h-1)m=o(r)\). In role \(\ell\in\{1,\ldots,h\}\) fix \((\ell-1)m\) of the first \(w\) digits to \(k-1\), all other digits among the first \(w\) to zero. Allow the last \(r-w\) digits' sum within \(2k\sqrt r\) of its mean. Chebyshev gives at least a constant proportion of \(k^{r-w}\) possibilities for each role. The resulting intervals of total degrees have gaps bigger than \(D\) by the choice of \(m\). Thus the injective image has size at least a constant (depending on \(h\)) times \(k^{h(r-w)}\), as claimed.

## A smaller evaluation threshold

The evaluation requirement can be weakened to \(z>B_*+2hB_*^{D+1}\), where \(z=x+b/c\) and \(B_*=\max(2,(k-1)r(W+1))\). In the difference between two distinct tuples, first cancel all identical words in the largest bands, and let \(d_*\) be the largest remaining degree. In the variable \(z\), normalize by \(c^{d_*}\). The leading nonzero coefficient is at degree \(d_*-j\) for \(0\le j\le D\), by leading-coefficient recovery and the band separation. Its absolute value is at least one: only top-degree terms contribute at that first index (if top degrees differ, \(j=0\)); the normalized top-degree polynomials are monic products with integer offsets. Every coefficient at degree \(d_*-\ell\) has absolute value at most \(2h B_*^\ell\), since a term of degree \(d'\le d_*\) contributes a factor \(c^{d'-d_*}\le1\) times an elementary symmetric sum of order \(\ell-(d_*-d')\), bounded by \(B_*^\ell\). Relative to \(z^{d_*-j}\), the sum of magnitudes after the leading coefficient is at most \(2hB_*^{j+1}/(z-B_*)<1\). This rules out a root under the weaker requirement. The same proof for individual product differences has at most two terms. In particular with binary consecutive offsets, \(\log z=O_h(\sqrt r\log r)\) suffices with a large enough constant.

For concrete pairwise coprime binary examples with no spread in log sizes, take \(a_i=i-1\), \(b=1\), and \(c\) divisible by all primes up to \(r\). A common prime divisor of \(g_i(x),g_j(x)\) would divide \(c(i-j)\); all of its prime factors divide \(c\), impossible since each generator is \(1\bmod c\). For each \(r\), the logarithmic weights can be arbitrarily close by taking \(x\) large. This is a class result, not a bound for unrestricted cubes or for every \(x\) in the affine family.
