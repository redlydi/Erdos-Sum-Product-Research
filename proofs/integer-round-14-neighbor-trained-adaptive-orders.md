# Training on graph neighbors forces linearly many aligned primes in adaptive orders

**PROVEN.** Let A be a set of n positive integers, N=log_2 n, with |A+A|<=n^(2-delta) (or a small difference support) and |AA|<=n^(2-d), delta,d>0. Query padded prime-valuation bits in ANY deterministic order chosen by the second operand's previously revealed bits, least-significant-first at each prime, resolving all operands by the end. In the actual paired filtration take each side's majority bit in its own current A-cell, with fixed ties. Let W be the distinct primes where both actual bits were light simultaneously. Uniformly in such schedules,
\[
                 \Pr(|W|\le c N)<n^{-\kappa}
\]
for constants c,kappa>0 depending only on the two deficits. No bound on exponent alphabets, ranks, or heights is imposed. The same holds with the sides exchanged. This removes the log-log loss of the singleton forecast corollary in [the online-flag theorem](integer-round-14-online-forecast-masks.md). It is not a full ES proof.

## A small personal set of expensive full valuations

Suppose G={(x,y):|W|<=cN} has density at least n^(-kappa); P is its uniform law. Under Q=uniform A^2 each pair prefix is a rectangle. Given y alone, its original sequence of queried positions and its light bits are known: its side of a rectangle is the set of members of A matching y at the positions queried so far. The other side's light bits need not be known.

Define an auxiliary deterministic transcript for uniform Y in A. Continue using the **original** Y schedule and original heavy decisions. Read the next ordinary bit. If this is an original Y-light bit at p, let s=-log_2 Pr_U(v_p(Y)=v_p(y) | all auxiliary observations so far, including this bit), using the auxiliary uniform prior. Append a flag for whether s>T. If high, append the actual entire valuation v_p(y); if low, do not append it. Future auxiliary priors condition also on all flags, including low flags. The flag is a function of the full valuation and current auxiliary cell. Thus the product of the conditional probabilities of a high flag and its following valuation is exactly the original conditional probability 2^(-s). The complete transcript has probability 1/n. Each high costs >T bits of its total surprisal N, hence there are at most N/T highs at distinct primes (a full valuation already disclosed will not be high again). Write J(y) for those primes. The number of original light steps is <=N separately, since their original path cells halve. The high-ordinal mask among those light steps has an enumerative code of length <=N h_2(1/T)+O(log(N+2)) for T>2.

## Train on actual neighbors without communicating X

Fix a positive integer k. Given X, obtain k independent extra graph neighbors Y_1,...,Y_k uniform on G(X), independent of the actual Y conditional on X. They can be simulated for encoder and decoder with public randomness plus at most O(k(kappa N+log(N+2))) expected transmitted bits. For each draw use a fresh independent public stream of uniform elements of A, stopping at its first member of G(X). Send the positive stopping index by a self-delimiting code of length at most 2 log_2(index)+O(1). By Jensen conditional expected index cost <=2 log_2(n/deg_G(X))+O(1). Under P, H(Y|X)>= (1-kappa)N, so its average is <=2 kappa N+O(1) per draw. There are no empty neighborhoods at sampled X.

Put F=union_i J(Y_i); its size is <=kN/T. The decoder knows it from the public draws and transmitted stopping indices. Send the actual v_F(X), given Z=XY, using the [joint per-factor robust table](integer-robust-prime-blocks.md), with P_F table q_F for X in the designated factor role. Conditional on X and the training draws, Y is still uniform on the original neighborhood G(X). Whenever deg_G(X)>=ceil(n^(1-beta)), beta<delta fixed, the robust mean bound for this fixed X and block F is O_(delta,beta)(|F| log_2(2+N/|F|))+1. For the other X use the pointwise capped table loss <=N+1; they have P-mass O(n^(kappa-beta)). Therefore the expected cost is at most
\[
 O_{\delta,\beta}((k/T)\log_2(2+T/k)N+1)+(N+1)O(n^{\kappa-\beta}).
\]
Importantly the block is not selected using the target neighbor Y; no union over possible training sets or prime identities is necessary.

The decoder now knows the observations O_i=(Y_i,v_{J(Y_i)}(X)). Take O_{k+1}=(Y,v_{J(Y)}(X)), not yet known at the decoder. Under the overall law averaging the public coins, the k+1 observations are conditionally iid given X. Thus
\[
                 I(X;O_{k+1}\mid O_1,\ldots,O_k)\le N/(k+1).
\]
Indeed each conditional mutual information increment is H(O_i|O_{<i})-H(O_i|X), decreasing in i by exchangeability and conditioning; the sum is <=H(X)<=N. Public random streams and stopping indices must **not** be additionally conditioned on in this information argument.

