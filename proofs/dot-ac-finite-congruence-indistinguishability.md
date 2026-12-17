# Finite congruence data do not determine endpoint collision energy

Companion to [the local-prime tests](dot-ac-local-prime-witnesses-and-inverse-barriers.md). A rational Shifts configuration below retains selected finite congruence data of a valid prototype, not its exact raw endpoints. The same covering factors, edge counts, cover indices, and shift signs are retained.

## 1. Complete arbitrary finite observed data with private primes on both sides

Fix a rational prototype, a finite set of observed primes, and any finite desired \(p\)-adic precisions for its raw \(x,y,h\) and normalized endpoints. Retain all its positive rational covering factors and take the new common normalized set to consist of the resulting normalized endpoints. Raw congruences sufficiently precise after accounting for the valuations of the fixed covering factors imply the desired normalized ones.

Clear the raw prototype denominators by one positive integer \(D\), so the raw numerators in a new completion satisfy \(Y_e=X_e+H_i\). For each raw edge choose two fresh odd primes \(p_e^L,p_e^R\), all distinct, avoiding \(D\), the observed primes and all center numerators and denominators. At every fresh prime \(p\) impose \(H_i\equiv1\bmod p^2\) for all shifts. At \(p=p_e^L\), require \(X_e\equiv p\bmod p^2\); at \(p=p_e^R\) require \(X_e\equiv-1+p\bmod p^2\). At the fresh primes of other edges take \(X_e\equiv1\bmod p^2\), so both \(X_e,Y_e\) are units there. Use CRT jointly with the finite observed raw congruences. Choose shift representatives of the prescribed signs, all nonzero and distinct, then choose \(X_e\) successively large and positive so the actual endpoints \(X_e/D,Y_e/D\) are positive and globally disjoint. Shift relations are exact by definition. Every left normalized endpoint now has a private prime \(p_e^L\) of valuation 1; every right normalized endpoint has a private prime \(p_e^R\) of valuation 1. With \(M=bN^3\) raw edges, the uniform law has energy at most \(m!M^{-m}\) even in either marginal separately. In particular any finite observed projection compatible with a rational prototype admits a completion that passes joint (AC).

## 2. Same finite observed data: large right-only energy for every law

For the same prototype retain all covering factors and classify the labels by \(T\) types, each sharing sufficiently precise observed congruences of the **right normalized value**. Precision is refined if needed to recover the raw right congruence after multiplying by the fixed right cover factor. At fixed observed primes and precisions with uniformly bounded relevant denominator valuations and covering-factor precisions, the number of types can be bounded independently of \(N\); otherwise keep \(T\) explicit. Assign distinct exponents \(j_e\in\{1,\ldots,M\}\) to all raw edges. Define the new right endpoint by
\[
 y_e=c_{R,e} A_{\tau(e)} q^{j_e},\qquad x_e=y_e-h_i
 \quad(e\text{ in row }i).
\]
Choose \(q\equiv1\) at the observed primes to the required precision, take \(A_\tau\) matching its type, and choose each \(h_i\) to match the prototype to the required precision. This ensures \(y_e\), hence \(x_e\), match the raw and normalized observed data. For rational type and shift residues, first multiply by a common denominator; fresh primes below are chosen not to divide it.

For each edge \(e\) pick its own fresh odd prime \(p_e>M^2+M+2\), avoiding denominators, covering factors, and the observed primes. Work modulo \(p_e\) and require all \(h_i=1\). Choose \(q\ne0\) avoiding the equations
\[
 q^{j_f-j_e}=c_{R,e}/c_{R,f}\qquad
 (f\ne e,\ \tau(f)=\tau(e)).
\]
After clearing negative powers, the total number of forbidden roots is at most \(M(M-1)\), so a unit exists. Set \(A_{\tau(e)}=(c_{R,e}q^{j_e})^{-1}\). For each other type choose a nonzero \(A_\tau\) avoiding the at most \(M\) values that make \(y_f=1\) at an edge of that type. Thus at \(p_e\) exactly \(x_e\) is divisible by \(p_e\). The independent fresh conditions and observed conditions are realized by CRT in \(h_i,A_\tau,q\); choose shifts of the stated signs and positive \(A_\tau\), then take an arbitrarily large positive \(q\) in its residue class. Distinct edge exponents ensure the endpoints of different edges are disjoint for all sufficiently large \(q\) (both endpoints at an edge have the same positive leading term and distinct constant difference \(h_i\)). They are also positive. The \(p_e\)'s stay private in the left normalized endpoints because covering factors are units at them.

Under **every** law the \(m\)-fold product support of the right normalized values is at most
\[
 (mM+1)\binom{T+m-1}{m}.
\]
It records the sum of exponents and the multiset of types. Accordingly the reciprocal is a lower bound for right-only collision energy. When \(T\) is bounded and \(M=bN^3\le N^{B+3}\), the lower bound is above \(N^{-2\rho m}\) for all sufficiently large fixed \(m\), as \(N\to\infty\). Yet the same construction satisfies **joint** (AC) via the private left primes. The two completions do not give different truth values for AC; they show that any prescribed finite data at bounded type complexity cannot distinguish even the high-vs-low **right-marginal** energy regimes.

## 3. Why the same geometric device cannot mask both sides at a fixed shift

For any positive rationals \(A,B,q\) with \(q>1\) and any \(h\ne0\), the equation
\[
 B q^{k}-A q^j=h
\]
has at most three ordered integer solutions \((j,k)\). Choose a prime with \(v_p(q)\ne0\). If the two endpoint valuations differ, their minimum is \(v_p(h)\), determining either \(j\) or \(k\) uniquely, and then the other at most once by injectivity of integer powers. This gives at most one pair for each possible smaller side. If the valuations agree, \(k-j\) is fixed; then \((Bq^{k-j}-A)q^j=h\) has at most one solution. Consequently if both normalized sides lie in \(T_L,T_R\) cosets of the **same** geometric group, at most \(3b^2T_LT_R\) raw edges occur at a fixed shift, by fixing centers and coset types. This rules out the geometric two-sided masking attempt for \(3bT_LT_R<N^2\), including \(b=1\) and a bounded number of types. It does not rule out more complicated center or ratio mechanisms, nor give a rational counterexample to joint AC.
