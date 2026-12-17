# Shifts: a power-residue inverse through Thue–Mahler

The actual shifted equation constrains joint residue fibers in a way that is false for abstract two-coordinate label sets. The criterion tolerates arbitrarily large heights and arbitrarily many prime valuations that are multiples of a fixed integer.

## 1. Uniform raw residue fibers

Fix a row and orient it with \(h>0\) (swap the two endpoints if necessary). Write \(x/h=A/B\) in lowest terms with \(A,B>0\), and set \(C=A+B\). The three integers are pairwise coprime. Use the group \(\mathbb Q_{>0}^{\times}/(\mathbb Q_{>0}^{\times})^d\), where \(d\ge3\) is fixed; write it additively as prime valuation residues in \(\mathbb Z/d\mathbb Z\).

The pair of raw classes \(([A/B],[C/B])\) determines the classes of all three integers. In fact at a prime \(p\mid B\) both ratio residues equal \(-v_p(B)\bmod d\); at a prime not dividing \(B\) at most one ratio residue is nonzero, since \(A,C\) are coprime. Thus the residue of \(v_p(B)\) is the negation of the common ratio residue when both are nonzero and equal, and zero otherwise. The classes of \(A,C\) then follow by addition. A prime dividing \(B\) to a multiple of \(d\) need not be seen, which is exactly why this is a reconstruction of classes, not integers.

