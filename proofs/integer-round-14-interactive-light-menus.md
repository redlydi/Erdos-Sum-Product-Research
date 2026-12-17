# Round XIV: interactive prime orders, locally visible masks, and a sharp coding obstruction

**Proven (conditional structural necessity).** Fix positive simultaneous support deficits
`|A+A| ≤ n^(2−δ), |AA| ≤ n^(2−d)` for positive integers. Let L=log₂ n. We allow a common deterministic protocol on two unknown inputs x,y: using only the two operands' previously revealed bits, choose a new prime-exponent bit to read from both. The universe of tests is fixed, finite, sufficient to determine both operands, and includes all lower exponent bits at a prime before any higher one is queried. Pad by zeros where needed. A decision to stop early may instead be completed with all unused tests. At a public transcript, an operand's light bit is the less frequent child among its own surviving inputs, with a fixed tie convention. Zero-probability branches cannot be followed. A light-prime list below means the **unordered set** of primes at which that operand ever takes a light child.

For the first slot and a fixed x, let M₁(x) count the distinct light-prime lists attained over all partners y. Define M₂(y) analogously with second slot fixed. Define W to be the set of primes having at least one test at which both operands take their light child. There are constants s,c,κ>0 depending only on δ,d such that if every M₁(x),M₂(y) is at most n^s, then for independent uniform X,Y on A,
```
Pr(|W| ≤ cL) < n^(−κ)
```
for all sufficiently large n. No bound on the number of possible complete query permutations is imposed. This is a joint-transcript extension of the [fixed interleaving result](integer-round-13-shared-light-digits.md), not a claim for arbitrary product-dependent or unrestricted adaptive permutations.

**Rectangles and conditional laws.** Under the independent reference law Q every nonempty public transcript before the next test cuts out a Cartesian product: condition on the two prescribed values of the chosen bit, one condition in each coordinate, and use induction. Thus each operand is conditionally uniform on its own survivor set and their next bits are independent. Along any one actual path the product of the own conditional child masses is 1/n for each operand separately: it telescopes the successive survivor counts down to one. In particular every individual light-prime list has at most L members even if the public order changes with the other operand.

**Mask and table.** Suppose the small-mask graph G has Q-mass α≥n^(−κ); use its uniform edge law P and measure entropies in bits. Given an operand, W is a subset of size at most cL of one of at most n^s possible lists. Hence there are at most `2^((s+h₂(c)+o(1))L)` candidates, where h₂ is binary entropy and c<1/2. Since W is determined by the pair, use `H(W) ≤ H(W|X)+H(W|Y)+I(X;Y)` and `I(X;Y)≤D(P||Q)≤κL` to obtain
```
H_P(W) ≤ [2s+2h₂(c)+κ+o(1)]L.
```
Use the [robust block tables](integer-robust-prime-blocks.md) on the true prime-valuation blocks W. Fix 0<β<δ. For any η>0 take c small enough that the mean worst-partner-set table loss O_{δ,β}(cL log(2+1/c))+1 is below ηL. For fixed y and fixed candidate w there are fewer than ceil(n^(1−β)) partners missing the threshold list (mass ≥2^(−ηL)) for the valuation vector of y at w conditional on xy: otherwise that many bad partners violate the adversarial table loss. Union-bound over y's local mask candidates, then divide by α. The miss probability under P is at most O(n^(s+h₂(c)+κ−β+o(1))). In particular for s+h₂(c)+κ<β, given Z=XY and W, send the full valuations of Y on W in ηL+o(L) expected bits using the list, with one flag and full Y for exceptions. A candidate menu only budgets the mask and this union bound; the decoder is not told either input's list or the future permutation.

**Online repair.** Condition on W=w before the KL calculation; do not condition on Z. At a test outside w where both light masses under Q are ≥τ, P(.|W=w) forbids a simultaneous light, while its reference conditional probability is ≥τ² by the rectangle property. Each such public transcript costs ≥−log₂(1−τ²)≥τ² log₂ e in the path chain rule. Sum over all test times and average w: the expected number of these high-high tests outside W is at most
```
(κL + H_P(W))/(τ² log₂ e).
```
Indeed the total expected divergence to Q equals log₂(1/α)+H_P(W). The public choice of next test is deterministic, so no additional query-name probabilities enter this chain rule.

Once given Z,W and the transmitted valuations on W, decode both inputs sequentially. At primes in W known valuations give both current bits. At each other test, already known lower bits fix the carry in v_p(X)+v_p(Y), so parity is known. When the heavy pair has this parity it must be the actual pair (both-light excluded); otherwise exactly one actual operand takes light. At most 2L test times can be ambiguous. At high-high ambiguity send one orientation bit; a length header costs O(log(L+2)). At remaining ambiguities predict that the operand having smaller light mass takes heavy, with fixed ties. An error charges an actual conditional child of mass <τ, so there are at most 2L/log₂(1/τ) such errors by the path telescope. Encode their ordinals among 2L opportunities, using at most `2L h₂(1/log₂(1/τ))+o(L)` bits for τ sufficiently small. Impossible candidate outcomes can be discarded. The decoder sees the public transcript as it decodes; thus it can compute the next query, conditional probabilities, prescribed heavy bits, and any needed orientation.

Combining gives
```
H_P(Y|Z) ≤ H_P(W)+ηL+o(L)
            +(κL+H_P(W))/(τ² log₂ e)
            +2L h₂(1/log₂(1/τ)).
```
Choose τ, then η, then sufficiently small c,s,κ to make this less than dL/2, satisfy the robust-table restrictions, and have κ<d/2. But `H_P(Y|Z)=H_P(X,Y|Z)≥log₂|G|−log₂|AA|≥(d−κ)L`. This contradiction proves the assertion. No independence of adaptively selected bits conditional on Z has been assumed.

## Two progressions defeat the unrestricted short-mask entropy inference

**Refuted:** a mask containing at most two primes must have o(log n) entropy for any public prefix-adaptive protocol, even assuming a very small sumset. This refutes an intermediate coding inference, not the simultaneous-deficit theorem without menu bounds.

For m≥2 choose 2m disjoint primes t₁,…,t_m,p₁,…,p_m all larger than m. Construct two positive integer arithmetic progressions with the same difference:
```
A = { B_b+iD : 1≤i≤m, b∈{0,1} }.
```
Modulo t_j² prescribe D=1 and B₀=B₁=t_j−j. Modulo p_j² prescribe D=0, B₀=1, B₁=p_j. Choose positive representatives by CRT. The tags v_{t_j}=1_{i=j} and duplicate markers v_{p_j}=b are exact. They distinguish all 2m elements, and |A+A|≤3(2m−1) independently of the CRT representatives.

First query the low bits at t₁,…,t_m in increasing order; each operand incurs at most one light tag (at a split tie designate zero heavy). Let I be X's now known tag. Query the low bit at p_I next, then all remaining markers, then remaining tests in admissible order. The first marker is fair, with zero again heavy. Once this marker is read, the two complete operands are known from their respective transcripts, so no further light digit occurs. There is at most one joint-light tag and at most one joint-light marker, hence |W|≤2. But when b_X=b_Y=1, probability 1/4, W contains exactly the identifiable marker p_I. Conditional on that event I is uniform, so H(W)≥(1/4)log₂ m (indeed the marker projection has entropy h₂(1/4)+(1/4)log₂ m). For second-slot bit b_Y=1 the list can contain any of the m marker names. The new local menu condition correctly excludes this example. The example asserts no small-product deficit and no failure of Erdős–Szemerédi.
