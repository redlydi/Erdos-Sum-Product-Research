# Anchored Shifts walks: telescope both scalar popularity witnesses

This is a new implication from **actual scalar popularity** to a walk-count test. It does not require the entropy condition in [the prior exception argument](dot-ac-exception-entropy.md), a cover of global normalized endpoints, or a condition on which center transitions are good. The required Fourier bound on a product of the witness sets is not automatic. Unrestricted Shifts and (AC) remain open.

## 1. Lift every edge by both normalized endpoints' witnesses

For a fixed nonzero shift \(h\) select \(M\ge bN^{2-\varepsilon}\) raw pairs. For each endpoint side \(s=L,R\), let \(W_s\subset\mathbb Q_{>0}\), \(n_s=|W_s|\), be a common set on which every normalized endpoint \(u_s\) of the selected family is multiplicatively popular with fraction at least \(p_s\ge N^{-u_s^\ast}\). The parameter \(u_s^\ast\) is an exponent, distinct from the normalized endpoint \(u_s\).

For every raw edge, attach all anchors \(a_L,b_L\in W_L\), \(a_R,b_R\in W_R\) with \(b_s=u_s a_s\). Interpret this as a bipartite graph of lifted edges, with vertices
\[
  (c_L,a_L,b_R)\quad\text{and}\quad(c_R,a_R,b_L).
\]
Here \(c_L,c_R\) denote the assigned center **indices**, not necessarily distinct across sides. There are at most \(b n_Ln_R\) vertices on each side and at least \(M p_Lp_R n_Ln_R\) lifted edges. Delete vertices of degree below \(d_0=M p_Lp_R/(4b)\); deletion accounts for at most half the lifted edges. Thus one fixed surviving first lifted edge admits at least \(d_0^\ell\) alternating walks over \(\ell\) junctions, repetitions allowed.

At a junction of color \(s\) the incoming and outgoing normalized endpoints share the same center, and their fixed \(a_s\) is the same. Their raw departure/arrival ratio \(r_i\) changes \(b_s\) by this factor while \(b_{\bar s}\) stays fixed. Consequently \(Q_i=\prod_{j=1}^i r_j\) is the product \(b_L b_R\) on the current lifted edge divided by that product on the first lifted edge. With \(Q_0=1\) and fixed initial anchor product \(C=b_L^0 b_R^0\),
\[
 X_i=1/Q_i\ \in C D,\qquad D=(W_LW_R)^{-1}.
\]
This is a single dilate of the same inverse product set for **all** cumulative variables, independent of walk length.

For a fixed first lifted edge, the \(X_i\) uniquely determine the path if it exists. Ratios \(r_i=X_{i-1}/X_i\) determine actual departures, and global endpoint disjointness determines the next raw edge. Its continuation lift is unique because the shared vertex specifies \(a_s,b_{\bar s}\), and new normalized endpoints fix \(b_s=u_s a_s,\ a_{\bar s}=b_{\bar s}/u_{\bar s}\). This also works when different raw edges use the same normalized endpoint.

## 2. Fixed shift Fourier consequence

Let \(w_i\) be the actual arrival value of raw edge \(i\), with first edge traversed left to right. The recurrence \(w_{i+1}=r_i w_i+(-1)^i h\) becomes, after division by cumulative ratios and telescoping,
\[
 [w_{\ell+1}-(-1)^\ell h]X_\ell-\sum_{i=1}^{\ell-1}(-1)^i h X_i=w_1.
\]
Once only the **raw** last edge is fixed, all coefficients are fixed and nonzero: the terminal coefficient is its raw departure value. Clearing denominators and applying additive Fourier orthogonality and Hölder gives at most
\[
 (|D|\lambda_t(D))^{\ell/2},\qquad t=\max\{2,\lceil\ell/2\rceil\},
\]
solutions. As in [the earlier Fourier estimate](dot-ac-short-relations-long-walks.md), \(\lambda_t\) is the squared normalized \(L^{2t}\) Fourier norm supremum; scaling by a nonzero rational (after clearing denominators) is harmless. The terminal choice costs at most \(bN^2\), not the number of lifted edges. Thus
\[
 (M p_Lp_R/(4b))^\ell
 \ \le\ bN^2(\sqrt{|D|\lambda_t(D)})^\ell. \tag{1}
\]
If \(\sqrt{|D|\lambda_t(D)}\le N^\sigma\) and
\(\varepsilon+u_L^\ast+u_R^\ast+\sigma<2\) by a fixed margin, take \(\ell\) fixed with that margin times \(\ell\) greater than \(B+2\), then take \(N\) large. This is impossible. The Fourier bound must be available at the moment selected in this order.