Represent O_{k+1} by the following reveal sequence: read a Y-bit, then, if originally light, its auxiliary flag; if high, reveal X_p **before** the full Y_p. Continue until the full word is known. This object determines and is determined by O_{k+1}. Each X_p reveal is deterministic given X and its publicly determined query p in this reveal sequence. Consequently the sum of the mean conditional entropies of all these X_p reveals, given O_1,...,O_k and the preceding reveal sequence, is <=N/(k+1), by the mutual-information chain rule. In particular these conditional laws can code the X-values even though the decoder does not know future Y or J(Y). Revealing an entire training block only at once, requiring J(Y) in advance, would not justify an implementable decoder.

## Completing the actual online code

First send the target Y high-ordinal mask at the cost above. For bit decoding work with the original rectangular majority rule. A prime is marked at its first joint-light bit, regardless of high status. The [online-flag proof](integer-round-14-online-forecast-masks.md) shows that the bit decision on all *unmarked* primes costs, per N,
\[
 O\left(\epsilon+\sqrt{\tau}+\kappa+
 c\log_2(1/(\epsilon\tau))+(c+\kappa)/\tau^2\right)
 +2h_2(1/\log_2(1/\tau))+o(1).
\]
This step is unchanged: at parity compatible with both heavy, transmit the actual first joint-light flag with hazard epsilon times the larger nonmodal probability; at the other parity transmit or sparsely correct the orientation. The high-ordinal mask just sent is not used in the KL control of these costs. For marked primes one knows both full valuations as follows.

Once the current individual bits are known, the ordinal mask tells whether an original-light Y-bit entails a high auxiliary event.
* At **every** high event (also on non-joint-light steps), transmit X_p from the conditional law in the O_{k+1} reveal sequence above, then calculate Y_p=v_p(z)-X_p. Condition this coding law on precisely the prior training observations, target auxiliary history, earlier high X_p reveals, the new Y bit and its high flag. These are all available to the decoder; no further conditioning on Z, public randomness, G event details, stopping indices, or the pre-sent future ordinal bits enters the loss estimate. The graph P itself is of course the known law from which the prediction distributions were computed.
* At the first joint-light step of any prime not high on this step, transmit full Y_p from the auxiliary prior just before the newly determined low flag. Its pointwise cost is <=T; if already known it can simply be omitted. This costs <=TcN on G. Do not feed such optional full values into the auxiliary path unless its own rules disclose them. Thus the auxiliary path is still a function of Y alone.
* At a marked prime the known full valuations give the ordinary bits directly. Continue updating the original and auxiliary paths on every scheduled bit, including any later high event where the value is already known; encoding it again for the formal bound does no harm.

The conditional laws at each online code step are normalized or subnormalized weights, and the low-case code may be restricted to values with the promised low flag. Enumerative messages and training addresses are prefix-coded. For fixed Z and shared coins the resulting path weights form a subprobability, giving an entropy bound by expected log-loss. The target pair is independent of the initial public coins, so the left side remains H_P(Y|Z) after averaging over them, whereas the MI estimate for training is taken without conditioning on them. The support bound still gives H_P(Y|Z)>=(d-kappa)N.

Choose k large to make 1/(k+1) small compared to d, then T/k large for the robust training and high-ordinal costs; choose beta=delta/2. Choose epsilon,tau small for the flag cost and finally c,kappa small for all remaining terms, including Tc and k kappa. The code is strictly cheaper than (d-kappa)N, contradiction.

## Labels, genuine fibers and the remaining barrier

Both operands may first transmit separate labels of combined worst-case description length bN, b<d; the order may then depend on both labels as well as previous Y bits (but not additional X bits). Run the auxiliary Y-only path with these labels fixed and the uniform prior in the Y label class. For each training sample its own Y label is known when its value is recovered; throughout it uses the one true X label, now known to the decoder. The high-set size is unchanged. For the information chain condition initially on the actual X label, a function of X: conditional iid given X still holds, and all increments sum to <=H(X | X-label)<=N. The target Y label is read as the initial part of O_{k+1}, its cost charged separately as part of bN. The joint-flag KL calculation reveals original label cells before the bits; discard the nonnegative label divergence. Choose constants against d-b. Thus even a polynomial menu of Y-dependent schedules chosen using the other operand's fixed label is allowed, without a union bound over the schedules.

By Markov applied to the exceptional pair estimate conditional on the actual product, almost all true product posteriors have all but polynomially small mass on paths with linearly many jointly-light distinct primes, for each such scheduler. One must not interchange this for a simultaneous statement for all schedulers individually chosen after the pair is seen.

For arbitrary fully coupled scheduling, the training block J may itself depend on the unknown X, and the decoder given a training Y_i cannot necessarily reconstruct the block cheaply. Sparse masks can name high-entropy primes, as shown by the CRT duplicate-marker example in the online-flag note. The forecast theorem still applies in that broader model, but this training proof does not give an unconditional linear estimate for every coupled order. The result is a necessary arithmetic condition on actual product fibers using small signed sums, not a contradiction to both deficits.