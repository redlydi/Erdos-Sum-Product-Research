# Slopes: rare forecast errors on adaptive prime trees, on the full physical law

**PROVEN sufficient criterion and inverse; not unrestricted AC.** Set \(C=2m-1\), \(m\ge2\) fixed. Take \(M\) distinct positive rational slopes, each with \(Q\) true points on its own rational affine line, and let \(U\) be the actual uniform law on all \(MQ\) records. The original parameters are \(M=N,Q=N^2,\rho=1/300000\). Write \(\nu\) for the row law and \(E_m\) for the mixed-group iid collision mass (also for unnormalized measures). All prime probes below are arithmetic observables of these labels or of paired points on the same row. This combines multiplicative character orthogonality with the two-coordinate secant split, charging **only failed coset predictions**, not the total number of tested primes. No bound on heights, ambient prime count or row intercepts is assumed.

## A paid-path inequality

Take two conditionally independent uniform points on a uniform row, put \(u=x-x'\), and let \(D\) denote the law of \((u,ru,r)\). Draws for separate slots are independent. If \(b\) is the true signed slope-product indicator at a fixed \(2m\)-row word, and \(a\) is its conditional original planar collision probability, then \(E_m(U)=\mathbb E[ba]\), \(E_m(\nu)=\mathbb E b\). Two independent realizations of the points both colliding imply collision of their vector differences. Thus Cauchy gives
\[
 E_m(U)^2\le E_m(\nu)\,\mathbb E[b a^2]\le E_m(\nu)E_m(D).
\]
In particular the genuine product equation is not removed in moving to the secant law. The part \(D_0\) with \(u=0\) equals \(Q^{-1}\delta_{(0,0)}\otimes\nu\).

On \(D_+=D-D_0\) use any finite deterministic tree with these nodes, adapted arbitrarily to prior observations:

* Predict \(r\in gH\) for a coset of a subgroup of the generated rational slope group. Split according to membership. The inside branch is **free**, the outside branch costs one.
* Choose a prime and a rational linear functional on the two signed additive coordinates. Reveal the valuation of its value, allowing \(+\infty\). All children cost one, regardless of the number or sizes of the valuation answers.

For leaf \(l\) write \(k_l\) for the paid count, \(D_l\) for the unnormalized restriction and \(w_l=\|D_l\|_1\) for its original mass. Then
\[
 E_m(U)^{1/m}\le E_m(\nu)^{1/(2m)}
 \left[Q^{-1} E_m(\nu)^{1/(2m)}
 +\left(\sum_l C^{k_l}E_m(D_l)^{1/m}\right)^{1/2}\right]. \tag{1}
\]
In particular one may replace \(E_m(D_l)^{1/m}\) by \(w_l^2\). The squared masses are from the true joint leaves, not products of single-prime masses. One may also bound them by \(w_l^2 E_m(\nu_l)^{1/m}\) using the normalized conditional leaf slope law.

**Proof.** In the full compact dual, squared \(L^{2m}\) Fourier norm is \(E_m^{1/m}\). For a subgroup \(H\), after removing the common coset character, the subpolynomial on \(gH\) is conditional expectation over the annihilator of \(H\) in the multiplicative dual; the complementary polynomial has conditional mean zero. Multiplying the *whole* polynomial by the inverse character preserves its norm. The complex \(L^p\) squared-norm inequality for a conditional mean \(f\) and its difference \(h\) is \(\|f+h\|_p^2\le\|f\|_p^2+(p-1)\|h\|_p^2\), \(p=2m\). Indeed the first derivative along \(f+th\) vanishes at zero by conditional expectation; the second derivative of the squared norm is at most \(2(p-1)\|h\|_p^2\) by Hölder (or regularize at zero). This proves the claimed one-sided charge. This projection does **not** apply to an arbitrary subset of slopes.

For the other node clear the finite-support denominators of the functional, which only shifts all finite depths. The successive subgroups where it takes values in \(p^j\mathbb Z\) give conditional expectations by the same annihilator construction on the additive dual. Read the finite distinct nonempty shells in reverse order, starting with the deepest part (including any zero kernel). Their polynomials are martingale differences. The same squared-norm inequality bounds the square of the norm by \(C\) times the sum of squared child norms, exactly as in the repository's [prime split](dot-ac-unrestricted-growing-moment-savings.md). These facts apply after every previous restriction, with no independent-primes hypothesis. Iterate them, then use Minkowski once for \(D_0+D_+\) and the two-copy bound. This proves (1).

## Direct arithmetic consequence: adaptive sparse prediction

Suppose an adaptive scheme identifies each slope by querying prime valuations, predicting one integer \(a\) at each step. Either it is confirmed, or the actual numerical valuation is disclosed and subsequent choices may use it. There is no bound on the number of predictions. On a mistake the test \(v_p(r)=a\) is a multiplicative subgroup coset when nonempty; an identically false prediction may simply be omitted in favor of the two depth queries with no extra charge. On a mistake take the shell queries \(v_p(u),v_p(ru)\); their difference is the actual valuation because \(u\ne0\). Ignore any extra information if required by the scheme. If slope \(r\) makes \(e(r)\) mistakes, all its terminal leaves cost at most \(3e(r)\); their masses sum to \((1-Q^{-1})/M\). Consequently
\[
 E_m(U)^{1/m}\le E_m(\nu)^{1/(2m)}
 \left[Q^{-1}E_m(\nu)^{1/(2m)}
 +\frac{1-Q^{-1}}{M}\sqrt{\sum_r C^{3e(r)}}\right]. \tag{2}
\]
For \(M=N,Q=N^2\), exponents \(\max_r e(r)\le c_m\log N\) with \(3c_m\log C<1-4\rho\) suffice for the strict original bound on the *full* physical law, at the tested moment. The weighted version does not require any maximum if the displayed sum is small enough. A simple example is at most \(e\) exceptional prime exponents per slope relative to an arbitrary fixed reference rational, with possibly disjoint primes and unbounded exceptional exponents. The adaptive version permits both the prediction and the next prime to depend on the previously decoded numerical answers. This is different from requiring a common small fixed-rank multiplicative coset or bounding a tree's depth. The general (1) also permits membership tests in cosets of congruence-unit subgroups and additive-shell tests at projective pins: the two functionals \(v-zu,u\) on a secant give the depth of \(r-z\) by subtraction when the first is nonzero.

## True carrier coefficients at a terminal leaf

There is a second terminal estimate that keeps the true product *and* the physical secants when the leaves do not identify their row. For each occupied row \(i\) of a nonzero leaf, let \(V_i\) be its actual planar secant support there, \(h_i\) its unnormalized row mass, and \(a_i\) its largest unnormalized point mass. Always \(h_i\le1/M,\ a_i\le1/(MQ)\), since each difference has at most \(Q\) ordered representations on one row. For a list \(P\) of row slots call it proper if the unsigned one-per-slot sum from the \(V_i\) is injective; define \(B(P)\) as the slopes of occupied rows occurring as directions of nonzero differences of two such prefix sums. Then for each leaf,
\[
 E_m(D_l)\le\sum_{I\subseteq[2m]}\
 \sum_{\text{proper row assignments }P\text{ on }I}
 \left(\prod_{j\in I}a_{i_j}\right)
 \sum_{\substack{i_j\in B(P),\,j\notin I\\
        \prod_{j\notin I}r_{i_j}^{\epsilon_j}=
        (\prod_{j\in I}r_{i_j}^{\epsilon_j})^{-1}}}
       \prod_{j\notin I} h_{i_j}. \tag{3}
\]
The inner notation means rows whose slopes lie in \(B(P)\), and \(\epsilon_j=\pm1\) are the original list signs. Greedily scan a row word and accept any slot preserving properness. A rejected nontrivial row secant difference is a difference of two sums on the prefixes accepted so far, hence on the final accepted list after padding unchanged points. This proves carrier membership. Freeze the rejected planar values: conditional on their actual values, at most one accepted vector tuple (unconditional mass bounded by the product of its atom caps) solves the two equations, since signed injectivity follows from unsigned injectivity by swapping components. Sum the resulting nonnegative bounds. This weighted terminal argument is a localized version of [Dot-2's physical greedy estimate](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/3b88faba3afd60ddc423fe52c34232943f6fff6/proofs/dot2-slopes-greedy-carrier-transfer.md) on true differences, not uniformly sampled named representations or artificial independent valuations.

For a concrete inverse, put \(F=\sum_l C^{k_l}w_l^2>0\), \(b=E_m(\nu)^{1/(2m)}\). If the original law fails, some nonempty leaf has normalized joint energy to the power \(1/m\) at least \([(N^{-2\rho}/b-Q^{-1}b)_+]^2/F\). This follows by weighted averaging in (1). Its carrier tuples in (3) must therefore support this lower bound after multiplying by \(w_l^{2m}\) and taking the appropriate power. It is not justified to transfer that target to a different prime leaf.

## Boundary: fair-coordinate obstruction

Take \(N=2^d\), slopes \(\prod_{i\in S}p_i\) over all subsets of \(d\) fixed distinct primes. For adaptive tests restricted to ordinary \(v_p(r)\), an informative new query always reveals one independent fair bit, even after fixing all earlier bits. On paths identifying every row using these queries, with a binary prediction in \(\{0,1\}\) each time and no redundant steps, \(e(r)\) under uniform rows is exactly \({\rm Binomial}(d,1/2)\): at each step the correct/mistake outcome is an independent fair bit. Redundant or incorrect-alphabet forecasts cannot lower this error distribution in stochastic order for the informative steps. Thus \(\sum_r C^{3e(r)}=(1+C^3)^d\) even for an optimal adaptive order/predictor in this class, and the stripped bound (2) with \(b\) replaced by 1 yields no power saving at all. The actual scalar slope factor has \(E_m(\nu)=[4^{-m}\binom{2m}{m}]^d\), i.e. a logarithmic-in-\(m\), not linear, saving in its energy exponent. This is an obstruction to automatically obtaining few mistakes, not to the unrestricted tree (1) or to AC. These slopes occur on original rich rational lines: take pairwise disjoint integer abscissa blocks of length \(Q=N^2\), then choose integer intercepts avoiding endpoint collisions and the finite union of proper linear hyperplanes corresponding to unequal row multisets in a fixed tested moment. Then equality of ordinate sums forces equal row multisets, so the actual uniform energy is at most \(m!N^{-m}\).

**OPEN.** Arbitrary rational slopes and arbitrary rows need not admit a cheap identifying predictor of this kind. Neither (1) nor (3) establishes unrestricted cheap aggregate leaf energy; no independent proof of Slopes AC follows. No Lean certificate claimed.
