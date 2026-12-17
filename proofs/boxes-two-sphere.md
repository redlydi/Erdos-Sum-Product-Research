# Two-sphere refinement of the binary cube bound

**PROVEN.** Under the same hypotheses as [the one-sphere proof](boxes-spherical.md),
\[
 \min(|A+A|,|A-A|)\ge |A|^{1.97469}
\]
for all sufficiently large ranks, uniformly in the generators. This is a refinement on this branch, not a claim of bibliographic priority.

Use the same primitive representation vectors and common-support transfer, with
\[
 b=0.25448,\quad (p,q,d)=(0.42756,0.2618,0.31064).
\]
In each coordinate rotate the two-dimensional block of \(u\) into the orthonormal directions \((5,-4)/\sqrt{41}\), \((4,5)/\sqrt{41}\). Collect each of the two new components into \(U_a\in\mathbb R^m\) and put \(\ell_a=\|U_a\|^2\), for \(a=1,2\). The sum of the two \(\ell_a\) is still at least \(v=p^2+q^2\). The expected first component norm squared is
\[
 A_1=(25p(1-p)+40pq+16q(1-q))/41
\]
since the two indicators are mutually exclusive. The second is \(A_2=p+q-v-A_1\). Take \(t_1=0.0292,\ t_2=0.0068\). The exact mean
\[
 \mathbb E(S+t_1\ell_1+t_2\ell_2)=v-q+t_1 A_1+t_2 A_2>0.00000381932
\]
shows that a fixed positive fraction of words have score at least \(0.000002\). As before discard atypical surprisal and excess accidental divisibility. Bin \(X,\ell_1,\ell_2\) by width \(\eta=10^{-7}\), and let \(e_1,e_2\) be the lower endpoints in a fixed bin. For two distinct representations of a fixed signed value, put \(z_a=\langle U_a/\|U_a\|,U_a'/\|U_a'\|\rangle\), assigning any unit vector when a component is zero. Then
\[
 \sum_a e_a(z_a-t_a)\le0 .
\]
Indeed the one-sphere proof gives \(\sum_a \sqrt{\ell_a\ell_a'}z_a\le-(S+S')/2+|X-X'|/2\). Combine this with the two score inequalities. Replacing the geometric means by the bin endpoints incurs at most \(2\eta\), replacing the arithmetic means in the score incurs at most \((t_1+t_2)\eta\), and \(|X-X'|/2\le\eta/2\). Their sum is less than the score margin. Also \(e_1+e_2\ge v-2\eta>0\).

For each \(a\), apply the Gegenbauer truncation construction of the one-sphere proof in ambient dimension \(m\), with degree \(\lceil k_am\rceil\), \(k_1=0.0002133,\ k_2=0.00001157\). The last-block eigenvalue bound in dimension \(m\) has limit lower bound \(2\sqrt{k_a(k_a+1)}/(1+2k_a)>t_a\), equivalent to the exact inequality \((1+2k_a)^2(1-t_a^2)>1\). This yields polynomials \(f_a\) with \(f_a^2-1\) and \((z-t_a)f_a^2-(\lambda_a-t_a)\) positive semidefinite on the unit sphere, and \(f_a(1)^2\le\binom{m+\lceil k_a m\rceil}{\lceil k_a m\rceil}\).

On the product of the two spheres use the kernel
\[
 F(z_1,z_2)=\bigl(e_1(z_1-t_1)+e_2(z_2-t_2)\bigr) f_1(z_1)^2 f_2(z_2)^2.
\]
It is nonpositive off diagonal on the selected representations. Subtract the constant \(\sum_a e_a(\lambda_a-t_a)\) from \(F\) to obtain a positive semidefinite kernel: for each term use the one-sphere positivity, the Schur product theorem, and \(f_{3-a}^2-1\) positive semidefinite. This constant is bounded away from zero because \(e_1+e_2\ge v-2\eta\) and both eigenvalue gaps are bounded away from zero. Its diagonal is at most \(O(1)\prod_a \binom{m+\lceil k_am\rceil}{\lceil k_a m\rceil}\). The same all-ones test as in the one-sphere argument bounds the fiber by \(2^{m(R_1+R_2+o(1))}\), where \(R_a=(1+k_a)\log_2(1+k_a)-k_a\log_2 k_a\). The modulus argument transfers across \(J\) unchanged. The resulting exponent
\[
 h_2(b)+(1-b)(H(p,q,d)-R_1-R_2)>1.97469
\]
is certified by [rational arithmetic](../experiments/cube-code-certificate.py).
