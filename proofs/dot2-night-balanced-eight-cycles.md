# Nearly full true-pair trades and the first balanced cycle

**PROVEN.** Under simultaneous deficits \(|A+A|,|AA|\le n^{2-\delta}\), \(0<\delta<1\) fixed, there is a rational signed trade on \(1-O(n^{-\delta/4})\) of all unordered distinct actual pairs, balancing both public marginals and almost n moments at every actual operand. The primitive balanced-cycle obstruction is sharp: 4- and 6-cycles never balance the operand marginal on their own, but a real integer 8-cycle does. These constraints do not yet contradict the deficits.

## Near-full support and high oscillation at every participating operand

List \(A=\{x_1<\cdots<x_n\}\) and put \(\beta_i=\prod_{j\ne i}(x_i-x_j)^{-1}\). For simplicity use the supports of unordered off-diagonal pairs in all tests. Fix \(D=\lfloor n^{\delta/2}\rfloor\) and on each sum and product fibre impose all D moments \(0\le j<D\) in its natural opposite-coordinate order or in any preselected distinct rational test order. One may also impose that many linear tests on each operand fibre in any preselected order. Their combined rank is at most \(D(|A+A|+|AA|+n)\). In addition permit any other linear rational tests of rank \(O(n^{2-\delta/2})\); e.g. the oriented valuation tests of degree \(\lfloor(\delta/2)\log_2 n\rfloor\) have that rank by the [true-pair Hilbert bound](dot2-night-true-pair-hilbert-trades.md). Let \(R=O(n^{2-\delta/2})\) be the total test rank.

Take minimal \(t\) with \(t(t+1)/2>R+n\), so \(t=O(n^{1-\delta/4})<n\) for large n. Symmetric rational polynomials \(F(X,Y)\) of separate degree \(<t\) form a vector space of dimension \(t(t+1)/2\). Choose a nonzero such F with \(F(x_i,x_i)=0\) and passing all R tests on \(w_{ij}=\beta_i\beta_jF(x_i,x_j)\), \(i<j\). This kernel is positive-dimensional. Evaluation on the full \(n\times n\) grid is injective by successive root counts, so the off-diagonal weighting is not identically zero. There are at most \(t-1\) completely zero rows (use any nonzero coefficient polynomial in X of \(F(X,Y)\)), and each other row has at most \(t-1\) zero entries. Thus the trade is supported on at least \([n^2-2n(t-1)]/2\) real unordered off-diagonal pairs. The zero sum marginal gives total mass zero, so the positive and negative parts can be separately normalized to probability laws with equal tested statistics.

Extend \(w_{ij}\) symmetrically and let \(w_{ii}=0\). For any polynomial \(H\) of degree \(\le n-2\), Lagrange interpolation gives \(\sum_j\beta_jH(x_j)=0\) from its \(x^{n-1}\) coefficient. Consequently each actual operand row satisfies \(\sum_j w_{ij}x_j^\ell=0\) for \(0\le\ell\le n-t-1\), without paying test rank. Every nonzero row therefore has at least \(n-t\) changes of sign in numerical operand order: fewer would allow a polynomial of degree at most \(n-t-1\) with simple roots in the separating gaps, matching the signs and violating orthogonality. The same argument for the D local tests enforces at least D sign changes in each nonzero public fibre in its chosen order.

At the same time \((-1)^{i+j}w_{ij}\) has the sign of \(F(x_i,x_j)\). The symmetric polynomial is \(Q(s,p)\), \(s=x+y,p=xy\), of ordinary total degree \(\le t-1\): a symmetrized monomial with exponents \(i\ge j\) is \(p^j(x^{i-j}+y^{i-j})\), with power sums obtained by the two-variable Newton recurrence. Thus these parity-corrected signs have at most \(t-1\) changes on each participating *numerically ordered* public fibre in the other label. This is a joint weighted constraint, not a contradiction.

Also \(\sum_{s,p}w(s,p)s^j p^r=0\) whenever \(r+\lfloor j/2\rfloor\le n-t-1\): expanding \((x+y)^j(xy)^r\), each monomial has at least one exponent in the automatic range and the other operand is then summed. For \(r\le n-t-1\), any nonzero ledger \(L_r(s)=\sum_p w(s,p)p^r\) changes sign at least \(2(n-t-r)\) times in the actual sum order. At least one such r with \(1\le r\le\lfloor n/2\rfloor-1\) gives a nonzero ledger at large n: some participating sum fibre consists of at most \(\lfloor n/2\rfloor\) disjoint unordered pairs and has distinct product values, so their weights cannot annihilate the full Vandermonde list. This yields at least \(n-O(t)\) alternations across the true public sums.

## Primitive cycles and a cumulative positivity test

