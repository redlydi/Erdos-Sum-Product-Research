# Optimal scalar witnesses for a binary valuation cube can be large

This is a support-size obstruction for a **scalar** multiplicative marginal. Unlike padding an arbitrary witness, the lower bound applies even to the **best chosen** pair of asymmetric affinity witnesses.

Let \(S=\{0,1\}^d\subset\mathbb Z^d\), \(N=2^d\), interpreted multiplicatively as all squarefree products of \(d\) fixed distinct primes. Assume finite subprobabilities \(A,B\) in the ambient abelian group have affinity at least \(N^{-u}\) for every member of \(S\). Then for every integer \(m\ge1\),
\[
 \min(|\operatorname{supp} A|,|\operatorname{supp} B|)
 \ge N^{\,\log_2(4^m/\binom{2m}{m})-2um}. \tag{1}
\]
Indeed the uniform law on \(S\) has independent Bernoulli coordinates, and its \(m\)-sum collision energy is
\[
 \big(\sum_{j=0}^m \binom mj^2/4^m\big)^d
 =\big(\binom{2m}{m}/4^m\big)^d.
\]
Use that law in the [rectangular affinity lower bound](dot-ac-asymmetric-affinity.md). For completeness the central ratio is at most \((m+1)^{-1/2}\), by induction since its successive ratio is \((2m+1)/(2m+2)\le\sqrt{(m+1)/(m+2)}\). At \(u=\rho=1/300000\), take the fixed \(m=75000\); (1) gives a support exponent at least \(\tfrac12\log_2(75001)-\tfrac12>7.5\). Thus a general scalar inverse theorem guaranteeing size \(N^4\) at this affinity rate is impossible.

The exponent's dependence on small \(u>0\) is sharp up to an absolute additive constant. Formula (1) with \(m\) of order \(1/u\) gives the lower exponent \(\tfrac12\log_2(1/u)-O(1)\). For the upper bound, take the same probability on both sides, supported on \(\{1,\ldots,L\}^d\), the coordinate distribution being the square of the normalized sine vector
\[
 f_j=\sqrt{2/(L+1)}\,\sin(\pi j/(L+1)).
\]
In each dimension the affinity of shift 0 is 1 and that of shift 1 is \(\sum_{j=1}^{L-1}f_jf_{j+1}=\cos(\pi/(L+1))\), by the path adjacency eigenvector identity. Hence every cube move has affinity at least \(\cos(\pi/(L+1))^d\). Choose \(L=O(u^{-1/2})\) large enough for \(\cos(\pi/(L+1))\ge 2^{-u}\). Both supports then have size \(L^d\), exponent \(\tfrac12\log_2(1/u)+O(1)\).

This scalar slope set can occur in an admissible Slopes configuration: on each of its \(N\) positive slopes select \(N^2\) points, choosing offsets so coordinates of distinct lines do not collide. The scalar bound says that using **only the slope marginal** cannot force small witnesses for arbitrary such slopes. If a joint witness of this affinity exists, its projection must meet the same support lower bound. It does not show existence of a joint witness in any particular example, does not exclude small entropy for nonuniform witnesses, and does not refute (AC).

The support lower bound, numerical exponent, and upper sine-vector construction were independently checked.