Suppose at least one of \(A,B,C\) on each selected edge is supported on a common set \(S\) of \(s\) primes; the choice of which component is smooth may vary. For a fixed raw pair class, the canonical \(d\)-power-free parts of the other two integers are now fixed. Write those integers as \(aX^d,bY^d\). Coprimality gives \(\gcd(X,Y)=1\), and their sum or difference is the selected smooth component. The binary form \(aX^d\pm bY^d\) has at least three distinct projective linear factors, whether or not it is irreducible. [Evertse's uniform Thue–Mahler bound, §5 Theorem 6](https://ir.cwi.nl/pub/2463/2463D.pdf#page=14), applies to this primitive pair and gives at most \(7^{d^3(2s+3)}\) possibilities. Each pair determines the third integer and hence the raw edge. Summing over the three choices gives a uniform raw class fiber cap
\[
 U\le 3\cdot7^{d^3(2s+3)} .
\]
This bound does not require the coefficients of the binary form to be of bounded height. In particular no \(d^s\) loss is needed for guessing the class of the smooth component: it was already reconstructed.

There is an alternative when one of the three integers has size at most \(N^K\), without a prescribed prime set. Its class fixes its \(d\)-power-free part, so there are at most \(N^{K/d}\) choices of that actual integer. For each choice apply the same bound using its own prime divisors, at most \(O_K(\log N/\log\log N)\) by the factorial bound on the product of distinct primes. Splitting into three choices gives
\[
 U\le N^{K/d+o_{d,K}(1)}.
\]
Here choose \(d\) as large as required, **fixed before \(N\)**. In particular \(K/d\) can be made smaller than any fixed power slack. There is no bound on the other two integers.

## 2. Transfer through the actual covering pairs

Use the original \(u=x/c_L,v=y/c_R\) for each physical edge, and let \(Z\) be its set of normalized residue pairs. If \(D_0\) is the number of actually occurring class pairs \(([c_L/h],[c_R/h])\), then each normalized class contains at most \(D_0 U\) physical edges on the selected subrow. More precisely the number of raw classes is at most the size of the actual coordinatewise sums of center and normalized classes. In particular \(R=|Z|\ge L/(D_0U)\) for \(L\) selected edges.

**Sparse residues rather than sparse full valuations.** Suppose after a common translation in the residue group every \(z\in Z\) has support size \(s_0=o(\log N)\). Choose one actual label for each distinct \(z\). In a residue collision every active prime-coordinate must occur in at least two slots: a single nonzero residue in one slot cannot vanish in a balanced sum modulo \(d\). This is true even when some exponents wrap modulo \(d\), and applies to any fixed \(d\ge3\), not just primes larger than the moment. The support-incidence count and Shearer's inequality give residue energy at most \(\exp(O_{m,d}(s_0))R^{-m}\): incidence patterns cost \(\exp(O_m(s_0))\), support assignments at most \(R^m\) per pattern, and a fixed support has at most \((d-1)^{s_0}\) residue vectors. Joint numerical energy is at most the residue energy. Thus \(L/D_0\ge N^{2\rho+\epsilon}\) suffices in the common-smooth case \(s=o(\log N)\); in the polynomial-size case choose fixed \(d\) with \(K/d<\epsilon\) and assume sparsity at that \(d\). This permits arbitrarily many full valuation coordinates divisible by \(d\). For odd \(d\), the same pair class is captured by the two mixed scalar classes \([uv],[u/v]\), since 2 is invertible modulo \(d\).

**Weighted version.** On the finite residue-coordinate group of the selected points, fix a baseline \(z_*\), put \(k(z)=|\operatorname{supp}(z-z_*)|\), and take \(Q=Q_{m,d}\) sufficiently large. Independent uniform characters give the elementary inequality
\[
 \left\|\sum_z a_z\chi_{z-z_*}\right\|_{2m}^2\le\sum_z Q^{k(z)}|a_z|^2.
\]
For one coordinate, write the polynomial as a constant \(a_0\) plus the mean-zero modes. If their coefficient \(\ell^2\)-norm is at most \(|a_0|\), expand the moment: the linear terms integrate to zero, and all other terms cost at most a constant times \(|a_0|^{2m-2}\) times their squared coefficient norm, using the sup bound \(\sqrt{d-1}\) times that norm. If the norm is larger, use the direct sup bound. This proves \(\|f\|_{2m}^2\le|a_0|^2+Q\sum_{j\ne0}|a_j|^2\). Apply in one coordinate at a time and take Minkowski in \(L^m\) over the others. Therefore the law with probabilities proportional to \(Q^{-k(z)}\) has joint energy at most
\[
 \left(\sum_{z\in Z} Q^{-k(z)}\right)^{-m}.
\]
The inner capacity is at least \((D_0U)^{-1}\sum_{\text{selected physical edges }e}Q^{-k(z_e)}\). One may replace the coordinates by any group-homomorphic linear re-encoding injective on the selected distinct classes. This formulation allows large individual supports and heterogeneous weights without assuming they are all \(o(\log N)\). Neither criterion proves scarcity of smoothness failures or sparsity in arbitrary rows.

## 3. Why fixed cubic fibers need not be small without the arithmetic hypothesis

There are infinitely many positive rational solutions to \(X^3+Y^3=9\). For a specific verification, the usual rational change of coordinates \(U=108/(X+Y)\), \(V=324(X-Y)/(X+Y)\) gives \(V^2=U^3-34992\). The solution \((1,2)\) gives \(P=(36,-108)\). The group formulas yield \(2P=(252,3996)\), \(3P=(73,-595)\); the doubling slope at \(3P\) is \(-15987/1190\), not an integer, so the first coordinate of \(6P\) is not integral. The [Lutz–Nagell theorem](https://www.cs.miami.edu/home/burt/learning/Csc609.051/docs/math679_milne_elliptic_curves.pdf#page=37) implies that \(P\) has infinite order. Compactness of the real projective elliptic curve implies that infinitely many rational multiples approach \(P\) again (take differences of a convergent subsequence approaching each other, then translate by \(P\)). They give distinct positive solutions by continuity of the inverse map near \((1,2)\).

For these solutions \(t=(X/Y)^3\) and \(1+t=9/Y^3\), so every positive pair \((t,1+t)\) has residue pair \(([1],[9])\) modulo cubes. One can choose arbitrarily many such pairs with linearly independent full signed prime valuation vectors in the two coordinates. Indeed after finitely many choices, if every remaining pair were supported on the finite set of used primes, the equation \((1+t)-t=1\) would have infinitely many solutions in that group of S-units, contrary to [the S-unit theorem](https://ir.cwi.nl/pub/2463/2463D.pdf#page=14). Choose a fresh prime in at least one coordinate to get independence inductively, excluding also finitely many endpoint coincidences.

For genuine full Shifts take \(b=1\), all shifts \(h_j=j^3\), and \(N^2\) fresh pairs per row scaled by \(h_j\). Exclude all primes of the \(h_j\) when choosing each new prime and avoid all old endpoints. The normalized joint cubic residue is constant across the whole configuration and the additive \(m\)-sum of shifts has at most \(mN^3\) values. Thus every law in this projected group has high energy for sufficiently large fixed \(m\); yet the true labels admit a row law with permutation-only collisions by valuation independence. This precisely blocks simply deleting the smooth/height assumption in a fixed-cubic fiber bound. It is not a counterexample to true (AC) and does not make the same assertion at every higher modulus.

## 4. Quartic and prime-power fibers without any smoothness assumption

There is a different uniform estimate when the residue modulus itself is a fixed prime power \(d=\ell^e\ge4\). Let \(k\) count the primes with nonzero raw valuation in at least one ratio class. Then the raw class fiber is at most
\[
 H_d^{k+1}
\]
for a constant depending only on \(d\), with no height, smoothness, or denominator restriction.

As in §1 the pair of classes determines the three canonical \(d\)-power-free positive integers \(a,b,c\) in \(A,B,C\); they are pairwise coprime. Moreover \(\omega(abc)=k\). Write \(A=aX^d,\ B=bY^d,\ C=cZ^d\), and consider the smooth projective diagonal curve
\[
 \mathcal C:\quad aX^d+bY^d=cZ^d.
\]
It has genus \(g=(d-1)(d-2)/2\ge2\). Distinct raw ratios yield distinct rational points: the projective positive root coordinates determine \(A/B=aX^d/(bY^d)\). By [Dimitrov–Gao–Habegger, Theorem 1.1](https://arxiv.org/abs/2001.10276) there is a constant depending only on the genus such that the number of rational points is at most \(c_g^{1+\operatorname{rk}J(\mathbb Q)}\), where \(J=\operatorname{Jac}(\mathcal C)\). It suffices to bound the rank by \(O_d(k+1)\).

**Explicit degree-four proof.** In the chart \(Z=1\) set \(\eta=dx/y^3\). The three pairs \((t,W)=(y,a x^2),(x,b y^2),(y/x,c/x^2)\) each satisfy \(W^2=A_0t^4+B_0\) with nonzero \(A_0,B_0\). The map \(r=A_0t^2,\ s=A_0tW\) maps to \(s^2=r^3+D_0r\), with \(D_0=A_0B_0\). The three \(D_0\)'s are \(-a^2bc,-ab^2c,abc^2\), respectively. Their pulled-back invariant differentials \(dt/W\) are \(-x\eta/b,y\eta/b,-\eta/b\), independent because the plane quartic is not contained in a line. Each map extends between the smooth projective curves, so the three induced maps give an isogeny from its Jacobian to the product of those three elliptic curves: the cotangent map is an isomorphism in dimension three. The elementary 2-isogeny rank bound for \(y^2=x^3+D_0x\) gives \(\operatorname{rk}\le2\omega(2D_0)-1\le 2k+1\) after removing any rational fourth powers from \(D_0\); see [Silverman, Chapter X, Proposition 6.1](https://www.pdmi.ras.ru/~lowdimma/BSD/Silverman-Arithmetic_of_EC.pdf#page=360). Thus \(\operatorname{rk}J(\mathbb Q)\le6k+3\).

**Prime-power proof.** Fix once for this \(d\) a number field \(K\) containing \(\mu_d\) and all the \(\ell\)-torsion of the Jacobian of the untwisted Fermat curve \(X^d+Y^d=Z^d\). Over the finite Kummer extension obtained by adjoining \(d\)-th roots of \(a/c,b/c\), our curve becomes the untwisted one, so the action on \(J[\ell]\) over \(K\) factors through a finite \(\ell\)-group. The \(\mathbb F_\ell\)-module \(J[\ell]\) admits a filtration with trivial one-dimensional successive factors: every nonzero module for a finite \(\ell\)-group in characteristic \(\ell\) has a nonzero invariant vector, and one can induct on dimension.

Let \(S_K\) contain all primes over \(\ell abc\) and the archimedean places; its size is \(O_d(1+k)\). Away from \(S_K\) the displayed projective equation gives a smooth proper curve over the valuation ring (the coefficients and degree are units); its relative Jacobian gives good reduction. The local division covers by \([\ell]\) are finite étale at these places. Consequently the Kummer map on \(J(K)/\ell J(K)\) takes values in \(H^1(G_{K,S_K},J[\ell])\): a point extends over a good valuation ring by properness, and its \(\ell\)-division fiber is unramified there. The filtration bounds the dimension of this cohomology by \(2g\dim H^1(G_{K,S_K},\mathbb F_\ell)\). Since \(K\) contains \(\mu_\ell\), [the Kummer sequence](https://stacks.math.columbia.edu/tag/03PK) identifies the latter with the extension of \(S_K\)-units modulo \(\ell\)-th powers by the \(\ell\)-torsion of the \(S_K\)-ideal class group. Dirichlet's \(S_K\)-unit rank is \(O_K(1+|S_K|)\), and that class group is a quotient of the fixed class group of \(K\). This gives \(\operatorname{rk}J(\mathbb Q)\le\operatorname{rk}J(K)=O_d(1+k)\), as needed. This proof uses the \(\ell\)-group action specific to a prime-power degree, not a rank bound for arbitrary Jacobians in terms of just their bad primes.

**Consequences for the actual row.** If the raw joint residue support is \(o(\log N)\) on selected edges and \(L/D_0\ge N^{2\rho+\epsilon}\), this new cap gives \(R\ge N^{2\rho+\epsilon-o(1)}\) without smoothness or bounded-height assumptions. If the normalized classes also have sublogarithmic support after a common translation, §2 gives (AC). More generally, with raw class \(w_e\), normalized class \(z_e\), and raw support size \(k(w_e)\), the weighted capacity has the lower bound
\[
 \sum_{\text{distinct }z} Q^{-k(z-z_*)}
 \ \ge\ D_0^{-1}\sum_{\text{edges }e} Q^{-k(z_e-z_*)}H_d^{-k(w_e)-1}.
\]
For each fixed normalized class and center class, its raw class is fixed, so the total of the reciprocal fiber weights there is at most one. This proves the inequality. Here \(k(\cdot)\) can count joint prime-coordinate positions for normalized classes; for raw classes counting just underlying primes suffices in \(H_d\).

One can also leave the raw sparsity assumption out of the **inverse** conclusion. For \(d=4\), if the normalized residues are all at sublogarithmic Hamming distance from one baseline and \(L/D_0\ge N^{2\rho+\epsilon}\), failure at fixed \(m\) would force \(R\le N^{2\rho+o(1)}\) by §2. Some explicit raw quartic would then have at least \(N^{\epsilon-o(1)}\) rational points. By the isogeny and the uniform curve bound, one of the displayed \(j=1728\) elliptic curves would have rational rank \(\gg_\epsilon\log N\). This is an obstruction required of a failing family in this regime, and does not assume these ranks are bounded.
