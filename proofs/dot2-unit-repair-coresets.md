# Small common unit-repair dictionaries and finite certificates for optimized energy

**PROVEN.** Let \(S\) be a finite nonempty set in a torsion-free abelian group, \(m\ge1\) fixed, \(E(\mu)=\Pr(\sum_1^m X_i=\sum_1^m Y_i)\) and \(e=\min_\mu E(\mu)\), where the law is on the true labels. Repeated physical labels can be represented by one physical occurrence without changing \(e\). For any law \(\nu\), define its true signed repair coefficient
\[
 P_\nu(x)=(\nu^{*m}*\widetilde\nu^{*(m-1)})(x).
\]
Every statement uses the entire group, not a marginal, and the repaired target has coefficient exactly one.

## Uniform set of critical size; relative repair bound externally

There is a genuine set \(D\subset S\) of size at most \(C_m e^{-1/m}\) whose uniform law \(\nu\) satisfies \(P_\nu(x)\ge c_m e\) for **every** \(x\in S\). For each \(x\notin D\) it satisfies the stronger \(P_\nu(x)\ge E(\nu)/2\). Choose \(s=\lceil A_m e^{-1/m}\rceil\); if \(|S|<s\) take all of \(S\). Otherwise take any one-swap local minimum for \(E\) over \(s\)-element sets. Here is the full exchange estimate, which also applies to multisets.

Write \(F=\widehat\nu\) on the compact dual of the finitely generated group spanned by the labels, with Haar probability measure. If \(a\) is a dictionary entry, replacing it by \(x\) changes \(F\) by \(W=(\chi(x)-\chi(a))/s\), with \(|W|\le 2/s\). The elementary second-order expansion
\[
 |F+W|^{2m}\le |F|^{2m}
 +2m\operatorname{Re}(|F|^{2m-2}\overline F W)
 +C_m(|F|^{2m-2}|W|^2+|W|^{2m})
\]
holds by integrating the second derivative on the segment (it also holds for \(m=1\)). Sum over \(a\) with law \(\nu\); use local optimality, Fourier inversion for the real first derivative, and \(\int |F|^{2m-2}\le E(\nu)^{1-1/m}\). For every \(x\) for which all these replacements are legal,
\[
 P_\nu(x)\ge E(\nu)-C'_m\big(s^{-1} E(\nu)^{1-1/m}+s^{1-2m}\big). \tag{1}
\]
Since \(E(\nu)\ge e\), the error is at most \(E(\nu)/2\) by choosing \(A_m\) large. For a dictionary member \(x\), genuine diagonal repairs by assigning one positive slot to \(x\) and matching every remaining positive with its opposite give \(P_\nu(x)\ge |D|^{-m}\ge c_m e\). The same diagonal argument covers the case \(|S|<s\).

## Multiplicative accuracy and an exact finite verification

Using multisets, every replacement is legal. For any fixed \(0<\eta<1\), pick \(s=O_m(\eta^{-1}e^{-1/m})\). Formula (1) gives \(\min_{x\in S}P_\nu(x)\ge(1-\eta)E(\nu)\) at a one-swap local minimum. For any competing law \(\mu\), Fourier Hölder gives
\[
 \min_{x\in S}P_\nu(x)
 \le \sum_x\mu(x)P_\nu(x)
 \le E(\mu)^{1/(2m)}E(\nu)^{(2m-1)/(2m)}.
\]
Thus the single multiset gives certified bounds
\[
 (1-\eta)^{2m}E(\nu)\ \le\ e\ \le\ E(\nu).
\]
No continuous minimizer needs to be computed: start with small \(s\), double as needed, and at each size perform strict improving swaps until none remain. Every decrease is at least \(s^{-2m}\), because it changes an integer exact word count. The computable sufficient test \(s E(\nu)^{1/m}\ge A_m/\eta\) ensures the same relative error in (1); it must hold by \(s\ge A_m e^{-1/m}/\eta\). Alternatively compute the actual smallest \(P_\nu(x)\) for a direct, possibly better certificate. These are finite statements for fixed \(m\), not claims of a practical runtime for very large \(m\).

## Consequences for real rows

Assume original all-law failure at a fixed \(m\) with \(\tau=N^{-2\rho m}\). The property is hereditary under removal of any physical rows. Apply the set theorem repeatedly and delete all parent rows touched by the resulting dictionary, whether or not a row contributes more than one entry. Each dictionary touches at most \(C_m N^{2\rho}\) rows. Thus one may obtain \(\gg_m N^{1-2\rho}\) dictionaries on pairwise disjoint source rows while leaving at least \(N/2\) rows untouched. Each dictionary gives a unit repair of **every point** on **every untouched row**, with coefficient \(\ge E(\nu)/2\ge\tau/2\). Slopes uses both true planar coordinates and exact slope products. In Shifts the repair includes the actual additive shift and both normalized endpoint products, but does not assert a circulation on its center graph. Subtracting repairs for two same-row Slopes labels yields their true planar secant and multiplicative ratio 1 from every such dictionary, of twice the word length.

The exponent of the set size cannot be improved in arbitrary configurations. In genuine \(b=1\) Shifts, choose distinct positive odd shifts and distinct odd prime left endpoints, avoiding finitely many choices at each selection to make all right endpoints distinct; left and right have opposite parity. The first multiplicative coordinate of each label has its own private prime. With \(H=N^3\) labels, \(H^{-m}\le e\le m!H^{-m}\), and a dictionary repairing every label must contain every label by the private primes. This is a good AC configuration, not a counterexample to AC. The theorem at the failure scale is an exact simultaneous reconstruction constraint. It does not show that unrestricted physical data cannot satisfy the constraint.

The initial random-sampling argument loses a logarithm via a union bound; the finite exchange argument above avoids it, including for uniform sets. All calculations are finite and were checked independently from the fixed-law probability estimate.
