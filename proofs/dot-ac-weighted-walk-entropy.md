# Conditional entropy bounds for weighted Shifts equations

The [anchored-walk estimates](dot-ac-anchored-shifts.md) bound a finite solution set by its raw support size or by product representation counts. Here the exact entropy of the conditional path distribution replaces those worst-case support factors. No typical-set extraction or bounded cardinality for the *ambient* Fourier set is required, apart from finiteness. The general collision problem remains open.

## 1. Weighted Fourier plus the entropy variational inequality

Let \(X=(X_1,\ldots,X_\ell)\) be any random solution of \(\sum_i c_i X_i=d\), with nonzero rational coefficients and \(X_i\) in a finite rational set \(D_i\). Put \(t\ge\max(2,\lceil\ell/2\rceil)\). With the squared normalized \(\lambda_t\) convention of the companion note,
\[
 H(X)\le \frac12\sum_{i=1}^{\ell}\big(H(X_i)+\log \lambda_t(D_i)\big). \tag{G}
\]
Indeed let \(q_i\) be the actual marginal law, and weight a solution by \(w(x)=\prod_i\sqrt{q_i(x_i)}\). Orthogonality after clearing denominators and Hölder on the probability torus bound the sum of these weights over all solutions by \(\prod_i\sqrt{\lambda_t(D_i)}\), since each coefficient vector has squared sum \(1\). Restrict to the support of the given law and normalize \(w\) there. Nonnegativity of its relative entropy against that normalized law of weights gives \(H(X)\le \log\sum w +\mathbb E[-\log w(X)]\), with the latter term equal to \(\frac12\sum_i H(X_i)\). The weights and the bound can be chosen **separately after conditioning** on any parameter fixing the coefficients and right side. No conditional independence of the variables is used.

For example, without anchors, one can take cumulative ratios of a fixed-shift walk and condition on the first and last edges. The ratio tuple reconstructs the path, so if each such ratio is in \(D\) the conditional path entropy is bounded above by \(\frac12\sum_i H(P_i\mid F,L)+(\ell/2)\log\lambda_t(D)\) instead of \((\ell/2)\log(|D|\lambda_t(D))\).

## 2. A stationary anchored graph, single shift

Use the full lifted graph of [the anchored proof](dot-ac-anchored-shifts.md), without pruning. Let \(E_{\rm lift}\) denote its number of edges. Start uniformly on a lifted edge \(F\) and alternate uniform resampling at the current left/right vertex. This preserves edge uniformity. The conditional entropy of the full path \(\mathcal P\) satisfies
\[
 H(\mathcal P\mid F)=\sum_{i=1}^\ell \mathbb E\log d(v_i)
 \ge \ell\log\frac{E_{\rm lift}}{b|W_L||W_R|}
 \ge\ell\log\frac{M p_Lp_R}{b}. \tag{1}
\]
Indeed at either color \(\mathbb E\log d(v)=\log E_{\rm lift}-H(v)\), and the number of possible vertices at that color is at most \(b|W_L||W_R|\).

Let \(Z=1/(b_L b_R)\) on a uniform lifted edge, let \(Z_i\) be its value on the edge after junction \(i\), and \(D=(W_LW_R)^{-1}\). By telescoping, \(Z_i=X_i/C\) in the anchored recurrence, with initial anchor product \(C\) fixed by \(F\). Conditional on \(F\) and the raw terminal edge \(L\), the tuple \(Z_1,\ldots,Z_\ell\) is equivalent to the full path and solves a fixed linear equation. Apply (G) conditionally. By stationarity and the fact that conditioning cannot increase entropy on average, \(H(Z_i\mid F,L)\le H(Z)\). Adding \(H(L\mid F)\le\log(bN^2)\) to the resulting bound and comparing to (1) gives
\[
 \ell\log(Mp_Lp_R/b)
 \le \log(bN^2)+\frac{\ell}{2}\big(H(Z)+\log\lambda_t(D)\big). \tag{2}
\]
A large ambient witness-product support can therefore be tolerated whenever the **actual anchor product distribution** is sufficiently concentrated and its Fourier norm parameter is small. One may use the sum of the conditional entropies instead of \(\ell H(Z)\) for a sharper statement. Neither type of concentration is forced by the inverse theorem as currently proved.

## 3. All shifts: pay only actual conditional ambiguity

In the version with several shifts, on a uniform lifted edge let \(h\) denote its shift and \(Y=hZ\); put \(HD=\{hz:h\in H,z\in D\}\). Conditional on \(F,L\), the Fourier variables are \(Y_1,\ldots,Y_{\ell-1},Z_\ell\), where \(Y_i=h_{i+1}Z_i\), and \(L\) fixes \(h_{\ell+1}\). Given also the hidden shifts \(h_2,\ldots,h_\ell\), all the \(Z_i\) are determined, so the path is reconstructed. The missing entropy after knowing the Fourier variables is at most \(\sum_{i=1}^{\ell-1} H(h_{i+1}\mid Y_i,F,L)\le(\ell-1)H(h\mid Y)\). Apply (G) to the Fourier variables conditionally on \(F,L\); the marginal joint law of \((h_{i+1},Z_i)\) is the same at each junction by stationarity. Adding \(H(L\mid F)\le\log(bN^3)\) proves
\[
\begin{split}
 \ell\log(Mp_Lp_R/b)\ \le\ &\log(bN^3)\\
 &+(\ell-1)\left[\tfrac12 H(Y)+H(h\mid Y)+\tfrac12\log\lambda_t(HD)\right]\\
 &+\tfrac12\left[H(Z)+\log\lambda_t(D)\right].
\end{split} \tag{3}
\]
This measures product ambiguity by conditional entropy of the **observed** factorization, rather than maximum multiplicity or total energy. For example large representation multiplicities at rare products need not dominate (3). Equations (2)–(3) do not by themselves prove the required entropy/Fourier gap in arbitrary configurations.