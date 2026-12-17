# Round XV: neighbor training under rectangular interactive schedule certificates

**PROVEN.** This extends the [one-operand adaptive order theorem](integer-round-14-neighbor-trained-adaptive-orders.md) to a genuinely pair-dependent, bounded-rate interactive control transcript. The original, unconditional public-prefix light/heavy decisions are retained. In particular we need not assert that revealing a transcript preserves all original modal values (which may be unstable at ties). This is a structural necessary condition, not a deduction of full Erdős–Szemerédi.

## Statement

Let \(A\subset\mathbf Z_{>0}\), \(n=|A|\), \(N=\log_2 n\), and assume
\[
 |A+A|\le n^{2-\delta},\qquad |AA|\le n^{2-d}
\]
for fixed \(d,\delta>0\). The first hypothesis can instead be a signed difference-support deficit, as in the robust block theorem. Sample \(X,Y\) independently uniformly on \(A\). Use any finite deterministic public schedule of paired prime-valuation bit queries, least-significant-first at each prime, with both already revealed prefixes allowed to select the next query. It must determine both operands, and may not depend on unrevealed data or on the product. Heavy/light choices are computed with respect to the ordinary full-\(A\) reference cells at the actual scanned public prefixes, with fixed ties.

Let \(\Pi=\Pi(X,Y)\) be a deterministic certificate satisfying:

1. It has at most \(n^b\) values for fixed \(0\le b<\min(d,\delta)\).
2. For every attained \(\pi\), its inverse image is a rectangle \(A_\pi\times B_\pi\subset A^2\). This holds for transcripts of deterministic two-party communication protocols, including messages depending on earlier messages; no assumption of separate per-operand labels.
3. Given \(\pi\) and only the previously scanned **Y bits**, the next query is determined on every pair with certificate \(\pi\). Thus the certificate controls the X-dependent part of the order. The schedule can use any legal completion on impossible paths.

Write \(W(X,Y)\) for the distinct primes having a simultaneous actual light bit in the original paired scan. There are \(c,\kappa>0\), depending only on \(d,\delta,b\), such that uniformly in the schedule and certificate,
\[
 \Pr_{A^2}\{|W|\le c N\}<n^{-\kappa}.
\]
In a second version, the certificate may have nonrectangular fibers; the same conclusion holds when its rate \(b>0\) is sufficiently small depending only on \(d,\delta\).

## Proof

Suppose \(G=\{(x,y):|W|\le cN\}\) has density at least \(n^{-\kappa}\). Put \(P=U_{G}\), \(Q=U_A^2\), using bits for all entropies; \(D(P\|Q)\le\kappa N\). Both \(\Pi\) and the original actual schedule are known functions under the two laws. Disclosing \(\Pi\) costs at most \(bN+1\) bits. Crucially, KL accounting for online first-hit flags and orientations will still use the original scanned filtration under \(Q\), **not** condition its transition laws on \(\Pi\) or on \(Z=XY\). The original prefix has a rectangle of possible operands by induction. Its own Y-cell consists of all members of \(A\) matching the scanned Y positions, independent of the actual X answers once these positions are known.

For a fixed certificate \(\pi\), use the Y-driven simulation of the schedule to construct the auxiliary transcript exactly as in the training theorem. Along a path with a true partner of certificate \(\pi\), the *original* Y-heavy/light test is a function of \((\pi,y)\): it can be computed from the queried positions and Y answers by taking the full-\(A\) frequencies in the original Y-cell, irrespective of how those queried positions were selected. At each original Y-light bit check the surprise of the actual whole current prime valuation in the auxiliary Y-law (uniform on \(B_\pi\) for the rectangular version, conditioned on its auxiliary transcript including the current bit). If it exceeds a fixed \(T>2\), disclose a high flag and the full valuation there; otherwise disclose only a low flag. Prior high disclosures and low flags update the auxiliary law, but do not alter original heavy decisions or the schedule. The complete auxiliary transcript has probability \(1/|B_\pi|\); each high disclosure costs more than \(T\) bits because the flag is determined by the actual full valuation and the previous auxiliary history. Consequently its personal high-prime list \(J(\pi,y)\) has at most \(N/T\) members. The high-ordinal mask has cost at most \(Nh_2(1/T)+O(\log(N+2))\), since the original Y-light path has at most \(N\) light events.

### Train conditional on the certificate

For \(x,\pi\) attainable under \(P\), set \(D_{x,\pi}=\{y:(x,y)\in G,\ \Pi(x,y)=\pi\}\). Conditional on \(X=x,\Pi=\pi\), the actual target \(Y\) is uniform on this set. Sample \(k\) independent extra members \(Y_i\) uniformly from this same set, independent of the target given \(X,\Pi\). To simulate each sample for encoder and decoder, use a public independent stream of uniform elements of the known \(B_\pi\), and send the stopping index of its first member of \(D_{x,\pi}\) by a prefix code of length at most \(2\log_2(\mathrm{index})+O(1)\). The mean cost per sample is at most \(2 E_P\log_2(|B_\Pi|/|D_{X,\Pi}|)+O(1)\). Since \(Q(Y\mid X,\Pi=\pi)\) is uniform on \(B_\pi\) by the rectangular hypothesis, the KL chain rule gives
\[
 E_P\log_2 (|B_\Pi|/|D_{X,\Pi}|)
 =E_P D(P(Y\mid X,\Pi)\|Q(Y\mid X,\Pi))
 \le D(P\|Q)\le\kappa N.
\]
Thus all training addresses cost \(O(k\kappa N+k)\). In particular there is no \(kbN\) loss in this main version.

