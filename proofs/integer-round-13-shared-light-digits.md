# Round XIII: Shared light binary digits in true product representations

**PROVEN.** Assume two fixed deficits |A+A|≤n^(2−δ), |AA|≤n^(2−d), for A⊂Z₊ and δ,d>0. Put L=log₂ n, take independent uniform X,Y∈A, and Z=XY. Fix ANY ordering of all the binary digit tests of all prime exponents of A, subject only to least-significant-first within each prime. Use sufficiently many bits at each prime to hold the exponents of both A and AA, padding by zeros.

Build the full A-trie of digit words, and at every nonterminal prefix designate a most frequent next bit as heavy (fixed ties). Call the other bit light. Let W(X,Y) be the set of **distinct primes** at which X and Y both follow the light child at some common digit test. There exist c,κ>0, depending only on δ,d, such that

```
Pr(|W(X,Y)| ≤ c L) ≤ n^(−κ)
```

for sufficiently large n, uniformly in the digit order, exponent sizes, and number of primes. This is stronger than counting total overlapping bit tests or just joint light full-valuation departures. It uses the established [robust block tables](integer-robust-prime-blocks.md), not a ready-made proof of ES. The conclusion was independently audited in this round.

## Encoding the shared primes

Suppose G={(x,y):|W(x,y)|≤cL} has density α≥n^(−κ). In the rest of the proof sample uniform edges on G. The reference law, denoted Q, is independent uniform X,Y on A². The relative entropy (in bits) is log₂(1/α)≤κL.

A uniform A path has at most floor(L) light steps: every light child has conditional probability ≤1/2, and the product of path probabilities is 1/n. Thus the distinct prime list underlying each actual light path has at most floor(L) members. W is a subset of either operand's list. Given one operand its number of possible values is at most 2^(L h₂(c)+o(L)), where h₂ is the binary entropy. Since W is a deterministic function of X,Y, the interaction-information identity gives

```
H_G(W) ≤ H_G(W|X)+H_G(W|Y)+I_G(X;Y)
       ≤ (2h₂(c)+κ)L+o(L).
```

The graph density gives I_G(X;Y)≤κL. For fixed y and a candidate W subset of its light-prime list, |W|≤cL, the robust block table q_W(·|xy) has mean adversarial loss O_(δ,β)(cL log(2+1/c))+1 for any fixed β<δ on partner sets of size ≥n^(1−β). Choose η>0 and then c small enough that the bound is below ηL. For each such W fewer than ceil(n^(1−β)) partners of y miss its threshold list q_W≥2^(−ηL). A union bound over y's possible W and division by density α shows exception probability O(n^(κ+h₂(c)−β+o(1))). Choose κ+h₂(c)<β. Thus given Z,W, send the full valuation vector v_W(y) via that list, using ≤ηL+o(L) average bits (one flag and full y as fallback). All binary digits at primes in W can now be decoded.

## Cost of uncertain orientation at other primes

At a digit test before the current prime-bit j, the earlier lower bits at this prime determine the carry in x+y at the exponent level. The known digit of Z therefore specifies x_j+y_j modulo 2 after subtracting that carry. Given one operand's current bit, the other is unique. This works under arbitrary interleaving respecting the order of lower bits. Full local valuations for W were sent above, and all other bits are recovered successively.

Write λ_x,λ_y for the nonmodal probabilities at the current two full A-trie prefixes (these probabilities refer to Q, not the conditional graph law). Outside W the actual pair of bits cannot both be light. Thus if the two heavy bits have the required parity there is a unique allowed choice (both heavy); otherwise there are at most two allowed choices, exactly one operand taking a light child. The latter positions are called ambiguous. Along any actual pair path there are at most 2L such positions because each charges one actual light step.

Fix a small τ∈(0,1/2). At outside-W positions where both λ_x,λ_y≥τ, we will encode the raw orientation if needed. To bound their total number, **condition on W=w before the KL calculation, and do not condition on Z**. Under Q the paired next-bit law at given operand prefixes is independent, so the probability of both-light is λ_xλ_y≥τ². Under G given W=w the event is impossible at every outside-w test. The binary data-processing bound on relative entropy is at least −log₂(1−λ_xλ_y)≥τ² log₂ e. The chain rule for the entire paired digit sequence, including all repeat visits to a prime, charges these costs once each. Averaging over w,

```
E_w D(G|W=w || Q) = log₂(1/α)+H_G(W) ≤ κL+H_G(W).
```

