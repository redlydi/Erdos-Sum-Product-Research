# Arbitrary multipliers with spread p-adic valuations

**PROVEN.** Let \(B,G\subset\mathbb Q^\times\) be finite nonempty, \(A=BG\), \(n=|A|\). Fix any prime \(p\) and put
\[
 \kappa=\max_{j\in\mathbb Z}|\{g\in G:v_p(g)=j\}|,\qquad
 U=(\kappa/|G|)\log_2|B|.
\]
If, as \(n\to\infty\), \(U=o(1)\) and \(\log|G|=o(\log n)\), then
\[
 \min(|A+A|,|A-A|)\ge n^{2-o(1)} .
\]
The bounds are uniform in \(p\) and all sizes and heights of individual rational numbers. The products \(BG\) may have multiple representations. No bibliographic priority is claimed.

In particular, for any rational \(q\notin\{0,1,-1\}\) and
\[
 A=B\{1,q,\ldots,q^{d-1}\},\qquad d/\log n\longrightarrow\infty,
\]
the same result holds even when \(\log d\) is not \(o(\log n)\). This extends the near-quadratic conclusion to complete long multiplier progressions with no height or rank assumption on \(B\).

## A uniform local entropy inequality

All entropies below are in bits. Let \(D,E\) be independent digits in \(\mathbb Z/p\mathbb Z\), with entropies \(a,b\). Their convolution loss \(L=a+b-H(D\pm E)=H(D,E\mid D\pm E)\) is at most \(\min(a,b)\), since conditioning on either digit makes the sum or difference a translate of the other.

For \(0<\delta<1/4\) and \(a,b\le\delta\), a stronger bound is
\[
 L\ll (a+b)/\log_2(1/\delta),
\]
with absolute constant. Let \(\alpha,\beta\) be the probabilities that \(D,E\) depart from their respective modes. Entropy is at least the negative logarithm of the largest atom, so \(\alpha,\beta\le\delta\), and \(a\ge h_2(\alpha)\ge\alpha\log_2(1/\alpha)\), likewise for \(b\). Reveal first whether both digits are nonmodal, which costs at most \(h_2(\alpha\beta)\) bits. If not both, the output determines whether neither changed, and if exactly one changed a single bit identifies which, then identifies the two digits. This adds at most \(\alpha+\beta\) to the expected cost. If both changed, knowing the output leaves entropy at most the smaller entropy of the conditional digits because they remain independent before revealing the output. This costs at most \(\min(\beta a,\alpha b)\) after multiplying by \(\alpha\beta\). Using \(h_2(s)\le s\log_2(1/s)+2s\) and the displayed entropy lower bounds yields the claim, including zero probabilities by continuity. In particular this reasoning has no \(\log p\) factor.

## Spread the digit entropy

Scale \(B,G\) separately by powers of \(p\) so all entries are \(p\)-integral; scaling preserves the desired cardinalities. Choose \(B_0,G_0\) independently uniformly on \(B,G\), put \(X=B_0G_0\), and let \(Y\) be an independent copy. Let \(X_s\) be its base-\(p\) digit at position \(s\ge0\), with \(X_{<s}\) the preceding digits, understood by reduction modulo powers of \(p\) also for rational \(p\)-integers. Write
\[
 e_s=H(X_s\mid X_{<s})=u_s+I_s,\quad
 u_s=H(X_s\mid X_{<s},G_0),\quad
 I_s=I(X_s;G_0\mid X_{<s}).
\]
Choose a finite truncation \(N\) long enough to distinguish all elements of \(B,G,A\) and all signed output values in their respective sets. The chain rule gives \(\sum_{s<N}e_s=H(X)\), \(\sum I_s\le H(G_0)=\log_2|G|\). Given \(G_0=g=p^j u\) with \(u\) a unit, multiplication first shifts digits by \(j\) and then applies a bijection on each successive residue level. Thus \(H(X_s\mid X_{<s},G_0=g)\) is exactly the corresponding digit entropy of \(B_0\) at \(s-j\), or zero for \(s<j\). Average over \(g\): each shift has mass at most \(\kappa/|G|\), and the sum of the digit entropies of \(B_0\) is \(\log_2|B|\). Hence \(u_s\le U\) for every \(s\).