Set \(F=\bigcup_{i=1}^{k}J(\Pi,Y_i)\), now known at the decoder; \(|F|\le kN/T\). Choose \(b<\beta<\delta\). Under \(P\),
\[
 \Pr(|D_{X,\Pi}|<\lceil n^{1-\beta}\rceil)
 \le O(n^{b+\kappa-\beta}).
\]
Indeed there are at most \(n^b\) certificates, at most \(n\) choices of \(x\) per certificate, and fewer than \(\lceil n^{1-\beta}\rceil\) edges per exceptional choice; divide by \(|G|\ge n^{2-\kappa}\). Conditional on \(X,\Pi,Y_1,\ldots,Y_k\), the target is still uniform on the fixed neighborhood \(D_{X,\Pi}\). The [robust block table](integer-robust-prime-blocks.md) for \(F\) therefore codes \(v_F(X)\) from \(Z\) at mean cost at most
\[
 O_{\delta,\beta}((k/T)\log_2(2+T/k)N+1)
 +(N+1)O(n^{b+\kappa-\beta}),
\]
using the capped loss for low-degree cases. No union bound over the possible training blocks is used.

The decoder now knows the observations \(O_i=(Y_i,v_{J(\Pi,Y_i)}(X))\). Let \(O_{k+1}=(Y,v_{J(\Pi,Y)}(X))\). Conditional on \(X,\Pi\), these \(k+1\) observations are iid (average over the public randomness rather than conditioning on the stopping indices or the entire streams). Their conditional exchangeability and the mutual-information chain rule give
\[
 I(X;O_{k+1}\mid \Pi,O_{1:k})\le H(X\mid\Pi)/(k+1)\le N/(k+1).
\]
Reveal \(O_{k+1}\) in its auxiliary Y-order: each ordinary Y-bit, then its flag if originally Y-light; if high, reveal \(X_p\) before \(v_p(Y)\). Each queried high \(X_p\) is deterministic given \(X\) and the chosen prime, so the sum of mean conditional entropies of these high \(X_p\) revelations is bounded by the displayed information increment. The predictive laws depend only on \(\pi,O_{1:k}\) and the already decoded auxiliary history. This does not require the decoder to know the target's high set in advance.

### Complete the original scan using the product

Send the high-ordinal mask. Use the original first-hit flag and parity/orientation mechanism of the online-forecast and training proofs, with the original public scan and original light choices. At every high event transmit \(X_p\) by the training predictor and recover \(Y_p\) from \(Z\). At every first joint-light hit not high, send the full \(Y_p\) from its auxiliary prior at cost at most \(T\), then recover \(X_p\); only \(|W|\le cN\) such messages occur. This optional low disclosure is not included in the future auxiliary prior. Already known ordinary bits can be read directly, while the actual original and auxiliary transcripts are both updated each time. The ordinary flags and orientations have the same expected overhead as in the training theorem: for small fixed \(\epsilon,\tau>0\), at most
\[
 N\left[O\big(\epsilon+\sqrt\tau+\kappa+c\log_2(1/(\epsilon\tau))
 +(c+\kappa)/\tau^2\big)
 +2h_2(1/\log_2(1/\tau))+o(1)\right].
\]
The bound follows from the original unconditional rectangular reference and \(D(P\|Q)\le\kappa N\). Neither revealing \(\Pi\) nor the future high-ordinal mask has changed the probabilities used in this KL estimate. Sequential code weights remain subnormalized: the product, certificate, shared randomness and ordinal masks fix an online decoder that recovers both factors, and every conditional choice law is a probability or subprobability. The public coins were independent of the target \(P\)-pair initially, so average code cost bounds \(H_P(Y\mid Z)\).

By product deficit that entropy is at least \((d-\kappa)N\). Choose \(k\) large for \(1/(k+1)\ll d-b\); \(T/k\) large for robust-table and mask costs; then \(\epsilon,\tau\) small; then \(c,\kappa\) small, in particular \(\kappa<\beta-b\). The total code cost, including \(bN\) for the certificate, is strictly below \((d-\kappa)N\), a contradiction.

For a nonrectangular certificate use the uniform law on \(A\) in the auxiliary simulation and uniform public training streams on \(A\). The mean log-rejection penalty is
\[
 E_P\log_2(n/|D_{X,\Pi}|)=N-H_P(Y\mid X,\Pi)
 \le(\kappa+b)N,
\]
because \(H_P(X,Y)\ge(2-\kappa)N\), \(H_P(X)\le N\), and \(H_P(\Pi)\le bN\). Thus the address cost is \(O(k(\kappa+b)N+k)\), while the low-degree count and conditional iid information argument are unchanged. Fix \(k,T,\epsilon,\tau\) against \(d\) first, then take \(b,c,\kappa\) sufficiently small depending on \(d,\delta\). This establishes the second version.

**OPEN.** There is no proof that an arbitrary pair-adaptive schedule admits a small certificate of either type. In particular, it is not legal to replace the whole adaptive transcript by its short set of active prime names at no cost. This theorem also has no claim that any allowable schedule must contradict actual small additive support. It narrows the information bottleneck to X-dependent control at sufficiently high rate, rather than merely the failure of schedules to be one-sided.
