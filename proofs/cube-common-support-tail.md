# Common support of a multiplicative cube is visible in sums

**PROVEN.** A signed sum of two independent uniform words in a binary cube with pairwise coprime generators determines their common support up to \(O((\log r)^2)\) conditional bits. This is uniform in generator heights, and remains \(o(r)\) on arbitrary subcubes or subsets of density \(2^{-o(r)}\). It does not resolve primitive collisions or give a uniform exponent-two bound for these cubes.

Let \(1<g_1<\cdots<g_r\) be pairwise coprime, \(A=\{\prod_i g_i^{\epsilon_i}\}\), and \(S=X\pm Y\). Put \(C=\operatorname{supp}(X)\cap\operatorname{supp}(Y)\) and \(J(S)=\{i:g_i\mid S\}\), including every \(i\) if \(S=0\). Then \(C\subseteq J(S)\). If exactly one operand contains \(g_i\), the other is a unit modulo \(g_i\), so any false marker \(i\in J(S)\setminus C\) is omitted by both operands. We prove that for absolute constants,
\[
 \Pr(|J(S)\setminus C|\ge t)\le r^{C_0}\exp(-c_0 t)
 \qquad(0\le t\le r).
\]
Constants may be enlarged to cover bounded \(t,r\).

## Disjoint data blocks and downward deletion

For \(t\) above a sufficiently large absolute constant, omit the first \(\lfloor t/10\rfloor\) ranks and divide the rest into consecutive geometric bins, multiplying each rank boundary by \(5/4\) and rounding up (truncate the last bin). Treat the first bin only as a data bin, not as a probe. Every subsequent probe bin of size \(u\) has an immediately lower data bin of size \(d\gg t\), with \(u\le1.35d\) once the initial constant is large. There are \(O(\log r)\) bins. The total ranks omitted as probes are at most \(t/4\). Use one of the two parities of probe bins, so their respective data bins are disjoint from one another and from all selected probes.

If at least \(t\) false markers occur, one parity contains \(\gg t\) such markers. In each bin of that parity retain an arbitrary subset \(T_j\) of its markers of size \(k_j\), capping it at \(\lfloor0.03d_j\rfloor\); the retained total is still \(\gg t\) because a probe bin has at most \(1.35d_j\) ranks and every \(d_j\gg t\). Put \(D=\prod_j\prod_{i\in T_j}g_i\). Outside a bad event of probability \(O(\log r)e^{-ct}\), each full data bin of \(X\) has at least \(0.4d_j\) selected bits, by binomial concentration. This bad event is determined using the original bits in the bins without choosing any marked subsets, so it is paid only once.

Fix the sets \(T_j\), require \(X,Y\) to omit all of them (probability \(4^{-\sum k_j}\)), then fix \(Y\) and all bits of \(X\) outside the relevant data bins. The data bits of \(X\) are independent and fair. The condition \(D\mid X\pm Y\) places the product of the chosen data subproducts in a single residue class modulo \(D\), since all fixed factors are units modulo \(D\).

For every tuple of data words in this residue class and satisfying the weight lower bounds, make all its *deletion tuples* by deleting exactly \(k_j\) selected bits from data block \(j\). There are at least \(\prod_j\binom{\lfloor0.4d_j\rfloor}{k_j}\) such tuples per word. Two different words in that residue class cannot share one deletion tuple. Indeed cancel the common deletion-result subproduct modulo \(D\), a unit. Each remaining product consists of exactly \(k_j\) factors from data block \(j\), each strictly smaller than any of its \(k_j\) marked probe factors. Hence each remaining product is \(<D\) when some \(k_j\ne0\), so congruence implies integer equality, which by pairwise coprimality forces the original words equal. The deletion universe has at most \(2^{\sum d_j}\) tuples. Thus the conditional probability of the required residue and weight conditions is at most \(\prod_j\binom{\lfloor0.4d_j\rfloor}{k_j}^{-1}\), without conditioning on a weight layer.

For a prescribed count vector \((k_j)\), union over the marked subsets. Each block contributes at most \(4^{-k_j}\binom{u_j}{k_j}/\binom{\lfloor0.4d_j\rfloor}{k_j}\le \rho^{k_j}\), with an absolute \(\rho<1\), by \(u_j/d_j\le1.35\), \(k_j/d_j\le.03\), and sufficiently large \(d_j\). Sum over count vectors with total at least \(ct\) by using half the exponential decay for that total and geometric series for each of the \(O(\log r)\) bins. Add both parities and the initial bad event. This proves the claimed tail.

## Consequence for primitive sums

For uniform \(X,Y\) in any subset \(B\subseteq A\) of density \(\gamma\), the tail increases by at most \(\gamma^{-2}\) by conditioning. Hence the mean number of false markers is \(O(\log r+\log(1/\gamma))\). Since \(C=J(S)\setminus(J(S)\setminus C)\), the entropy of false positives bounds \(H(C\mid S)\) by subadditivity and binary entropy concavity. This is \(O((\log r)^2)\) in the full cube and \(o(r)\) whenever \(\gamma=2^{-o(r)}\).

For example if such a near-full subset had \(|B\pm B|\le |B|^{2-\delta}\), counting on the good pairs with at most \(\alpha r\) false markers, for a sufficiently small fixed \(\alpha(\delta)\), would force almost every pair to have \(2^{\Omega_\delta(r)}\) alternatives with **exactly the same common support and sum**. Indeed each sum has at most \(\sum_{j\le\alpha r}\binom rj=2^{h_2(\alpha)r+o(r)}\) candidate common supports, and the good pair mass is \(1-e^{-\Omega_\delta(r)}\). Dividing out the common subproduct reduces these popular fibers to primitive representations. What remains is to exclude such primitive popularity; recovering the common support alone is not enough.
