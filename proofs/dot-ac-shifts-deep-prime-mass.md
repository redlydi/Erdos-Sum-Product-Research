# Shifts: deep prime powers on high-height raw boxes

A sufficient condition for [rational Shifts (AC)](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/62c29f494c3316e99a437829571d654dd0055286/proofs/affine-collision-test.md), using the [twisted center trace](dot-ac-shifts-twisted-center-trace.md#4-rare-witnesses-on-the-raw-endpoints). This can apply when prime presence is common but unusually high **valuation** is rare. The ambient index volume and the raw height need not be polynomial in \(N\).

After a common rational scaling, suppose at least \(M\ge c bN^2\) selected raw first coordinates of one row are positive integers contained in a proper primitive integer GAP
\[
 a+\sum_{j=1}^D d_j i_j,\qquad 0\le i_j<L_j,\qquad V=\prod_j L_j,\qquad
 \gcd(a,d_1,\ldots,d_D)=1.
\]
Coordinates of length one can be discarded (take primitivity after that). All points of the ambient GAP are assumed positive. No bound on \(D,V,a,d_j\) is used. A common gcd if present may be divided out, with the shift scaled accordingly. Select a finite set \(\mathcal P\) of primes. For every \(p\in\mathcal P\) that divides an ambient term choose a side whose step is a \(p\)-unit; choose its length \(\ell_p\). If none of the steps were a unit, primitivity would say \(p\nmid a\), so such a prime would be absent. Discard absent primes. Assume
\[
 \max_{p\in\mathcal P} V/\ell_p\le N^{2-2\rho-\epsilon}
\]
for a fixed \(\epsilon>0\). Set \(A_p=\lfloor\log_p\ell_p\rfloor\) and define
\[
 T_m=V\sum_{p\in\mathcal P}\frac{\log p}{p-1}
      +(2m-1)V\sum_{p\in\mathcal P}\frac{\log\ell_p}{\ell_p}.
\]
Suppose at least \((1-o(1))M\) selected endpoints have \(\sum_{p\in\mathcal P}v_p(x)\log p\ge U\), where \(T_m\le(1-\eta)M U\) for some fixed \(\eta>0\). In particular one may take \(U\) to be a lower bound for \(\log x\) for selected \(\mathcal P\)-smooth terms; smoothness is not necessary. Then (AC) holds for any fixed \(m>B/\epsilon\) and large \(N\) when the hypotheses hold at that moment. The same applies to the raw right side after reversing roles.

**Prime-power occupancy.** In each fiber along the chosen \(p\)-unit step, the congruence \(p^k\mid x\) occupies at most \(\ell_p/p^k+1\) indices and occupies at most one if \(p^k>\ell_p\). Over the whole box this gives at most \(V/p^k+V/\ell_p\) hits, and at most \(V/\ell_p\) hits at depth \(A_p+1\). For any edge whose raw \(x\) satisfies \(v_p(x)>(2m-1)A_p\), a surviving normalized center walk through that edge must contain another slot with \(v_p(x')\ge A_p+1\): the covering factors cancel in that walk, and the single deep valuation could not be canceled by \(2m-1\) signed valuations each at most \(A_p\). Use that high-depth threshold as the edge's directed witness neighborhood. The proof of the rare-witness trace only requires this partner property, not that the neighborhood be defined by a centered homomorphism. Its size is at most \(V/\ell_p\), including the current edge.

**Log-mass test for density.** Sum the contribution truncated at \(K_p=(2m-1)A_p\) over all ambient box points:
\[
 \sum_x\sum_{p\in\mathcal P}\min(v_p(x),K_p)\log p
 \le \sum_{p\in\mathcal P}\sum_{k=1}^{K_p}\left(V/p^k+V/\ell_p\right)\log p
 \le T_m.
\]
Any of the high-log-mass selected terms with no deep witness contributes at least \(U\) to the left side. Hence at most \((1-\eta)M\) such terms have no witness, and at least \((\eta-o(1))M\) terms admit one. Restrict to that fixed positive fraction and use the rare-witness trace, which allows arbitrary actual center factors. It gives \(E_m\ll_{m,c,\eta}b(N^{-2\rho-\epsilon}\log^4(2bN^2))^m<N^{-2\rho m}\) for the stated fixed \(m\).

**An unbounded-height fixture outside polynomial-index extraction.** For a full row with \(M=bN^2\), take distinct primes \(p_1,\ldots,p_M\), and choose an integer base \(Q>N^{\log N}\) divisible by all of them. Use raw first coordinates \(x_i=a+Q^i\), \(1\le i\le M\), in the full unit-step interval of length \(V=Q^M+1\) starting at \(a\). Choose \(K_i\) arbitrarily large, with \(p_i^{K_i}>V^{2m}\), and use CRT to choose positive \(a\) such that \(v_{p_i}(a+Q^i)=K_i\). All endpoints on this first side contain every \(p_i\); presence at any of these primes is not rare. The depth at \(p_i\) is private as above, and \(K_i\) can be increased to meet the log-mass criterion with strict slack, or to make the individual private-depth test work simultaneously up to a moment tending to infinity. With shift \(h=1\) the raw endpoints are all distinct, and any prescribed assignment of the covering factors is allowed by enlarging the common normalized support. Pad other rows with fresh endpoints.

For fixed rank and polynomial index bounds, any GAP subfamily here has only bounded size: transfer balanced bounded-integer Cramer relations on its index representatives to the numbers \(a+Q^i\); after translation cancels, radix uniqueness makes the corresponding distinct coordinate-unit vectors satisfy the same relations. Hence they must lie in an affine flat of at most the fixed rank, which can contain at most rank plus one distinct unit vectors. This fixture illustrates that the ambient progression may have superpolynomial index range. It is not a claim that arbitrary high-height rows have a dense set with private deep powers.
