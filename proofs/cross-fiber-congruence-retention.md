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


## Nonunit alternative

The retention proof actually requires only \(H(X\bmod M\mid Z)=o(N)\), a weaker condition than the stated bound on \(J\). This gives an exact dichotomy even when the class is nonunit. Either this product-conditional entropy is small and the conclusions survive, with \(M_0\) in the primitive difference; or the product leaves genuine uncertainty in the higher residue between \(M_0\) and \(M\), since it already determines \(X\bmod M_0\). This uncertainty is exactly \(H(S\bmod M\mid Z)\) for \(S=X+Y\), because \(Y\equiv b\bmod M\); it is not uncertainty of a possibly unrelated residue. In the latter case one must exploit these sum digits rather than silently normalize the whole set by \(g\). Scaling the first operand by \(g\) is not valid in general, and even conditioning on \(g\mid X\) would change the reference law in the core entropy bound.

## Many competitors agree on a linear selection of valuations

There is a complementary conclusion on the original complete graph \(A^2\), without a congruence core. For each fixed deficit \(\delta>0\), there exist \(\alpha_\delta,\gamma_\delta>0\) such that, for **any fixed** set \(Q\) of at least \(\alpha_\delta N\) distinct primes, almost every ordered pair has at least \(n^{\delta/2}/4\) other product representations agreeing with its second factor on at least \(\gamma_\delta|Q|\) valuations from \(Q\). Primes constant on \(A\) may be omitted to obtain a nontrivial agreement statement. The agreement set need not be the same for different competitors, and agreement on \(Q\) does not bound displacement outside it.

Take \(r=\lfloor\alpha_\delta N\rfloor\) and a uniformly chosen \(r\)-subset \(P\subset Q\). By the [graph joint inverse theorem](mixed-prime-inverse.md#graph-density-up-to-the-additive-threshold), \(\alpha_\delta\) can be so small that every graph of density at least \(n^{-\delta/8}\) has conditional \(P\)-valuation entropy \(<\delta N/8\) under its uniform edge law. For each fixed \(P\), the event where the posterior mass of the sampled label given \(XY\) is below \(n^{-\delta/4}\) has density \(<n^{-\delta/8}\): otherwise conditioning on precisely this graph would retain entropy \(\ge \delta N/8\) by the relative entropy chain rule (conditioning costs at most \((\delta/8)N\)). Thus except for \(2n^{-\delta/8}\) of the pair mass, at least half the sampled subsets give posterior label mass \(\ge n^{-\delta/4}\).

For such a pair, choose a uniform competitor from its product fiber. The mean probability of matching all sampled coordinates is at least \(n^{-\delta/4}/2\). But a competitor agreeing on fewer than \(\gamma_\delta |Q|\) coordinates matches the random subset with probability at most \(\gamma_\delta^r\); take \(\gamma_\delta=2^{-\delta/\alpha_\delta}\), so this is \(o(n^{-\delta/2})\). Thus at least a fraction \(n^{-\delta/4}/3\) of the fiber shares the stated amount of agreement. A typical original pair has product multiplicity at least \(n^{3\delta/4}\) (exceptions at most \(n^{-\delta/4}\) by counting the products). Removing the sampled representation proves the claim. This criterion is compatible with global valuation-distance spread, and rules out only models where competing representations have almost no overlap on a prescribed large collection of relevant primes.


## A transversal bound on the number of unit residue classes

There is also a support bound in the opposite direction, and the first operand need not be a unit. Retain the same \(b,M,g,M_0\). For any modulus \(D\) with \(B_D^\times=\{y\in B:(y,D)=1\}\ne\varnothing\), define \(G=\gcd(X,D)\) for uniform \(X\in A\). For \(h\mid D\) let \(R_h=|B_D^\times\bmod (D/h)|\). Then
\[
 \log_2 |AA|\ge
 N+\mathbb E\log_2 R_G - H(X\bmod D\mid X\bmod M_0,G).
 \tag{2}
\]
To prove it, for each \(h\) choose a transversal \(T_h\subseteq B_D^\times\) of the \(R_h\) residue classes modulo \(D/h\). For each class of \(X\bmod M_0\) among \(x\) with \((x,D)=h\), choose the largest subfiber modulo \(D\). Products of factors in that subfiber with \(T_h\) are all distinct: after dividing \(x\) by \(h\), its residue is a fixed unit modulo \(D/h\), so equality of products forces equal residues in \(T_h\), then equal second and first factors. Different \(h\)'s give disjoint product sets because the second factor is a unit modulo \(D\), so \(\gcd(xy,D)=h\). For the same \(h\), the classes of \(X\bmod M_0\) also give disjoint products because \(xy/g\bmod M_0\) determines the first factor's residue. If a conditional residue class of first factors has size \(s\) and its largest subfiber has relative mass \(p\), it contributes at least \(s p R_h\) products. Sum and apply Jensen to the logarithm; \(-\log p\) is at most the conditional Shannon entropy of the residue modulo \(D\) on that class. This proves (2).

The core bound gives \(H(X\bmod D\mid X\bmod M_0,G)\le J+(8/\delta)\log(1/\beta_D)\), where \(\beta_D\) is the largest residue fraction in \(B\) modulo \(D\). In particular when \(J=o(N)\) and the probe is cheap, any simultaneous deficit forces
\[
 \mathbb E\log_2|B_D^\times\bmod(D/\gcd(X,D))|
 \le (1-\delta)N+o(N).
\]
Thus cheap probes cannot distinguish too many **unit** residues of the core even after correcting for the part of the modulus absorbed by the first factor. Finding a probe with enough unit residue classes after this correction would contradict the original assumptions. The result is a bound on support, not just on marginal entropy.
