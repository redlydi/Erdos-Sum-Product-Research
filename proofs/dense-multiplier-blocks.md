# Dense subsets of multiplier blocks and the logarithmic threshold

**PROVEN.** This note strengthens the [valuation entropy theorem](entropy-multipliers.md) and shows its logarithmic threshold is sharp in order for the sumset alone. It does not give a counterexample to sum–product. No priority claim or external review.

Let \(q\in\mathbb Q\setminus\{0,\pm1\}\), \(\mathcal M=B\{1,q,\ldots,q^{d-1}\}\) with \(B\subset\mathbb Q^\times\), \(|\mathcal M|=n_0\), and let \(A\subseteq\mathcal M\) have size \(n=\gamma n_0\). There is no assumption on how \(A\) is distributed within individual blocks. When \(\gamma d/\log_2 n_0\to\infty\), the logarithmic loss from \(2\log_2 n\) for either signed sumset is at most
\[
 O\left(\frac{\log_2 n}{\log_2(\gamma d/\log_2 n_0)}\right).
\]
Thus if \(d\ge n_0^\varepsilon\) and \(\gamma=n_0^{-o(1)}\), there is a uniform positive quadratic proportion \(\min(|A+A|,|A-A|)\gg_\varepsilon n^2\). The same proof gives a positive \(n^h\) proportion for any fixed \(h\) signed summands. For negative \(q\), use \(q^\mathbb Z\)-orbits and a prime of nonzero valuation; the unit at each digit level may be negative but is still a bijection on residues.

## Padding, not discarding

Orient \(q\) so \(w=v_p(q)>0\) at some prime \(p\). Partition \(\mathcal M\) into maximal consecutive exponent runs in its \(q^\mathbb Z\)-orbits. Each run has length at least \(d\). Pad it by fewer than \(d\) steps at each end so it becomes a union of whole length-\(d\) blocks whose initial \(\lfloor v_p(\cdot)/w\rfloor\) is zero modulo \(d\). Merging duplicate blocks, the padded set \(\widetilde{\mathcal M}\) has size at most \(3n_0\) and still contains all of \(A\).

The padded set has the unique representation \(B_0q^I\), with \(B_0\) uniform on block starts and \(I\) uniform on \(\{0,\ldots,d-1\}\) independent. The valuation reveals \(I\) as \(\lfloor v_p(B_0q^I)/w\rfloor\bmod d\). By the [valuation entropy argument](entropy-multipliers.md#larger-multiplier-sets-charge-only-what-the-valuation-fails-to-reveal), each conditional digit entropy of the uniform law on \(\widetilde{\mathcal M}\) is at most \(\log_2(3n_0)/d+h_2(1/d)\). For clarity, the part conditioning on \(I\) is an average of distinct shifted prefix entropy increments of the block-start law, at most \(\log_2(3n_0)/d\). The information about \(I\) at a digit is bounded by the information about the valuation there, since \(I\) is a function of that valuation. Given prior digits this reveals only whether the first nonzero digit is at that position, and each valuation has probability at most \(1/d\). This proves the \(h_2(1/d)\) term. A common denominator scaling preserves the argument and only adds a known offset in the recovery of \(I\).

Conditioning the padded uniform law on landing in \(A\) costs at most \(3/\gamma\) on each digit increment: the conditional digit entropy before learning the membership flag is at least the average entropy after learning it. Thus each digit increment for uniform \(A\) is at most \(\lambda=O(\log n_0/(\gamma d))\). In the [local digit-loss inequality](few-prime-factors.md#1-small-signed-sumsets-force-large-surprise-on-a-short-list-of-digit-positions), use \(\tau=\sqrt{\lambda}\), \(\sum e_j=\log_2 n\), and \(\sum e_j^2\le\lambda\log_2 n\). This gives the stated loss; fixed signed higher sums follow by the same rare-digit argument.

## Constant multiples of the logarithm do not suffice

For every fixed \(C>0\) there are examples with \(d\ge C\log_2 n\) but \(|A+A|\le n^{2-c(C)}\) for some \(c(C)>0\). Let \(B\) be the integers in \([1,2^w)\) of binary weight \(k=\lfloor\alpha w\rfloor\), choose \(q=2\), and set \(d=\lceil 2C h_2(\alpha)w\rceil\). Here \(\alpha>0\) is fixed sufficiently small depending on \(C\). Take the whole model \(A=B2^{[0,d-1]}\). Since \(\binom wk\le n\le d\binom wk\), \(\log_2 n=h_2(\alpha)w+o(w)\), and \(d/\log_2 n\to2C\).

Every sum has at most \(2k\) ones, since binary carrying can only reduce the total number of ones. Its length is at most \(w+d+1\). With \(\lambda_0=1+2C h_2(\alpha)\), the binomial tail bound gives
\[
 \log_2 |A+A|\le w\,\lambda_0 h_2(2\alpha/\lambda_0)+o(w).
\]
For \(x\to0\), \(h_2(x)=x\log_2(1/x)+x/\log_e 2+O(x^2)\), so the gap between \(2h_2(\alpha)\) and this upper coefficient is
\[
 2h_2(\alpha)-\lambda_0 h_2(2\alpha/\lambda_0)
 =2\alpha(1-\log_2\lambda_0)+O(\alpha^2)>0
\]
for sufficiently small \(\alpha\). For all sufficiently large fixed \(C\), one may take \(\alpha=(100C\log_2(100C))^{-1}\); then the normalized gap is \(\gg 1/\log_2 C\). More explicitly expand with uniform remainder for \(1\le\lambda_0\le 1.1\), which holds for this choice as \(C\) increases. Thus the loss of order \(1/\log(d/\log n)\) at large fixed ratios cannot generally be improved for the sumset alone. The examples do not bound \(|AA|\) or refute the full conjecture.
