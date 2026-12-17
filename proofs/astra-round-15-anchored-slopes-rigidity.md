# Round XV: collision-preserving Slopes need not deform

**PROVEN (B1; independently audited by B6).** This is an obstruction to a universal relative-slope deformation, **not** to the Slopes assertion in [AC](affine-collision-test.md).

Let \(N\ge4\) and prescribe \(N\) distinct positive rational slopes, including \(1,2,4,8\), of reduced height at most \(\exp(cN)\) for a sufficiently small absolute \(c>0\). For all sufficiently large \(N\) there is an admissible configuration of \(N^2\) points per row with these slopes and the following property. Any realization of the same indexed points over a field \(K\) of characteristic zero, with nonzero horizontal increments on each row, distinct nonzero slopes, and preserving all genuine mixed \(3{:}3\) coincidences, has slopes \(r'_i=\lambda r_i\) for all \(i\), or \(r'_i=\lambda/r_i\) for all \(i\). Nevertheless, for every fixed \(m\) and large enough \(N\) the original configuration has a uniform law on at least \(N^2/2\) points on one physical row with \(E_m\le m!(N^2/2)^{-m}\).

## Construction

Set \(v_r=(1,r)\). Include the points \(U_r\) and \(U_r+v_r\) on every row. To certify any required \(n>0\) on a row, include \(U_r+k v_r\) for the successive binary prefixes \(k\) of \(n\), and their doubles when used by the ladder. A zero coefficient uses the base point on both sides. The equalities with parameters \(k+k=2k+0\) and \(2k+1=(2k+1)+0\) (the two terms on the left are parameters \(2k,1\)) are genuine mixed \(2{:}2\) words on one row, since both sides have slope product \(r^2\). Thus in any preserving realization the increment from 0 to \(n\) is \(n w_r\), where \(w_r\) is the new increment from 0 to 1. Every \(2{:}2\) condition is also enforced by padding to \(3{:}3\).

For every \(r=a/b\) in lowest terms, certify \(b\) on that row, \(|2b-a|\) on row 1 and \(|a-b|\) on row 2. Negatives reverse the orientation of a secant. The equality
\[
 b v_r=(2b-a)v_1+(a-b)v_2
\]
is an actual \(3{:}3\) coincidence: move the three signed secants to the two sides, and each side gets one point from each of the same three rows. There are \(O(N\log(2H))\) ladder positions per row at worst, where \(H\) is the height bound. The absolute implied constant is fixed, so the ladder uses at most \(N^2/2\) positions per row for sufficiently small \(c\) and sufficiently large \(N\).

Place \(1,2,4,8\) in that order as rows \(i=0,1,2,3\) and use \(U_i=T(i,i)\). Fill each row with the required number of distinct positions \(k=B_i+(N+1)^j\), using \(B_i\) beyond all marker positions, then choose \(T\) exceeding every coordinate width from all bases. Both global distinctness conditions hold since all increments in both coordinates are nonnegative and all slopes are positive. At the four base points, the two consecutive arithmetic triple relations are genuine joint \(2{:}2\) words: \(1\cdot4=2^2\) and \(2\cdot8=4^2\).

## Rigidity and the AC check

In a preserving realization \(w_1,w_2\) are independent by the distinct slopes condition and nonzero horizontal increments. There is a unique \(L\in\mathrm{GL}_2(K)\) with \(L v_1=w_1,L v_2=w_2\), and the certified relations give \(L v_r=w_r\) for all rows, with division by \(b\) valid in characteristic zero. In particular \(r'_i=F(r_i)\) for one Möbius map \(F\). The anchor words make \(F(1),F(2),F(4),F(8)\) a geometric progression with ratio \(s\ne 1\). The Möbius maps \(F(2z)\) and \(sF(z)\) agree at \(1,2,4\), hence agree everywhere. Under the conjugacy the fixed-point set of \(z\mapsto2z\) equals the inverse image of the fixed-point set of \(w\mapsto sw\). Both sets are \(\{0,\infty\}\), so \(F\) is a dilation or inversion followed by a dilation.

On the uniform law on the fillers of one selected row, the first-coordinate equality for two \(m\)-tuples forces the two multisets to agree by base-\((N+1)\) uniqueness whenever \(m<N+1\). This gives \(E_m\le m! M^{-m}\) with \(M\ge N^2/2\). The law is on actual labels with one fixed row.

## High rank and high marginal energy at the same time

For \(N=4\cdot2^d\), use all \(2^j\prod_{\ell=1}^{d}p_\ell^{e_\ell}\) with \(0\le j\le3\), \(e_\ell\in\{0,1\}\) and distinct odd primes \(p_\ell\) (for instance the first \(d\)). The height bound follows even just from Bertrand's postulate, which gives \(\log H=O(d^2)\); the multiplicative rank is \(d+1\). Every slope-law \(m\)-fold product is supported on at most \((3m+1)(m+1)^d\) elements, so its collision probability is at least the reciprocal. This exceeds \(N^{-2\rho m}\) for all sufficiently large fixed \(m\) and then all sufficiently large \(N\), since \(\log_2(m+1)<2\rho m\) eventually. Yet the joint energy is small as above. True order-three equalities are thus insufficient to force a nonconstant relative deformation even when the slope marginal by itself gives no applicable small-energy law. Nothing here rules out exploiting the strong joint energy hypothesis itself.
