# Slopes XXIII: disjoint physical exceptional packets and triangular codimension on the true slope torus

**Proved inverse under uniform failure; not elimination of every rational specialization.** We combine the \(k=1\) true-target conclusion of [pin-free quadrature](dot-round-23-slopes-pinfree-terminal-quadrature.md) with the previously proved [guarded Laurent determinant](dot-round-22-slopes-guarded-torus-minors.md). Row-disjointness by itself is **not** counted as algebraic independence. The last part proves the codimension that actually follows from the Newton direction spaces, allowing coincidences in the global prime-valuation group.

### Two disjoint physical readouts of each exceptional packet

Fix \(m\ge2,\rho=1/300000\), and assume \(E_m(U)\ge N^{-2\rho m}\). Write \(c=2m-1\), \(L=\lceil N^{2\rho}(\log N)^6\rceil\), \(b=cL\). Choose \(J=\lfloor N^{1-\rho}/(100b)\rfloor=N^{1-3\rho-o(1)}\) disjoint rounds of \(c\) books as in quadrature, with one true point per row. Each round is a signed dictionary of \(b\) distinct source rows. On **each** round, records with no exact signed representation have \(o(1)\) of the original single-slot collision posterior by (2) at \(k=1\). That posterior has atoms at most \(N^\rho/N^3\) (freeze the record and bound the Fourier integral of the other \(2m-1\) slots by \(E_m^{1-1/(2m)}\)). Therefore each dictionary covers at least \((1-o(1))N^{3-\rho}\) distinct actual point records. At least \(N^{1-\rho}/4\) original rows have at least \(N^{2-\rho}/4\) different covered points for all sufficiently large \(N\).

In one dictionary, index the signed source words by \(u\in\{0,\pm1\}^b\), \(\|u\|_1=c\). Let \(X,Y\) be the actual two linear coordinate forms, and \(V\) the exponent-vector map of the dictionary's slopes. For every covered record \((x,y,r)\) choose one word \(u\) with \(X(u)=x,\ Y(u)=y,\ V(u)=v(r)\), taking the correct orientation of the complementary signed sum. From each retained thick row choose an anchor word \(u_r\). Set
\[
  W_r=\operatorname{span}_\mathbb Q\{u-u_r:\ u\text{ chosen on row }r\},
  \qquad W=\sum_r W_r,\qquad h=\dim W.
\]
Then \(W\subset\ker V,\ (Y-rX)|_{W_r}=0\); every non-anchor selected difference has \(X(u-u_r)\ne0\) by distinctness of the actual abscissae. In particular
\[
   \dim W_r\gg_m N^{(2-\rho)/c},\qquad h+\operatorname{rank}(V)\le b.
\]
Indeed projection to some \(\dim W_r\) coordinate positions is one-to-one on \(W_r\). The covered points on that row give different projected original words of \(\ell_1\) norm \(\le c\), of which there are at most \(O_m((1+\dim W_r)^c)\). This is a dimension bound on genuine short product-neutral secants, not on independent formal heights.

First exclude all \(Jb\) source rows from all target pools. Greedily also exclude previously used target support names, at most \(2bJ\) throughout. The retained set in every round still has more than \(h^2\) thick rows even with \(h=b\), since \(4\rho<1-\rho\). Use one non-anchor difference per such row. Project \(W\) injectively to \(h\) coordinate positions and descend \(X,Y\) to its projected space. The projected words are still integral of norm at most \(2c\). The guarded lemma gives at most \(2h\) target row names supporting an exact integer additive relation
\[
     \sum_{z\in Z} n_z z=0,\quad |Z|\ge2,\quad
          \sum_z|n_z|\le (4c)^{2h}
\]
among **distinct actual positive products**, with all target-row monomials squarefree in their row names and of the same degree before grouping. For each of its at most \(2h\) supporting target rows, use the anchor's physical signed word. Substitution gives **the same numerical relation and the same distinct monomials in the actual multiplicative group**, now entirely on that round's source rows; the signed exponent length of each substituted monomial is at most \(2hc\). This substitution is valid because the dictionary recovered the *actual* target product, not just its planar secants. Proceed to the next round removing only the at most \(2h\) used target names. All source packets and all selected target packets are pairwise row-disjoint, including across types. The polynomials in the globally generated group can nevertheless coincide.

### What follows inside the actual torus

Let \(\Gamma=\langle r:\ r\text{ an original slope}\rangle\), a free abelian group of rank \(d\), and work in its torus with group algebra \(\mathbb Q[\Gamma]\). The actual point evaluates a monomial indexed by \(z\in\Gamma\) at its numerical rational value. For each of the \(J\) identities retain a minimal nonempty zero subsum **with its existing coefficients** \(n_z\); no coefficients are fitted to the numerical inputs. Its support still contains at least two distinct monomials, and none of its proper nonempty subsums vanishes at the actual point. Normalize by any one support monomial and denote the resulting Laurent polynomial by \(P_i\). Put \(\Delta_i\subset\Gamma\otimes\mathbb Q\) equal to the span of support exponent differences. Each has \(1\le\dim\Delta_i\le 2h_i\le2b\), by the target readout; the source readout is genuinely the same polynomial after normalization.

Starting at \(D_0=0\), pick a packet with \(\Delta_i\not\subseteq D_{a-1}\), put \(D_a=D_{a-1}+\Delta_i\), and stop after \(s\) stages when all packets lie in the resulting space. On a Zariski-open neighborhood of the actual point (over \(\overline{\mathbb Q}\)), the simultaneous zero set of these packets in the **actual \(d\)-dimensional multiplicative torus** has codimension at least \(s\), hence at least
\[
    \left\lceil\frac{\dim(\sum_i\Delta_i)}{\max_i\dim\Delta_i}\right\rceil .
\]
This need not be \(J\). For a proof use bases adapted to the flag of saturated sublattices \(\Gamma\cap D_a\) (each quotient is torsion-free). At step \(a\), group terms of \(P_i\) according to their exponent on fresh coordinates. There are at least two groups. Each group coefficient is nonzero at the actual old-coordinate point: its value times the common fresh monomial equals a proper nonempty subsum of the numerical identity. On an open neighborhood keep a chosen such coefficient nonzero. On every allowed lower-coordinate fiber the new polynomial is then nonzero as a Laurent polynomial in the fresh coordinates. Its zero locus in that fiber has dimension at most the fresh-coordinate dimension minus one (possibly empty). The elementary dimension-of-fibers bound and induction prove the codimension statement; the final complementary torus coordinates are free. Nothing requires a nonzero first derivative or a smooth point.

Thus if the actual exceptional geometry has only \(s\) fresh cuts in this process, **all** the many physically disjoint exceptional certificates have their normalized exponent supports confined to one common space of rank \(\le 2b s\) (often one can use the actual smaller \(h_i\)). Conversely large collective Newton-direction rank forces multiple genuinely fresh algebraic cuts, not merely many equations in artificial independent row variables. This does not imply the remaining locus has no positive rational points: it contains the given point under the failure hypothesis, a codimension-one locus can support all packets, and even codimension \(d\) need not prohibit a rational point. No universal Slopes bound follows.
