# Joint rare witnesses, raw-height Shifts, and modular Slopes splits

These are sufficient conditions for the rational [collision test](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/62c29f494c3316e99a437829571d654dd0055286/proofs/affine-collision-test.md), \(\rho=1/300000\). The conditions support arbitrarily large fixed moments, but need not hold on every input.

## 1. Rare joint witnesses with a weighted law

Write the label group additively. Let \(\mu\) be any law on a finite selected set \(S\) of labels. Assume that for each label \(a\) in its support there is a homomorphism \(\phi_a\) to an abelian group and a baseline \(z_a\) such that \(\phi_a(a)\ne z_a\) and
\[
 \mu\{b:\phi_a(b)\ne z_a\}\le\delta .
\]
Then there is one law \(\nu\) on the support of \(\mu\) such that
\[
 E_m(\nu)\le (2m)^{2m}(6\delta)^m,\qquad m\ge1.
\]
The same \(\nu\) works at every moment.

**Proof.** Put a directed edge \(a\to b\) whenever \(\phi_a(b)\ne z_a\), including loops. Every outgoing neighborhood has \(\mu\)-mass at most \(\delta\). Averaging over \(\mu\times\mu\) and applying Markov, remove labels whose incoming neighborhood has \(\mu\)-mass larger than \(2\delta\). The remaining set \(S'\) has mass at least \(1/2\). For \(\nu=\mu\mid S'\) each undirected neighborhood (union of both directions) now has mass at most \(6\delta\).

For a balanced collision on \(2m\) slots, apply the homomorphism of the label in any one slot and subtract the baseline from every slot. If all other slots had value zero, the lone nonzero signed term would contradict the balanced equality. Thus each slot can point to another slot whose label lies in its outgoing neighborhood. There are at most \((2m)^{2m}\) ways to choose the slot map; the undirected graph of a slot map has at most \(m\) components since none is a singleton. For any one map retain only the constraints along the edges of a spanning forest. Under independent draws, root slots are unrestricted and each subsequent slot contributes probability at most \(6\delta\) conditional on its parent's value. There are at least \(m\) nonroot slots. This proves the claim for \(6\delta\le1\); otherwise the claimed bound is trivial. \(\square\)

In particular, for \(M\) distinct labels and at most \(D\) exceptions per witness, \(M/D\ge N^{2\rho+\epsilon}\) suffices for every fixed \(m\) and large \(N\). Conversely, if (AC) fails at \(m\), in **every** subset of labels at most \(6(2m)^2 D N^{2\rho}\) labels can admit a witness with at most \(D\) exceptions measured in that subset. Indeed restrict the uniform law to only such labels: their witness exceptions remain at most \(D\) after restriction, and compare the bound to the failure threshold.

For Shifts the homomorphisms may use differences of the two normalized endpoint valuations (or their reductions modulo a fixed integer); they need not be visible on one marginal. This lets shared dense coordinates cancel before checking rarity.

**Rational illustration of joint cancellation.** At one shift use \(b=1\), \(M=N^2\) distinct odd primes \(p_i\), and \(h=\prod_i p_i^K\) with \(K\ge2\). For edge \(i\), choose \(x_i\) by CRT to have \(v_{p_j}(x_i)=a_{ij}\), where \(1\le a_{ij}<K\) is arbitrary for every \(j\ne i\). At \(p_i\) impose \(x_i\equiv -h+p_i^{K+1}\pmod{p_i^{K+2}}\). Then \(v_{p_i}(x_i)=K,\ v_{p_i}(x_i+h)=K+1\), and the valuations at \(p_j\), \(j\ne i\), agree on both endpoints. Choose large positive representatives sequentially so all endpoints are distinct, then add the remaining shift rows with fresh endpoints. On the chosen row each witness \(v_{p_i}(y)-v_{p_i}(x)\) is nonzero only on edge \(i\), although both endpoint arrays use all \(M\) designated primes. This is a joint witness in these coordinates, not a claim that no other marginal basis works.

## 2. Bounded height on one raw side, without assumptions on center heights

Fix \(K,\beta>0\). Suppose a nonempty collection of rows of Shifts has at least \(bN^\beta\) edges each on which the **raw** left endpoint is \(\lambda_h n\), with one positive rational \(\lambda_h\) for the row and a positive integer \(n\le N^K\). The right endpoints, the scales \(\lambda_h\), and all center factors can have unrestricted height. Then any one law choosing among those rows with fixed weights and uniformly among its selected edges has
\[
 E_m\le N^{-\beta m+o(1)}
\]
for fixed \(m,K\). The right-sided version follows by reversing the roles of the endpoints. Thus \(\beta>2\rho\) is sufficient.

Condition on both ordered shift lists and the full first list of edges. For each of at most \(b^m\) choices of the second list's left center indices, equality in the normalized left product fixes the product of its \(m\) positive integers \(n\); the known row scales divide out. If that product is a possible integer \(P\le N^{Km}\), it has \(N^{o(1)}\) ordered factorizations with \(m\) factors, uniformly in \(P\). For completeness, the count is \(\prod_{p^e\parallel P}\binom{e+m-1}{m-1}\): for large primes bound the factor by \(m^e\le p^{\epsilon e}\), while finitely many remaining primes contribute a fixed power of \(\log(2P)\). Letting \(\epsilon>0\) be arbitrary gives the estimate. Each ordered factorization determines at most one edge in each prescribed row by global distinctness of the raw endpoints. The total number of candidate second lists is therefore at most \(b^m N^{o(1)}\) out of at least \((bN^\beta)^m\) equally likely lists. This keeps the original fixed covering indices and does not assume the normalized endpoint height is bounded.

## 3. Slopes: modular splitting when quotient sums have small ambiguity

Let the additive frequency group of a finite Fourier sum be \(G\). Choose a finite group quotient and decompose \(f=\sum_a f_a\) by occupied frequency residues. Suppose every residue that is an \(m\)-term residue sum has at most \(\Delta\) multiset representations using the occupied residues. Then
\[
 \|f\|_{2m}^2\le(\Delta m!)^{1/m}\sum_a\|f_a\|_{2m}^2 .
\]
Expand \(f^m=\sum_{\mathbf k}\binom m{\mathbf k}\prod_a f_a^{k_a}\) over multiplicity vectors. Terms from different residue sums have disjoint Fourier supports. Within each residue sum, Cauchy–Schwarz bounds the squared \(L^2\) norm of their sum by \(\Delta\) times the sum of squared norms. Hölder gives \(\|\prod_a f_a^{k_a}\|_2^2\le\prod_a\|f_a\|_{2m}^{2k_a}\); use \(\binom m{\mathbf k}^2\le m!\binom m{\mathbf k}\) and sum. In particular a quotient with unique \(m\)-sums up to permutation gives split factor \((m!)^{1/m}\). This modular split can be combined with the prime and magnitude splits, using the product of split factors down each path in the weighted-tree argument. There is no general guarantee of enough quotient separation.

**Boundary.** The rare-witness criterion leaves configurations whose every substantial subset has mostly labels robust to all rare linear or modular witnesses. The raw-height test does not treat arbitrary heights, even after row scaling. The modular norm bound does not imply a strong enough quotient tree exists. None of these results proves or refutes unrestricted (AC).
