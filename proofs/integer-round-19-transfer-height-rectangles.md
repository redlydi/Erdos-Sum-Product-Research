# Round XIX: locally indistinguishable, globally separated transfer rectangles on actual operands

**Proven subject to the cited bounded-height energy input.** Let A consist of n positive rationals, with both |AA|,|A+A|≤n^(2−d), d>0 fixed. Suppose Q contains at least n^γ distinct positive ratios each having h_A(q)≥n^(1−e), where 0<2e<d. Allow the true domain D_q⊂{a∈A:qa∈A} to omit an arbitrary set, provided |D_q|≥c n^(1−e) uniformly, c>0 fixed. In the rich-ratio case of [Round XVIII](integer-round-18-common-operation-dictionary.md), use exactly the domains whose source and target both have the common opposite additive code, valid in every prescribed good palette.

Prescribe a height threshold n^C, C>0 fixed, a fixed number k≥1 of anchor rows and a fixed adaptive protocol with t queries of the form “read v_p(q)” after reading the real shell floor(log_L q), with L as in [scale packing](integer-round-19-transfer-scale-packing.md). Its next rational prime may depend arbitrarily on the previous answer sequence and the shell. Assume γ>(t+k+3)e. Then there exist distinct actual anchors a_1,…,a_k and a subfamily Q' of size at least

    n^[γ−(t+k+3)e−o(1)]

such that

1. all q∈Q' have identical answers to the entire protocol, hence lie in the same polynomial-width real shell and have the same valuations at the particular primes actually queried;
2. a_i∈D_q for every i,q. The whole physical array {a_i,q a_i:1≤i≤k,q∈Q'} is pairwise separated by relative multiplicative height > n^C, counting different cells as distinct, and the distinct q themselves are pairwise separated to that height;
3. in particular (qa_i)(ra_j)=(qa_j)(ra_i), for distinct q,r and i,j, is a genuine four-distinct-operand collision whose six pairwise ratios have height >n^C. For the actual queried primes, v_p((q a_i)/(r a_j))=v_p(a_i/a_j), and |log((q a_i)/(r a_j))−log(a_i/a_j)|≤log L.

The exponent is meaningful for any fixed d,γ in the rich branch when e is sufficiently small as in Round XVIII. The common probes may be fixed in advance or chosen by the stated deterministic decision tree; this is not hiding from all conceivable unbounded queries simultaneously. Q' can depend on that tree. For the coded D_q all displayed cells have actual opposite flat three-seed representations from *each* of the prescribed good palettes, and can be separately assigned palettes whenever enough different colors are prescribed. We do not promise one different palette for every cell of a rectangle larger than the palette supply.

### Height input and two different uses of the genuine deficits

Write H(v) for the larger of the reduced numerator and denominator. We use the [arbitrary-height local energy bounds, counterpart branch](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/99eaf14c/proofs/dot2-arbitrary-height-product-collisions.md), in turn using the bounded-height rational energy theorem of Shteinikov. The precise inputs for any fixed C' are

    Σ_(H(u)≤n^C') h_A(u)^2 ≤ n^(2+o(1));
    Σ_P r_low(P)^2 ≤ |AA| n^o(1),

where r_low counts ordered factors ab=P from A with H(a/b)≤n^C'. For any set of M positive rationals of height ≤n^C' its full multiplicative energy is ≤M²n^o(1), from the bounded-height input. All o(1) terms are uniform in actual operand heights for fixed C'. These imported bounds do not use the full ES or AC theorem.

**Localization lemma.** Any relative-height ball {q:H(q/q0)≤n^C} contains at most n^(2e+o(1)) heavy directions q (even without either support deficit). For the M heavy directions Q0 in the ball, Cauchy on the degrees of the actual overlap domains gives

    M² n^(1−2e) ≤ Σ_(q,r∈Q0) |dom(q)∩dom(r)|
                 ≤ Σ_(u:H(u)≤n^(2C)) r_(Q0/Q0)(u) h_A(u).

The latter inequality holds for every q,r, because a in both domains maps injectively to the pair (ra,qa) of ratio q/r. Cauchy and the two energy bounds (normalize Q0 by q0) give RHS ≤M n^(1+o(1)). The center q0 need not be a direction or an operand.

**Good anchor tuples.** By Cauchy, the total number of ordered pairs in A² with H(a/b)≤n^C is at most |AA| n^o(1) ≤ n^(2−d+o(1)). Inside every D_q its fraction is ≤n^(−d+2e+o(1)). Consequently at least (1−o(1))|D_q|^k ordered k-tuples in each D_q consist of pairwise height-separated actual anchors, in particular distinct.

### Extracting the rectangle

By the additive packing theorem there are at most O_(d,e)(n^e log(2n)) possible shell values and at most that many v_p values at each prime among the original heavy Q. Branching adaptively does not change this upper bound at a particular node. Pigeonhole gives an actual leaf with at least n^[γ−(t+1)e−o(1)] directions. In that leaf sum good-anchor-tuple incidences over q, and divide by at most n^k choices. A single good ordered tuple is common to at least n^[γ−(t+k+1)e−o(1)] directions.

Remove those q for which H(q/(a_j/a_i))≤n^C for any ordered i,j. At most k² n^(2e+o(1)) are lost by the localization lemma. Greedily choose q's from the remainder; for each chosen r delete the balls of relative radius n^C about r a_j/a_i for every ordered i,j. At most k² n^(2e+o(1)) are removed per step. Since the preceding family has exponent strictly above 2e, the stated power remains. For q fixed, distinct qa_i are separated by anchor separation. Between columns or between a column and the original anchors, the excluded balls give exactly the asserted separation. Taking i=j also excludes height-close q's themselves. All edges are those of the genuine domains. This proves the claims.

The result combines small additive support (to force all place names into few possible replies), the product deficit (to guarantee physical anchor separation), arithmetic energy (to exclude every relative-height ball uniformly), and the earlier dictionary in its rich-ratio branch. It does not show that superpolynomial relative heights force one single prime, real shell or bounded-depth interrogation to distinguish the directions. The large-side rational box of [the refinements note](integer-round-19-transfer-scale-refinements.md) explicitly exhibits the local/global distinction with only the product deficit.
