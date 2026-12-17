# A limitation of the mean-score spherical-code method

**PROVEN for the specified optimization; not a limitation of all code methods.** In the equal-log-weight limit, the mean-score construction of [the spherical bounds](boxes-two-sphere.md), even with arbitrary fixed orthogonal splitting into spheres and with the asymptotic Gegenbauer rate used there, cannot certify exponent \(1.974695\). This leaves a quantitative gap to exponent two that parameter tuning alone in this model cannot close.

Let \(a=(p,q,d)\) be the ternary law, \(d=1-p-q\), and \(C=\operatorname{diag}(p,q)-(p,q)^{\mathsf T}(p,q)\) the two-indicator covariance. In the equal-weight model the centered representation vector has covariance \((C\otimes I_m)/m\), up to a permutation of coordinates. For a component of dimension \(D_jm\) with inner-product threshold \(t_j\in[0,1)\), its Gegenbauer rate per \(m\) is \(D_j f(t_j)\), where
\[
 f(t)=(1+k)\log_2(1+k)-k\log_2 k,\quad
 k=\tfrac12((1-t^2)^{-1/2}-1),\quad f(0)=0.
\]
At threshold zero the limiting rate is zero; negative thresholds cannot increase the score gain and can be relaxed to zero. Re-centering a component away from the expectation subtracts \((1-t_j)\) times its squared offset from the mean score with the same divisibility bound. Thus it does not help this optimization.

Let \(E_1,E_2\) be the spectral projections of \(C\otimes I_m\) onto its two \(m\)-dimensional components, with eigenvalues \(\lambda_1,\lambda_2\), and \(P_j\) the orthogonal sphere projections. Set \(a_{ij}=\operatorname{tr}(E_iP_j)/m\ge0\). Its rows sum to 1, its columns to \(D_j\). With \(u_i=\sum_j a_{ij}t_j\), the mean score gain is \(\lambda_1u_1+\lambda_2u_2\) and Jensen bounds the rate below by \(f(u_1)+f(u_2)\). Indeed \(f\) is convex: for \(s=\sqrt{1-t^2}\),
\[
 (\log 2)f''(t)=\frac{(1+2t^2)\log((1+s)/(1-s))}{2s^5}-\frac1{s^4}\ge0,
\]
using \(\log((1+s)/(1-s))\ge2s\). Thus the relaxed two-eigencomponent optimization suffices for an upper bound on this method.

## A tight dual bound for this optimization

Write \(z=(p,q)^{\mathsf T}\), \(d=1-p-q\), and let \(T\) range over symmetric \(2\times2\) matrices with \(0\le T<I\). Use \(g=p^2+q^2-q+\operatorname{tr}(CT)\) for the mean score and \(H-\operatorname{tr} f(T)\) for the net entropy. The two-eigencomponent optimization has \(T\) commuting with \(C\); allowing all such matrices without commutation only relaxes the upper bound. Any feasible rate with \(g\ge0\) is at most
\[
 L(z,T)=H(p,q,d)+\mu g-\operatorname{tr}f(T),\qquad \mu=0.534410048641.
\]