For any trade \(w\) balancing the sum, product and combined operand marginals, define \(d_s=\sum_p w(s,p)p\). Then \(\sum_s s^j d_s=0\) for \(j=0,1,2\): use the product marginal for \(j=0\), and the identities \(x^3+y^3=s^3-3sp\) and \(x^4+y^4=s^4-4s^2p+2p^2\) for the other two. If the sole support is a simple alternating public \(2k\)-cycle, conservation forces opposite equal absolute weights at each public vertex. Each participating \(d_s\ne0\) because its two product values differ. Quadratic orthogonality forces at least three sign changes; this excludes primitive \(C_4,C_6\), and forces alternation in sorted sum order for \(C_8\). It does not exclude graph cycles that fail the operand balance, nor constituent cycles of a balanced multicycle.

The threshold is exact on positive integers. Positive pairs \((6,7),(3,12),(4,14),(8,9)\) and negative pairs \((4,9),(7,8),(6,12),(3,14)\) have the same termwise sums \(13,15,18,17\), positive products \(42,36,56,72\), negative products \(36,56,72,42\), and the same combined operand multiset. The product cyclic permutation produces a simple \(C_8\). More generally use generic positive integers \(r,u,v\) in the pairs
\[
 ((ru,u+v),(u,(r+1)v),(v,r(u+v)),(rv,(r+1)u))
\]
versus
\[
 ((v,(r+1)u),(u+v,rv),(ru,(r+1)v),(u,r(u+v))).
\]
The termwise sums and cyclic products match by distributivity.

Finally \(W(U,V)=\sum_{s\le U,p\le V}w(s,p)\) has compact support by the two zero public marginals. For every \(c>0\),
\[
 \iint\frac{W(U,V)}{(V+cU+c^2)^2}\,dU\,dV=0 .
\]
Indeed \(\log(p+cs+c^2)=\log(x+c)+\log(y+c)\) pairs to zero with w by the operand marginal; integrate by parts twice on a positive rectangle containing the support and use the mixed derivative \(-c/(V+cU+c^2)^2\). Hence W cannot be of one sign for a nonzero trade (a step function zero away from boundaries has all jumps zero). The identities \(\int W=\int UW=0\) also follow by integrating against the mixed derivatives associated to \(sp,s^2p\); the signs cannot be separated by one vertical threshold.


## An 8-cycle's ordered sum differences determine the cycle

In a balanced simple \(C_8\) orient the cyclic labels so that at sum \(s_i\) the positive product is \(p_i\) and the negative is \(p_{i+1}\) (indices mod 4). Fix the three ordered numerical sum differences \(s_i-s_4\), \(1\le i\le3\), writing \(s_i=u_i+h\) with \(u_4=0\). There is at most one full solution for these specified differences and orientation. Set \(e_i=\prod_{j\ne i}(u_i-u_j)^{-1}\), and fix any cyclic potential \(E_i-E_{i+1}=e_i\) (exists since \(\sum_i e_i=0\)). The quadratic conservation test above forces \(p_i-p_{i+1}=C e_i\) and hence \(p_i=B+CE_i\), with \(C\ne0\). Use \(\Delta f_i=f_i-f_{i+1}\). Barycentric identities give \(\sum_i u_i^j\Delta p_i=0\) for \(j<3\) and \(C\) for \(j=3\). Operand balance applies to each power sum \(x^\ell+y^\ell\):
- At \(\ell=5\), \(\sum s^3\Delta p=\sum s\Delta(p^2)\), so \(C=C^2\sum u_i\Delta(E_i^2)\), independent of B,h, determining C or ruling out the data.
- At \(\ell=6\), \(-6\sum s^4\Delta p+9\sum s^2\Delta(p^2)=0\), independent of B because \(\sum s^2\Delta p=0\). Its coefficient of h is \(-24C+18C=-6C\), with no higher h terms by the same identities and telescoping. Thus h is determined.
- At \(\ell=7\), \(-\sum s^5\Delta p+2\sum s^3\Delta(p^2)-\sum s\Delta(p^3)=0\). Its B-squared term vanishes and its B coefficient is \(4C-3C=C\); thus B is determined.
The operand pairs are the unordered roots of \(z^2-s_i z+p_i\) and their corresponding shifted product equations at each sum. Solutions need not exist for a given input; these calculations supply uniqueness only.


