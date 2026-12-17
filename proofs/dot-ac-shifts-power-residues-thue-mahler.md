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
