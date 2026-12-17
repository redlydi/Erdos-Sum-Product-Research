# Keep joint witness correlations in the anchored Shifts walk

The [weighted anchor lift](dot-ac-asymmetric-affinity.md) used two scalar witness projections and multiplied their affinities. Here the lift can instead use **one joint** affinity on the two multiplicative coordinates. The gain is charged an explicit correlation term, and four anchor orientations are possible. This is a quantitative conditional test, not a proof of unrestricted Shifts.

## 1. One common slice of a witness in all three coordinates

Let \(A_{\rm all},B_{\rm all}\) be probability witnesses in the mixed group, with affinity at least \(p\) for each raw label of a selected family of \(M\) pairs at one fixed shift \(h\ne0\). Denote the conditional multiplicative pair laws in additive-coordinate layers \(x,x+h\) by \(A^x,B^{x+h}\), and their additive marginal weights by \(a(x),b(x+h)\). For each raw edge its full affinity is the sum of the joint multiplicative affinities in those layers, weighted by \(\sqrt{a(x)b(x+h)}\). These common weights sum to at most 1 by Cauchy–Schwarz. Summing over the \(M\) edges shows that at least one layer pair has **total** joint multiplicative affinity at least \(Mp\) across the edges. This does not require each edge individually to have affinity \(p\) within that layer. The next argument only needs the total.

## 2. Correlated weighted lift and its exact entropy cost

Let \(A(a_L,a_R),B(b_L,b_R)\) be the chosen pair of joint measures. Lift an edge with normalized endpoints \(u_L,u_R\) by all anchor tuples with \(b_s=u_s a_s\), and give a lifted edge the weight
\[
  w=\sqrt{A(a_L,a_R)B(b_L,b_R)}.
\]
Write \(Z_0>0\) for the total weight, and \(\pi=w/Z_0\) on the lift. The chosen slice guarantees \(Z_0\ge Mp\).

On either side choose a moving quantity \(z_s=b_s\) or \(z_s=1/a_s\). At junction \(s\) record a vertex consisting of the assigned center index, the complementary anchor (respectively \(a_s\) or \(b_s\)), and the other side's moving quantity \(z_{\bar s}\). A continuation at the same vertex scales \(z_s\) by the actual raw departure/arrival ratio and fixes \(z_{\bar s}\), because the center and complementary anchor agree. The current lifted edge plus the ratio reconstruct the next raw edge by endpoint disjointness and reconstruct the anchors uniquely through \(b_s=u_s a_s\). This gives four global choices of telescoping products; the reciprocal products are
\[
 (b_Lb_R)^{-1},\qquad a_La_R,\qquad a_R/b_L,\qquad a_L/b_R.
\]
At either color resample an edge conditioned on the shared vertex under \(\pi\); this preserves \(\pi\). For an even number \(\ell\) of junctions, the mean transition entropy equals \(H_\pi(E)-\tfrac12(H_\pi(v_L)+H_\pi(v_R))\).

Write \(\pi_A,\pi_B\) for the two joint anchor marginals under \(\pi\), \(I_A=I_\pi(a_L;a_R)\), \(I_B=I_\pi(b_L;b_R)\), and \(D_A=D_{\rm KL}(\pi_A\Vert A)\), \(D_B=D_{\rm KL}(\pi_B\Vert B)\). The edge entropy is
\[
 H_\pi(E)=\log Z_0+\tfrac12(H(\pi_A)+D_A+H(\pi_B)+D_B).
\]
The two vertex entropies sum to at most \(2\log b\) plus the sum of the four marginal anchor entropies, since each anchor variable appears exactly once across the two vertex types. Hence the lower bound per junction is
\[
 \log(Z_0/b)+\tfrac12(D_A+D_B-I_A-I_B). \tag{L}
\]
For product reference measures the KL terms dominate the corresponding mutual informations, recovering the separate-coordinate bound. For correlated measures the difference has no automatic sign.

The orientation may also be chosen separately at each center-side once and for all, recording the opposite moving variable's type as a tag. Along a shared vertex its own center and type are fixed, while the other tagged moving quantity is fixed by the vertex. The next raw edge gives the opposite center and therefore its type; a mismatch is disallowed. The reconstruction remains unique for valid paths. For the entropy bound, on each side use a reference weight equal to the product of its own fixed variable's stationary marginal mass and the other moving variable's stationary marginal mass for its tagged type. For each fixed own center these masses sum to at most \(2\) (two possibilities for the opposite tag). Across the two vertices of an edge their reference weights multiply to the product of the four stationary marginal masses. Gibbs thus proves (L) with only an extra loss \(\log 2\) per junction.

## 3. Upper bound and the remaining obstruction

Let \(Z=1/(z_L z_R)\) on a stationary lifted edge, and let \(D\) be its finite support for the selected orientation. The normalized inverse cumulative ratio is precisely this current reciprocal product, up to the fixed initial scalar. The linear equation after freezing the first lifted and last raw edges is the same as in the [anchored fixed-shift theorem](dot-ac-anchored-shifts.md). Apply the [Gibbs Fourier entropy bound](dot-ac-weighted-walk-entropy.md) to this reconstruction. With even fixed \(\ell\) and \(t=\max(2,\lceil\ell/2\rceil)\), the lower bound (L) is at most
\[
 \frac{\log(bN^2)}{\ell}+\tfrac12\big(H(Z)+\log \lambda_t(D)\big)
\]
for a fixed global orientation; for local orientations subtract \(\log2\) on the lower side. One can retain conditional entropies when they are smaller. Thus a joint affinity gain \(Z_0\ge Mp\) can be used without multiplying scalar gains. For example under the receiver orientation \(H(Z)+I_B\le H(b_L)+H(b_R)\), so a strongly correlated receiver pair may reduce the product entropy.

Neither the low mutual-information penalty nor a low product Fourier cost for one of these orientations is a consequence of the present canonical inverse construction. Finding such a slice and orientation, or proving a genuinely different count, remains open.