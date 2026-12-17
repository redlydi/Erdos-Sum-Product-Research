# Round IX: Information lower bounds for adaptive prime pivots

**PROVEN.** Let n=|A|, N=log₂ n, uniform independent X,Y∈A⊂Z₊, Z=XY, and both supports |A+A|,|AA|≤n^(2−δ). Let P be any possibly randomized prime block of size at most r=o(N), depending on the pair, with no bound on its possible values. Say that the observed prime-valuation class is thin if at most n^s representations in the Z-fiber have the same v_P(Y), with s<δ. Put H=I(P;Y|Z), J=I(P;X|Y). If the thin event has probability t, then for any fixed η>0 with s+η<δ and β<δ,
`
    H/((δ−s−η)N)+J/(βN) ≥ t−o(1).
`
In particular if block choice uses Z and separate decoder randomness only and thinness holds on 1−o(1) mass, then I(P;X|Y)≥(δ−o(1))N. This is a cost for the block's identity, not its values, and holds without a bound on global menu size or ambient rank.

Use the [per-factor robust tables](integer-robust-prime-blocks.md#a-code-uniform-over-factors-and-adversarial-partner-sets) q_P. For each y,P the probability over independent uniform X that q_P(v_P(y)|XY)<n^(−η) is O(n^(−β)), uniformly in |P|≤r. Split thinness into E, where the value is on that list, and its off-list remainder. Under the reference law preserving (Z,P) and then resampling Y from the original uniform Z-fiber (X=Z/Y), the event E has probability at most |AA|n^(s+η)/n², by at most n^η listed values each with ≤n^s representatives. KL from the actual law to this reference is H. Under a different reference preserving (Y,P) and resampling X independently uniform, off-list probability is O(n^(−β)), and KL is J. Binary KL lower bound D≥Pr(E) log(1/Q(E))−1 in each of the two comparisons gives the displayed inequality. Private randomness used solely by the product decoder makes H=0. Distinct additive and product deficits may be used separately for β and δ−s−η.

Pointwise: put L_h=Pr(P|X,Y)/Pr(P|Z), L_j=Pr(P|X,Y)/Pr(P|Y) on the sample. Then
`
 Pr[thin & L_h≤n^a & L_j≤n^b] ≤ n^(a+s+η−δ)+O(n^(b−β)).
`
Split by the table list as above and use likelihood transfer on each event. For deterministic P=P(Z), L_h=1 and 1/L_j is the frequency at which that menu label recurs over independent partners of the same y. Thus a list-determining block almost never recurs on ≥n^(1−δ+ε) partners of its observed y, for fixed ε>0 and outside polynomially small full mass, with no limitation on rare labels.

## Loss of valuations themselves and pivot rotation

Fix 0<γ<β<δ. The robust table's mean loss on any ≥n^(1−β) partners is ≤B=C_(δ,β)r log(2+N/r)+1. Thus fewer than ceil(n^(1−β)) partners have loss greater than B; every loss is ≤N+1. Under the reference resampling X uniformly conditional on (Y,P), the moment generating function of loss is ≤2^(γB)+O(2^(−(β−γ)N)). KL variational inequality gives H(v_P(Y)|Z,P)≤J/γ+B+O(1). The result applies without thinness or decoder-only hypotheses, and with arbitrary selection noise.

For an example, suppose almost all sampled product fibers have a common affine valuation rank d=o(N). In the ambient occurring-prime coordinates choose an orthonormal basis U_z (columns) of each such fiber's difference space. The leverage weights l_z(p)=||(U_z)_(p,*)||² sum to d. Choose a pivot set P with probabilities det((U_z)_P)^2; Cauchy–Binet makes this a law and it determines the fiber. Give exceptional products a dummy block as needed. Hadamard gives Pr(P=S|Z=z)≤∏_(p∈S)l_z(p). With J0 one leverage-sampled prime (law l_z/d), compare this block distribution to d iid draws from the factor-prior law of J0 given y, retaining their unordered set if all distinct and using dummy otherwise. A non-dummy set's reference probability is d! times the product of those prime probabilities. The expected log ratio is ≤d I(J0;Z|Y)+d log e (and a bounded flag cost for exceptional products): the inclusion probability of prime p in the volume-sampled basis is l_z(p), by Cauchy–Binet. The true I(P;X|Y)=I(P;Z|Y) is bounded by the comparison KL, so a determining decoder-only pivot forces I(J0;Z|Y)≥(δ−o(1))N/d−O(1). This describes necessary pivot rotation across products; no lower bound on d alone or contradiction to an unrestricted counterexample is claimed.
