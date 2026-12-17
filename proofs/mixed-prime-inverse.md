# A joint inverse theorem for any fixed set of prime valuations

**PROVEN.** Under a small signed sumset, the entropy cost for a block of \(r\) prime valuations can be reduced from \(O_\delta(r\log\log n)\) to \(O_\delta(r\log(2+\log n/r))\). In particular the Erdős–Szemerédi exponent holds under the weaker average condition \(\mathbb E\omega(Y)=o(\log n)\), without bounds on primes, exponents, or rank. This is not a proof for arbitrary sets.

Write \(N=\log_2 n\), with \(X,Y\) independent uniform on \(A\subset\mathbb Q_{>0}\), \(Z=XY\). For any fixed finite set \(P\) of \(r\ge1\) primes, assume \(\min(|A+A|,|A-A|)\le n^{2-\delta}\), \(0<\delta<1\). Then
\[
 H((v_p(Y))_{p\in P}\mid Z)\ll_\delta r\log_2(2+N/r).
 \tag{1}
\]
We can take \(r\le N\) since the entropy is at most \(N\). Clear a common denominator; subtract its known valuations at the end. Use the same signed operation throughout.

## Mixed-modulus prefixes and useful segments

At a node uniform on a nonempty graph \(K\subseteq A^2\), let \(U\) denote the first marginal. We will work at nodes with \(\log|K|\ge(2-\epsilon)N\), where \(\epsilon=c\delta^2\) for an absolute sufficiently small \(c\). Thus \(H(U)\ge(1-\epsilon)N\) and \(I_K(X;Y)\le\epsilon N\), since both marginals have entropy at most \(N\). Let \(R\subseteq P\) be the remaining target primes, \(m=|R|\). Choose a chain of moduli starting at \(1\), multiplying by copies of one prime at a time in disjoint consecutive segments, using each chosen prime in \(R\) at most once. At the current prime stop the segment when its expected input entropy increment first reaches \(L=C_\delta N/m\), or the current modulus distinguishes the support of \(U\). Continue on other primes only if needed. The chain reaches a distinguishing modulus: powers of any prime eventually distinguish a finite integer set, and if all \(m\) segments reached \(L\) without separating the support their total entropy would exceed \(N\). A zero-entropy tail can always be dropped.

Write \(e_{ij}\) for the next-digit mean entropy in segment \(i\) at position \(j\), given all earlier prefixes in this mixed-modulus chain, and \(E_i=\sum_j e_{ij}\). Choose a fixed \(\lambda=\lambda(\delta)>0\) small. Select positions \(S_i=\{j:e_{ij}\ge\lambda\}\) and write \(D_i(x)\) for their input-reference surprisal on \(x\) under \(U\). Since the total expected increment *before* the segment's last digit is less than \(L\), \(|S_i|\le L/\lambda+1\), even if the last digit has enormous entropy. The number \(s\) of segments is at most \(N/L+1\); no lower bound on the last segment's entropy is needed.