Apply the entropy chain rule to \(Z=X\pm Y\bmod p^N\). At each digit, conditioning on \(X_{<s},Y_{<s}\) determines the lower output digits and the carry; the next output entropy, conditional on those prefixes, is at least the sum of the two conditional digit entropies minus their local convolution loss. The two input prefixes are independent. If the two digit entropies are both at most \(\delta\), the local inequality bounds the aggregate loss over such cases and all positions by \(O(H(X)/\log_2(1/\delta))\). For the other cases, let \(a_s,b_s\) be the corresponding random conditional entropies. The expectation of their loss is at most
\[
  \mathbb E[b_s\,\mathbf 1_{a_s>\delta}+a_s\,\mathbf 1_{b_s>\delta}]
  =2e_s\,\Pr(a_s>\delta).
\]
Since \(\sum_s \Pr(a_s>\delta)\le H(X)/\delta\), and \(e_s=u_s+I_s\), their total loss is at most \(2UH(X)/\delta+2H(G_0)\). Thus
\[
 H(X\pm Y)\ge 2H(X)-O\bigl(H(X)/\log_2(1/\delta)+UH(X)/\delta+H(G_0)\bigr).
\]
By conditioning on \(G_0\), \(H(X)\ge\log_2|B|\ge\log_2 n-\log_2|G|\). Choose \(\delta\) tending to zero with \(U/\delta\to0\) (for instance \(\sqrt U\) when \(U>0\) is small). Finally entropy is bounded above by the logarithm of the support size.

## Long progressions even with overlaps

For \(q\notin\{0,\pm1\}\), some prime has \(v_p(q)\ne0\). Replace \(q\) by its inverse and rescale \(B\) if necessary to make this valuation positive. Partition \(A\) by orbits under multiplication by \(q^\mathbb Z\). In each orbit the exponent set is a finite union of integer intervals of length \(d\), so every maximal interval of consecutive exponents has length at least \(d\). Set \(h=\min(d,\lceil(\log_2 n)^2\rceil)\). In each interval keep disjoint full consecutive blocks of length \(h\) and discard the final remainder. This retains at least half the points. Let \(B'\) be their initial elements. The retained set is \(A'=B'\{1,q,\ldots,q^{h-1}\}\); the multiplier valuations are distinct, \(\log h=o(\log n)\) and \(U\le\log_2 n/h=o(1)\). Apply the theorem to \(A'\) and use \(A'\subseteq A\). Neither the group rank of \(B'\) nor its coefficient heights enter the estimate.

## Larger multiplier sets: charge only what the valuation fails to reveal

Even \(|G|\) may be polynomial in \(n\). Let \(V=v_p(X)\),
\(\alpha=\kappa/|G|\), and \(J=H(G_0\mid V)\). The conclusion still holds if \(\alpha\log n=o(1)\) and \(J=o(\log n)\).

First \(H(X)=H(B_0)+H(G_0)-H(G_0\mid X)\ge\log_2(|B||G|)-J\ge\log_2 n-J\), since \(X\) together with \(G_0\) determines \(B_0\), and \(V\) is a function of \(X\). Also
\[
 e_s\le H(X_s\mid X_{<s},G_0)+I(X_s;V\mid X_{<s})+
 I(X_s;G_0\mid V,X_{<s}).
\]
The first term is at most \(\alpha\log_2|B|\) as above, and the sum of the last terms is at most \(J\). For the middle term, if any previous digit is nonzero then \(V\) is already known. Otherwise \(V\ge s\); the only information about \(V\) carried by \(X_s\) is whether \(V=s\), since \(V=s\) exactly when that digit is nonzero, and otherwise the digit is zero. Thus this information is at most \(h_2(\Pr(V=s))\le h_2(\alpha)\) when \(\alpha\le1/2\): \(V\) is a sum of independent valuations and its largest atom is no larger than that of \(v_p(G_0)\). Repeat the entropy-loss argument with \(U=\alpha\log_2|B|+h_2(\alpha)\) and \(J\) replacing \(H(G_0)\). In particular if \(B\) has constant valuation and the valuations on \(G\) are distinct, then \(J=0\). Neither argument requires a fixed prime as \(n\) grows.

