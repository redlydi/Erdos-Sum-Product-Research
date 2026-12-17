# Padding barrier: popularity does not control every Fourier witness

This note gives an explicit limit of the [anchored Fourier strategy](dot-ac-asymmetric-affinity.md). A scalar witness may be padded to make the support of the witness product, its entropy, and even its additive Fourier constant large, without changing any of the original scalar affinities. This does **not** preclude finding a better witness, and does not give a counterexample to (AC).

## 1. Multiplicative padding preserves every affinity exactly

Let \(A,B\) be finite positive-rational subprobability measures for a finite set \(S\) of positive rational moves. Write \(P\) for the finite set of primes involved in the numerators or denominators of \(S\), \(\operatorname{supp} A\) and \(\operatorname{supp} B\). Take a fresh prime \(p\notin P\), an integer \(M\ge1\) divisible by \(p\) and by each prime in \(P\), an integer \(L\ge1\), and a finite set \(V\) of nonnegative integer exponents. Define tags
\[
 \mathcal T=\{p^v/(1+Mj):v\in V,\ 1\le j\le L\}.
\]
All tags are distinct: \(p\)-valuation determines \(v\), and \(j\) then follows. Every tag has zero valuation on \(P\). Multiply both original measures by an independent uniform tag. Within each padded support the representation as original point times tag is unique: the equality of two such products forces the original points equal, because a quotient of original points is supported on \(P\) and a quotient of tags uses no prime in \(P\). The same separation shows that, for every \(s\in S\), an equality \(b\,t'=s\,a\,t\) with \(a,b\) original reference points requires both \(b=sa\) and \(t=t'\). The affinity of the pushed measures for \(s\) is therefore **exactly** its old value, by summing equal-tag matches. In the equal, uniform reference-set case this also preserves ordinary fractional multiplicative overlap exactly.

For any fixed \(k_0\) choose \(V\) of size \(L'\) whose equal-length sums up to \(k_0\) determine their multisets, for instance distinct powers of \(k_0+1\). For \(1\le k\le k_0\), keep just tags with \(j=1\) when forming \(k\)-fold products in the padded second support. Its product set then has size at least
\[
 |(\operatorname{supp}B)^{(k)}|\,|kV|
 \ \ge\ |(\operatorname{supp}B)^{(k)}|(L')^k/k!.
\]
Indeed the \(p\)-valuation distinguishes the tag exponent sum, and for fixed tag sum the original product is recoverable. Taking both \(L,L'\) polynomial in \(N\) retains polynomial support size while allowing arbitrary fixed powers of extra growth. Also, for probability measures (or upon normalization), the entropy of each padded reference is exactly its original entropy plus \(\log|\mathcal T|\), by injectivity and independent tags.

## 2. This padding can enlarge the actual Fourier constant

Suppose the second anchor support on the other side is some nonempty \(B'\) (here a set). The anchored walk uses the inverse product of the two second supports. After padding only the first side, this set contains a scaled copy of
\[
 \{1+Mj:1\le j\le L\}
\]
by fixing one original point in \(\operatorname{supp}B\), one point in \(B'\) and one tag exponent \(v\). In the squared normalized convention of the companion notes, for any fixed \(t\ge2\) it follows that
\[
 \lambda_t((\operatorname{supp}B_{\rm padded}\,B')^{-1})
 \ge c_t L^{1-1/t}.
\]
To see this take uniform normalized Fourier coefficients \(1/\sqrt L\) on this progression and zero elsewhere. After removing the translation and applying a nonzero frequency dilation, the sum is the normalized sum over \(1,\ldots,L\). On an interval of length \(c/L\) about frequency zero its absolute value is at least \(c'\sqrt L\), which gives the claimed squared \(L^{2t}\) lower bound. Thus even the Fourier factor, not just the raw size estimate, can be made large in an admissible **given** witness for exactly the same moves and with exactly the same affinities.

This identifies a necessary distinction in future arguments: a Fourier bound must rely on the special way inverse witnesses are produced, or on selecting or trimming a suitable witness. It cannot be inferred for an arbitrary scalar witness from its support being polynomial and its affinities being large. The padding deliberately does not preserve such additional selection or minimality properties.