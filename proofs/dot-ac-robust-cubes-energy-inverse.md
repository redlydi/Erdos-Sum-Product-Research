# Beyond rare witnesses: energy extraction and robust rational configurations

This continues [the rare joint witness criterion](dot-ac-rare-joint-witnesses.md). The target remains rational (AC), with \(\rho=1/300000\); these results do not prove or refute it.

## 1. Optimized energy forces a set with unique sums

For a nonempty finite set \(S\) in a torsion-free abelian group, let \(E=e_m(S)\), the minimum collision probability over laws on \(S\). Let \(L_m(S)\) be the largest size of a subset whose \(m\)-term sums determine their multisets. For fixed \(m\),
\[
 c_m L_m(S)^{-(2m-1)}\ \le\ e_m(S)\ \le\ m! L_m(S)^{-m}
\]
for a constant \(c_m>0\). The upper bound is the uniform law on a largest such set, counting permutations.

For the other direction, take a minimizing law \(\mu\), which exists by compactness, and restrict to the finitely generated free group containing \(S\). For any nonzero integers \(a_1,\ldots,a_k\), \(2\le k\le2m\), independent samples from \(\mu\) satisfy
\[
 \Pr\big[\textstyle\sum_i a_iX_i=0\big]
 \le\int\prod_i|\widehat\mu(a_i\theta)|\,d\theta
 \le\|\widehat\mu\|_k^k\le E^{k/(2m)}.
\]
Use Hölder and preservation of Haar measure by nonzero integer multiplication on the dual torus, then monotonicity of norms on a probability space. Sample \(T=\lfloor t_m E^{-1/(2m-1)}\rfloor\) independent labels. Count tuples of distinct sample indices carrying a relation with all coefficients nonzero and of absolute value at most \(m\). Duplicates are included by taking \(k=2\) and coefficients \(1,-1\). The expected number is at most \(\sum_{k=2}^{2m}(2m)^k T^k E^{k/(2m)}\). For \(T\ge1\) this is at most \(T/2\) if \(t_m\) is small enough, since \(T^{k-1} E^{k/(2m)}\le t_m^{k-1}\) for \(k\le2m\). There is a sample with at most \(T/2\) bad tuples. Delete one index per bad tuple. A collision of distinct multisets in the surviving different labels would, after cancelling common terms, give one of the removed signed relations. Thus \(L_m(S)\ge T/2\); the bound follows (including small \(T\) by adjusting \(c_m\)).