## A short-grid obstruction

Let \(B\) be the first \(m\) positive odd integers and \(G=\{2^i:0\le i<d\}\). Then \(n=md\) by distinct odd parts and valuations, but \(|A+A|<2^{d+1}m\). Taking \(d=\lfloor c\log_2 m\rfloor\) for any fixed \(0<c<1\) gives \(|A+A|\le n^{1+c+o(1)}\). Thus a progression with only a small constant times \(\log n\) levels cannot guarantee the near-quadratic conclusion for the sumset alone.

## A positive quadratic proportion for polynomial-length progressions

If \(d\ge n^\varepsilon\) for any fixed \(\varepsilon>0\), the same arbitrary overlapping progression model satisfies \(\min(|A+A|,|A-A|)\gg_\varepsilon n^2\), uniformly in \(q,B\). More generally when \(d/\log n\to\infty\) the entropy loss from \(2\log_2 n\) is \(O(\log n/\log(d/\log n))\).

Indeed take \(h=\lfloor d/2\rfloor\) and orient \(q\) so \(w=v_p(q)>0\). In each maximal exponent interval of length \(l\ge d\), retain every full block of length \(h\) whose initial element \(b'\) has \(\lfloor v_p(b')/w\rfloor\equiv0\bmod h\). There are at least \(\lfloor l/h\rfloor-1\) retained blocks, so at least a third of all points survive: for \(l\ge2h\), \(\lfloor l/h\rfloor-1\ge l/(3h)\). Along each orbit \(\lfloor v_p(x)/w\rfloor\) increases by exactly one per multiplication by \(q\), so this aligns blocks unambiguously. Now for the retained uniform \(X=B'_0 q^I\), the valuation recovers \(I\) as \(\lfloor v_p(X)/w\rfloor\bmod h\). Thus \(J=0\) in the preceding extension, \(\alpha=1/h\), and \(U\ll\log n/h\) after including \(h_2(1/h)\). Choose \(\delta\) comparable to \(\sqrt{\log n/h}\); the entropy inequality gives the stated loss, using also \(H(X)\ge\log_2(n/3)\). In the polynomial case the loss is \(O_\varepsilon(1)\), proving the positive proportion.

## Fixed signed sums and an obstruction to near-uniqueness

**PROVEN.** For any fixed $k\ge2$ and signs $\sigma_i\in\{-1,1\}$, all the profile and support estimates extend to $\sum_{i=1}^k\sigma_i X_i$ for iid copies and to $\sigma_1 A+\cdots+\sigma_k A$, with leading factor $2$ replaced by $k$, constants depending on $k$, and $0<\delta\le e^{-2}/k^2$. In particular the geometric blocks with $d\ge n^\varepsilon$ have signed sumsets of size $\gg_{k,\varepsilon}n^k$.

Indeed, condition on all $k$ prefixes. If all the conditional digit entropies $a_i$ are at most $\delta$, add digits successively using the local entropy bound above at threshold $k\delta$. Intermediate entropies are at most $k\delta$, the next digit is independent of the partial sum, and $\log(1/(k\delta))\ge\tfrac12\log(1/\delta)$. The total loss is $O_k(\sum_i a_i/\log(1/\delta))$. Otherwise, the sum entropy is at least $\max_i a_i$, so the loss is at most $\sum_{i\ne l}a_i 1_{a_l>\delta}$: choose a maximal index $l$ and bound by the sum of the others. Its mean is $k(k-1)e_j\Pr(a_1>\delta)$, to which the same digit-profile proof applies.

**REFUTED strengthening.** Even complete long blocks do not force almost all pair sums to be unique up to permutations. Fix an integer $q\ge3$ and take
$$
 A=\{q^i(1+q^j):0\le i<m,\ 1\le j\le m\}.
$$
Base-$q$ digits give $n=m^2$ and $d=m$. Every four distinct exponents in $\{0,\dots,m-1\}$ give three pairings, hence three different two-element multisets of $A$ summing to the same number. Different quadruples of exponents give different sums by their digits. Therefore $\binom{n+1}{2}-|A+A|\ge2\binom m4\gg n^2$.
