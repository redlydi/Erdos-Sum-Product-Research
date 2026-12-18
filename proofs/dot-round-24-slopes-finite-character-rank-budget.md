# Finite-character packing with intrinsic guard ranks

**PROVEN (structural lemma, not full Slopes).** This replaces the large-order threshold of XXIII's finite-quotient defect by a threshold-free statement for an explicitly enlarged arithmetic subgroup, and counts intrinsic physical secant ranks rather than only direction names. The subgroup is enlarged by real signed subsum relations; it is not asserted to coincide with the old vanishing-minor subgroup.

## 1. Guarded matrix and signed-subsums defect

Fix finitely many distinct positive rational direction names \(r_i\) and a palette of \(b\) actual planar points. For each direction let \(W_i\) be a finite list of integral secant words \(w\in\mathbb Z^b\) with true physical equations \(Y(w)=r_i X(w)\). Include at least one with \(X(w)\ne0\) for each row under consideration. There is no requirement that different word lists agree. Write \(M\) for the matrix of all rows \((-r_i w^T,w^T)\), \(w\in W_i\). Put \(h=\operatorname{rank}_{\mathbb Q}M\). Append to \(M\) the guard rows \((w^T,0)\) for every listed word, obtaining a finite matrix \(M^+\). This catalog is fixed before any quotient is chosen.

