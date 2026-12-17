# Round XIX: additive compression forces every large multiplicative transfer into few scale layers

**Proven, unrestricted positive rationals.** Let A have n members with |A+A| ≤ n^(2−d), 0<d<1, and write h(q)=|{a∈A:qa∈A}|, α_q=h(q)/n. Choose any 0<τ<d and retain ratios with h(q)≥n^(1−τ). Fix a rational prime p. Among ratios with distinct v_p(q),

    Σ_q α_q ≤ C_(d−τ) log(2n).

This is a weighted bound, uniform in p, the height of A and the ratios. A second version uses the real place: for L a power of two between 128 n^4 and 256 n^4, choose at most one ratio per shell [L^k,L^(k+1)), k∈Z. Then the very same conclusion holds. Thus distinct ordinary dyadic magnitude shells cost O_d(log²(2n)) total overlap fraction (for τ≤d/2). In particular all ratios of overlap ≥n^(1−e), e<d/2, lie in O_d(n^e log(2n)) actual layers for every p, and in that many real polynomial-width shells. No union of exceptions over primes is taken. In the rich-ratio branch of the Round XVIII common-operation theorem these restrictions hold on the very same directions whose actual edges have opposite-operation dictionary codes.

More informative than the cardinality estimate is the per-ratio correlation test below. Neither every positive-density valuation layer being common nor its multiplicity alone implies a contradiction. [A joint obstruction and multiscale extensions](integer-round-19-transfer-scale-refinements.md) give the limitations and further actual consequences.

### 1. Local entropy accounting

Entropies are in bits. Two independent finite-valued fine labels U,V have modal departure probabilities s,t (tie break arbitrarily). An observation Z and these labels have the following recovery properties: Z and either fine label determine the pair of *target* labels (a coarsening of U,V); if Z is compatible with simultaneous modal fine labels, any realization in which either fine label is modal has those same target labels. No conditional independence involving Z is assumed. The local decoder's conditional entropy cost for the target pair, given Z, is at most min(H(U),H(V)). It is also at most

    h₂(st) + s+t + min(t H(U), s H(V)).

Send the indicator that both depart; if both did, send one fine label at cost at most st H(U|U nonmodal) ≤ tH(U), or use the other. If not both and Z is compatible with the modal pair, no message is needed. Otherwise one orientation bit suffices, only when at least one departed. The upper bounds are entropy inequalities (conditional entropy of a message is bounded by its unconditioned entropy on the relevant branch), not a claim about a stand-alone one-shot prefix code of exactly this many bits.

For 0<ε<1/4 there is η(ε)→0 with the cost ≤η(ε)(H(U)+H(V)) whenever s,t≤ε. Indeed h₂(st) ≤ st log₂(1/(st))+2st ≤ t h₂(s)+s h₂(t)+2st, and s ≤ H(U)/log₂(1/ε), likewise for t. We can take η=4ε+2/log₂(1/ε). When either law is exceptional (modal departure >ε), use min(H(U),H(V)), bounded there by 1_{s>ε} H(V)+1_{t>ε} H(U). Each exceptional-node indicator is bounded by H(U)/b or H(V)/b respectively, b=−log₂(1−ε), since entropy dominates minus the logarithm of the largest atom.

### 2. A nonstationary filtration inequality

Let X be uniform on A and, independently, Y_q uniform on D_q={a∈A:qa∈A} (not the uniform distribution on A unless D_q=A). Put Z_q=X+qY_q. For each q use a chain of paired prefixes (X_i,Y_(i+k)), with increasing refinement i, k=k(q) an integer and the two underlying input hierarchies fixed across q. Indices may be translated or reflected globally to fit the chosen refinement direction. For a fixed integer b0≥1, let the fine labels advance b0 levels inside each prefix, and target labels one level. Assume that after any pair of prefix values is specified the local conditions of §1 hold, with Z_q as observation. Assume also the prefixes start trivial and ultimately determine both inputs (finite effective window for each q).

Write f_i=H(X_(i+b0)|X_i), g_j=H(Y_(j+b0)|Y_j) for the *reference* law Y uniform A, and g^(q)_j for the restricted input. Then Σ_i f_i, Σ_j g_j ≤ b0 log₂ n and Σ_j g^(q)_j ≤ b0 log₂ h(q), by chain rule. Also

    α_q g^(q)_j ≤ g_j.

