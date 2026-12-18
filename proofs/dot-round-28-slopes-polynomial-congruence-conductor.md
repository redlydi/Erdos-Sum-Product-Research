# A weighted simultaneous-congruence bound for a true positive Slopes terminal

**Scope.** We prove an elementary determinant alternative to importing Qiu's auxiliary congruence estimate. It is not Qiu Estimate I or II and does not prove either. The determinant estimate and its genuine conditional-law specialization are unconditional. Only the final shifted-simple-prime corollary invokes fixed-dimensional rational truncated Vojta through the separately audited exceptional-list theorem. No physical independence within a positive word is assumed.

## A square-frequency conductor estimate

Let μ be any finite probability law on integer vectors X∈Z^k. Let H=E log max(1,‖X‖_∞). For each prime p let π_p be the largest μ-mass on the reduction-zero set of ANY nonzero polynomial in F_p[x_1,...,x_k] of degree at most D, where D>=1 is fixed. The maximizing equations may be unrelated at different primes and arbitrarily data-dependent. Their coefficients are not lifted as bounded integers. For a degree L>=2D put M=binom(L+k,k), let τ_L be the largest μ-mass of the zero set of a nonzero rational polynomial of degree at most L, and suppose M τ_L<=1/8. Then
\[
   \sum_{\pi_p\ge \max(32kD/L,32/M)} \pi_p^2\log p
             \ \ll\ kD\big(H+(\log M)/L\big).                    \tag{1}
\]
The implied constant can be absolute. Large thresholds >1 yield empty sums.

Draw M independent clones of μ. For their rows form the square matrix of ALL monomial evaluations of total degree<=L, including the constant 1, and its integer determinant Δ. If the preceding rows are independent, their rational span is contained in a rational hyperplane before the last row is drawn; the probability of failing to increase rank is at most τ_L. Hence Pr[Δ=0]<=M τ_L. For Δ!=0 the logarithm of its absolute value is at most log(M!)+L sum_i log max(1,‖X_i‖∞); set the counted log equal to zero at Δ=0. Its expectation is at most M(log M+LH).

Fix p with π=π_p at the stated threshold, and take a maximizing equation F_p of degree d, 1<=d<=D (nonzero constant cannot have positive hits). Scale to make its leading coefficient one in graded lex order, and lift remaining coefficients to integers with the exact same support, obtaining a monic polynomial F. Write X^γ for this leading monomial. For each column index α with |α|<=L write a(α)=max{s>=0: sγ<=α coordinatewise}. Replace its monomial with F^{a(α)} X^{α-a(α)γ}; this is a triangular integral basis change with ones on the diagonal, so absolute determinant is unchanged. For each t with td<=L there are exactly M_{L-td}=binom(L-td+k,k) columns with a(α)>=t. If n sample rows hit F_p=0, every Leibniz term has p-adic valuation at least
\[
     \sum_{t=1}^{\lfloor L/d\rfloor} \max(0,n-M+M_{L-td}).
\]
Indeed at least n−(M−M_{L-td}) of those rows must receive such a column. This proves divisibility of the determinant, even if some evaluations vanish or cancel. Now M_{L-s}/M=product_{i=1}^k(1-s/(L+i))>=1-ks/(L+1). For integer t<=nL/(2kdM), the summand is >=n/2. If nL/(2kdM)>=2, the sum is >=n²L/(8kdM).

The hit count is Bin(M,π). Chebyshev gives Pr[n<πM/2]<=4/(πM)<=1/8. Thus with probability >=3/4 one has both Δ!=0 and n>=πM/2, and then the valuation is at least π²ML/(32kD) by the threshold. This assertion for each p requires no simultaneous good event. Sum the expected contributions; the nonzero integer determinant pays them ONCE with multiplicity. There are finitely many relevant p because the set of possible nonzero determinants is finite; alternatively first take any finite prime list. Comparison with the upper bound proves (1).

## Actual terminal law and polynomial-sized cutoffs

