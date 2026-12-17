# Exact canonical spectral minimax for collision energy

This selects asymmetric affinity witnesses from canonical sets constructed from the labels. It avoids arbitrary tagged padding and removes the fixed factor loss in the lower affinity, at the price of larger polynomial support. It is an exact finite formulation, not an unrestricted estimate.

## 1. Rectangular minimax on fixed domains

Write the discrete abelian group additively. Fix finite nonempty domains \(A,B\) and a finite nonempty label set \(S\). For a probability law \(\nu\) on \(S\), let
\[
 K_\nu:\ell^2(A)\longrightarrow\ell^2(B),\qquad
 (K_\nu f)(b)=\sum_{s\in S}\nu(s) f(b-s)
\]
where \(f\) is extended by zero. Then
\[
 \min_{\nu}\|K_\nu\|_{2\to2}
 =
 \max_{\substack{p\in\mathcal P(A)\\q\in\mathcal P(B)}}\ 
       \min_{s\in S}\sum_a\sqrt{p(a)\,q(a+s)}. \tag{M}
\]
For fixed \(\nu\), the maximum weighted affinity over \(p,q\) is its operator norm, since for a matrix with nonnegative entries absolute values of left and right vectors cannot reduce the bilinear pairing, and square roots of distributions exhaust nonnegative unit vectors. For completeness, the set of attainable coordinatewise lower bounds on the vector of affinities is closed, convex and downward closed: use continuity and compactness of \(p,q\) for closedness, and concavity of \(\sqrt{xy}\) jointly in nonnegative \(x,y\) for convexity. If \(t\) exceeds the right-hand side of (M), separate \(t\mathbf 1\) from this set. The separating vector is nonnegative by downward closure and can be normalized to a probability law \(\nu\). Its supremum over the attainable affinities is strictly less than \(t\), giving the desired inequality on taking \(t\) down to the maximum. The other inequality is immediate.

All optimizers exist by compactness. At any pair of primal/dual optimizers the positive vectors \(\sqrt p,\sqrt q\) realize the top singular value of the optimizing \(K_\nu\); every label with \(\nu(s)>0\) has affinity exactly that value, since all affinities are at least the minimum and their weighted average is equal to it.

## 2. Canonical domains give an exact inverse certificate

For a fixed integer \(m\ge1\) choose
\[
 A=(m-1)(S-S),\qquad B=A+S
\]
with \(0(S-S)=\{0\}\). Then \(0\in A\), and for every \(\nu\) exactly
\[
 \langle (K_\nu^\ast K_\nu)^m\delta_0,\delta_0\rangle=E_m(\nu). \tag{C}
\]
In the expansion, a walk from 0 alternates a label step into \(B\) and a negative label step into \(A\). After \(j\le m-1\) balanced steps its first-side state is in \(j(S-S)\subseteq A\). All intermediate second-side states are therefore in \(B\). The walk returns to 0 at the final balanced step precisely when the two label sums agree, and no such collision walk has been excluded by the domain restriction. This includes \(m=1\), where \(A=\{0\}\) and \(B=S\).

Thus \(\|K_\nu\|\ge E_m(\nu)^{1/(2m)}\) for every law. Equation (M) produces a pair of probability measures on the canonical domains for which all labels have affinity at least \(e_m(S)^{1/(2m)}\). At failure of (AC) this is exactly \(\ge N^{-\rho}\), without the factor \(1/2\) in the smaller-support [truncated inverse construction](dot-ac-asymmetric-affinity.md). The domain sizes are at most \(|S|^{2m-2}\) and \(|S|^{2m-1}\), still polynomial in \(N\) when the moment and configuration exponents are fixed. The tradeoff matters: the smaller-support inverse gave a bound in terms of \(e_m(S)^{-1}\), rather than \(|S|^{O(m)}\). No equality between the **optimal** spectral norm and \(e_m(S)^{1/(2m)}\) is claimed; only the diagonal identity and a one-sided norm comparison hold.

## 3. Necessary finite expansion, and what it does not prove

For any finite nonempty \(U\), uniform probability on \(U\) and \(U+S\) gives every label affinity exactly \((|U|/|U+S|)^{1/2}\). Consequently, if \(|U|\le N^{D_0}\) and \(|U+S|\le N^{2u}|U|\), the rectangular forward trace estimate of the companion note gives
\[
 E_j(\nu)\ge N^{-2uj-D_0}
\]
for every law and every integer moment \(j\ge1\). In particular full (AC) with exponent \(\rho\) would exclude such polynomial-size small-expansion sets for any \(u<\rho\) in sufficiently large admissible configurations: fix \(D_0\), then choose a promised good moment \(j>D_0/(2\rho-2u)\), then take \(N\) large. This is only a necessary cardinality condition; it does not justify replacing the weighted affinities in (M) by a cardinal expansion estimate.

The minimax identity and the exact canonical-domain collision identity give a way to choose witnesses from the original labels without arbitrary extra tags. They do not prove that these particular domains have useful doubling or Fourier structure.