# Round VII: Arithmetic moment bounds for nonidentical Shifts stars

**PROVEN.** Let μ be the uniform law on any list of D physical edges from one current center, in either direction of a Shifts row, and C_* its actual arrival centers. For fixed m≥2 the true normalized energy is
`
 E_m(μ) ≤ |C_*^{(m)}| D^(−θ_m+o(1)),  θ_m=3−2^(2−m).
`
The error consists of log(2D) powers depending on m. For 2m independent draws from potentially different current lists, even at an arbitrary translated target, the true mixed collision probability is at most the geometric mean of these bounds for the individual lists. This follows by Fourier inversion and Hölder with exponents 2m; independence is only that of the innovations used to test a history and is not assumed under the conditioned path law.

For raw labels T={(x,x+h'):x in the departing list}, h'=±h, put n=D, f_k=1_T^{*k}, S_k=∑f_k². The quadratic decoder gives ||f_k||_∞≤2n^(k−2) for k≥2, S_2≤2n². Each predecessor product (a,b) contributes the output line Y=(b/a)X+b h' with weight f_(m−1)(a,b). These lines are distinct. With M=n^(m−1), S=S_(m−1), F=||f_(m−1)||_∞, the [Szemerédi–Trotter bound](https://trotter.math.gatech.edu/papers/38.pdf) over dyadic weight classes gives for a set P of p outputs:
`
 ∑_P f_m ≪ p^(2/3)(MS log(2n))^(1/3)+pF+M.
`
Indeed Hölder bounds ∑2^j L_j^(2/3) by (∑2^j L_j)^(1/3)(∑2^(2j)L_j)^(1/3)(#j)^(1/3), and the other incidence terms sum by maximum weight or total mass. For k≫F the count of outputs of weight ≥k is ≪MS log(2n)/k³+M/k. Below cutoff K the energy is ≤Kn^m; dyadic summation above gives O(MS log(2n)/K+M||f_m||_∞). Take K a sufficiently large multiple of max(F,sqrt(MS log(2n)/n^m)). This gives S_m≪_m n^(2m−3)+n^(m−1/2)sqrt(S_(m−1)log(2n)). Divide by n^(2m) and iterate θ_m=(3+θ_(m−1))/2 starting at 2.

For normalization split the raw m-fold probability into nonnegative subdistributions f_t by actual arrival-center product t. The departure center is fixed; the normalized law is a sum of translates of f_t. Its squared norm is at most |C_*^{(m)}|∑||f_t||²≤|C_*^{(m)}| ||∑ f_t||². This gives exactly the displayed loss, not an arrival-center quotient-set loss. Consequently true all-law failure requires |C_*^{(m)}|≥N^(−2ρm)D^(θ_m−o(1)) in every star sublist, e.g. N^(2θ_m−2ρm−o(1)) for D asymp N². This is an averaged bound beyond the sharp pointwise triple peak. Its exponent saturates at 3 rather than growing linearly in m; it does not prove Shifts or AC.
The raw weighted incidence recurrence is from [the earlier single-cell result](dot-ac-shifts-weighted-incidence-moments.md); it is included above for completeness. The new steps are the exact center-product loss for the entire star and the different-list estimate.