For two independent copies \(U_1,U_2\) of \(U\), conditional on their signed sum, code their digits in increasing prefix order. Mixed radices allow the same digit arithmetic as one base: given both prefixes, the carry or borrow is known and the next output digit is the signed sum of the two new digits modulo the current prime, up to that known carry. Off the selected positions the expected decoding cost is \(O(N/\log(1/\lambda)+\sqrt{\lambda}N)\). This is the [local independent-digit entropy bound](few-prime-factors.md#1-small-signed-sumsets-force-large-surprise-on-a-short-list-of-digit-positions): at each step use the normalized conditional law of the pair given its prefixes and next sum digit, with mean loss bounded by \(O(e_{ij}/\log(1/\lambda)+e_{ij}^2/\sqrt\lambda)\). At the start of each segment send one bit specifying which operand has smaller *total* selected surprisal on that segment. At its selected positions use the reference law of that operand's next digit; the other follows from the output digit. For fixed actual sum the path weights form a subprobability: the orientation bit is coded before the segment, and every digit coding rule sums to at most one over its candidates. Off-selected coding rules ignore the orientation bit, so their expected costs are unchanged. Thus conditional cross-entropy gives
\[
 2H(U)-\log|A\pm A|
 \le s+O(N/\log(1/\lambda)+\sqrt\lambda N)
     +\sum_i \mathbb E\min(D_i(U_1),D_i(U_2)).
\]
Choose \(\lambda\) sufficiently small and \(C_\delta\) sufficiently large. The left side is at least \((\delta-2\epsilon)N\). Since \(\mathbb E D_i(U)\le E_i\) and the copies are independent, for any \(\beta>0\),
\(\mathbb E\min(D_i(U_1),D_i(U_2))\le E_i[\beta+\Pr(D_i(U)\ge\beta E_i)]\).
Take \(\beta=\delta/16\). It follows, for all sufficiently large \(n\) depending on \(\delta\), that \(\sum_i E_i\Pr(D_i(U)\ge\beta E_i)\ge c_0\delta N\) for an absolute \(c_0>0\).

## Translate surprise on each segment

Under the node law \(K\), fix \(Y=y\) and let \(Q_i(X,y)\) be the surprisal at \(S_i\) under the conditional first-operand law \(X\mid Y=y,K\). The expected signed sum of log likelihood differences \(\sum_i(D_i-Q_i)\) is at most \(I_K(X;Y)\), by the conditional KL chain rule for the entire distinguishing modulus; each selected increment has nonnegative mean. At each segment the negative part of \(D_i-Q_i\) has expectation at most \(1/\ln2\): under the conditional law, the product of reference/conditional digit probabilities at its selected positions has mean at most one by iterated conditioning. Use Markov and integrate. Thus
\(\sum_i\mathbb E_K(D_i-Q_i)_+\le \epsilon N+s/\ln2\).

Let \(t_p=v_p(y)\ge0\). The shifted product path at segment \(p_i\) begins at \(M'=\prod_{q\text{ before }p_i}q^{\,\ell_q+t_q}\), where \(\ell_q\) was the length of the original segment at \(q\). In this segment first skip \(t_{p_i}\) increments and then run the original \(\ell_{p_i}\) increments. For fixed \(y\), reduction of \(yx\) in each of these shifted prefix moduli corresponds bijectively to reduction of \(x\) in the original modulus on the support of \(yX\): divide out the known valuation and multiply by a unit separately at each prime, then use CRT. This also verifies consistency of all previous prefix maps. Thus \(Q_i\) equals the selected surprisal at the shifted positions under the fixed-\(y\) product law. Write \(P_i(X,y)\) for surprisal at those same positions under the **original** unconditional law of \(Z\) from \(A^2\). The selected unconditional/conditional likelihood ratio has conditional mean at most one, even if the node restricts pairs arbitrarily; once \(y,K\) are fixed the selected moduli are deterministic. It follows that \(\sum_i\mathbb E_K(Q_i-P_i)_+\le s/\ln2\).

Let \(R_i(X,y)\) count **all** unconditional product surprisal in the shifted segment including the skipped positions. Pointwise \(\sum_i R_i\le2N\) by the chain rule, since the total unconditional surprise of any product is at most \(2N\). Set \(\pi_i=\Pr_K(P_i\ge(\beta/2) E_i)\) for segments with \(E_i>0\). By Markov on the total positive transfer losses,
\[
 \sum_i E_i\pi_i\ge c_0\delta N-\tfrac{2}{\beta}(\epsilon N+2s/\ln2).
\]
Choose \(c\) small and \(C_\delta\) large so this is at least \(c_1\delta N\). Among segments there is one deterministic choice with \(\pi_i\gg_\delta1\) and \(\mathbb E_K R_i\ll_\delta E_i\). Indeed the first condition can discard at most \(c_1\delta N/3\) of the \(\pi_i E_i\) mass with a sufficiently small threshold, and the second discards at most \(c_1\delta N/3\) by \(\sum_i\mathbb E R_i\le2N\). This establishes the availability of a useful segment at every nonterminal node.

## Normalized code and reverse decoding

For that segment \(i\), suppose the preceding target valuations in its mixed chain are known. With its starting prefix \(M'\) fixed, let \(s_k(z)\) be the unconditional next-digit surprisal at \(M'p_i^k\to M'p_i^{k+1}\) and \(u_k=\min(s_k/E_i,1)\). Define a subprobability on \(t\ge0\) by
\[
 w(z,t)=|S_i|^{-1}\sum_{j\in S_i}
 \frac{u_{t+j}}{(1+\sum_{v\le t+j}u_v)^2}.
\]
It sums to at most one, since \(\sum_k u_k/(1+\sum_{v\le k}u_v)^2\le\int_0^\infty(1+x)^{-2}dx=1\). On the success event \(P_i\ge(\beta/2)E_i\), \(\sum_{j\in S_i}u_{t+j}\ge\beta/2\) at the true valuation. Therefore its loss is at most \(\log|S_i|+\log(2/\beta)+2\log(1+R_i/E_i)\). Conditional on success, its mean is \(O_\delta(1+\log(N/m))\) by Jensen, \(\pi_i\gg_\delta1\), and \(\mathbb E_KR_i\ll_\delta E_i\).

Build a deterministic binary helper tree: at each node send the flag of **this actual success event**, which may depend on both operands. On success remove the selected prime from \(R\); on failure retain \(R\); both branches restrict the graph \(K\). Stop if \(R\) is empty or \(|K|<2^{(2-\epsilon)N}\). Each attempt has probability \(\gg_\delta1\) of removing a prime conditional on its node; hence expected flag length is \(O_\delta(r)\) by summing the expected decrements. A failure is always a proper subset when nonempty, so the tree is finite. Under uniform original pairs each terminal leaf has probability \(|K|/n^2\). Its transcript entropy is at most expected flag length, so tiny leaves have total probability \(O_\delta(r/N)\); in them send \(Y\) outright at cost \(N\) bits.

On the other leaves decode successful valuations in **reverse order**. All primes preceding a success's selected segment belonged to the then remaining set and differ from the selected prime, so each was successfully decoded later. The flags and already decoded valuations therefore determine every prefix \(M'\) used by the code. Later flags may bias the path distribution; they do not enter the estimate of mean cost: averaging codelengths over all visits to a successful node gives the conditional successful-node estimate just proved with the original unconditional product law. For every fixed \(z\) and transcript, the backward valuation weights are subprobabilities. The chain and cross-entropy bounds then yield
\[
 H((v_p(Y))_{p\in P}\mid Z)
 \ll_\delta r+\sum_{m=1}^r(1+\log(N/m))
 \ll_\delta r\log(2+N/r).
\]
This proves (1).

## Consequences without a log-log sparsity loss

At each prime let \(\eta_p=1-\max_t\Pr(v_p(Y)=t)\). Fix a sufficiently small \(\tau_\delta=2^{-C/\delta}\) and take \(P=\{p:\eta_p\ge\tau_\delta\}\). Pay (1) for the heavy valuations. Decode the rest in order given those of both operands (the first follows by subtraction from \(Z\)). For these light primes the [modal alignment loss bound](balanced-multiplicative-core.md#a-local-entropy-loss-bound-from-modal-departure-rates), with conditioning on the two preceding histories before observing the product, charges at most \(O(N/\log(1/\tau_\delta))\le\delta N/2\) in total. Indeed mean conditional departure is at most the unconditional departure and the entropy increments sum to at most \(N\). Consequently simultaneous deficits with fixed \(\delta\) require \(|P|\gg_\delta N\), not merely \(N/\log N\). This applies to every subset of size \(n^{1-o(1)}\) with a slightly smaller fixed deficit.

For positive integers \(\sum_p\eta_p\le\mathbb E\omega(Y)\), by using zero as a guess. If this mean is \(o(N)\), then \(|P|=o(N)\) and (1) makes its cost \(o(N)\), contradicting \(H(Y\mid Z)\ge\delta N\) under simultaneous support deficits. Taking all fixed \(\delta>0\) proves exponent \(2-o(1)\). The same conclusion holds for rationals with \(\sum_p\eta_p=o(N)\). For fixed \(r=1\) the \(\log N\) term cannot be removed, by the [sharp sparse-box examples](valuation-inverse-sharpness.md).


## Dense product graphs and nonlinear valuation predictors

The same bound (1) holds for the conditional entropy of a uniform edge of any initial product graph \(K_0\subseteq A^2\) of density at least \(2^{-\epsilon N/2}\), under the same small **global** signed-sum hypothesis. Use the unconditional product law of \(K_0\) in the likelihood code; its pointwise surprisal is still at most \(2N\). Start the helper tree with \(K_0\). Its tiny leaves have conditional probability at most \(2^{-\epsilon N/2}\) each because the threshold for absolute leaf size is unchanged. The entropy/expected-depth bound still charges \(O_\delta(r)\) for their fallback. None of the node estimates otherwise used that the initial graph was complete.

The \(o(N)\) corollary also holds when some fixed order of the primes admits deterministic, possibly nonlinear predictions from the operand's preceding valuations with total expected errors \(o(N)\). Define \(\eta_p\) to be the error rate of these predictions, and code the heavy prime valuations first via (1). When decoding the other primes in the original order, dropping the extra already-decoded future heavy coordinates only increases a light coordinate's conditional entropy. In the bound conditioned on the two original histories and the current product digit, the expected conditional-mode departure is at most \(\eta_p\). Apply modal alignment and sum the original-order entropy increments as before. This strengthens the cutoff of the [conditional innovations theorem](valuation-innovations.md), and does not assume the same predicted value at different prefixes.

Finally one can pay a deterministic label \(J(Y)\) of entropy \(o(N)\) before choosing the prime block. In cells with probability at least \(2^{-\epsilon N/2}\), use the graph form above on the pairs with that second-operand label, independently choosing a fixed block of relevant primes for each cell. The probability of smaller cells is at most \(2H(J)/(\epsilon N)=o(1)\), so even sending \(Y\) outright on those cells costs \(o(N)\). In particular block sizes uniformly \(o(N)\) in the retained cells cost \(o(N)\) bits even with those cell-dependent choices. This still does not imply a determining block for an arbitrary set.


## Graph density up to the additive threshold

For \(0<\gamma<\delta\), the graph form holds already for \(|K_0|\ge n^{2-\delta+\gamma}\), with constants allowed to depend on \(\gamma,\delta\). Here is a stronger node selection that proves it. Stop at \(\log|K|<(2-\delta+\gamma/2)N\). At every other node take the first marginal \(U\) as before, but compare its signed sum with an **independent full uniform input** \(W\in A\). Keep increment thresholds \(L=C_{\delta,\gamma} N/m\) and select positions from the profile of \(U\), extending its final separating segment if necessary until it also separates all of \(A\). All newly appended increments of \(U\) are zero, so the selected set size is unchanged. Let \(F_i\) be the total digit entropy in \(W\)'s profile in segment \(i\), with \(\sum_i F_i=N\), and let \(D_i^*(W)\) denote \(W\)'s surprisal at the positions selected from \(U\).

The smaller-surprisal code works for the independent, possibly different input laws \(U,W\). Off selected positions its total mean loss is \(O(N/\log(1/\lambda)+\sqrt\lambda N)\) by the asymmetric local bound \(O((e^U+e^W)/\log(1/\sqrt\lambda)+e^U e^W/\sqrt\lambda)\) and \(e^U<\lambda\). Thus the sum of \(\mathbb E\min(D_i(X),D_i^*(W))\) is at least \(H_K(X)+N-\log|A\pm A|-s-O(N/\log(1/\lambda)+\sqrt\lambda N)\). For the transfer use the same \(P_i\) from the product graph \(K_0\), and define \(\pi_i=\Pr_K(P_i\ge\beta F_i)\) for \(F_i>0\), with \(\beta\) a sufficiently small multiple of \(\gamma\). If this event occurs, bound the minimum by \(D_i^*(W)\) whose expectation is at most \(F_i\) by independence of \(W\) from \(K\). On its complement, bound by \(D_i(X)\le \beta F_i+(D_i(X)-P_i)_+\). Consequently
\[
 \sum_i F_i\pi_i\ge H_K(X)+N-\log|A\pm A|-I_K(X;Y)
                 -\beta N-O(s+N/\log(1/\lambda)+\sqrt\lambda N).
\]
Here \(H_K(X)-I_K(X;Y)=H_K(X\mid Y)\) and \(H_K(X\mid Y)+N\ge\log|K|\), so the lower bound is \(\gg\gamma N\) by the node cutoff and choices of parameters. Choose a segment with \(\pi_i\gg_\gamma1\) and \(\mathbb E_KR_i\ll_\gamma F_i\), normalizing the weight code by \(F_i\) instead of \(E_i\). All remaining steps are unchanged, with tiny leaves now having probability \(<n^{-\gamma/2}\) relative to \(K_0\). This reaches every fixed power density strictly above the threshold at which the joint graph entropy could be explained by the additive image itself.


## Polynomial tails for any sublinear block

For a fixed choice (which may vary with \(n\)) of \(P\) of size \(o(N)\), put \(V=(v_p(Y))_{p\in P}\) and \(W=-\log_2\Pr(V\mid Z)\) evaluated at the sampled pair. For every fixed \(s>0\),
\[
 \Pr(W\ge sN)\le n^{-\min(s,\delta)+o(1)}.
\]
If that event has probability \(n^{-\beta}\), conditioning on its ordered edges costs relative entropy \(\beta N\). By the KL chain rule and data processing, its conditional-law entropy of \(V\) given \(Z\) is at least \(\mathbb E[W\mid W\ge sN]-\beta N\ge(s-\beta)N\). If \(\beta\le\min(s,\delta)-\zeta\) for any fixed \(\zeta>0\), the sharp graph density extension with margin \(\zeta\) instead makes this entropy \(o(N)\), a contradiction for sufficiently large \(n\). This proves the claimed tail. Equivalently, the product-dependent list of valuation vectors with posterior mass at least \(n^{-s}\) has size at most \(n^s\) and fails only on this exceptional fraction.

Thus in a simultaneous counterexample, for any fixed \(0<s<\delta/2\), all but a polynomially small fraction of ordered pairs have at least \(n^{\delta-2s}\) other representations up to an additive constant in the count that retain the whole selected sublinear block of second-operand valuations: their global product multiplicity is at least \(n^{\delta-s}\) except on a fraction \(n^{-s}\), and their sampled posterior block mass is at least \(n^{-s}\) off the exceptional tail. This does not assert one event works for every possible block chosen after inspecting the pair.
