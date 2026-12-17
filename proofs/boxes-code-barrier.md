# A sharp ceiling for the mean-score spherical-code calculation

**PROVEN.** In the [two-sphere lower-bound calculation](boxes-two-sphere.md) for a full binary
multiplicative cube, the supremum of the exponent certified by the
mean-score test and the first spherical LP rate lies in
$$
 (1.97469495,\ 1.974695).
$$
The lower endpoint therefore gives an unconditional lower bound
$\min(|A+A|,|A-A|)\ge |A|^{1.97469495}$ for sufficiently large rank,
uniform in the pairwise coprime generators. The **upper** endpoint limits
only the specified calculation. It is not an upper bound on the actual
sumset or difference set, nor on all possible coding arguments.

## Precisely which optimization?

After factoring out the common support, the three digits are $01,10,00$,
with probabilities $p,q,d=1-p-q$. Write
$$
 z=(p,q)^T,\qquad C(z)=\operatorname{diag}(z)-zz^T,\qquad v=p^2+q^2.
$$
This is the covariance of the two incidence indicators. We use bits,
with $H$ the Shannon entropy and $h_2$ binary entropy. Put
$$
 k(t)=\tfrac12\left((1-t^2)^{-1/2}-1\right),\qquad
 f(t)=(1+k(t))\log_2(1+k(t))-k(t)\log_2 k(t)
$$
for $0\le t<1$, with $f(0)=0$. These are the limiting degree per
dimension and limiting cost from the spherical-code argument. Let $T$
be a real symmetric two-by-two matrix with $0\preceq T\prec I$; its
orthonormal eigenbasis specifies the rotation and its two eigenvalues
are the thresholds. For functions of a matrix use spectral calculus.
The primitive rate to maximize is
$$
 B=H(p,q,d)-\operatorname{tr} f(T),\qquad
 G=v-q+\operatorname{tr}(CT)\ \ge 0.
$$
Indeed, the unmodified mean score is $v-q$ and the two rotated mean
squared lengths are the diagonal entries of the rotated covariance.
For the lower bound we impose strict positivity and use degrees
strictly above $k$. With common-support density $\beta$, the full
exponent is $h_2(\beta)+(1-\beta)B$.

## Dual bound and concavity

Fix $\mu=0.534410048641$. For feasible points $B\le L=B+\mu G$.
This Lagrangian is jointly strictly concave in $(z,T)$ throughout
the interior. Here are details, including the matrix term.

For $s=\sqrt{1-t^2}$ and $0<t<1$,
$$
 f'(t)=\frac{t}{2s^3}\log_2\frac{1+s}{1-s},\qquad
 (\ln 2)f''(t)=\frac{1+2t^2}{2s^5}\ln\frac{1+s}{1-s}-\frac1{s^4}
 \ge \frac8{15}.
$$
Use $\ln((1+s)/(1-s))\ge 2(s+s^3/3+s^5/5)$ and $s\le1$.
Write $c=8/(15\ln 2)$. The function
$\operatorname{tr}f(T)-c\|T\|_F^2/2$ is convex: apply the tangent
inequality for the scalar function $f(t)-ct^2/2$ to each pair of
eigenvalues of two matrices, multiply by the squared inner product
of their eigenvectors, and sum. This proves the supporting-plane
inequality with matrix gradient $f'(T)-cT$, including at repeated
eigenvalues. Continuity extends these inequalities to threshold zero.

For a vector variation $h=(h_1,h_2)^T$ let $\bar h=(h_1,h_2,-h_1-h_2)$.
The entropy's second derivative is
$-\sum_i\bar h_i^2/(z_i^*\ln 2)$ where $z^*=(p,q,d)$.
By Cauchy and $\|\bar h\|_1^2\ge 2\|\bar h\|_2^2$ for a zero-sum
vector, this is at most $-2\|h\|^2/\ln 2$. Also
$$
 \|C'[h]\|_F^2=(1-2p)^2 h_1^2+(1-2q)^2 h_2^2+
 2(qh_1+ph_2)^2\le3\|h\|^2.
