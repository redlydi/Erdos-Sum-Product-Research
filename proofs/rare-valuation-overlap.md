# Rare simultaneous valuation errors improve the inverse theorem

**PROVEN.** Under small signed sumsets, the costly valuation-list code need only be used when *both* independent factors depart from their predicted valuations. The linear cost counts single-factor departures, but the logarithmic coding cost is quadratic in the departure probabilities. This strengthens the [innovation theorem](valuation-innovations.md); no peer review, priority or full formal verification is claimed.

Let \(A\subset\mathbb Q_{>0}\), \(n=|A|\ge2\), \(N=\log_2 n\), and \(X,Y\) independently uniform on \(A\), \(Z=XY\). For each prime \(p\) in some fixed order, choose any deterministic guess for its valuation depending on the earlier valuations of the **same** operand. Use the same rule for each operand. Let \(\eta_p\) be the probability that a uniform input departs from its guess; put \(R_1=\sum_p\eta_p\), \(R_2=\sum_p\eta_p^2\). For \(0<\delta<1\), if \(\min(|A+A|,|A-A|)\le n^{2-\delta}\) and \(\delta N\ge 36\log_2(2+N)\), then
\[
 H(Y\mid Z)\ \le C R_1+\bigl(\log_2(2+N)+C/\delta\bigr)R_2
 \tag{1}
\]
with absolute constants (increasing the absolute threshold constant is harmless). All logarithms below are base two.

Thus \(R_1=o(\log n)\) and \(R_2=o(\log n/\log\log n)\) suffice for exponent \(2-o(1)\). For positive integers, use zero as every guess: \(R_1=\mathbb E\omega(Y)\), \(R_2=\sum_p\Pr(p\mid Y)^2=\mathbb E|\operatorname{supp}(X)\cap\operatorname{supp}(Y)|\). In particular \(\mathbb E\omega(Y)=o(\log n)\) now suffices when \(\max_p\Pr(p\mid Y)=O(1/\log\log n)\). For arbitrary rationals the guesses may first subtract deterministic coordinate baselines. There is also an unconditional deficit bound: for \(M=\max\{\min(|A+A|,|A-A|),|AA|\}\),
\[
 \log(n^2/M)
 \ \ll\ \log(2+N)+R_1+R_2\log(2+N)+\sqrt{N R_2}.
 \tag{2}
\]
Indeed if the left side \(L\) exceeds a sufficiently large multiple of \(\log(2+N)\), use (1) with \(\delta=L/(2N)\) and \(H(Y\mid Z)=2N-H(Z)\ge L\), then solve the inequality.

## Proof of (1)

Knowing \(Z\) and earlier \(Y\)-valuations also gives earlier \(X\)-valuations, by subtracting from product valuations. The decoder therefore knows both current guesses. The indicators of departures at this prime have individual probability \(\eta_p\) and are independent **before conditioning on \(Z\)**, because each depends only on its own complete operand. Encode whether both depart (using Bernoulli parameter \(\eta_p^2\), with mean cost \(h_2(\eta_p^2)\)). If not both, the product valuation equals the sum of the guesses exactly when neither departs. Otherwise a single orientation bit locates the departing operand and determines its valuation by subtraction. This costs \(2\eta_p(1-\eta_p)\) on average. Together these flag costs are \(O(\eta_p)\).

If both depart, use the [valuation weights](few-prime-factors.md#6-quantitative-sharpening-using-average-prime-support) to code the \(Y\)-valuation; the other follows by subtraction. Let \(C_y(X)=-\log w_p(Xy,v_p(y))\) for fixed \(y\in A\). After common denominator scaling and translating exponent labels, that proof gives \(C_y(X)\le N+1\) and
\[
 \Pr(C_y(X)>B+u)\le 2^{-u}+2^{-a},\quad
 B=\log(2+N)+O(1/\delta),\quad a=\delta N/12,\quad 0\le u\le a.
\]
At larger \(u\) the tail is at most \(2\cdot2^{-a}\) by monotonicity. For an event \(E\) of probability \(\eta\ge 1/N\), integrate its truncated tail \(\min(\eta,\Pr(C_y>B+u))\), splitting at \(u=\log(1/\eta)\). Since \(a\ge3\log(2+N)\) by the hypothesis, this gives
\[
 \mathbb E[C_y(X)\mathbf1_E]
 \le \eta \bigl[B+\log(1/\eta)+O(1)\bigr].
\]
The remaining exponential tail contributes \(O((N+1)2^{-a})=O(\eta)\). For \(\eta<1/N\) the floor gives instead \(\mathbb E[C_y\mathbf1_E]\le\eta(N+1)\).

Take \(E\) to be the \(X\)-departure event; it depends only on \(X\), so its probability stays \(\eta_p\) for fixed \(y\). Average the last estimates only over the \(y\)'s departing at this prime, an independent probability \(\eta_p\). If \(\eta_p<1/N\), the charge is \(O(\eta_p)\). Otherwise it is at most
\(\eta_p^2[B+\log(1/\eta_p)+O(1)]\), and \(\eta_p^2\log(1/\eta_p)=O(\eta_p)\). Summing proves (1) by conditional cross-entropy, since the decision rules are subprobabilities for encoding \(Y\) given \(Z\); each decoded sequence determines the rational \(Y\). The argument never assumes independent coordinates of either input or independence after observing \(Z\).

## A joint orientation bound instead of the linear term

Let \(K_X,K_Y\) denote the two departure sets, including the case of prefix-dependent guesses. Reveal these as *one joint label* using their true conditional law given \(Z\). Decode the valuations in order: when neither or exactly one departs the labels specify the correct orientation, and the same weight code is only needed on \(K_X\cap K_Y\). Using the same tail integration for \(\eta_p\ge2^{-a/2}\), and the weight floor otherwise, yields the following complete bound:
\[
 H(Y\mid Z)\ \le H(K_X,K_Y\mid Z)
 +\sum_{p:\eta_p\ge 2^{-a/2}}\eta_p^2[B+\log(1/\eta_p)+O(1)]
 +\sum_{p:\eta_p<2^{-a/2}}(N+1)\eta_p^2 .
 \tag{3}
\]
When all departures are increases over fixed baselines, \(Z\) reveals \(K_X\cup K_Y\), so the joint-cost term is at most \(2H(K_Y)-H(K_X\cup K_Y)\). This can be much smaller than a literal mask; for example if pair-unions identify the unordered supports, the term is at most one bit even if the supports contain very many primes. For squarefree normalized factors, \(Z\) reveals the intersection as well.

## Example beyond the previous average-support cutoff

Let \(d\to\infty\), take \(r=\lceil d\log_2 d\rceil\) distinct primes, and form every product of exactly \(d\) of those primes, with independent exponents in any fixed number \(b\ge2\) of distinct positive levels (possibly changing arbitrarily with \(d\) and with the prime). Then \(n=\binom rd b^d\), so \(\log n=\Theta(d\log\log d)\), \(R_1=d\), and \(R_2=d^2/r=O(d/\log d)\). Consequently \(R_1+R_2\log\log n=o(\log n)\), whereas \(d\) is not \(o(\log n/\log\log n)\). The finite height of any particular example is irrelevant: the result is uniform over the chosen prime sizes and exponent values. For lower bounds on the unavoidable orientation cost, see the related construction in [support-orientation-sharpness.md](support-orientation-sharpness.md).
