# Round XXVII: the two-term unit input needs only powers of the three-punctured line

**Proven from rational-point truncated Vojta on \((\mathbb P^1)^t\) alone.** No moving varieties, Qiu estimates, Goel fiber-family argument or complete sum-product theorem are used here. Together with the elementary prime splitting in [the weighted restriction proof](dot-round-27-shifts-weighted-physical-restriction.md#3-arithmetic-dependency-with-its-precise-role) this gives a genuinely elementary-after-Vojta special case and a separate criterion on occupied pairs of actual named gauges. It is not a second proof for unrestricted \(b\).

Let \(T\) be a finite set of rational \(t\ne0,1\), let \(H(t)=1+h(t)\) for absolute logarithmic projective height, and let \(\mathcal P(T)\) be the primes whose valuation on \(t\) or \(1-t\) is nonzero for at least one \(t\). If \(\sum_{p\in\mathcal P(T)}\log p\le C\min_{t\in T}H(t)\), then \(|T|\ll_C1\).

Indeed choose fixed integer \(r>4(C+1)\); on \(X=(\mathbb P^1)^r\) take the reduced union \(D\) of each factor's three fibers \(0,1,\infty\), and \(A=\mathcal O(1,\ldots,1)\). This is SNC and \(K_X+D=A\). The degree-one truncated Vojta bound with tolerance \(1/2\) gives a fixed proper closed \(Z\) such that outside \(Z\)
\[
 \tfrac12\sum_i h(t_i)\le\sum_{p\in\mathcal P(\{t_i\})}\log p+O_r(1).
\]
Here each good prime meeting the union costs only once, including at a crossing; finite model exceptions cost \(O_r(1)\). For any tuple from \(T^r\) with all \(h(t_i)\ge H_0(C)\), the right side is at most \(C(1+\min_i h(t_i))+O_r(1)\), contradicting the left side for large fixed \(H_0\). Thus the entire Cartesian power of \(T_{\rm hi}=\{t\in T:h(t)\ge H_0\}\) lies in \(Z\). In the affine chart choose one nonzero polynomial vanishing on \(Z\); if \(|T_{\rm hi}|\) exceeds its maximum degree in each individual variable, repeated univariate interpolation says the polynomial vanishes identically. Hence \(|T_{\rm hi}|\ll_C1\), and the other points have bounded rational height, so are uniformly finite as well.

Applying the zero/nonzero prime-splitting tree and top-height slice argument of the cited weighted restriction proof now gives, for fixed \(m,\varepsilon>0\),
\[
 \Lambda_{2m}(\{(t,1-t):t\in T\})\ll_{m,\varepsilon}|T|^\varepsilon.
\]
There are only finitely many sign orthants; taking absolute values there preserves all fixed-length multiplicative collisions. Here the compressed slices really have **bounded cardinality**, unlike the general many-variable case.

Fix a physical Shifts row, and partition its \(M=bN^2\) edges into the \(J\) occupied pairs of left/right gauges. On each cell \(t=-x/h\), \(1-t=y/h\); its normalized two legs are fixed scalar multiples (possibly signed) of \(t,1-t\), and all \(t\)'s therein are distinct. For arbitrary complex weights the cell bound and Cauchy–Schwarz over the \(J\) cells give
\[
  \left\|\sum_e w_e\chi_{(u_e,v_e)}\right\|_{2m}
       \ll_{m,\varepsilon} M^\varepsilon\sqrt{J}\,\|w\|_2.
\]
Thus for uniform physical weights, \(E_m\le (J/M)^m N^{o(1)}\) under \(b\le N^B\), valid for every fixed \(m\). Across a full configuration with \(J\le J_0\) on every row the joint collision is at most \(N^{-1}(J_0/(bN^2))^m N^{o(1)}\), by conditioning on actual balanced row lists and Hölder. In particular if \(b\le N^{2-2\rho-\delta}\), any fixed \(\delta>0\), use \(J_0\le b^2\): full Shifts in this center range requires just the elementary fixed-model application above. The same holds for arbitrary \(b\le N^B\) if \(J_0\le b N^{2-2\rho-\delta}\). Saturated sparse graphs can have \(J=M\) when \(b\ge N^2\), so this argument alone does not give the unrestricted range.