This objective is jointly concave. For increments \(h,V\), the ternary entropy contributes at most \(-2\|h\|^2/\log2\) to the second derivative, by Cauchy–Schwarz on the weighted coordinate Hessian and \(\|(h_1,h_2,-h_1-h_2)\|_1^2\ge2\|h\|^2\). The pure \(z\) second derivative of \(g\) is \(2\|h\|^2-2h^{\mathsf T}Th\le2\|h\|^2\). The mixed term is at most \(2\sqrt3\|h\|\|V\|_F\): the derivative \(C'[h]\) is affine in \(z\), and its Frobenius norm is at most \(\sqrt3\|h\|\) at all three vertices of the triangle, hence throughout. The scalar derivative formula above, with \(\log((1+s)/(1-s))\ge2(s+s^3/3+s^5/5)\), gives \(f''\ge8/(15\log2)\). The same strong convexity holds for the trace on symmetric matrices. Indeed subtract the corresponding quadratic from \(f\); for a convex scalar function the trace of the tangent inequality at a matrix follows by expanding in its eigenvectors and applying scalar Jensen to the other matrix's spectral measure. Consequently
\[
 L''\le-(2/\log2-2\mu)\|h\|^2+
     2\mu\sqrt3\|h\|\|V\|_F-\tfrac{8}{15\log2}\|V\|_F^2\le0.
\]
The final determinant inequality is checked in the rational certificate using \(\log2<0.7\). The bounds extend by continuity to zero probabilities or zero eigenvalues when needed.

Take the tangent point \(p=0.427598247992\), \(q=0.261904895346\), \(w=0.796345331916\). Let \(T\) have normalized eigenvectors along \((1,-w),(w,1)\) with thresholds \(2a/(1+a^2),2b/(1+b^2)\), \(a=0.014622805025\), \(b=0.003391280680\). The [exact-arithmetic script](../experiments/cube-code-dual.py) bounds \(L\) there by \(1.551122831\) and its two entropy-variable derivatives and all entries of the matrix gradient in the eigenbasis by \(10^{-10}\) in absolute value. Formulae used are \(\nabla_z H=(\log_2(d/p),\log_2(d/q))\), \(\nabla_z g=2z-(0,1)^{\mathsf T}+\operatorname{diag}(T)-2Tz\), and matrix gradient \(\mu C-f'(T)\). Each matrix entry of a difference of two feasible matrices is bounded by 1, since both lie between 0 and \(I\). Each coordinate of \(z\) changes by at most 1 as well. The tangent inequality thus gives \(L<1.55112284\) everywhere. Optimizing \(h_2(\beta)+(1-\beta)L\) over the common-support fraction still yields exponent \(<1.974695\). To certify this without numerical exponentials, the script tests both \(-\log_2\beta\) and \(1.55112284-\log_2(1-\beta)\) at a rational \(\beta\): the relative entropy inequality makes their maximum an upper bound for all fractions.

## Matched lower certificate

The same script gives \(\min(|A+A|,|A-A|)\ge |A|^{1.97469495}\) for all sufficiently large ranks under the original pairwise coprimality hypotheses. Use the proof of [the two-sphere estimate](boxes-two-sphere.md) with the thresholds and eigenvectors just specified, now setting \(p\) to its given value plus \(10^{-12}\), the two degree constants to \(a^2/(1-a^2)+10^{-12}\) and \(b^2/(1-b^2)+10^{-12}\), and \(\beta=0.254423713719\). The score mean exceeds \(10^{-13}\). Keep words scoring at least \(5\cdot10^{-14}\), with bins of width \(10^{-15}\) (the maximum total binning error is at most \((2.5+t_1+t_2)10^{-15}\)). Both eigenvalue gaps are strictly positive. The resulting entropy exponent exceeds \(1.97469495\) by the rational check. The small constants merely raise the implicit asymptotic threshold; the proof remains uniform in generator sizes.

## Scope of the barrier

The equal-weight covariance is a genuine limiting case: for each rank choose primes in a sufficiently large dyadic interval, making the normalized logarithmic weights arbitrarily close to uniform. The ceiling concerns only the product law, mean-score certificate, orthogonal sphere splitting and Gegenbauer rate used here. It does not rule out non-product word laws, other coding bounds, arithmetic structure inside the fibers or a different method.

The ceiling also applies in the equal-weight version with distinct independent digit laws \(z_i\). Put \(U=\sum_jt_jP_j\) for the splitting projections and let \(T_i\) be its diagonal two-by-two blocks in coordinate order. The covariance is block diagonal with blocks \(C(z_i)/m\); the mean score is the average of \(p_i^2+q_i^2-q_i+\operatorname{tr}(C(z_i)T_i)\). The cost is at least \(\sum_i\operatorname{tr}f(T_i)/m\): in a basis diagonalizing the \(T_i\), use scalar Jensen on each diagonal entry of \(U\) in its spectral basis and sum. The same multiplier \(\mu\) bounds the average dual objective whenever the average score is nonnegative, so unequal independent laws cannot evade this ceiling either.