Consequently the expected number of these high-high outside-W positions is at most (κL+H_G(W))/(τ² log₂ e). The encoder sends their actual ambiguous orientations as a stream with length prefix O(log(L+2)), at most one bit per such position.

At remaining ambiguous positions predict that the operand having smaller λ takes its heavy child (ties fixed). Every error means an actual light step at λ<τ. Each operand has at most L/log₂(1/τ) such steps: its light-bit conditional probability is λ≤τ, and all path log-probabilities sum to L. Encode the ordinal error set among the at most 2L low-high ambiguity positions, using at most 2L h₂(1/log₂(1/τ))+o(L) bits. Decoder knows the actual prefixes, W, Z and thus which positions require high-high or low-high orientation bits. It reconstructs the bits in order; an error flag means the other admissible orientation. This is a deterministic code, not an independence assumption about conditioned bits.

## Entropy contradiction

The preceding code gives

```
H_G(Y|Z) ≤ H_G(W)+ηL+o(L)
          +(κL+H_G(W))/(τ² log₂ e)
          +2L h₂(1/log₂(1/τ)).
```

Choose τ first sufficiently small (depending on d), then η,c,κ sufficiently small (respecting β<δ and the table bound). The upper bound is below dL/2 for all large n. But Z takes at most n^(2−d) values, and X is determined by Z,Y, hence

```
H_G(Y|Z)=H_G(X,Y|Z)≥log₂|G|−log₂|AA|≥(d−κ)L.
```

Contradiction. The constants are independent of the digit order and the actual magnitudes of the valuations.

## A sharper necessary condition and a separation example

For uniform A, let ℓ_(p,j) be the probability of a light child at the selected digit, and let ℓ_p be the probability of any light digit at prime p. The expected number of distinct joint-light primes for independent operands is bounded by

```
Σ_p min { ℓ_p², Σ_j ℓ_(p,j)² }.
```

Therefore simultaneous fixed deficits imply this expression is Ω_(δ,d)(L) for every digit order. In particular any class admitting an order with this expression o(L) has the full 2−o(1) bound. This uses aligned bit positions, not just common prime support.

The digit condition is genuinely different from using whole valuations at once, even with small sums. Let R→∞, m→∞ slowly with log m=o(R), n=m 2^R. Choose distinct primes p_0,...,p_R. Construct A as a union of m translated binary additive cubes with common steps:

```
A={ C_j+Σ_(i=1)^R ε_i D_i : 1≤j≤m, ε_i∈{0,1} }.
```

Use CRT over appropriate prime powers to prescribe the following valuations. At p_0 all elements of tag j have valuation 2^j. At p_i (i≥1), valuation is 2^j if ε_i=0 and 0 if ε_i=1. Explicitly, let P_i=p_i^(2^m+1). At p_i choose D_i≡1 mod P_i and D_l≡0 mod P_i for l≠i; choose C_j≡p_i^(2^j) mod P_i. At p_0 choose every D_l≡0 and C_j≡p_0^(2^j) mod P_0. All prescriptions can be met by positive integers via CRT. Exact valuations follow since the prescribed powers are strictly smaller than 2^m+1; the tag and bit vector are determined by them, so all elements are distinct.

The sumset has size at most m²3^R=n^(log₂3+o(1)); mean normalized distinct-prime count is at least R/2 since each designated p_i divides exactly half the elements. Order the p_0 digits first, then the designated p_i digits, then all incidental primes (the designated word already identifies the element). After the tag is fixed, each p_i has only one nonconstant bit, the bit of index j; thus ℓ_(p_i,j)=1/(2m). The aligned-digit expression is at most 1+R/(4m)=o(log n). By contrast, a whole-valuation trie in that corresponding prime order, after the tag first, has ℓ_p=1/2 for each designated p_i, giving R/4 in the whole-valuation overlap. This separates these structural criteria (it makes no assertion about every possible whole-prime order).

In fact this example has almost maximal products directly: p_0 identifies the multiset of two tags, and distinct tags let each p_i's binary sum of valuations identify the two individual bits. Distinct-tag pairs therefore have unique unordered product; only a 1/m fraction of pairs have a common tag. This is not a counterexample to ES.

**Remaining barrier:** the necessity of many jointly light digits constrains any hypothetical bad set even after arbitrary interleaving and bit-level recoding; it does not alone forbid a highly correlated integer configuration. Actual extraction of a multiplicative cube with independent choices or contradiction to additive compression has not been proved.
