# An unconditional bound for short-ratio multiplicative energy

**PROVEN.** A positive-kernel argument bounds the portion of the multiplicative energy from short valuation displacements, for arbitrary sets and uniformly over the number of primes. This is an unrestricted structural estimate, not a bound for the full multiplicative energy or a new general sum–product exponent.

For finite \(A\subset\mathbb Q_{>0}\), write \(n=|A|\), \(N=\log_2 n\), and set
\[
 d(q)=\sum_p\log_2(1+|v_p(q)|),\qquad
 r(q)=|\{(x,y)\in A^2:x/y=q\}|.
\]
For \(u\) above an absolute constant,
\[
 \sum_q 2^{-u d(q)}r(q)^2\le n^{2+C2^{-u}},
 \qquad
 \sum_{d(q)\le T}r(q)^2
 \le n^2\,2^{O(T\log_2(2+N/T))}\quad(T>0).
 \tag{1}
\]
The second estimate follows from the first by taking \(u\) of order \(1+\log_2(2+N/T)\), but with coefficient one on the growing logarithm so \(2^{-u}N=O(T)\).

## Weighted tensorization

Map \(A\) injectively into the integer lattice on its finitely many prime coordinates. With \(k(j)=(1+|j|)^{-u}\), the weight is a tensor product \(K(q)=\prod_i k(q_i)\). Its Fourier density on the torus is nonnegative: the scalar Fourier series has constant coefficient one and the sum of the magnitudes of its other terms is \(2\sum_{j\ge1}(1+j)^{-u}<1\) for \(u\ge4\). Tensoring preserves positivity. All normalizations below use Haar probability measure.

For finite sets \(C,D\) in the tail lattice let \(E_K(C)=\sum_q K(q)r_{C-C}(q)^2\). The weighted cross norm satisfies
\[
 \sum_q K(q)r_{C-D}(q)^2\le \sqrt{E_K(C)E_K(D)}.
\]
Indeed if \(F_C,F_D\) are the Fourier transforms of the indicators, the left side equals the double integral of
\(F_C(s)\overline{F_C(t)}\overline{F_D(s)}F_D(t)\widehat K(t-s)\).
Apply Cauchy–Schwarz against the nonnegative weight \(\widehat K(t-s)\). The squared norms are \(E_K(C)\) and \(E_K(D)\), by the same Fourier identity with identical inputs.

Slice the set by its first coordinate into tail sets \(A_i\). For each displacement \(j\), the difference multiplicity function on the tail is a sum of the cross multiplicity functions of \((A_i,A_{i+j})\). The triangle inequality in weighted \(\ell_2\) and the preceding inequality give
\[
 E_{k\otimes K}(A)
 \le\sum_j k(j)\left(\sum_i(E_K(A_i)E_K(A_{i+j}))^{1/4}\right)^2.
\]
We induct on dimension with exponent \(2+2\alpha\), where \(\alpha=C'2^{-u}\le1\) and \(C'\) is absolute and sufficiently large. Dimension zero is trivial. Applying the induction hypothesis, dividing by \(n^{2+2\alpha}\), and setting \(p_i=|A_i|/n\), the \(j=0\) term is at most \((\sum_i p_i^{1+\alpha})^2\le 1-\alpha(1-\sum_i p_i^2)\). Indeed concavity gives \(p^\alpha\le1-\alpha(1-p)\) on \([0,1]\), and a number in \([0,1]\) does not increase upon squaring.

For \(j\ne0\) the inner correlation after normalization is bounded by \(\sum_i\sqrt{p_i p_{i+j}}\le2\sqrt{1-\max_i p_i}\). Separate a maximal index \(i_0\): its partner is a nonmaximal-index mass at most \(1-p_{i_0}\); the sum over other \(i\) is at most \(\sqrt{1-p_{i_0}}\) by Cauchy–Schwarz. Also \(1-\max_i p_i\le1-\sum_i p_i^2\). Since \(\sum_{j\ne0}k(j)\ll 2^{-u}\), the sum of all off-zero terms is at most \(C''2^{-u}(1-\sum_i p_i^2)\), paid by the saving in the zero term. This completes the induction.

## Consequence for simultaneous-deficit attacks

The left side of the second estimate counts ordered collisions \(xy=x'y'\) with first-factor displacement \(d(x'/x)\le T\): for a fixed ratio \(q\) there are \(r(q)^2\) choices of the two operand changes. If \(|AA|\le n^{2-\delta}\), all but \(n^{-\delta/2}\) of pair mass has at least \(n^{\delta/2}\) ordered representations, by counting small fibers. Choose \(T=c\delta N/\log_2(2+1/\delta)\) with sufficiently small absolute \(c\); (1) and Markov give at most \(n^{\delta/4}\) representations in the ball of radius \(T\) around all but \(n^{-\delta/8}\) of the pair mass. Thus nearly all their competing representations are far even **without** an additive hypothesis, for this uncapped metric on valuation differences. The [capped ordinal metric](hamming-spread-product-fibers.md), which tolerates a few arbitrarily large jumps, uses the additive hypothesis and answers a different structural question.