$$
Thus the second variation in a joint direction $(h,V)$ is at most
$$
 -(2/\ln 2-2\mu)\|h\|^2+
 2\mu\sqrt3\,\|h\|\,\|V\|_F-c\|V\|_F^2.
$$
Here we discarded $-2\mu h^TTh\le0$. Equivalently, one can bound the
smooth part by the first two terms and invoke the strong supporting
inequality just established for the spectral term. Since
$(2/\ln 2-2\mu)c>3\mu^2$, this quadratic form is negative definite.
The global tangent bound extends to the closed probability simplex
by continuity.

## Rational witness and verification

Use the following exact decimals:
$$
\begin{aligned}
 p&=.427598247992,&q&=.261904895346,&w&=.796345331916,\\
 a_1&=.014622805025,&a_2&=.003391280680,&\beta&=.254423713719.
\end{aligned}
$$
Take the eigenvectors $(1,-w),(w,1)$ divided by $\sqrt{1+w^2}$;
use $t_i=2a_i/(1+a_i^2)$. Then
$s_i=(1-a_i^2)/(1+a_i^2)$ and $k_i=a_i^2/(1-a_i^2)$ are rational.
The gradients for the upper certificate are
$$
\begin{aligned}
 \partial_p L &=\log_2(d/p)+\mu(2p+(1-2p)T_{11}-2qT_{12}),\\
 \partial_q L &=\log_2(d/q)+\mu(2q-1+(1-2q)T_{22}-2pT_{12}),\\
 \nabla_T L &=\mu C-f'(T).
\end{aligned}
$$
In the eigenbasis of the witness $T$ every entry of the matrix
gradient, and both scalar gradients, have absolute value below
$10^{-10}$. At the same point $L<1.551122831$. Each coordinate
of $z$ changes by at most one; every entry of the change in $T$
in that fixed basis is bounded by one since $-I\preceq T'-T\preceq I$.
The global tangent bound therefore gives
$$
 B\le L<1.551122831+6\cdot10^{-10}<B_*=1.55112284.
$$
For any common-support density, the tangent to binary entropy at the
displayed $\beta$ bounds the full exponent by
$\max\{-\log_2\beta,B_*-\log_2(1-\beta)\}<1.974695$.

For the **lower** certificate, keep these parameters but increase
$p$ by $10^{-12}$, decrease $d$ accordingly and increase both degree
ratios $k_i$ by $10^{-12}$, leaving the thresholds unchanged.
Then $G>10^{-13}$ and the full exponent with these slightly larger
costs is strictly above $1.97469495$. In the two-sphere argument select
words with modified score at least $5\cdot10^{-14}$ and bin the first
logarithmic size and both squared lengths with width $10^{-15}$.
The losses remain strictly below the margin. All choices are fixed
before the rank tends to infinity.

Run `python3 experiments/cube-code-dual.py` from the repository root.
The script checks both witnesses with exact rational arithmetic.
After binary range reduction, its logarithm series has remainder
at most $2(1/3)^{65}/(65(1-1/9))<10^{-30}$; division by the approximation
of $\ln 2$ gives absolute log-base-two error below $10^{-28}$. The
linear combinations in the comparisons have total absolute log
coefficients below $100$, so the stated guard margins suffice.

## Why extra rotations, dimensions and correlations do not bypass this test

Consider the equal-weight version of the primitive calculation with
$m$ digits, even allowing **any joint distribution** of the digit
indicators $X_i\in\{(1,0),(0,1),(0,0)\}$ and $X=(X_1,\ldots,X_m)$.
For this upper barrier only, assign the entropy $H(X)$ as the count
term. We do not assume that arbitrary dependent laws enjoy the
typical-set lower bound used in the independent construction.

Split the $2m$ coordinates by arbitrary mutually orthogonal projections
$P_j$ summing to $I$, using thresholds $u_j\in[0,1)$, and put
$U=\sum_j u_jP_j$. Assign the limiting spherical LP cost
$\operatorname{tr}f(U)$ in total, before dividing by $m$. Let
$z=\mathbb E X$ and let $q_i$ denote its second entry in block $i$.
The total mean score multiplied by $m$ (i.e. using unnormalized
unit coordinate weights) is optimized by centering at $z$ and equals
$$
 G_m=\|z\|^2-\sum_i q_i+\operatorname{tr}(U\operatorname{Cov}X).