Indeed under the reference law condition additionally on the membership indicator of D_q and drop its nonnegative complementary contribution. Conditional on prefixes, X and Y_q remain independent. Apply §1, average over the independent prefix values and sum the one-step target costs. Chain rule conditioned on Z_q yields

    H(X,Y_q | Z_q)
    ≤ η b0(log₂ n+log₂ h(q)) + (2/b) Σ_i f_i g^(q)_(i+k).

For example the two exceptional-node terms factor after averaging: each expected exceptional indicator is ≤ the corresponding *mean* fine entropy divided by b. This reasoning does not replace actual pair conditioning by independent sampling on image fibers. Conversely H(X,Y_q|Z_q)≥log₂(n h(q))−log₂ |A+A|≥(d−τ)log₂ n, since qD_q⊂A. Choose ε depending only on d−τ and b0 such that 2b0 η≤(d−τ)/2. We obtain the pointwise necessary condition

    Σ_i f_i g_(i+k) ≥ (b/4) (d−τ) α_q log₂ n.       (*)

For at most one q per k, the sum of the left sides is at most (Σ_i f_i)(Σ_j g_j) ≤ b0² log₂² n. This proves the claimed packing whenever the requisite prefix decoder exists. With arbitrary independent uniform sets A,B and Y not restricted (without any support hypothesis), the same proof bounds the mean loss H(X,Y|X+qY) over M distinct shifts by 2b0η log₂(max(2,|A|,|B|)) + O_ε(b0² log(2|A|)log(2|B|)/M).

### 3. Exact nonarchimedean matching

At a fixed prime p, use the p-adic digits of the rational operands, least significant first, starting below their smallest valuations. The prefix at i is reduction modulo p^i in the sense x−x'∈p^i Z_p (negative i allowed); finitely many levels distinguish all pairs, even for rationals with infinite expansions. The next digit after a specified prefix is an element of F_p, relative to a fixed representative. At X precision i align the Y precision i−v_p(q), so k=−v_p(q). The next digit of the residual observed sum is U+cV plus a fixed carry in F_p, c the first nonzero p-adic digit of q. Thus Z and either digit determine the other, and simultaneous modal compatibility plus either modal digit implies both target digits are the predicted ones. Use b0=1. This treats denominators, negative valuations, and p=2 without modifications.

### 4. A nested real hierarchy without spurious boundary ambiguity

For a fixed finite set A and L as above there is a translated nested grid of cells w=L^(−i) at all relevant scales such that operands in distinct cells of width w have distance >w/L. To see this, start at a coarse scale larger than L times the diameter, ending arbitrarily far beyond full separation. Choose a uniformly translated origin modulo the coarsest width. For each pair at distance s>0, the probability of separation at any width w≥Ls is ≤Σ_(w≥Ls) s/w≤2/L. A union bound over <n² pairs gives a good origin, and the coarsest cell then contains all operands. Extend coarser consistently and extend finer without a new condition below the smallest pair separation. For sets A,B separately choose two such hierarchies if desired.

For L^k ≤q<L^(k+1) align prefixes at j, j+k, respectively, and take b0=4. Inside the two prefixes, fine cells have original widths w/L^4 and w/(L^(k+4)), w=L^(−j). A specified Y fine cell confines X=Z−qY to an interval of diameter ≤w/L³. Distinct X target cells of width w/L have operand separation >w/L²; therefore its target cell is unique. The symmetric bound for Y holds since q≥L^k. Its own fine cell determines its target. If Z is compatible with the two fine modal cells, any other realization with either one modal shares that actual fine cell with a compatible realization and therefore has the same two target cells. These are precisely the two decoder conditions. No bounded height, common denominator, lacunarity of A, or genericity of the scalars is required. Empty levels may be inserted before or after either input is distinguished.

The proof bounds the number of well-separated *actual multiplicative transfers* using the opposite support deficit. A mere polynomial bound on heights was not assumed. It does not bound the number of different ratios packed inside a shell or inside a valuation layer, and does not prove the independent sum–product conjecture.
