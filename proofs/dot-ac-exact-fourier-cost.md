# Exact Fourier cost is constrained collision entropy

This improves the [weighted walk estimate](dot-ac-weighted-walk-entropy.md): one can optimize the Fourier weight of each conditional variable rather than using a worst-case \(\lambda_t\) constant. It also describes exactly what this optimization can and cannot save.

## 1. Variational identity

Let \(q\) be a probability law on a finite rational set, and work on \(D=\operatorname{supp}q\). Multiply frequencies by a common denominator to make them integral. For an integer \(t\ge1\) set
\[
 C_t(q)=\inf_{w_x>0}
 \left(\log\Big\|\sum_{x\in D}w_x e(x\theta)\Big\|_{2t}
             -\sum_x q(x)\log w_x\right).
\]
Here the notation \(x\) in the exponential uses the integer-scaled frequencies. Let \(\mathcal R_t\) be the ordered collision tuples \((x_1,\ldots,x_{2t})\in D^{2t}\) with equal sums of their two halves. Then
\[
 C_t(q)=\frac1{2t}\max\left\{H(\Pi):
          \Pi \text{ supported on }\mathcal R_t,\ 
          \text{each coordinate marginal of }\Pi\text{ is }q\right\}. \tag{1}
\]
To see this put \(w_x=e^{z_x}\). Orthogonality identifies the first term with
\[
 F(z)=\frac1{2t}\log\sum_{\mathbf x\in\mathcal R_t}
                  \exp\left(\sum_{i=1}^{2t}z_{x_i}\right).
\]
Normalize \(q\cdot z=0\) by translation. All constant tuples occur, so \(F(z)\ge\max_x z_x\). This is coercive on the normalized hyperplane because \(q>0\) on \(D\): for large negative entries the other entries must compensate. Thus there is a minimizing \(z\). Its Gibbs probability on collision tuples has average coordinate marginal \(q\) by differentiation of \(F(z)-q\cdot z\). Permuting within each half and swapping the halves act transitively on positions and preserve Gibbs weights, so all coordinate marginals individually equal \(q\). For any law supported on the collisions with these marginals the log-partition inequality gives \(H(\Pi)/(2t)\le F(z)-q\cdot z\). At the chosen Gibbs law it is equality. For comparison across different supports one may extend weights to a common finite ambient set and take them to zero outside \(\operatorname{supp}q\); positivity on the support is the only restriction.

Let \(Y\) be the sum of \(t\) independent draws from \(q\), and \(H_2(Y)=-\log\sum_y\Pr[Y=y]^2\). Then
\[
 H(q)-\frac{H(Y)}{2t}\ \le\ C_t(q)\ \le\ H(q)-\frac{H_2(Y)}{2t}. \tag{2}
\]
For the lower bound draw \(Y\) from its true law and sample two independent \(q^{\otimes t}\) tuples conditioned on that same sum. Their joint entropy is \(2tH(q)-H(Y)\) and their coordinate marginals are \(q\). For the upper bound take \(w=q\). In particular \(H(q)/2\le C_t(q)\le H(q)\). On a \(B_t\) set, the second tuple of every collision is a permutation of the first, so \(C_t(q)\le H(q)/2+\log(t!)/(2t)\). On a uniform arithmetic progression of length \(L\), the lower bound is \(\log L-\log(tL)/(2t)\). Thus optimizing weights cannot force the half-entropy cost on variables with slow additive growth.

## 2. Use in a walk count

For a conditional law of variables \(X_1,\ldots,X_\ell\) satisfying a fixed rational affine equation with nonzero coefficients, let \(q_i\) be its actual conditional marginals. If \(2t\ge\ell\), weighted Fourier orthogonality and Hölder bound the sum of product weights over solution tuples by \(\prod_i\|\sum_x w_i(x)e(x\theta)\|_{2t}\), after denominator clearing and rational dilations of the supports. Gibbs bounds the tuple's entropy by its weighted log count minus \(\sum_i\mathbb E\log w_i(X_i)\). Optimizing each factor yields
\[
 H(X_1,\ldots,X_\ell)\le\sum_i C_t(q_i). \tag{3}
\]
Conditional applications are valid with separate weights for each set of prescribed endpoints or other conditioning data. Since \(C_t\) is the infimum of affine functions of \(q\) on a common finite domain (allowing weights to tend to zero off supports), it is concave. Hence the average cost of conditional marginals is at most the cost of the unconditional marginal.

For example, in the stationary fixed-shift [weighted anchored walk](dot-ac-asymmetric-affinity.md), let \(q\) be the law of \(1/(b_L b_R)\), and let \(Z_0\) be total lifted weight. For even \(\ell\), \(t\ge\lceil\ell/2\rceil\), (3) and the stationary entropy lower bound give
\[
 C_t(q)\ge \log(Z_0/b)-\ell^{-1}\log(bN^2).
\]
Together with (2) this is a necessary lower bound on the ordinary weighted additive collision probability of the anchor product:
\[
 E_t^+(q)\ge
 \exp\!\left(2t\big[\log(Z_0/b)-\ell^{-1}\log(bN^2)-H(q)\big]\right).
\]
Thus one can test additive growth of the actual anchor distribution instead of demanding a small Fourier constant for its whole carrier. It remains to force the needed growth for a suitable anchor law.

## 3. Exact information formulation of the original minimum

The same calculation applies to labels in any discrete abelian group, using its dual in place of the torus. For \(q\) on \(S\) normalize the trial weights \(w\) to a probability (rescaling all weights leaves the objective unchanged). Then
\[
 C_m(q)-H(q)=\inf_w\left[\frac1{2m}\log E_m(w)+D_{\rm KL}(q\mid w)\right].
\]
The trial \(w\) can be taken on the support of \(q\). Taking the infimum over \(q\), the right side equals \((2m)^{-1}\log e_m(S)\), because every collision energy is at least \(e_m(S)\) and at a minimizing law one may take \(q=w\). Equivalently
\[
 -\log e_m(S)=\max_q\ \min_{\Pi:\ \text{collision law with all marginals }q}
             D_{\rm KL}(\Pi\mid q^{\otimes 2m}). \tag{4}
\]
The optimizing \(q\) can be chosen to be an energy minimizing law. For that law, conditioning its independent tuple on a collision has all coordinates still distributed as \(q\): the first variation potential is constant on its positive support. Formula (4) says that (AC) is exactly the existence of marginals for which every coupling on the collision constraint pays the desired total correlation.

The identities and entropy inequalities are finite; their constants and support conventions were independently checked. They give no automatic quantitative entropy separation for arbitrary Shifts or Slopes configurations.