Let \(\Gamma=\langle r_i\rangle\le\mathbb Q_{>0}\). Expand *every square minor* of \(M^+\) as a rational sum of integer coefficients times numerical products of slopes, collect all equal products, and discard zero coefficients. For each resulting term list \(\{a_z z\}\), include every minimal nonempty zero sum of a signed subset \(\sum_{z\in I}\epsilon_z a_z z=0\) (\(\epsilon_z=\pm1\), no repetitions). Generate \(H^\dagger\le\Gamma\) by every ratio \(z/z'\) within each such packet. Do not saturate this subgroup. The common sign of a term may be flipped in a packet; the actual equality remains exact, with the original numerical values and integer coefficient magnitudes. Minors from this matrix need not be zero before the signed subset is selected. This matters: the smaller XXIII subgroup used only zero rank-\((h+1)\) minors, and the theorem below does not silently apply to that smaller subgroup.

For every finite-order character \(\chi:\Gamma/H^\dagger\to\mathbb C^\times\), twist slopes to \(r_i\chi(r_i)\) and leave all integer word coefficients and guard rows unchanged. **Every minor in the fixed catalog is zero after twisting if and only if it was zero before twisting.**

Proof. Equal numerical products have equal character, so collected terms twist by the character of their product. Any original zero minor decomposes into the indicated minimal packets and stays zero. Conversely, let \(n\) be the order of the finite image of \(\chi\). The field \(\mathbb Q(\zeta_n)\) admits a rational basis in which every \(n\)-th root of unity has coordinates \(0,\pm1\). Indeed for \(p^a\parallel n\), omit the last exponent in each congruence class modulo \(p^{a-1}\) among \(0,\dots,p^a-1\); the retained powers are exactly the \(p^{a-1}(p-1)\) usual consecutive basis powers. The omitted power is minus the sum of the others in its class by the prime-power cyclotomic polynomial. The products of these bases over distinct primes form a basis, since the corresponding fields generate \(\mathbb Q(\zeta_n)\) of the product of their degrees; spanning follows from the Chinese remainder theorem on roots. Thus tensor coordinates are \(0,\pm1\). The trivial character is immediate.

If a twisted minor vanishes, each basis-coordinate equation is an actual signed subset sum of the original collected terms, hence splits into minimal zero packets from the catalog. Each packet has constant character by definition of \(H^\dagger\). Therefore the contribution of *each individual character value* vanishes separately in every basis coordinate. For any one value \(\omega\), these contributions are exactly the coordinates of \(\omega\sum_{\chi(z)=\omega}a_z z\). Since \(\omega\ne0\), the numerical sum in that class vanishes. Summing classes proves that the original minor was zero. This argument uses no bounds on heights, order, rank, or coefficient size.

Consequently all row-augmentation ranks from the catalog are preserved under every finite-order character, including the base rank \(h\) and every individual nonzero guard.

## 2. A finite abelian block-intersection inequality

Let \(G\) be any finite abelian group, \(\widehat G\) its full character group, and \(\mathcal H=\bigoplus_{\chi\in\widehat G}\mathbb C^{d_\chi}\) with finite positive block dimensions. For \(g\in G\) let \(D_g\) be unitary multiplication by \(\chi(g)\) in block \(\chi\). Let \(X,Y\subseteq\mathcal H\) have complex dimensions \(d,e\), respectively. Suppose for each \(g\) in a set \(A\subseteq G\), a nonnegative integer \(k_g\) has the following property: the projection of \(X\cap D_g^{-1}Y\) to **each individual character block** has dimension at least \(k_g\). Then
\[
                       \sum_{g\in A} k_g\le de.                 \tag{1}
\]
It is enough that each intersection contain some subspace with these projection properties; no compatibility between different \(g\) is assumed.

Proof. Remove the vacuous case \(d=0\) and any zero-rank blocks of \(X\) if necessary: if one block has rank zero then every \(k_g=0\). Select a nonempty character subset \(S\) maximizing \(|S|/\operatorname{rank}X_S\), where \(X_S\) denotes restriction to whole blocks. Its rank \(d_S>0\) satisfies \(d_S/|S|\le d/|G|\). For every \(T\subseteq S\), \(\operatorname{rank}X_T\ge d_S|T|/|S|\).

We can simultaneously scale all coordinates within each block of \(S\) by a positive scalar, so that the traces of the orthogonal projection \(P\) onto the scaled \(X_S\) in the individual diagonal blocks approach the common value \(d_S/|S|\). Here are details, which also handle nonuniform or repeated row coordinates. Take a full-column-rank row matrix \(B\) for \(X_S\). For each basis of \(d_S\) individual rows, let \(\beta\) be its vector of counts by blocks. The uniform vector \(p=(d_S/|S|)_{\chi\in S}\) belongs to the convex hull of these count vectors: for any block weights \(u_\chi\) in descending order choose a greedy independent-row basis, exhausting each successive block as far as rank permits. Its count in each initial block segment equals the rank of the rows in that segment. The rank inequality above, summation by parts, and the equality of total counts show that its weighted count is at least \(p\cdot u\). This is the convex hull assertion by separation.

Now put \(F(u)=\log\det(B^* \operatorname{diag}(e^{u_\chi} I_{d_\chi})B)-p\cdot u\). By Cauchy--Binet it is a log-sum-exp in the count vectors with strictly positive weights for bases. The convex hull assertion gives a finite lower bound: for every \(u\) at least one basis has \((\beta-p)\cdot u\ge0\). The gradient components are the projection block traces after scaling by \(e^{u_\chi/2}\), minus \(p_\chi\), by differentiating the determinant. The Hessian is a covariance matrix of \(\beta\), so its operator norm is at most \(d_S^2\). Ordinary gradient descent with step \(1/d_S^2\) decreases \(F\) by at least \(\|\nabla F\|^2/(2d_S^2)\); boundedness below yields a sequence with gradients tending to zero. This proves the claimed approximate balancing without assuming the convex-hull point is interior.

Apply the same block scalings to \(Y_S\), preserving the dimensions of all restricted intersections because the scalings commute with \(D_g\). Write \(Q\) for its projection. For each \(g\in A\), restriction of the original intersection to \(S\) still has dimension at least \(k_g\), by projection to any one block in \(S\). Thus \(\operatorname{tr}(P D_g^{-1}Q D_g)\ge k_g\), since a dimension-\(k_g\) common subspace contributes that much and all remaining principal-angle contributions are nonnegative. Orthogonality of all characters in \(S\) yields
\[
 \sum_{g\in G}\operatorname{tr}(P D_g^{-1}Q D_g)
       = |G|\sum_{\chi\in S}\operatorname{tr}(P_{\chi\chi}Q_{\chi\chi}).
\]
The two diagonal blocks are positive semidefinite, so their product trace is at most the product of their traces. With the balanced sequence this is at most
\(|G|(d_S/|S|+o(1))\operatorname{tr}(Q)\le de+o(1)\).
Every summand is nonnegative, giving (1).

## 3. Exact unsaturated packing and intrinsic rank budgets

For a coset \(g\in\Gamma/H^\dagger\) occupied by direction names, put \(W_g=\bigcup_{r_iH^\dagger=g}W_i\) and
\[
 \kappa_g=\operatorname{rank}_{\mathbb Q}\begin{pmatrix}M\\(w^T,0)_{w\in W_g}\end{pmatrix}-h.
\]
It is the dimension of the image of the listed X-guard rows on the actual kernel of \(M\), not the word span dimension before the physical equations. In particular \(\kappa_g\ge1\). Then
\[
                  \sum_{\text{occupied }g}\kappa_g\le b^2.     \tag{2}
\]
This holds in the actual **unsaturated** quotient, including all its torsion.

Choose a finite abelian quotient \(G\) of \(\Gamma/H^\dagger\) separating its finitely many occupied cosets. This is possible by residual finiteness of finitely generated abelian groups (decompose into a free part and a finite part, reduce the free part modulo a sufficiently large integer). For each character \(\chi\) of \(G\), take a full complex basis of the kernel of the twisted matrix \(M(\chi)\). Its dimension is \(2b-h\), positive by the actual physical guards. Use these basis coordinates as the block \(\mathbb C^{2b-h}\). Across all blocks, the \(b\) individual first-coordinate columns span a complex subspace \(X\) of dimension at most \(b\), and the \(b\) second-coordinate columns span \(Y\) of dimension at most \(b\). In each block a word \(w\in W_i\) gives the vector \(x_w(\chi)\) of its first-coordinate evaluations and \(y_w(\chi)\) of its second-coordinate evaluations. The physical twisted equation is
\[
                        y_w(\chi)=r_i\chi(g)x_w(\chi).
\]
Hence the stacked \(x_w\) lies in \(X\cap D_g^{-1}Y\), since \(r_i\ne0\); the span for all \(w\in W_g\) does also. Its image in each individual character block has dimension exactly \(\kappa_g\) by the augmentation rank preservation in §1. Apply (1). In particular there are at most \(b^2\) occupied cosets, without any restriction on quotient order or prime-power torsion. This strengthens the ordinary finite packing by recording the combined intrinsic guard rank for distinct names in one coset, rather than counting them separately.

If only one guard per row is available, all of the proof remains valid. If there are many true words, the original point separation can be maintained as long as their actual secant guards are included, but dimension of their guard span on the kernel is what appears in (2); many distinct numerical values alone do not imply high intrinsic rank.

## 4. Use and limitations

For any finite number of disjoint actual palettes as in XXIII, form this larger unsaturated group separately on each palette using all chosen true secants. The occupied slope cosets modulo their actual intersection number at most the product of the bounds in (2), hence at most \(\prod_j b_j^2\); reducing that intersection modulo any integer preserves the bound. This is an exact refinement of the rank/quotient accounting, not an upper bound on the intersection's arithmetic rank. In particular adding signed subsums can increase the group and destroy favorable torsion of the smaller XXIII group. An argument for the original group must separately control nonzero-minor losses; it cannot substitute \(H^\dagger\) for the old group without checking this.

For the full original uniform law, the weighted shell bound in XXIII can therefore use the actual joint intersection (or any finite valuation reduction of that intersection). The new rank budget (2) is potentially useful when the true physical words impose high-dimensional guarded variations, but those dimensions need not grow just because rows contain many physical points: an actual one-dimensional solution may have many distinct integer word evaluations. No assertion of unrestricted Slopes or external full-proof dependence.

## 5. Original vanishing-minor group: sparse character support instead of enlarging the packet catalog

A support-sensitive variant of (1) is useful. Suppose a witness subspace of \(X\cap D_g^{-1}Y\) has projected rank at least \(k_g\) on at least \(|G|/s\) character blocks (rather than on every block), where \(s\ge1\) is a common bound. Then
\[
                            \sum_g k_g\le sde.                  \tag{3}
\]
This follows without any number-theoretic condition on \(G\). Write \(D=|G|\), \(d=\dim X>0\), \(t=(1+\epsilon)sd/D\), and select a subset \(E\) of character blocks maximizing
\[
                            |E|-\operatorname{rank}X_E/t.
\]
Comparison with the full set shows \(D-|E|\le d/t<D/s\). Thus every relevant witness still has rank at least \(k_g\) on some block of \(E\), so its restriction to \(E\) has that rank. For every \(A\subseteq E\), comparison with \(E\setminus A\) gives
\[
             \operatorname{rank}X_E-\operatorname{rank}X_{E\setminus A}
                   \le t|A|.
\]
The row-basis block-count polytope of \(X_E\) consequently meets the box \(0\le p_\chi\le t\). For completeness, for nonnegative block weights in decreasing order, a *minimum*-weight greedy row basis (process the blocks in reverse order) chooses exactly
\(\operatorname{rank}X_E-\operatorname{rank}X_{E\setminus A}\) rows in each initial segment \(A\). Summation by parts gives minimum cost at most \(t\sum_\chi u_\chi\), the maximum of the same linear objective on the box. For arbitrary weights, replace negative weights by zero to get the same upper bound for the minimum of the original objective; the box maximum also ignores negatives. Separation of disjoint compact convex sets now proves the intersection assertion. The case \(X_E=0\) is vacuous unless all \(k_g=0\). For a point \(p\) of this intersection, the logdet balancing argument in §2 works verbatim with this \(p\) in place of the uniform vector. The resulting block traces are all at most \(t+o(1)\). Orthogonality then bounds the trace sum by \(Dte+o(1)=(1+\epsilon)sde+o(1)\). Let \(\epsilon\downarrow0\) to obtain (3). In particular full support, \(s=1\), recovers (1).

For the *original* \(H_0\) (only true rank-\((h+1)\) vanishing-minor packets) and any finite quotient \(G\) of \(\Gamma/H_0\), choose the actual nonzero rank-\((h+\kappa_g)\) augmented minor for each occupied \(g\) with \(\kappa_g>0\). Here \(\kappa_g\) is formed from all chosen guards for rows in that quotient coset exactly as in §3. Every character twist preserves the upper row rank \(h\) because the original zero packets remain zero. A chosen nonzero augmented minor, considered as a function of \(\chi\in\widehat G\), is a Fourier sum of at most
\(s_b=\binom{2b}{b}\) distinct group characters after collection. It is not identically zero because its value at the trivial character is the actual nonzero minor. Any such nonzero function is nonzero at at least \(|G|/s_b\) characters: with normalized Haar on \(\widehat G\), Parseval and Cauchy--Schwarz give \(\|f\|_\infty^2\le s_b\|f\|_2^2\), and \(\|f\|_2^2\le(|\operatorname{supp}f|/|G|)\|f\|_\infty^2\). At every character where the augmented minor is nonzero its rank is at least \(h+\kappa_g\); subtracting the base rank (at most \(h\)) shows that the image of the corresponding guard words on the twisted kernel has rank at least \(\kappa_g\). Bases for that kernel may have different dimensions from block to block; this does not change the dimension bound \(b\) for the stacked column spans.

As in §3 the stacked word evaluations form witness subspaces, now with rank at least \(\kappa_g\) on at least \(|G|/s_b\) blocks rather than every block. Equation (3) gives
\[
                            \sum_g\kappa_g\le \binom{2b}{b} b^2. \tag{4}
\]
One can use the actual number of Fourier terms instead of \(s_b\) on any subcollection of cosets. Passing to a finite quotient separating all occupied cosets proves (4) on the actual unsaturated quotient \(\Gamma/H_0\), not just on a saturation or a prime-power factor. This is a new exact all-orders upper bound for the original group, at an exponential cost in palette size. For small palettes it is useful; in the general large-palette regime it can exceed \(N\) and gives no universal contradiction. No assertion identifies the larger signed-packet group with the original one.


## 6. Stronger fractional rank inequality (independent telescoping route)

A refinement of the support accounting, obtained independently by the other finite-character work in this round, gives the following statement for arbitrary block subspaces, without a common support parameter:
\[
 \boxed{\quad \frac1{|G|}\sum_{g\in G}\sum_{\chi\in\widehat G}
           \dim_{\mathbb C}\operatorname{proj}_{\chi}
                    (X\cap D_g^{-1}Y)\ \le\ de .\quad}              \tag{5}
\]
It implies both (1) and (3), and permits different support fractions and intrinsic ranks for different cosets.

Here are details in the block setting. Start with \(X_1=X,Y_1=Y\) and a remaining set of all character blocks. At each stage discard blocks on which current \(X_i\) is identically zero, then let \(E_i\) denote the remaining nonzero blocks. If none remain, stop. Pick a densest subset \(S_i\subseteq E_i\) as in §2, of restriction rank \(r_i>0\). Put \(d_i=\dim X_i\), \(e_i=\operatorname{rank}(Y_i|_{S_i})\). Balance the projections on that subset exactly as in §2. For every \(g\) write
\(Z_{g,i}=X_i\cap D_g^{-1}Y_i\) and \(a_{g,i}=\operatorname{rank}(Z_{g,i}|_{S_i})\).
The trace argument now gives
\[
           \sum_g a_{g,i}\le |G|\,r_i e_i/|S_i|
                        \le |G|d_i e_i/|E_i|.
\]
Replace \(X_i,Y_i\) by their respective kernels of restriction to \(S_i\); because the characters act by scalars on blocks, this also replaces \(Z_{g,i}\) by its kernel of restriction. The rank losses of \(Y\) telescope: \(\sum_i e_i\le e\). The rank of \(X\) drops at least once each selected stage, so the procedure terminates.

For a block removed at stage \(i\), its original \(Z_{g,1}\)-projection rank is at most \(\sum_{j\le i}a_{g,j}\) if in \(S_i\), and at most \(\sum_{j<i}a_{g,j}\) if discarded because \(X_i\) is zero there. This is simply the dimension lost on earlier restrictions plus the dimension still visible in the remaining subspace. Summing over blocks, each increment \(a_{g,i}\) is charged at most \(|E_i|\) times (only blocks in \(S_i\) and those remaining after it). Thus the left side of (5) is at most
\(\sum_i |E_i|\sum_g a_{g,i}/|G|\le\sum_i d_i e_i\le de\).

For the original \(H_0\) each fixed nonzero augmented minor from §5 gives rank \(\kappa_g\) on a fraction at least \(1/s_g\) of character blocks, where \(s_g\) can be taken as its actual number of Fourier terms (or the number of collected original monomials before grouping by the finite quotient). Hence the exact heterogeneous version is
\(\sum_g\kappa_g/s_g\le b^2\).
This does not require the expanded catalog, uniform support fractions, a favorable prime, or an order bound. It still pays for large true minors, which is the obstruction at large palette size.