For an unrestricted finite cyclic quotient of the generated free group, one can preserve all the \(m\)-sums of the extracted set: choose an integer linear functional nonzero on the finite nonzero difference set of such sums, then reduce modulo an integer exceeding every resulting absolute difference. Its occupied residues therefore have unique \(m\)-sums and a single modular split suffices on this subset. For instance, (AC) at \(\rho\) would give a subset of size \(\gg_m N^{2\rho m/(2m-1)}\), certifying (AC) by a single such quotient at every \(\rho'<\rho/2\) for large \(N\). This is an inverse at a loss in exponent. It does not construct an efficient quotient from the arithmetic geometry or give an unconditional lower bound on \(L_m\).

## 2. A full Slopes family robust to every homomorphism on complete rows

Let \(N=2^d\), take distinct primes \(p_j\), and use all \(r=\prod_j p_j^{\varepsilon_j}\) as slopes. Sort them increasingly, indexed by \(i\). With \(M=N^3\), take
\[
 (x,y)=(M^i+j,\ \ r(M^i+j)),\qquad 1\le j\le N^2 .
\]
First and second coordinates are separately distinct: the first intervals are disjoint, and the positive slopes increase with them. Every full subcube of slope rows, with all its points retained, has the following property. For any homomorphism from the label group to any abelian group that is nonconstant on this subcube of rows, every baseline differs from at least one quarter of its labels.

In fact on integer coordinates write the homomorphism as \(xa+yb+\psi(r)\); the step on the \(r\)-row is \(a+rb\). On a subcube write \(r=r_0\prod_{j\in J}p_j^{\varepsilon_j}\) and use \(b'=r_0b\). If the step is not identically zero, at most half the rows have zero step: for \(b'\) of infinite order at most one row can be zero (and a one-row subcube is immediate); for finite order \(q>1\) the zero condition, if nonempty, is a single residue of the free prime product modulo \(q\). If a free prime divides \(q\), toggling it distinguishes partners modulo that prime. If none divides \(q\), all are units and toggling a free prime not congruent to 1 modulo \(q\) distinguishes partners modulo \(q\). If all are 1 modulo \(q\), or \(q=1\), the step is constant. Thus whenever the step is not identically zero, at least half the rows have nonzero step; in each such row adjacent label images differ and a given baseline can occur at most half the time, as \(N^2\) is even. If all steps vanish, \(xa+yb=0\) on every row, and a nonconstant \(\psi(r)\) distinguishes toggle pairs on some free prime, so at most half the labels hit the baseline. This proves robustness on these full-row subsets.

The same family satisfies joint (AC) for every fixed \(m\) and large \(N\): use the uniform law on the \(j=1\) point of each row. Equality of first-coordinate \(m\)-sums implies equal row multisets by base-\(M\) uniqueness as soon as \(m<M\). Energy is at most \(m!N^{-m}\). Thus robustness on a natural dense selection of rows is not evidence that all laws have high joint energy.

## 3. Shifts: a real joint cube and its density obstruction

Fix \(d\) with \(2^{d+1}\le b\le N^B\), and let \(u_\varepsilon=\prod_j p_j^{\varepsilon_j}\) over distinct primes. For each of the \(2^d\) bit strings choose disjoint positive pairs \((x_\varepsilon,x_\varepsilon+1)\) with separate endpoints. Take the at most \(2^{d+1}\) center factors \(x_\varepsilon/u_\varepsilon,(x_\varepsilon+1)/u_\varepsilon\) and give the endpoints their indicated centers. Then the selected labels at shift 1 are exactly \((1,u_\varepsilon,u_\varepsilon)\). The same centers can be used to realize a cube at each other shift by scaling all its raw endpoints by the shift. Choose the positive shifts successively, avoiding the finite set of forbidden ratios to ensure disjointness. Pad every row to \(bN^2\) with other raw pairs of that shift and fresh endpoints, using any existing center and defining the common set of normalized endpoints accordingly.

On a fixed row cube, a nonconstant homomorphism differs from any baseline on at least \(2^{d-1}\) labels by the toggle pairing. The same lower bound minus the number of removed points applies when restricting to a dense subset of the cube. Every law on the cube has \(E_m\ge(m+1)^{-d}\) since the \(m\)-fold products have at most \((m+1)^d\) outputs. For \(d\le A\log_2N\) this already exceeds the threshold at all sufficiently large fixed \(m\) with \(2\rho m>A\log_2(m+1)\). This holds for the selected cube only; the padded configuration can have low energy laws.

There is an exact density constraint on any such mechanism, even allowing **multiplicities** of raw edges. Suppose \(M_0\) edges at one shift have their joint labels contained in an affine image of a Boolean \(d\)-cube. For every law on their labels lift it to a law on the Boolean cube, using a preimage per supported label (the affine map need not be injective). A collision before the affine map implies a label collision. On the Boolean cube, independent coordinate reflections preserve \(m\)-energy, since the maps \(x_j\mapsto1-x_j\) preserve equal-length sum equalities. Energy is convex as the integral of a \(2m\)-th power of a Fourier modulus, so averaging all reflections minimizes energy at the uniform law. Its energy is \((\binom{2m}{m}/4^m)^d\), by independence of the binomial coordinate sums and the identity \(\sum_j\binom mj^2=\binom{2m}m\). Thus every law on the image has energy at least that quantity.

Apply this at \(m=2\) to the pushforward of the uniform law on the \(M_0\) edges, and use [the two-slot estimate](dot-ac-tree-barrier-center-products.md) with the distinct realized pairs of center products \(D\) in this selection. Then
\[
 (3/8)^d\le 2|D|/M_0^2,\qquad
 M_0\le \sqrt{2|D|}(8/3)^{d/2}.
\]
In particular, if the set \(U\) of used center factors satisfies \(|UU|\le Kb\), then \(M_0\le\sqrt2 Kb(8/3)^{d/2}\). For example \(M_0\ge \kappa bN^2\) with fixed \(\kappa>0\) and \(K=N^{o(1)}\) requires \(d\ge(4/\log_2(8/3)-o(1))\log_2 N\). Also in a single fixed pair of centers, two joint products determine the unordered pair of raw left endpoints; hence a nondegenerate square in a fixed-center label class is impossible. These bounds rule out some attempts to densify the robust construction; they do not force rare witnesses nor prohibit configurations with large center-product sets.
