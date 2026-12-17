# Round XV cross-team synthesis: simultaneous projective-place profiles of true Slopes secants

**PROVEN.** Combine [Astra's minimum-product and mixed-capacity note](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/fe77af60e2cc4c710a8471494c9d08663b98d0d9/proofs/astra-round-15-mixed-capacity.md) with [our adaptive Fourier tree](dot-ac-round-15-adaptive-branch-capacity.md). This gives a genuinely simultaneous generalization of the [one-place projective escape](dot-round-15-slopes-mixed-palette-scale.md), not a new unconditional proof of Slopes.

Let \(V\) be the actual Slopes labels in their additive/valuation group. Suppose at fixed \(m\) that the infimum of normalized collision energy satisfies \(e_m(V)\ge N^{-2\rho m}\). On each physical row select any two different actual points and take their planar secant \((u,ru)\), \(u\ne0\), with direction \(r\). Let \(U\) be the set of these distinct secants, or any finite set of true secants from these rows. The secant map is the restriction to actual pairs of the group homomorphism
\[
 V\times V\longrightarrow\mathbb Q^2,\quad ((x,y,\mathbf v),(x',y',\mathbf v'))\mapsto(x-x',y-y').
\]
Every law on \(U\) lifts to a law on \(V\times V\) by choosing one physical pair per output. A collision of the lifted law implies a collision of its image. Since minimum collision energy is multiplicative on Cartesian products of finite label sets (proved in the linked Astra note, also [the one-row equivalence](dot-ac-one-row-equivalence.md)), it follows that
\[
 e_m(U)\ge e_m(V)^2\ge N^{-4\rho m}.
\]
This handles possibly correlated choices of both secant endpoints; no independence assumption on those choices is needed.

Now choose \(k\) projective-place tests, each consisting of any rational Möbius map \(T_i(z)=(a_i z+b_i)/(c_i z+d_i)\) and either a prime \(p_i\) or the real dyadic place. The tests may be chosen adaptively from all previously received projective-place answers. Assume a bounded maximum path length \(k\) and omit zeros/poles from the tested lists, or handle them as separately tagged answers. At prime use the full valuation of \(T_i(r)\); at infinity use its sign and dyadic magnitude band.

On \((u,ru)\) form two **additive** linear tests \(F=(a_i r+b_i)u\), \(G=(c_i r+d_i)u\). At a prime their individual valuation-level partitions satisfy the scalar Fourier splitting estimate by the subgroup-flag martingale mechanism: clear denominators on the finitely generated group so the rational functional has integer values; its valuation levels are successive subgroups of divisibility by powers of \(p_i\), with the zero-value group treated as the innermost child. Formula (1) of our tree note applies with a constant depending on \(m\) only, or use Astra's martingale smoothness bound. Thus two successive tests recover \(v_{p_i}(F)-v_{p_i}(G)=v_{p_i}(T_i(r))\). At infinity the two signed dyadic tests recover the sign of the quotient and its band up to two adjacent values. To avoid a branch-label ambiguity for adaptive choices, we state the uniform result for a **fixed** list of real-place tests and the adaptive prime-place result. With fixed real-place tests, any occupied F,G joint leaf can contain at most \(2^{k_\infty}\) different quotient profiles. For the adaptive prime-place version, each prior ratio answer is exactly known from its two additive levels and the next prescribed test is therefore well-defined at each node.

Consequently, for a fixed list of \(k\) arbitrary prime or real tests, the number of distinct joint quotient profiles on the selected slopes is at most
\[
 2^{k}K_m^{4k}N^{4\rho}.
\]
For an arbitrary adaptive prime-place tree of depth at most \(k\) the bound holds without the \(2^k\) factor. Each original query was replaced by two consecutive additive splits, reusing arbitrary node-specific tests allowed by the actual Fourier inequality. The energy assumption bounds the refined tree's occupied leaves by \(K_m^{4k}N^{4\rho}\). Quotient zeros/poles cause no problem: they are represented by zero numerator/denominator levels, and a nonsingular Möbius map cannot have simultaneous zero numerator and denominator at a finite direction. Use the same argument with discrete tagged outputs for those cases.

In particular any such joint or adaptive prime profile with \(k=o(\log N)\) occupying more than \(N^{4\rho+\epsilon}\) cells proves the Slopes assertion at the fixed moment for sufficiently large \(N\), even if no single place or Möbius projection detects polynomial diversity and even if all slope-only multiplicative laws have large energy. This is a contrapositive true physical secant criterion, not a transfer of an arbitrary secant law to an iid single-label law by assumption.

**OPEN.** It is not shown that the unrestricted physical configurations force one of these high-capacity profiles. Dense Boolean valuation cubes can have bad energy at large fixed \(m\), and scalar projective profiles of bounded-height slope sets can all be small. The actual row geometry or a different arithmetic mechanism is still needed. Adaptive exact dyadic quotient branching is not asserted here (it has the indicated one-bit ambiguity per quotient).
