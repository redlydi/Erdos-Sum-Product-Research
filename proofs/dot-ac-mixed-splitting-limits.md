# Mixed (AC) splitting: a sharper norm bound, an obstruction, and a high-moment Shifts criterion

Scope: rational [collision test](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/62c29f494c3316e99a437829571d654dd0055286/proofs/affine-collision-test.md), \(\rho=1/300000\). This follows [the earlier mixed-splitting note](dot-ac-tree-barrier-center-products.md). The unrestricted problem remains open.

## 1. The factor \(4^m\) improves to \(2m-1\)

Write \(p=2m\) in this paragraph only. Suppose the integrated first variation of \(\|g+t f\|_p^p\) at \(t=0\) vanishes, as it does for the prime and magnitude splittings of the earlier note. Put \(F(t)=\int|g+t f|^p\). The real directional second derivative of the integrand is at most \(p(p-1)|g+t f|^{p-2}|f|^2\); Hölder bounds its integral by \(p(p-1)F(t)^{1-2/p}\|f\|_p^2\). In the second derivative of \((F+\epsilon)^{2/p}\) the \((F')^2\) term is nonpositive, and the remaining term is at most \(2(p-1)\|f\|_p^2\), since \(F/(F+\epsilon)\le1\). Taylor's inequality on \([0,1]\), followed by \(\epsilon\downarrow0\), gives
\[
 \|g+f\|_{2m}^2\le\|g\|_{2m}^2+(2m-1)\|f\|_{2m}^2.
\]
Thus every weighted tree criterion discussed there holds with the improved factor \(C=2m-1\) at each node.

## 2. A limitation of mixing the two tests on Slopes differences

Fix a dimension \(k\). Start from any finite set of vectors in \(\mathbb Z^k\), with nonzero coordinates bounded in absolute value by \(H\ge1\). Use either (i) exact *untranslated* prime valuation in a selected coordinate or (ii) magnitude bands in a coordinate after subtracting an arbitrary real center, with each successive band farther by a factor \(L=2m-1\) than every radius in the bands before it. The root may be any subset of the original set, and choices vary by node. For singleton leaves let \(Z=\sum_\ell C^{-\operatorname{depth}(\ell)}\), where \(C=2m-1\). For all sufficiently large \(m\),
\[
 Z\le (1+2H)^{ks}H^{ks},\qquad s=4/m .
\]

**Proof.** At the first prime test for a coordinate-prime pair, charge \(v_p(x_j)\log p\) to the branch, where \(x_j\) is the corresponding integer coordinate. The total prime charge on a path is at most \(k\log H\). A repeat of the same coordinate-prime test has only one possible branch. At any first prime test the sum of branch factors \(\exp(-s\,\mathrm{charge})\) is at most \(1/(1-2^{-s})\).

For a node with coordinate diameters \(D_j\), put \(P=\prod_j(1+D_j)^s\). The potential is nonincreasing down the tree; at magnitude nodes give a child weight \(P_{\rm child}/P_{\rm parent}\). To bound its sum, it suffices to use the ratio for the tested coordinate only. With at least two bands let \(R\) be the largest radius in the largest band. A point in a smaller band has radius at most \(R/L\), so the parent diameter is at least \((1-1/L)R\), even with arbitrary real center. The largest band contributes at most 1. Among the smaller bands there are at most two with maximum radius \(<1\), since an open interval of length two contains at most two integers; each contributes at most 1. For the other bands the \(j\)-th band down from the largest has maximum radius \(R_j\le RL^{-j}\); its diameter is at most \(2R_j\) and \(1+2R_j\le3R_j\). Hence their total contribution is at most \(6^s/(L^s-1)\). A node with one band costs at most 1. This gives a total child-weight bound \(3+6^s/(L^s-1)\). These estimates also cover unoccupied bands by omission.

With \(s=4/m\), for all large \(m\) both node bounds are at most \(C\): the prime bound is asymptotic to \(m/(4\log2)\), and the magnitude bound is \(O(m/\log m)\). After dividing each transition weight by \(C\), the sum of weights across children is at most 1, so the sum of root-to-leaf products is at most 1. Along a path the prime factors multiply to at least \(H^{-ks}\). The product of the potential ratios at just the magnitude nodes is at least \(1/P_{\rm root}\), because omitted prime-node ratios are at most 1 and every singleton leaf has potential 1. Thus \(Z\le H^{ks}P_{\rm root}\), proving the estimate. The same proof works with zero coordinate values if the extra valuation-\(\infty\) branch is charged zero and counted as one additional unit at each first test with that branch. \(\square\)

For a rational Slopes example take slopes \(r=1,\ldots,N\) and \(N^2\) points per line,
\[
 (A_r+j,B_r+rj),\quad 1\le j\le N^2,\quad A_r=(N^2+1)r,\quad B_r=(N^3+1)r .
\]
The two coordinates are separately globally distinct. Every permitted difference has both coordinates bounded by \(N^3\) in absolute value, including any selection of one pair per slope. In the bound above \(k=2\), \(H=N^3\), giving \(Z\le3^{2s}N^{12s}\), below \(N^{4\rho}\) for all sufficiently large fixed \(m\) and then all sufficiently large \(N\). Thus even the improved mixed certificate for **single difference vectors** does not handle this family. Nevertheless these configurations satisfy joint (AC) by [the sparse-coordinate theorem](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/62c29f494c3316e99a437829571d654dd0055286/proofs/affine-energy-sparse.md): the integer slopes have at most \(O(\log N/\log\log N)\) nonzero prime valuations. This is a limitation of the technique. It does not concern arbitrary trees on original labels, prime tests after translations, or alternate Fourier norms.

## 3. Shifts: additive certificates that apply at arbitrarily large fixed moments

Clear denominators in the shifts only, which preserves additive equalities. On any subset of shifts allow a tree splitting by exact \(v_p(h-a)\), with \(p\) and the integer \(a\) chosen by node; \(h=a\) has valuation \(\infty\). Modulating by the character of \(-a\) at that node preserves the norm and implements the translated test. Hence the estimate from §1 and leaf weights proportional to \(C^{-d(h)}\) give a single law \(\nu\) with \(E_m^+(\nu)\le W^{-m}\), where \(W=\sum_h C^{-d(h)}\). For each shift lift the law uniformly to its \(bN^2\) raw edges and push it forward to labels. The one-unconditioned-edge estimate of the preceding note, which works also for nonuniform \(\nu\), gives
\[
 E_m(\mathrm{joint})\le N^{-2}E_m^+(\nu)\le N^{-2}W^{-m}.
\]
Thus \(W>N^{2\rho-2/m}\) suffices. For example \(N^\alpha\) shifts with distinct valuations at a single translated prime suffice for every fixed \(m\) and large \(N\) when \(\alpha>2\rho\). The shifted values may share the same multiplicative prime support.

An additional sufficient class uses no-carry additive digits. Suppose selected shifts can be written \(h=a+\sum_i d_i(h)u_i\), with integer coefficients, bounds \(|d_i(h)|\le T_i\), at most \(s_0\) occupied coordinates, and no nonzero relation \(\sum_i e_i u_i=0\) with \(|e_i|\le2mT_i\). Equal-length additive collisions then force equality of coordinate sums. For \(M\) distinct supports take one representative per support. The support-record and entropy count of [the sparse-coordinate proof, §2](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/62c29f494c3316e99a437829571d654dd0055286/proofs/affine-energy-sparse.md#2-many-supports) applies verbatim because any index seen only once would give a nonzero coordinate imbalance. It gives \(E_m^+\le(2^{2m}+1)^{2ms_0}M^{-m}\). Combining with \(N^{-2}\) again yields a high-moment sufficient class. For example the no-relation hypothesis holds for \(u_i=q^i\), with common digit bound \(T\) and integer \(q>4mT\), by domination of the largest term.

Neither the additive tree nor the no-carry hypothesis has been forced for arbitrary Shifts. A further step must exploit joint energy in the complement of these additive classes.