In fact this yields a classification: all genuine positive simple balanced 8-cycles have exactly the displayed distributivity form, after choosing the orientation and labeling above. Put \(X=s_3-s_2\), \(Y=s_4-s_1\), \(z=s_4-s_3\) and \(r=(s_1-s_2)/z\). Since the sums are distinct, z and r are nonzero. If \(r=1\), reflection gives \(s_1+s_3=s_2+s_4\), \(e_3=-e_1,e_4=-e_2\); choose the additive centering \(E_3=-E_1,E_4=-E_2\). Then \(\Delta E_i^2\) is alternating \(L,-L,L,-L\), so \(\sum u_i\Delta E_i^2=0\), impossible by the fifth power identity. Thus set \(u=X/(r-1)\) and \(v=Y/(r-1)\); \(u-v=z\). The signed rational distributivity formulas above have candidate sums \(((r+1)u+v,u+(r+1)v,ru+(r+1)v,(r+1)u+rv)\) giving precisely the pinned differences. Their first product difference is \(u(ru-v)\ne0\) since \(u\ne0\), \(ru-v=s_4-s_2\ne0\). The uniqueness argument works on this candidate without imposing positivity or pairwise distinct product values, since it only needs the four distinct sums and nonzero C. All corresponding numerical sums, products and unordered pairs therefore agree with the original. Since \(u,v,ru\) occur as operands in the genuine cycle, all of \(r,u,v\) are positive. Conversely the grid gives a simple balanced cycle whenever the four sums and products are respectively distinct and its unordered pairs have distinct endpoints. In particular three actual anchors \(u,v,ru\) determine a labeled cycle, giving at most \(O(n^3)\) such cycles on A, not a bound for general balanced trades.


The auditor sharpened this to \(O(n^{8/3})\) by [Szemerédi–Trotter](https://trotter.math.gatech.edu/papers/38.pdf). A labeled grid yields an incidence of point \((ru,(r+1)v)\in A^2\) on the line \(-X/u+Y/v=1\) specified by \(u,v\in A\). All lines for different ordered pairs are distinct, and the incidence recovers the grid. Apply ST to at most \(n^2\) points and lines.

## Sum-free thinning excludes C8 but not C10, even in narrow congruence bands

A positive integer set has a sum-free subset of size at least \(n/3\), by taking the elements with \(\{\theta x\}\in(1/3,2/3)\) for uniform \(\theta\), and choosing a successful theta by averaging. Both hypothesized deficits pass to a constant-density subset up to constants. The classification excludes all primitive balanced \(C_8\) in such a subset because they require \(u,v,u+v\). A \(C_{10}\) can occur, even with all ten operands distinct and sum-free:
\[
 (102,120),(112,121),(110,132),(88,153),(80,154)
\quad\text{vs}\quad
 (80,153),(88,154),(120,121),(102,132),(110,112).
\]
Products agree termwise: \(12240,13552,14520,13464,12320\). The negative sums are the cyclic rotation of the positive sums \(222,233,242,241,234\), so this is a single simple \(C_{10}\). Both signs use precisely the same ten operands in \([80,154]\). Thus length 10 is the sharp smallest possible balanced primitive cycle length in a sum-free set.

A two-parameter rational family gives narrow-band versions. Use positive pairs \((a,b),(c,d),(1,f),(g,h),(i,j)\) and negative pairs \((i,h),(g,j),(b,d),(a,f),(1,c)\), with independent rational \(i,d>0\), \(di\ne1\), and
\[
 a=1+i-di,\quad b=di(i-1)/(di-1),\quad j=1+d(b-i),\quad
 c=ij,\quad g=di,\quad f=bd,\quad h=ab/i.
\]
Products agree termwise by direct substitution (for the first through fifth respectively \(ab=ih\), \(cd=gj\), \(f=bd\), \(gh=af\), \(ij=c\)). Negative sums rotate positive ones by the identities \(h=d+i(j-1)\) and \(b(di-1)=di(i-1)\), plus the defining equations. Along \(i=1+x,\ d=1+x^2\), the ten rational functions extend across \(x=0\) with value 1 (cancel x in the formula for b). At \(x=1/2\), multiplying by 56 gives \((a,b,c,d,1,f,g,h,i,j)=(35,60,39,70,56,75,105,25,84,26)\), with distinct operands, sums and products. Thus finitely many nonzero x are forbidden by coincidences and denominators. Arbitrarily small positive rational x give a whole cycle in any prescribed relative interval of width \(1+\epsilon\) after clearing denominators. For any positive integer modulus M take \(x=M/q\), \(q\equiv1\bmod M\) tending to infinity. After cancellation the ten rational functions have denominators units modulo M and reduce to 1 there. A common positive denominator multiple \(L\equiv1\bmod M\) exists and yields integer operands all in the single class \(1\bmod M\). This is an obstruction to solving the full direct argument merely by ruling out all short true trades on a sum-free narrow interval.

Local Lean 4.19 verification: [cycle certificate](../formal/Dot2NightCycleChecks.lean) checks the finite example and Newton identities. The general classification is an independently audited paper proof, not a Lean theorem.
