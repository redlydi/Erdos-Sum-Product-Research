# Round VII: Per-factor robust block inversion and linear Hamming spread

**PROVEN**, using the mixed-prime inverse argument linked below. This is a necessary condition on simultaneous deficits, not a proof of Erdős–Szemerédi. Logs are base 2. Let n=|A|, L₀=log n, and assume one fixed signed sumset of A ⊂ Z₊ has size at most n^(2−δ).

## A code uniform over factors and adversarial partner sets

Fix 0≤β<δ and a block P of r primes, writing V(y)=(v_p(y):p∈P). There is one probability table q_P(v|z) such that, for every y∈A and every D⊂A of size ≥n^(1−β),
`
 avg_(x∈D) [−log q_P(V(y)|xy)] ≤ C_(δ,β) r log(2+L₀/r)+1.
`
The costs can be capped by L₀+1, and an empty block costs zero. For r=o(L₀), and any fixed s>0, the q_P≥n^(−s) list therefore misses fewer than ceil(n^(1−β)) partners of EACH y for all large n.

Proof. Consider the convex compact set of joint laws λ on A² satisfying λ(x,y)≤n^(β−1)λ_Y(y). We show H_λ(V(Y)|XY)≪_(δ,β)r log(2+L₀/r), reducing to r<L₀. Use the helper tree of [the sharp graph inverse](mixed-prime-inverse.md#graph-density-up-to-the-additive-threshold). Keep the full-uniform-square product law as the digit reference, so every realized product has pointwise surprisal ≤2L₀. Stop a node of λ-mass a below 2^(−γL₀), γ=(δ−β)/2. At every live node the conditional KL divergence relative to Unif(A)×λ_Y is ≤βL₀+log(1/a), hence H_node(X|Y)+L₀−log|A±A|≥γL₀.

In the cited argument use U the first node marginal and W independent uniform on A. The signed-sum digit code gives a selected-surprise lower bound H_node(X)+L₀−log|A±A|−s₀−O(L₀/log(1/λ₀)+√λ₀ L₀), with s₀ segments and digit threshold λ₀. Passing from U to X|Y loses at most I_node(X;Y)+O(s₀) in expected positive log-likelihood cost, and passing to the fixed product reference loses O(s₀); at each segment the conditional expectation of the selected reference-to-actual likelihood ratio is at most 1, by iterated conditioning at deterministic selected positions for that y. Thus the useful-segment selection works with the displayed γ-margin, with success probability uniformly ≫_γ1. The weight code and backward decoding have mean successful-node cost O_γ(1+log(L₀/j)) at j remaining primes. The flag transcript has expected length O_γ(r) by expected decrements. Tiny leaves each cost at least γL₀ in transcript surprise, so have total mass O_γ(r/L₀); send Y there directly. Summing proves the entropy bound for arbitrary λ.

Take tables with q≥1/(2|V(A)|) entrywise. For each λ the posterior smoothed in equal mixture with uniform gives mean loss ≤H_λ(V|Z)+1. Finite-dimensional convex minimax (continuous convex loss in tables and linear in λ) gives a single table attaining the bound against every λ. Specialize to constant y and uniform x on D. If too many partners missed the threshold list, use them as D, contradicting mean loss o(L₀).

Local-menu variant. P(x,y) may be chosen after looking at both operands if |P|=o(L₀) uniformly and for each y its range as x varies has cardinality ≤n^a for fixed a<δ. Choose a<β<δ and union the per-y bad counts over this menu: at most O(n^(1+a−β)) partners miss the threshold list, with no restriction on the total menu across y. This gives H(V_{P(X,Y)}(Y)|Z,P(X,Y))=o(L₀) by choosing s arbitrarily small and paying L₀ on the exceptional event. If P=P(Z) the decoder need not be told P separately. Unrestricted menu sizes are not covered.

## Hamming packing in almost every product fiber

Let d(u,v)=#{p:v_p(u)≠v_p(v)}; the depth of a changed valuation is irrelevant. If also |AA|≤n^(2−δ), then for every 0<ε<δ there are c,κ>0 depending only on δ,ε such that, outside O(n^(−κ)) of the ordered-pair mass, the sampled product has ≥n^(δ−ε) ordered representations whose first factors are pairwise at distance >c log n.

For a uniform graph edge (X,Y) of graph density ≥n^(−κ), with κ<β<δ, suppose F partitions each product fiber into first-factor clusters of diameter ≤T. The same diameter then holds for the second factors. For integers 1≤T≤L≤L₀/4, we show
`
 H(X,Y|Z,F) ≤ κL₀+O(TL₀/L+L)+C_(δ,β) L log(2+L₀/L)
                +(L₀+1)n^(κ−β)+1.
`
Independently for each operand draw a uniform radius in [L,2L], then a uniform private center in its closed A-ball. Write J for centers and radii. The [noisy-center estimate](hamming-spread-product-fibers.md#side-information-from-noisy-centers) gives I(X,Y;J|Z,F)≤4TL₀/(L+1): in a fixed cluster compare the law at each operand to the representative's ball of radius R+T. The current R-ball contains the representative's (R−T)-ball and is contained in the (R+T)-ball. The log volume differences telescope over R, giving the bound for any graph law.

Let K_X,K_Y be coordinates where each operand differs from its private center; each has size at most 2L. Reveal W=K_X∩K_Y. Since W is a function of X,Y,J, H(W|J)≤I(X;Y|J)+H(W|X,J)+H(W|Y,J)≤κL₀+4L. Indeed each last term counts subsets of a known 2L-set; independent local channels imply I(X;Y|J)≤I(X;Y)≤κL₀ by chain rule. Outside W a mismatch between product and center-sum valuations identifies exactly the one-sided departures. At most 4L orientation bits determine K_Y. Use q_{K_Y} to send the valuations of Y there; its remaining valuations are the center's. For the loss calculation fix y and its private center and radius, without conditioning on Z, F, the other private center or the communicated masks. K_Y is now fixed and X is still uniform on the partner set of y. Apply the robust table if degree ≥n^(1−β); the remaining vertices have mass ≤n^(κ−β) and pointwise cost ≤L₀+1. This proves the claimed entropy bound.

Choose β=δ/2, then κ<min(β,ε/16), L=floor(ℓL₀) with ℓ sufficiently small and T=floor(tL₀) with t sufficiently small relative to ℓ so the upper bound is strictly below εL₀/2. In each product choose a maximal T/2-separated set of first factors and assign its covering cells of diameter ≤T. The union of cells of size ≥n^(ε/2) has density <n^(−κ), since otherwise their uniform edge graph has conditional entropy ≥εL₀/2. Products with fewer than n^(δ−ε) centers therefore account for at most |AA|n^(δ−ε)n^(ε/2) further pairs, at most n^(2−ε/2). This proves the assertion, e.g. c=t/3.

The previously proved [ordinal-distance conclusion](hamming-spread-product-fibers.md#a-stronger-ordinal-rank-metric) can count one prime more than once; this packing counts actual changed primes. The open arithmetic step is to exploit concurrent additive compression when such large separated packings exist.
