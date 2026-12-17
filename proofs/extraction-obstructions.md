# Two obstructions to low-rank extraction shortcuts

**PROVEN.** These examples limit specific proof strategies. Neither is a counterexample to the integer sum–product conjecture.

## The compatibility extraction loss in ABP cannot be reduced to exponential in k

Consider the second part of [Agrawal–Bloom–Petridis, Lemma 1](https://arxiv.org/html/2512.04931v2#S3), comparing subsets whose common prime factors lie in a small exceptional set. Fix \(C>0\), let \(k\to\infty\), put \(r=\lfloor k^2/\log k\rfloor\) (natural log), and let \(A=B\) consist of all squarefree products of exactly \(k\) among \(r\) distinct primes. For a prime set \(S\) of size at most \(Ck\), call \((a,b)\) compatible if their common prime support is contained in \(S\).

If \(I\) is the support of \(a\), a uniform support of \(b\in B\) avoids \(I\setminus S\) with probability
\[
  \frac{\binom{r-|I\setminus S|}k}{\binom rk}
  \le \exp(-k|I\setminus S|/r).
\]
Thus when \(|I\setminus S|\ge\lceil2r/k\rceil\) this probability is at most \(e^{-2}\). For half of the pairs of \(A'\times B\) to be compatible, at least the fixed fraction \((1/2-e^{-2})/(1-e^{-2})\) of the supports in \(A'\) must have fewer than \(\lceil2r/k\rceil\) elements outside \(S\). Such a support has at least \(u=k-\lceil2r/k\rceil+1=k-O(k/\log k)\) elements in \(S\). In an ordered sample of \(k\) distinct indices from \(r\), the probability that any \(u\) designated slots belong to \(S\) is at most \((|S|/r)^u\). Union bound over the designated slots implies
\[
 |A'|/|A|\ \ll\ 2^k(Ck/r)^u
  =\exp\bigl(-k\log k+O_C(k\log\log k)\bigr).
\]
This matches the leading \(-k\log k\) scale of the cited extraction loss, even allowing \(Ck\) rather than \(k\) primes. It concerns only the stated compatibility extraction; indeed in this example product counting already gives near-quadratic growth, since any product has at most \(2^{2k}\) ordered representations and \(\log|A|\sim k\log k\).

## The full cube cannot be nearly covered by few low-rank flats

An affine flat of dimension \(d\) intersects \(\{0,1\}^r\) in at most \(2^d\) vertices. Choose \(d\) coordinates whose linear functionals span the dual of the flat's direction space. The projection is injective on the flat, and the projected vertices have only \(2^d\) possibilities. Hence a union of \(K\) flats of dimensions at most \(d\) covers at most \(K2^d\) vertices.

The valuation vectors of a binary coprime cube are an injective linear image of \(\{0,1\}^r\) (the disjoint generator supports give independent columns). Thus a subpolynomial number \(n^{o(1)}\) of affine flats cannot cover \(n^{1-o(1)}\) elements of its \(n=2^r\) vertices unless some dimension is \((1-o(1))r\). This is an obstruction to arguments that first prescribe a dense cover by few sublogarithmic-rank exact flats; it does not apply verbatim to height perturbations or to arbitrary valuation-decision structures.

Likewise no test using only a prescribed finite family of residue reductions can certify all near-quadratic cube sumsets. For arbitrary primes \(P\) and fixed depths \(d_p\ge1\), put \(D=\prod_{p\in P}p^{d_p}\), and recursively choose \(g_i=1+D\prod_{j<i}g_j\) (take \(D\ge2\)). These generators are pairwise coprime and every cube element equals 1 modulo \(D\), so every sum has the same residue modulo every monitored \(p^{d_p}\). This is a failure of fixed residue separation, not a bound for the actual integer sumset.
