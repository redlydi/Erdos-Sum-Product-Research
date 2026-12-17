# Matched local shadows with opposite global growth

**PROVEN.** A finite CRT transcript can retain all inputs, but lose a linear amount of entropy from *both* projected outputs. The same complete local data can arise from either of two opposite global growth regimes. This is an obstruction to a prescribed-local-data argument, not a counterexample to the conjecture.

Fix \(r\) distinct primes \(p_i\), powers \(b_i\ge2\), and any additional modulus \(Q\) coprime to all \(p_i\). Put \(D=Q\prod_i p_i^{b_i}\). There are sets \(A,B\), each labeled bijectively by \(\epsilon\in\{0,1\}^r\), such that the two elements with label \(\epsilon\) agree modulo \(D\): they are \(1\bmod Q\), and are \(p_i\bmod p_i^{b_i}\) if \(\epsilon_i=1\), \(1\bmod p_i^{b_i}\) otherwise. With \(n=2^r\) their global sizes satisfy
\[
 |A+A|=|BB|=3^r,\qquad |AA|=|B+B|=\binom{n+1}{2}.
\]

For \(A\), choose \(t_i>2\sum_{j<i}t_j\) with residue \(p_i-1\bmod p_i^{b_i}\), and residue zero at all other prescribed moduli. Take \(a_\epsilon=M+\sum_i\epsilon_i t_i\), where \(M\equiv1\bmod D\), \(M>(\sum t_i)^2\). Sum digit patterns in \(\{0,1,2\}^r\) are distinct by the size separation. Write \(W=\sum t_i\). An equal product gives \(M(x+y-u-v)=uv-xy\) for offsets in \([0,W]\). The right side has magnitude at most \(W^2<M\), so offset sums and products agree, determining the unordered offset pairs.

For \(B\), choose pairwise coprime \(g_i>2\prod_{j<i}g_j\) with residue \(p_i\bmod p_i^{b_i}\) and residue one at all other prescribed moduli. This is possible by CRT: additionally take residue one modulo the least common multiple of the prime-to-\(D\) parts of earlier generators. Each earlier anchor prime is already avoided at the prescribed residues. Put \(b_\epsilon=\prod_i g_i^{\epsilon_i}\). Unique factorization gives \(3^r\) products. For pair sums, write \(g_i C+E\) at the highest generator, where \(C\) is the sum of earlier subproducts from terms containing \(g_i\), and \(E\) the sum from terms not containing it. Both lie in \([0,g_i)\), so quotient and remainder determine them. If both positive they determine the two summands; if one zero the other is a sum of two earlier subproducts and induction applies.

The complete labeled congruence data of each input, each sum and each product modulo \(D\) therefore agree. At each anchor the three sum residues \(2,1+p_i,2p_i\) are distinct, as are the three product residues \(1,p_i,p_i^2\); the outputs have the shadow of a coordinatewise sum of iid fair bits, so both local marginal entropies equal \(3r/2\). Selected valuations alone likewise recover the input label and only the coordinatewise sums on the product, leaving \(r/2\) conditional bits. This does not exclude moduli adapted using full data or an argument using both global cardinality hypotheses. Exact finite checks of the four counts and matched residues include all labeled pairs at ranks one through five.


## A product deficit alone does not permit near-full low-rank extraction

For any prescribed \(0<\delta<1\), choose a fixed integer \(L\ge2\) with \(\Delta=2-\log_L(2L-1)>\delta\), and set \(\alpha=\Delta/\delta-1>0\). Let \(r\to\infty\), \(m=\lfloor L^{\alpha r}\rfloor\), and form
\[
 A=\{q_j\prod_{i=1}^{r}p_i^{e_i}:1\le j\le m,\ 0\le e_i<L\}
\]
with disjoint distinct primes \(p_i,q_j\). Then \(n=mL^r\) and \(|AA|=\binom{m+1}{2}(2L-1)^r=n^{2-\delta+o(1)}\). If the \(q_j\) increase by factors greater than twice the largest element of \(\prod_i p_i^{[0,L)}\), every cross-layer sum determines the larger layer by size and the smaller summand by its residue modulo that layer's prime. Thus \(|A+A|\ge(1-1/m)n^2/2\): the product assumption is the only one of the two deficits present.

A multiplicative coset of rank \(t\) projects on the \(q_j\)-coordinates to an affine space of dimension at most \(t\). This meets the affinely independent unit vectors in at most \(t+1\) places, so such a coset covers at most \((t+1)L^r\) points. Covering a near-full subset of size \(n^{1-o(1)}\) by \(n^{o(1)}\) such cosets needs \(t\ge m n^{-o(1)}\), polynomial in \(n\), not sublogarithmic.

Nor does any such near-full subset admit few fixed-order prediction mistakes, even with its layer label revealed. Write \(E\) for the \(r\) grid exponents and \(J\) for the layer of its uniform element. Then \(H(E\mid J)\ge r\log_2 L-o(r)\). In any order, the sum of the mean conditional relative entropies of the next digit relative to the uniform \(L\)-digit law is \(r\log_2 L-H(E\mid J)=o(r)\). Pinsker and Cauchy–Schwarz show the sum of the mean deviations in total variation is \(o(r)\). Thus every order and every mode predictor have expected number of errors at least \(r(1-1/L)-o(r)=\Omega(\log n)\). Extra conditioning on earlier layer-prime coordinates is already available through \(J\). This rules out a product-only structural shortcut, without assuming that any restriction leaves both operations small.