For example, if the two witness sets are both the same \(W\) with \(|W|\le N^{4-\eta}\) and \(|WW|\le N^\kappa|W|\), then \(D=(WW)^{-1}\) and Plünnecke–Ruzsa gives \(|D|\le N^{4-\eta+\kappa}\) and \(|DD|/|D|\le N^{4\kappa}\). [Pálvölgyi–Zhelezov, Theorem 1.3](https://arxiv.org/abs/2003.04648) then gives any fixed \(\sigma>2-\eta/2\) by choosing its loss parameter and then \(\kappa\) small. Thus the anchored result excludes this regime whenever \(\varepsilon+u_L^\ast+u_R^\ast<\eta/2\). It does not require knowing the ambient support of individual transition ratios or discarding exceptional transitions.

## 3. Use all shifts: a weighted product-energy criterion

Use instead a selected family \(M\ge b N^{3-\varepsilon}\) across the \(N\) allowed shifts, and write \(H\) for the set of its nonzero shifts. Endpoint disjointness is still global. The lifted graph, pruning, telescoping and reconstruction work verbatim. Each next raw edge may have a different shift \(h_{i+1}\), which gives the equation
\[
 [w_{\ell+1}-(-1)^\ell h_{\ell+1}](X_\ell/C)
 -\sum_{i=1}^{\ell-1}(-1)^i Y_i=w_1/C,
 \qquad Y_i=h_{i+1}(X_i/C)\in H D.
\]
The terminal shift is known from the raw last edge. For each intermediate variable \(Y_i\), give the Fourier sum its representation coefficient
\(R_{H,D}(y)=|\{(h,z)\in H\times D:hz=y\}|\).
Weighted solution count bounds all choices of the hidden factor \(X_i/C\) and shift; those choices and the first lifted edge determine the path. Since \(\sum_y R_{H,D}(y)^2=E_\times(H,D)\ge |D|\) for \(H\ne\emptyset\), orthogonality and Hölder give
\[
 (M p_Lp_R/(4b))^\ell
 \ \le\ bN^3
 \left(\sqrt{ \max(\lambda_t(HD),\lambda_t(D))\ E_\times(H,D)}\right)^\ell. \tag{2}
\]
All Fourier statements also allow negative shifts: \(HD\) is a set of nonzero rationals and one common denominator makes the frequencies integral. The first property of the graph that is used here, which cannot be replaced by disjointness separately for each shift, is uniqueness of the next raw edge from its departure over the **entire** selected family.

In particular, suppose the maximum multiplicity in \(HD\) is at most \(N^\chi\) and \(|D|\le N^{5-\chi-\eta}\). Then \(E_\times(H,D)\le N^{1+\chi}|D|\le N^{6-\eta}\). If both Fourier constants are subpower in \(N\) at the chosen fixed moment and \(\varepsilon+u_L^\ast+u_R^\ast<\eta/2\), the strict gap in (2) gives a contradiction for sufficiently large fixed \(\ell\), then large \(N\). Small \(\chi\) can save nearly a full power of \(N\) in the permissible size of \(D\) compared with the fixed shift approach. No small product multiplicity or small Fourier constant is asserted for general inverse witnesses.

The fixed-shift lift and its counting bound were independently audited. These criteria still require bounding the witness-product Fourier norms or their weighted mixed analogue; the inverse popularity theorem alone does not give these bounds.