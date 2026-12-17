# Cheap congruence probes survive in genuinely large cross-product fibers

**PROVEN.** In a unit-valued congruence core, hypothetical simultaneous deficits force many product competitors even after retaining the actual residues from an arbitrary collection of inexpensive composite probes. Those competitors have a common divisibility constraint on primitive ratio differences. This links the core and its **actual** product representations, but does not contradict their coexistence.

Suppose \(A\subset\mathbb Z_{>0}\), \(n=|A|\), \(N=\log_2 n\), and \(|A+A|,|AA|\le n^{2-\delta}\). Let \(B=A\cap(b+M\mathbb Z)\) be a [core satisfying the all-moduli bound](congruence-core-of-counterexamples.md#strengthening-information-per-logarithmic-mass-loss-for-every-modulus), with \(|B|\ge n^{1-\delta/8}\). Let \(X,Y\) be independent uniform on \(A,B\), respectively, \(Z=XY\). Set \(g=\gcd(b,M)\), \(M_0=M/g\); assume either \(g=1\) or
\[
 J=H(X\bmod M\mid X\bmod M_0)=o(N).
\]
Choose any moduli \(D_1,\ldots,D_k\), allowing composite moduli and repetitions; assume that for each \(D_i\) some residue class captures a fraction \(\beta_i>0\) of \(B\), with \(\sum_i\log_2(1/\beta_i)=o(N)\). Set \(D=\operatorname{lcm}_i D_i\). Also choose any fixed block \(P\) of \(o(N)\) primes, possibly disjoint from the support of \(D\).

Then all but \(o(1)\) of the ordered pair mass in \(A\times B\) lies on product fibers with at least \(n^{7\delta/8-o(1)}\) ordered representations retaining the sampled \(X\bmod D\) and **both** sampled valuation vectors on \(P\). If the initial \(B\) is larger, \(7\delta/8\) in the exponent can be replaced by \(\delta-\log_2(n/|B|)/N\). The conclusion holds for the prescribed moduli and prime block, not simultaneously for all choices made after seeing a pair.

## Proof

Since \(Y/g\equiv b/g\bmod M_0\) and \(b/g\) is a unit modulo \(M_0\), \(Z/g\) determines \(X\bmod M_0\). By CRT and conditional subadditivity, the core inequality gives
\[
 H(X\bmod D\mid Z)
 \le J+H(X\bmod D\mid X\bmod M)
 \le J+(8/\delta)\sum_i\log_2(1/\beta_i)=o(N).
\]
The graph \(A\times B\subseteq A^2\) has density \(|B|/n\ge n^{-\delta/8}\), so the [sharp graph form of joint prime inversion](mixed-prime-inverse.md#graph-density-up-to-the-additive-threshold) gives \(H((v_p(Y))_{p\in P}\mid Z)=o(N)\). The valuations of \(X\) on this same block follow by subtraction from the product. Thus the joint label's conditional entropy is \(o(N)\). Its nonnegative conditional surprisal is \(o(N)\) in probability by Markov, so almost every sampled label has conditional probability \(n^{-o(1)}\) inside its fiber. Precisely one can choose a deterministic vanishing exponent depending on the entropy bound so the exceptions have vanishing mass. The underlying law is uniform on ordered cross pairs, and the number of products is at most \(n^{2-\delta}\); by counting the small fibers, almost every pair has product multiplicity at least \(|A||B|/n^{2-\delta+o(1)}\). Multiplying multiplicity by conditional label mass proves the result.

## Primitive numerator differences in the retained fiber

Any two distinct representations in the same retained class can be written
\[
 (x,x',y,y')=(d u,d v,e v,e u),\qquad \gcd(u,v)=1.
\]
Let \(D_*=D/\gcd(D,x)\), constant across the class because \(x\bmod D\) is fixed. Then
\[
 \operatorname{lcm}(D_*,M_0)\ \mid\ u-v .
\]
Indeed \(D\mid x-x'\) and \(\gcd(D,d)=\gcd(D,x)\) since \(x\equiv x'\bmod D\), giving the first divisibility. For \(p^s\Vert M\) with \(v_p(b)<s\), the two second factors have equal valuation \(v_p(b)\), so coprimality forces \(u,v\) to be units at \(p\) and \(v_p(e)=v_p(b)\). Divide \(M\mid y-y'\) by this common contribution to get the second divisibility; no condition is needed at other primes of \(M\). Thus the ratio \(x/x'=u/v\) has height at least the logarithm of this modulus. Furthermore \(y\bmod D_*\) itself is fixed, because \(x/\gcd(D,x)\) is a known unit modulo \(D_*\) and \(Z/\gcd(D,x)\) is known. No bound on \(\omega(D)\) was needed for these arithmetic conclusions.

This retention is stronger than preserving just valuations on a few chosen primes. It also shows precisely why obtaining further cheap probes alone is not enough: even when their full unit residues are preserved, an exponentially large cross-product fiber can remain unless one controls the size of the normalized factors or proves new additive information *inside* the retained congruence classes. The term \(J\) is a separate issue for nonunit cores.
