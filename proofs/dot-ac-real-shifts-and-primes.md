# Real and large-prime obstructions for the Shifts collision test

The rational test in [the source statement](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/49b2a83833b4fff0481165cdec04f0bc37db64c9/proofs/affine-collision-test.md) still may hold. Here the **real** Shifts extension is disproved, as is a uniform finite-field extension even at arbitrarily large field sizes. See [the corresponding direct obstruction for real Slopes](dot-ac-real-slopes-barrier.md).

## 1. Real Shifts counterexample with \(b\le N^B\) for a fixed \(B\)

Work in one real embedding of a totally real number field of degree \(d\) from the bounded-root-discriminant tower in [Bloom–Sawin–Schildkraut–Zhelezov, §3](https://arxiv.org/abs/2605.28781). Its discriminant and regulator satisfy \(\Delta_K,R_K\le C^d\), for an absolute \(C\ge1\), with \(d\to\infty\). Use their additive and unit boxes and take \(N=2^d\) and fixed constants
\[
 Y_0=100 C^{3/2},\qquad X_0\ge \exp(Y_0).
\]
Let \(Q\) be the units from the unit box \(B^\times(Y_0)\) that are positive in the chosen embedding, \(X=B^+(X_0)\) the entire additive box, and \(Y_1=X+Q\). Put \(t=|X\cup Y_1|\). The box bounds give
\[
 |X|\ge X_0^d C^{-d/2},\quad
 |Q|\ge Y_0^{d-1}/(2\sqrt d\,C^d),\quad
 t\le(5X_0)^d.
\]
Indeed \(X\cup Y_1\) is contained in the additive box of radius \(X_0+\exp(Y_0)\le2X_0\). Thus \(|X||Q|/t\ge20^d/(2Y_0\sqrt d)>3N^3\) for large \(d\).

Now apply the [reverse Shifts construction from a translation graph](dot-ac-reverse-tests.md) in this embedded field. Its elementary proof uses positivity only for centers, shifts, and constructed endpoints, not for the initial additive set \(X\); the latter need only be finite. Choose \(h_j=L+j\) so all \(h_j/q\) are distinct across \((j,q)\), use \(b=Nt\) centers \(h_j(M+t')\), \(t'\in X\cup Y_1\), and endpoints
\[
 h_j(M+x)/q,\qquad h_j(M+x+q)/q
 \qquad(x\in X,\ q\in Q).
\]
Generic sufficiently large positive integers \(L,M\) exclude finitely many coincidences and ensure positivity. Greedy matching within each \((j,q)\) keeps at least a third of its pairs, so each shift has enough disjoint pairs to retain \(bN^2\). The number of centers satisfies \(b\le (10X_0)^d\), hence \(b\le N^B\) for a fixed integer \(B\) independent of \(d,m\). Both assigned normalized endpoints equal \(1/q\).

For every distribution the \(m\)-fold support is bounded by
\[
 (m(N-1)+1)|Q^{(m)}|
 \le (mN+1)\,10(5mY_0+1)^{d-1}.
\]
The right side has \(N\)-exponent at most \(1+\log_2(5mY_0+1)+o(1)\) as \(d\to\infty\) for fixed \(m\). For all sufficiently large fixed \(m\) this exponent is strictly below \(2\rho m\), so Cauchy–Schwarz gives energy strictly greater than \(N^{-2\rho m}\) for **every** law. Both the B exponent and the tower are fixed before the choice of arbitrarily large fixed moments. This refutes the real Shifts version even under the full original endpoint-disjointness and center-cover conditions. It gives no rational counterexample because the witnesses lie in fields of growing degree.

## 2. Transfer these fixed counterexamples to arbitrarily large primes

For any *fixed* algebraic example in either case and any fixed moment \(m\), choose an integral primitive element \(\alpha\) of its number field \(K\). Express every input as a polynomial in \(\alpha\) with rational coefficients and clear the finite list of denominators. A prime at which the minimal polynomial of \(\alpha\) has a root gives a residue evaluation \(\alpha\mapsto a\in\mathbb F_p\) on this localized ring. There are infinitely many such primes by Schur's theorem that a nonconstant integer polynomial has values divisible by infinitely many distinct primes. Here the elementary proof suffices: after shifting the variable assume \(f(0)=c\ne0\); if the prime divisors were a finite set with product \(P\), then \(f(cPk)/c\) would be an integer congruent to \(1\) modulo each of them, yet would have absolute value greater than \(1\) for large \(k\), a contradiction.

Exclude the finite list of primes dividing the chosen denominators, or the norms of the finitely many nonzero field elements that record structural distinctness, nonzero requirements, or a selected nonzero coordinate difference for each pair of distinct mixed \(m\)-tuple results. One may clear denominators before taking these norms. At every remaining prime with a root, no required nonzero difference becomes zero under any such evaluation, while all original algebraic equalities survive. Thus the finite-field configurations retain the stated sizes, distinctness, incidence relations and normalized-label equations, with positivity replaced by nonzeroness where group operations require it. The entire collision probability polynomial on the law is identical. In particular these are finite-field counterexamples at arbitrarily large primes for each of the selected \(N,m\). A purported field-uniform proof valid for all sufficiently large primes cannot establish either branch. This does not address estimates restricted to specific prime-size windows or to reductions of **rational** data of controlled height.

These two constructions establish a genuine need for rational arithmetic in *both* branches. They do not prove or disprove rational (AC).
## 3. Upgrade from infinitely many to every sufficiently large prime

For each sufficiently large fixed power-of-two degree d, take
N=2^d, and fix any sufficiently large moment m. There are genuine
counterexamples to both finite-field tests at **every prime**
p sufficiently large depending on d,m, with the original fixed
polynomial budget for Shifts. The particular input may depend on p.

Indeed [Bloom–Sawin–Schildkraut–Zhelezov, Lemma 7.1](https://arxiv.org/html/2605.28781v1#S7.SS1)
gives an absolute bound C^d and for every prime p a totally real
field of degree d, discriminant ≤C^d, in which p splits completely.
For fixed d, Hermite's finiteness theorem gives only finitely many
isomorphism classes of such discriminant-bounded fields, independent
of p. In each choose one example of each type by the ordinary real
box constructions, with the same constants because the regulator
bound, discriminant bound and dimensions are uniform. Do not use
the additional √2 requirement of the separate rationalization
gadgets. For sufficiently large d the selections work in every
field of the list.

For each selected example and fixed m exclude the finite set of
primes that kill any denominator or the norm of any required nonzero
structural difference or unequal mixed m-tuple result. The union over
this finite list of examples is still finite. At every remaining p
at least one field in the list splits at p; reduce its two examples
by a degree-one prime as in §2. Both preserve the full law-by-law
energy polynomial and all required nonzero labels and incidence
conditions. The constants controlling the supports and the fixed B
are chosen before p, d, and the sufficiently large fixed m.

This defeats any putative proof of a uniform finite-field (AC)
estimate by choosing only a favorable sequence of arbitrarily large
primes after fixing N and m. It does not impose a simultaneous
rational origin on the examples selected at different primes.
The split-field lemma is from the cited paper; its application here
concerns the specific Slopes and Shifts collision tests.
