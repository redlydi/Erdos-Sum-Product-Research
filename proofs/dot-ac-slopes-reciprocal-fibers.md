# Slopes: reciprocal polynomial fibers give additive AC

This is a non-progression sufficient condition for [rational Slopes (AC)](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/62c29f494c3316e99a437829571d654dd0055286/proofs/affine-collision-test.md), using only one line and with no initial height bound on its rational parameter.

Fix \(m\ge1,d,K\) and \(\epsilon>0\). Suppose one actual line has \(M\ge N^{2\rho+\epsilon}\) distinct first coordinates of the form
\[
 x_j=A+C/F_j(u),\qquad C\ne0,\quad A,C,u\in\mathbb Q,
\]
where the nonconstant polynomials \(F_j\in\mathbb Z[T]\) have degree at most \(d\), coefficients of size at most \(N^K\), and \(F_j(u)\ne0\). Assume each subfamily of at most \(2m\) distinct \(F_j\)'s has at least one member with a nonconstant irreducible factor private within the subfamily (irreducibility over \(\mathbb Q\)). Pairwise coprime polynomials suffice, as do the particular fibers \(A+C/(u+j)\) with distinct polynomially bounded integer indices \(j\). Then the uniform law on those actual labels has
\[
 E_m\le N^{o(1)}M^{-m}<N^{-2\rho m}
\]
for sufficiently large \(N\). If the hypothesis is available for every fixed moment, this gives the full quantifier order in that regime.

**A single nontrivial equality forces small evaluated denominators.** A nonpermutation additive equality of \(m\) against \(m\) terms, after collecting signed multiplicities \(c_i\) and canceling \(A,C\), gives \(\sum_i c_i/F_i(u)=0\) over at most \(2m\) active indices. The formal numerator
\[
 \sum_i c_i\prod_{j\ne i}F_j(T)
\]
is nonzero: choose an active index with a private irreducible factor, then reduce modulo that factor. Its term is the only one not divisible by it. The degree is bounded in terms of \(d,m\) and coefficients by \(N^{O_{d,K,m}(1)}\). If \(u\ne0\), strip a power of \(T\) before using the rational root theorem; the numerator and denominator of \(u=P/Q\) in lowest terms are then \(N^{O(1)}\). The case \(u=0\) is immediate. Thus after canceling a common numerator \(Q^d\), all the reciprocal values are \(1/D_j\) with distinct nonzero integers \(D_j=Q^dF_j(P/Q)\) of size \(N^{O(1)}\). If there was no nonpermutation equality at moment \(m\), the direct uniform bound is \(m!M^{-m}\) and this height argument is unnecessary.

**Sparse denominator counting.** In any additive equality of these reciprocals, a prime dividing the denominator of exactly one of the \(2m\) slots would give a unique negative minimum valuation, impossible. Each prime denominator support has size \(s=O(\log N/\log\log N)\). For a fixed support, signs and exponent patterns cost \(N^{o(1)}\): primes at most \(\sqrt{\log N}\) cost at most \((O(\log N))^{\sqrt{\log N}}\), and the sum of exponents on the larger primes is \(O(\log N/\log\log N)\), so stars-and-bars on their fixed positions costs \(\exp(O(\log N/\log\log N))\). Record the incidences of prime variables in the \(2m\) ordered support lists, at cost \(\exp(O_m(s))=N^{o(1)}\); one can record for each sorted position the subset of slots that contain its prime and match equal incidence types by order. For each incidence pattern, the entropy form of Shearer's inequality bounds the number of assignments by \(M^m\): every variable is seen in at least two slots and the local support in any slot has at most \(M\) choices. Multiplying the subpower costs gives at most \(N^{o(1)}M^m\) ordered collisions. Finally an equality of mixed labels implies an equality of their \(x\)-sums, so this additive bound is sufficient.

No inference is made that an arbitrary rich line with slow additive growth must contain a reciprocal fiber.
