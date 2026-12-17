# A near-full congruence core required in a counterexample

**PROVEN.** A hypothetical simultaneous deficit has a large congruence class on which many primes split divisibility substantially, but every prime-power test that permits a dense restriction adds only a bounded amount of residue information. This combines the two cardinality assumptions, and neither hypothesis alone gives the stated core.

Suppose \(A\subset\mathbb Z_{>0}\), \(n=|A|\), \(N=\log_2 n\), and \(|A+A|,|AA|\le n^{2-\delta}\) for fixed \(0<\delta<1\). There are constants \(c_\delta,\eta_\delta>0\), \(C_\delta<\infty\), and an integer modulus \(M\ge1\) and residue \(b\) for which \(B=A\cap(b+M\mathbb Z)\) has size at least \(n^{1-\delta/8}\), and:

* For uniform \(X\in A\), \(H(X\mid X\bmod M)\ge 7\delta N/8\).
* Every prime power \(p^t\) and every residue \(a\) whose class contains at least \(\eta_\delta|B|\) elements of \(B\) satisfy
\[
 H(X\bmod p^t\mid X\bmod M)< C_\delta .
\]
* For at least \(c_\delta N\) **distinct** primes \(p\) there is a threshold \(t>v_p(M)\) with
\[
 \eta_\delta\le\Pr_{Y\in B}[p^t\mid Y]\le1-\eta_\delta .
\]

## Greedy construction

Choose \(\eta_\delta\) so small that the [joint inverse theorem](mixed-prime-inverse.md#consequences-without-a-log-log-sparsity-loss), used with deficit \(\delta/2\), forces at least \(c_\delta N\) prime valuations with largest atom at most \(1-4\eta_\delta\) on every subset of size at least \(n^{1-\delta/8}\). This use is valid because both output-size bounds for such a subset follow from those for \(A\), with deficit \(\delta/2\).

Start at \(M=1\). Whenever a prime power and a dense residue class as in the second condition give information at least \(C_\delta\), intersect the current class with that residue class. This is one class modulo the least common multiple of the two moduli, since the nonempty intersection makes the congruences compatible. The increase in \(H(X\bmod M)\) is exactly the conditional entropy of the new residue given the old one. There can therefore be at most \(N/C_\delta\) steps, each losing at most \(\log_2(1/\eta_\delta)\) in logarithmic size. Take \(C_\delta\ge (8/\delta)\log_2(1/\eta_\delta)\). This proves the claimed size at termination and the test property.

Translating the whole \(B\) by one representative of each residue of \(A\bmod M\) produces disjoint subsets of \(A+A\). Thus \(|A\bmod M||B|\le|A+A|\) and \(H(X\bmod M)\le(1-7\delta/8)N\). For the third assertion use the many prime valuations just established on \(B\). Any nonnegative integer distribution with largest atom at most \(1-4\eta_\delta\) has a tail probability in \([\eta_\delta,1-\eta_\delta]\): skipping this interval would require a single jump larger than \(1-2\eta_\delta\). Thresholds \(t\le v_p(M)\) give constant divisibility on a single residue class modulo \(M\), so a splitting threshold exceeds \(v_p(M)\).

## The remaining arithmetic step

To close this route it would suffice to find an additional prime-power probe with both a dense residue and entropy gain larger than \(C_\delta\) in any such core **using its multiplicative ambiguity**. It is not enough to count the balanced prime thresholds or to assume their conditional entropies add: their residue information may overlap. The [matched CRT shadows](local-shadow-obstruction.md) realize many balanced one-bit prime tests with small sums while making the full product almost injective. This is why a proof of the remaining step has to exploit actual product representations, not merely prescribed congruence shadows.


## Strengthening: information per logarithmic mass loss for every modulus

In fact the congruence core can be chosen to satisfy, simultaneously for **every** integer \(D\ge1\),
\[
 H(X\bmod D\mid X\bmod M)
 \ \le\ \frac{8}{\delta}\left[-\log_2\left(
       \max_a\Pr_{Y\in B}[Y\equiv a\bmod D]\right)\right].
 \tag{1}
\]
Run the same greedy construction but allow arbitrary moduli and choose any violating residue event of positive conditional density \(\beta\) on \(B\), with information gain \(>(8/\delta)\log_2(1/\beta)\). Update by the least common multiple. There are finitely many steps because strictly positive information gain verifies that the residue partition of the finite support of \(X\) is strictly refined. The total log loss in \(B\) is at most \((\delta/8)\sum\mathrm{gain}\le\delta N/8\), even if some events have density one. At termination take the densest residue of each \(D\) to obtain (1). The three earlier conclusions follow with \(C_\delta\) slightly larger than \((8/\delta)\log_2(1/\eta_\delta)\).

One may also take \(M\) to be the gcd of all differences from one fixed element of \(B\): this gcd is a multiple of the final \(M\), its class contains all of \(B\) and therefore equals \(B\) within \(A\), and (1) at that modulus shows that replacing \(M\) adds zero entropy. Thus the missing arithmetic object can be a composite test: the sufficient contradiction is any residue restriction on \(B\) whose conditional residue information in \(A\) exceeds this explicit information-per-mass threshold.
