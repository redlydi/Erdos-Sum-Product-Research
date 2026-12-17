# Slopes: actual intercept chords and conditional physical atlases

The following statements concern original rational Slopes labels \((t,x,y)\), with native intercept \(b_t\) and \(y=tx+b_t\). They give conditional structure or necessary bounds, not full Slopes.

## Weighted last-role incidence (no independence of source rows assumed)

Split a prescribed signed repair into one actual source atom \(a=(s,x,y)\) of sign \(\epsilon\), law \(\nu\), and the independent mixed prefix \((R,X,Y)\) with true probability weights \(p_R(X,Y)\). To hit a specified set of untouched target rows \(t\), one must have \(t=R s^\epsilon\) and
\[
  Y-tX=b_t-\epsilon(y-tx).
\]
At fixed \(R\) these are distinct lines for distinct eligible source atoms. For distinct \(s\) the target slopes differ; for the same \(s\) the intercept difference is a nonzero multiple of \((s-t)(x-x')\) since \(t\) is untouched. Thus there is a literal simple point-line graph, not an incidence model made by forgetting the two physical coordinates.

Let \(u_R=\sum p_R,\ c_R=\sum p_R^2,\ h_R=\max p_R\), and over the eligible source atoms let \(q_R=\sum\nu(a), b_R'=\sum\nu(a)^2, v_R=\max\nu(a)\). Weighted Szemerédi–Trotter gives repair probability on the target row union at most
\[
 C\sum_R\left[(u_Rc_Rq_Rb'_R)^{1/3}+u_Rv_R+q_Rh_R\right].
\]
Indeed layer cake applied to the ordinary incidence bound uses \(\int|\{p>\alpha\}|^{2/3}\,d\alpha\ll(\sum p\sum p^2)^{1/3}\), by the two Markov bounds split at \(c/u\), and the two linear terms integrate exactly as stated. If the true signed coefficient is at least \((1-\delta)e_0\) at each of the target labels, the left hand mass is at least \((1-\delta)e_0\) times their number. No product decomposition of the prefix distribution conditional on \(R\) is assumed.

The \(2/3\) incidence exponent is attained already by true prefixes without a stationarity condition: two independent positive roles on slopes 1,2 with \(k\) and \(4k^2\) abscissae form an affine image of a \(k\times4k^2\) grid on prefix slope \(R=2\). The \(k^3\) lines \(v=i u+j\), \(k\le i<2k,\ 1\le j\le k^2\), each carry \(k\) grid points. Use a negative last role on each distinct source slope \(2/t_i\), \(t_i=(1+2i)/(1+i)\), choosing its \(j\)-th abscissa to achieve the specific line intercept above. Include each incident true target label (deduplicating exact repeats), use freely chosen rational translations/intercepts to separate coordinates of different labels, and pad all true rows. Uniform weights give mass of order \(k^{-2}\) versus linear terms of order \(k^{-3}\). This is not a near-optimal/full-repair obstruction.

## Two positive last-role charts and chord caps

Put \(F(t)=t x(t)\) for a selected actual target on slope \(t\). If an actual prefix \((R,X,Y)\) decodes it using a positive last atom, let \(u=R^{-1}\). The source slope is \(ut\), and
\[
 b(ut)-b(t)=(1-u)F(t)-Y+tuX.
\]
For an untouched row \(u\ne1\). If two role palettes are row-disjoint and both prefixes hit a target then their ratios \(u,v\) are different. Compatibility of the two decodings requires an affine chord in the **real** intercept difference,
\[
 C_{u,v}(t):=\frac{b(ut)-b(t)}{1-u}-\frac{b(vt)-b(t)}{1-v}
       =\text{an affine function of }t.
\]
For each compatible \(t\) there is at most one actual root common to the two prefixes. This yields a weighted overlap constraint: for independent replicas of relative repairs, expanding \(\sum_g D_1(g)\cdots D_\ell(g)\) gives a sum over actual prefixes and their common-chart occupancies, weighted by the associated last-atom probabilities; if every label has \(D_i(g)\ge(1-\delta)e_0\), this sum is at least the number of labels times \(((1-\delta)e_0)^\ell\). Mere existence of a chart or of a matching source line does not give that relative mass.

**Nonaffine rational profile.** If the physical \(b\) restricted to the involved target/source rows is a fixed nonaffine rational function of degree at most \(d\) with no poles there, each pair of distinct nonunit ratios has at most \(3d+1\) common roots on all rows. To see the normalized difference above is not affine, expand \(b\) at zero in a Laurent series. For any nonzero coefficient at exponent \(j\notin\{0,1\}\), its coefficient in the difference is nonzero: \((u^j-1)/(1-u)\) is strictly decreasing for positive \(u\) (negative geometric sum for \(j\ge2\), positive inverse-power sum for \(j\le-1\)). A rational function with no such coefficient would be affine. Clearing the three denominators now gives a nonzero polynomial of degree at most \(3d+1\). More generally if \(H(x)=x^2 b''(x)\) is strictly convex or concave on the positive axis, the second derivative of \(C_{u,v}\) is the difference of the two distinct ordered secant slopes of \(H\), with a fixed nonzero sign after multiplying by \(t^2\). Hence a line has at most two intersections with that chord graph.

**Gauge invariance.** For additive characters \(f,h\) of the multiplicative slope group, \((t,x,y)\mapsto(t,x+f(t),y+h(t))\) preserves the joint-label collision laws in both directions. It changes the intercept to \(b(t)+h(t)-tf(t)\), which changes \(C_{u,v}\) by an affine function. So these chord caps apply to a gauge-equivalent nonlinear profile as well, even if a particular raw representative does not look nonlinear or rational. This observation is about collision-preserving labels; a gauge is not used to pretend an unobserved chart row is present.

## Genuine rank-two atlas from common composable charts

A family of actual root sections over the same target rows that each use the **same ratio** \(u\ne1\) with one fixed prefix per section automatically has rank at most two after subtracting one section. Subtract the equations with the same \(b(ut)-b(t)\) to get
\[
 \Delta x(t)=-u\,\Delta X/(1-u)+\Delta Y/((1-u)t),\qquad \Delta y=t\Delta x .
\]
This is a physical rank bound, not a bound for arbitrary lifted formal repair words. No box is needed for this cross-section difference statement.

Composable ratios give more information about the baseline. Suppose on a genuine independent multiplicative box \(t=t_0\prod_{i=1}^d u_i^{n_i}\) one common physical section \(F=tx\) is decoded by fixed prefixes for \(u_i,u_i^2\), on all rows and successors needed below. Write the affine terms of the exact chart equations as \(L_u(t)=-Y_u+tuX_u\). Composing the \(u,v,uv\) equations (including the \(v\) chart at \(ut\)) gives
\[
 F(ut)=uF(t)+[L_{uv}(t)-L_u(t)-L_v(ut)]/(1-v).
\]
In particular along axis \(i\) this is \(F(u_i t)=u_iF(t)+A_i+B_i t\) with fixed constants. Commuting actual \(i,j\) squares forces \(A_i/(u_i-1)\) to be the same constant \(c\). For \(y=b+F\) the same chart gives \(y(u_i t)=y(t)+C_i+D_i t\); commutation makes \(D_i/(u_i-1)=d_0\) independent of \(i\). Integrate:
\[
 x(t)=x_0'+\sum_i n_i B_i/u_i-c/t,\qquad
 y(t)=y_0'+\sum_i n_i C_i+d_0t .
\]
Any balanced product collision in the slopes on this true section balances their independent exponent vectors. It therefore cancels the affine and lattice-linear coordinates, reducing the actual two additive equalities to \(-c\,\Delta\sum 1/t\) and \(d_0\,\Delta\sum t\). Rank of the multiplicative box is allowed to grow. Without independence one would need appropriate additional cycles corresponding to the relation lattice.

An equivalent baseline rigidity statement needs no pre-given actual section: if all \(C_{u,u_0}\) are affine on the thickened box for the ratios \(u_i,u_i^2\) and one fixed \(u_0\), use \(F(t)=[b(u_0t)-b(t)]/(1-u_0)\) to define a virtual common section and apply the same recurrences. Then \(b_t=b_0+b_1t+\mu(\mathbf n)-t\lambda(\mathbf n)\) on the interior, with affine log-linear terms in the exponent vector; conversely this form gives affine chords. The virtual section need not be an actual label. Neither this conditional box theorem nor rank two for a common ratio extracts that composable physical system from near-optimality alone.

**Why disjoint translates do not suffice.** If many chosen rational ratios \(u_i\) take the target slope set to mutually disjoint slope sets apart from the targets, choose the target intercept data and a base section \(F(t)\) arbitrarily. On each translate prescribe \(b(u_i t)=b(t)+(1-u_i)F(t)-Y_i+t u_i X_i\) independently. This gives many common prefix charts without a recurrence on the original targets; they may have arbitrary multiplicative rank and generic intercepts. For \(N^2\) physical roots on every target row replace \(F(t)\) by \(F(t)+\alpha_j\) and choose chart prefixes with \(Y_{ij}=Y_i+(1-u_i)\alpha_j\); the same intercept table works. Offsets and padding can be chosen to keep globally distinct coordinates. This example tests exact chart existence only, not relative near-optimal repair mass.

### Boolean cubes need mixed diagonals, not ratio squares

The composition conclusion also applies on a genuine Boolean multiplicative cube of rank \(d\ge4\), where no nontrivial run \(t,ut,u^2t\) is available. For each axis \(i\) choose two different other axes \(j,k\) and require the fixed-prefix exact section charts for \(u_i\), for the available \(u_j^{\pm1},u_k^{\pm1}\), and for the corresponding mixed diagonals \(u_i u_j^{\pm1},u_i u_k^{\pm1}\) whenever the full composition is in the cube. On an \(i\)-edge use the sign of a secondary direction according to whether its bit is 0 or 1. Each secondary choice supplies \(F(u_i t)-u_i F(t)\) as one affine function of \(t\), potentially depending on that secondary axis/sign. On each intersection of the prescribed two secondary bit signs there are \(2^{d-3}\ge2\) distinct base rows, hence both affine functions agree there and are identical. Comparing the four sign patterns gives a single affine recurrence for axis \(i\) on the full cube. Commuting actual squares then gives the same formula for \(x,y\) and the same two residual sums after a balanced slope-product word. This requires actual composable mixed-diagonal charts; large multiplicative energy alone does not provide them.
