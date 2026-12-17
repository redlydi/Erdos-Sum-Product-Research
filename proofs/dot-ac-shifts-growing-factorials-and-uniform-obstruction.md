# Shifts: growing factorial fibers and a two-marginal obstruction

Two separate facts about rational Shifts. The first is a positive criterion for rows of superpolynomial height. The second rules out a particular inverse based on the energies of the two uniform raw marginals; it is not a counterexample to (AC).

## 1. Growing factorials in a full row

Let \(M=bN^2\), and assume the raw first endpoints in one full row, after a common rational scaling, are
\[
 x_n=\prod_{j=0}^{D-1}(n+j),\qquad M\le n<2M,\quad n\in\mathbb Z,
\]
where \(D\) may grow with \(N\). For any fixed \(\epsilon>0\) assume \(1\le D\le N^{2-2\rho-2\epsilon}\). Then [rational Shifts (AC)](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/62c29f494c3316e99a437829571d654dd0055286/proofs/affine-collision-test.md) holds for each sufficiently large fixed \(m\), with arbitrary center factors and arbitrary nonzero shift. The factorial values are strictly distinct. The same proof works when the raw coordinate is any product of at most \(D\) monic integer linear factors in \(n\), positive and injective on the given interval, one of the factors being \(n\). Large offsets in the other factors are harmless.

Pick a fixed \(\delta<1\) close enough to one that \((B+2)(1-\delta)<\epsilon\), where \(b\le N^B\), and set \(P=M^\delta\). At least \((1-\delta-o(1))M\) of the integers \(n\in[M,2M)\) have a prime divisor \(p>P\). Here is an elementary logarithmic-mass proof. Counting \(p^j\)-divisibility on the interval shows that total log mass of prime factors at most \(P\) is at most
\[
 M\sum_{p\le P}\frac{\log p}{p-1}+O(P\log(2M))
     =\delta M\log M+o(M\log M).
\]
The usual estimate \(\sum_{p\le P}\log p/(p-1)=\log P+O(1)\) follows by expanding \(\log(\lfloor P\rfloor!)\) against the von Mangoldt function, bounding the floor errors by Chebyshev's bound \(\sum_{n\le P}\Lambda(n)=O(P)\) (dyadically from central binomial coefficients), and noting that higher prime-power tails cost \(O(1)\). Each integer contributes log mass at most \(\log(2M)\), whereas total log mass is at least \(M\log M\). This proves the claimed positive fraction.

On the corresponding physical edge, mark such a prime divisor of \(n\); it divides \(x_n\). Its occurrence on the raw first side is at most \(D(1+M/P)\), since each of the \(D\) translated factors gives at most \(1+M/p\) indices. This is \(O(N^{2-2\rho-\epsilon})\) by the choice of \(\delta\). The [raw-witness twisted trace](dot-ac-shifts-twisted-center-trace.md#4-rare-witnesses-on-the-raw-endpoints) supplies one iid law with joint collision probability \(O_m(b[ D(1+M/P)\log^4(2M)/N^2]^m)\), strictly below \(N^{-2\rho m}\) for fixed \(m>B/\epsilon\) and large \(N\). No many-coordinate height bound on the factorials is used: already \(\log x_n\ge D\log M\) can be superlogarithmic. If only a fixed-degree polynomial of polynomial height is under consideration, the older raw-height criterion already covers it.

## 2. Both uniform marginals can be slow while one joint law is fast

Use \(b=1\), coverage factor 1, and a base row at shift 1 with \(N^2\) physical edges. Divide these edges into two blocks of sizes as equal as possible, and use distinct binary words of length \(d=\lceil\log_2(N^2)\rceil\) in each block. In block A let the raw first endpoint for word \(\omega\) be
\[
 x_\omega=A_0\prod_{i=0}^{d-1}a_i^{\omega_i},\qquad y_\omega=x_\omega+1.
\]
Use one fresh odd prime \(p_\omega\) per A word with \(p_\omega-1>2^d\), and a primitive root \(g\) modulo that prime. Prescribe \(a_i\equiv g^{2^i}\), \(A_0\equiv -g^{-\sum_i2^i\omega_i}\pmod{p_\omega}\). Then \(p_\omega\) divides \(y_\omega\) and no other A right endpoint. At further distinct axis primes prescribe \(a_i\) to have valuation one at its own prime and zero at other axis primes, and \(A_0\) valuation zero there. This makes the first-side valuations of block A an affine copy of the binary cube.

In block B instead let \(y_\omega=B_0\prod b_i^{\omega_i}\), \(x_\omega=y_\omega-1\). With fresh primes \(q_\omega\) and the analogous prescription \(B_0\equiv g^{-\sum_i2^i\omega_i}\), \(b_i\equiv g^{2^i}\pmod{q_\omega}\), only the chosen B word has \(q_\omega\mid x_\omega\). Its own axis primes make its right-side valuations a binary cube. At every \(q_\omega\) require all A first endpoints to be \(1\bmod q_\omega\), by taking the offset and generators equal to 1 there. At every \(p_\omega\) similarly require all B right endpoints to be \(1\bmod p_\omega\). All prescriptions, including exact axis valuations modulo the squares, are compatible by CRT. Choose A first endpoints even and B right endpoints odd, with both blocks positive and the B block lying above the A block by increasing its offset through the allowed congruence class. Each coordinate is distinct within each block by the axis primes and hence across the two blocks; parity separates all first endpoints from all second endpoints.

Every base edge now has a globally private **tagged** prime on its joint label (either left or right). Hence any joint product collision within this row gives equal edge multiplicities by valuation, and the uniform joint law has \(E_m\le m!N^{-2m}\). On the other hand, under the uniform full-row law the first marginal has energy at least \(c^{2m}(m+1)^{-d}\) since one block of mass at least \(c>0\) is a multiplicative cube; the same holds for the second marginal using the other block. For all sufficiently large fixed \(m\), both lower bounds exceed \(N^{-2\rho m}\) as \(N\) grows. The two slow marginal laws here are the marginals of the **same uniform** row law. In fact this persists for every law on the base row with max atom \(C_0/N^2\) for any fixed \(1\le C_0<2\): each block has mass bounded below, and the same product-support lower bounds apply to its conditional marginal. The joint energy of any such law is at most \(m! (C_0/N^2)^m\), by the multiset collision condition and \(\sum_e\mu(e)^2\le C_0/N^2\).

Nor is either raw side forced to have a large low-rank piece on this row. An affine valuation subspace of rank \(r\) on the first side meets the A cube in at most \(2^r\) points by projection onto \(r\) coordinates, and meets the B private-prime block in at most \(r+1\) since those vectors are linearly independent on their dedicated coordinates. The second side has the same bound \(2^r+r+1\) by reversing the blocks. Finally multiply the base row by sufficiently spaced powers of a new odd prime to make \(N\) distinct shifts and pairwise disjoint raw endpoints globally. Uniform over the full input, the same marginal lower bounds lose at most a factor \(m(N-1)+1\) in their denominators to record the sum of row indices; they are still too high at large fixed moments. Joint (AC) is already certified by a law supported on one row.

This construction does not say both marginals have high energy for **every** law. Conditioning on a suitable block makes one marginal fast. It rules out deducing a strong low-rank inverse merely from slow simultaneous **uniform** marginal energies.