$$
Indeed, a shift of the center by $b$ changes this expression by
$-\|b\|^2+b^TUb\le0$. Denote the two-by-two diagonal blocks of $U$
by $T_i$, and its strictly off-diagonal part by $U_{\rm off}$ (all
diagonal blocks replaced with zero). Scalar Jensen for
$f(t)-ct^2/2$ in a basis diagonalizing each $T_i$ gives
$$
 \operatorname{tr}f(U)\ge\sum_i\operatorname{tr}f(T_i)
     +\tfrac c2\|U_{\rm off}\|_F^2.
$$
Indeed each diagonal entry is an average of the eigenvalues with
weights given by squared entries of an orthogonal matrix.

To handle correlation, put
$$
 M_i=\mathbb E[X_i\mid X_1,\ldots,X_{i-1}],\quad D_i=X_i-M_i,
 \quad B_i=M_i-z_i,\qquad K=\mathbb E\|B\|^2
$$
where $z_i$ denotes block $i$ of $z$. The $D_i$ are orthogonal
martingale differences with conditional covariance $C(M_i)$.
Thus $\mathbb E\|M\|^2=\|z\|^2+K$ and
$\mathbb E(D^TUD)=\sum_i\mathbb E\operatorname{tr}(T_i C(M_i))$.
Expanding $X-z=B+D$ and using $\mathbb E B^TUB\le K$ gives
$$
 G_m\le\sum_i\mathbb E G(M_i,T_i)+2\mathbb E B^TUD.
$$
Only blocks $j<i$ can contribute to
$\mathbb E B_i^TU_{ij}D_j$, by conditioning. For all three-point
laws $C(M_j)\preceq I/2$: the projection onto any unit vector is
in an interval of length at most $\sqrt2$, and the variance is at
most a quarter of the squared range. Hence
$$
 \left|\mathbb E B^TUD\right|
 \le\sqrt K\left(\sum_i\mathbb E\Big\|\sum_{j<i}U_{ij}D_j\Big\|^2\right)^{1/2}
 \le\tfrac12\sqrt K\,\|U_{\rm off}\|_F.
$$
The last step uses martingale orthogonality and the symmetry of $U$.

Finally $H(X)=\sum_i\mathbb E H(M_i)$ by the chain rule, where
$H(M_i)$ includes the third digit probability. For fixed $T_i$
the second variation bound yields
$\sum_i\mathbb E L(M_i,T_i)\le\sum_i L(z_i,T_i)-(1/\ln2-\mu)K$.
Combining these estimates gives
$$
 H(X)-\operatorname{tr}f(U)+\mu G_m
 \le mB_*-(1/\ln2-\mu)K+\mu\sqrt K\,\|U_{\rm off}\|_F
          -\tfrac c2\|U_{\rm off}\|_F^2
 \le mB_*.
$$
The last inequality follows from $\mu^2<2c(1/\ln2-\mu)$, already
implied by the stronger determinant check above. Thus, whenever the
mean score is nonnegative, the same primitive ceiling applies even
to correlated digits. This is a bound for the specified cost formula,
not a claim that the asymptotic spherical LP rate describes the exact
finite-dimensional code size.

Equal logarithmic weights represent a limiting obstruction to a uniform
mean-score guarantee: distinct primes chosen in $[X_0,2X_0]$ have
normalized weights $(1+O(1/\log X_0))/m$ as $X_0$ grows. The score per
digit changes by $O(1/\log X_0)$ uniformly: at the optimal center the
coordinates are bounded, and scaling by the square roots of relative
weights perturbs the normalized centered vector by $O(1/\log X_0)$
in Euclidean norm while $\|U\|_{\rm op}\le1$. This is not a barrier for
methods that replace the spherical rate or use additional arithmetic
constraints beyond the mean score.