Use a positive j-word terminal t of the original Slopes law and clear all supplier slope denominators with the SAME positive factor on this terminal, writing X_i∈Z_{>0}. Each divides the common terminal product T and log X_i<=log T, regardless of j-slot dependence. For k prescribed slots, suppose the chi-square factor of the unretained k-marginal on actual records relative to the ambient iid uniform records is Xi_{t,k}<=N^{2σk+o(1)}. A retained subfamily of mass at least N^{-κ+o(1)} may be used, where the exponent convention here means reciprocal mass <=N^{κ+o(1)}. This subfamily can be arbitrary, no exchangeability is needed for (1) once the appropriate k-slot bound is available. If σk+κ<1/2, every fixed
\[
       0<c<(1-2\sigma k-2\kappa)/(2k+1)
\]
satisfies
\[
 \sum_{\pi_p\ge N^{-c}}\pi_p^2\log p\ll_{k,D} H+1.              \tag{2}
\]
Here H is for these actual retained k slots. Indeed prior row names in each independent ambient slot are uniform on the same N distinct rationals; multiplying by the fixed terminal factor preserves distinctness even for nonsupplier rows, whose values need not be integral for this PRIOR test. A nonzero rational polynomial of total degree<=L vanishes on the iid grid with probability <=L/N. By Cauchy--Schwarz and retention, τ_L<=N^{σk+κ+o(1)} (L/N)^{1/2}. Take L=ceil(C kD N^c) with C>=64, increasing C if k=1 to ensure 32/M<=N^{-c}. Then Mτ_L=o(1). The matrices in (1) have growing degree and dimension, but all their estimates are elementary and explicit; NO growing-dimensional Vojta application is involved.

In particular the union of ALL bad primes π_p>=γ has logradical O_{k,D}((H+1)/γ²) for γ>=N^{-c}. A pointwise stronger claim with zero cost for arbitrary p is false already when a fixed p divides all sampled integers. More generally the square weighting is a genuine distinction from merely bounding individual residue classes or merely testing a fixed equation at each prime.

## Simple external primes simultaneously avoid moving modular tests

For a fixed nonzero integer mark a, let S_a(x;P) be the sum of log p over p outside P with v_p(x-a)=1 (zero at x=a). The fixed-conductor list lemma from the previous round implies: for any fixed A>0,η>0, if lograd(P)<=A L_T, L_T=max(1,log T), then all but O_{A,η,a}(1) distinct divisors x of T have S_a(x;P)>=log x-ηL_T. Include in P the primes of T and the bad primes from (2) at any fixed γ>0. Since H<=log T this costs only O_{k,D,γ}(L_T). Hence for all but O(1) possible target values x almost all of the height of x on the scale L_T is carried by simple EXTERNAL shifted hits p where NO nonzero bounded-degree polynomial modulo p has mass γ on the actual k-slot reference law. In particular any separately p-chosen test is included. This does not mean a sibling is independent once conditioned on the hidden target x.

Each of at most N^λ candidate reference laws can use its OWN reservoir, provided the common hypotheses (including χ² and retention loss) hold uniformly and H<=log T. Union of the bad target names costs only O(N^λ) names, not the sum of the reservoirs. If the target marginal atom bound is <=N^{-a_0+o(1)} with λ<a_0, the result holds with probability 1-o(1) for EVERY candidate law, even one chosen adaptively from that catalog. Each candidate obtains its own packet; the intersection of all packets is not asserted. For a subfamily with some H much smaller than the terminal height, one may take γ=N^{-b} provided b<=c AND (H+1)N^{2b}=O(L_T) uniformly. Then the same argument gives a genuinely polynomial polynomial-test rarity threshold on simple fresh primes. More generally one may change coordinates by a fixed integral affine map with rationally invertible linear part, recomputing H after clearing denominators and banning singular primes if their logradical is separately affordable. There is NO assertion in general that (H+1)N^{2b}=O(log T), or that any unknown operand selects its private primes by a short message. Thus this does not establish full AC or a uniform power-saving for the unconstrained physical collision problem.