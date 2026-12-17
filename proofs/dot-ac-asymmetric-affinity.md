# Asymmetric popularity: keep affinity rather than squaring it

This strengthens [inverse popularity](dot-ac-inverse-popularity.md) and [the anchored Shifts lift](dot-ac-anchored-shifts.md). A pair of weighted reference supports can preserve the natural exponent of the collision energy. The unrestricted conjecture remains open.

## 1. Inverse and forward affinity witnesses

For subprobability measures \(A,B\) on an additive discrete abelian group and a move \(s\), use the affinity
\[
 a_s(A,B)=\sum_z\sqrt{A(z)\,B(z+s)}.
\]
Use multiplication instead of addition on multiplicative scalar coordinates. For any finite nonempty label set \(S\), write \(e=e_m(S)\), the minimum collision energy over probability laws on \(S\). There exist two subprobability measures with **each** support of size at most \(4/e\) such that
\[
 a_s(A,B)\ge\tfrac12 e^{1/(2m)}\quad(s\in S). \tag{I}
\]
Indeed use the minimizing law \(\mu\), \(f=\mu^{*m}\), \(g=\mu^{*(m-1)}\) and truncate each below \(e/4\). The first-order potential is at least \(e\) for every \(s\), so \(\sum g_0(z)f_0(z+s)\ge e/2\) by discarding at most \(e/4\) twice. Set \(A=g_0^2/\|g\|_2^2\) and \(B=f_0^2/e\). Hölder on the dual group gives \(\|g\|_2^2\le e^{(m-1)/m}\), including \(m=1\) with \(g=\delta_0\). This gives (I) directly, without turning affinity into ordinary overlap. Under any quotient or scalar-coordinate projection, pushing both measures forward preserves at least this affinity: apply Cauchy–Schwarz in each translated projection fiber.

There is a matching forward test. If both supports are finite and all affinities are at least \(p\), then for every probability law on \(S\),
\[
 E_m(\mu)\ge \frac{p^{2m}}{\min(|\operatorname{supp} A|,|\operatorname{supp} B|)}. \tag{F}
\]
Use the rectangular average \(K\) of label translations from the first support into the second. Its matrix coefficient between the nonnegative vectors \(\sqrt A,\sqrt B\) is at least \(p\), so its top singular value is at least \(p\). Expand \(\operatorname{tr}((K^\ast K)^m)\) or \(\operatorname{tr}((KK^\ast)^m)\); they are equal. Alternating closure requires equality of the two \(m\)-fold label sums; for fixed draws there is at most one path per starting point. Use the smaller of the two supports as starting set.

For the **joint** mixed group, this locates the exponent threshold: failure of (AC) at \(\rho\) and fixed \(m\) forces polynomial-size asymmetric witnesses of affinity at least \(\tfrac12 N^{-\rho}\). Conversely, (AC) for arbitrarily large fixed moments excludes a sequence of witnesses of any fixed polynomial support size at affinity \(N^{-u}\) whenever \(u<\rho\): choose a guaranteed good moment large relative to the support exponent using (F). Excluding polynomial joint witnesses at \(N^{-u}\) for any \(u>\rho\) suffices for (AC) at \(\rho\) via (I). There is no claim at the equality boundary. Taking a Cartesian product of **three separate scalar** witnesses costs the product of their affinities, so this exact exponent comparison is for joint witnesses, not the related scalar reformulation.

## 2. Weighted anchors for Shifts

For one fixed shift or for the selected families across all shifts, write \(u_L,u_R\) for the normalized endpoints of a raw edge. Suppose for each side \(c=L,R\) there are subprobabilities \(A_c,B_c\) such that all ratios \(u_c\) have affinity at least \(p_c\). Lift a raw edge by \(b_c=u_c a_c\) with \(a_c,b_c\) in the two corresponding supports, keeping only positive weights, and attach weight
\[
 \omega=\sqrt{A_L(a_L)B_R(b_R)}\sqrt{A_R(a_R)B_L(b_L)}
        =U(v_L)V(v_R),
\]
where \(v_L=(\text{left center},a_L,b_R)\) and \(v_R=(\text{right center},a_R,b_L)\). The total weight \(Z_0\) is at least \(M p_Lp_R\) by factoring the two affinity sums for each raw edge. On either color the sum of squared reference weights is at most \(b\), since each center uses copies of subprobabilities.

Start at the stationary law \(\pi(e)=\omega(e)/Z_0\); at a junction resample from the conditional law of the edge given its vertex on that side. The law \(\pi\) is preserved. Its entropy is
\[
 H(E)=\log Z_0-\mathbb E\log U(v_L)-\mathbb E\log V(v_R).
\]
Gibbs with reference \(U^2\) or \(V^2\) bounds \(H(v_L)\le\log b-2\mathbb E\log U(v_L)\) and \(H(v_R)\le\log b-2\mathbb E\log V(v_R)\). On an even alternating path of \(\ell\) junctions, the terms of opposite sign cancel in the conditional step entropies, giving
\[
 H(\text{path}\mid\text{first lifted edge})
 \ge \ell\log(Z_0/b)\ge\ell\log(Mp_Lp_R/b). \tag{W}
\]
No minimum-degree or uniform edge assumption is needed.

The two \(b\) anchors still telescope exactly, and ratios still reconstruct every next lifted edge uniquely, just as in the unweighted lift. Define \(D=(\operatorname{supp} B_L\,\operatorname{supp} B_R)^{-1}\), and let \(Z=1/(b_L b_R)\) under the weighted stationary law. Then the [weighted Fourier and Gibbs estimates](dot-ac-weighted-walk-entropy.md) apply with this \(D,Z\) and the lower bound (W). For a single shift, for example,
\[
 \ell\log(Mp_Lp_R/b)
 \le \log(bN^2)+\tfrac\ell2\big(H(Z)+\log\lambda_t(D)\big),
 \qquad t=\max\{2,\lceil\ell/2\rceil\}.
\]
For all shifts, the same weighted stationary law works in the mixed \(hZ\) and conditional hidden-shift bound of that note. These statements also recover the uniform same-set model by taking \(A_c=B_c\) uniform.

**Gain from a failed collision bound.** Start from the inverse joint measures in (I), project to the two normalized endpoint coordinates, and use the weighted lift. A failure at the prescribed fixed moment gives \(p_L,p_R\ge\tfrac12 N^{-\rho}\), instead of the two overlaps of scale \(N^{-2\rho}\) obtained by forcing the witnesses to be ordinary sets. Thus the loss in the lower path entropy per step changes from \(4\rho\log N+O(1)\) to \(2\rho\log N+O(1)\). This does not bound the Fourier or entropy cost of the projected witness-product set \(D\). It is an improved structural restriction on counterexamples, not a proof of (AC).

The rectangular trace bound, scalar affinity projection and weighted stationary entropy argument were audited independently. No claim is made at the exact exponent boundary or for arbitrary witness-product Fourier bounds.