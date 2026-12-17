# Forecast versus training: true-cell converse, stable arithmetic fixtures

**PROVEN.** A control that makes the other operand recoverable from the driving operand cannot both be inexpensive to forecast at the actual product and train cheaply, unless the product was itself nearly identifying. This remains true on nonrectangular dense restricted graphs, and for approximate schedule agreement in a physical example. There is also an exact pointwise attainable tradeoff on multiplicative cubes. This is a counterexample to a universal *raw control* mechanism, not to integer ES or to existence of a helpful sparse schedule. See the [companion positive result](integer-round-18-interactive-batch-forecasts.md) on actually constructing cheap controls.

## A local converse for arbitrary restricted graphs

All logs base two. Let U denote the uniform square of an n-element set A of positive integers, N=log n, Z=XY, and D_z={x∈A:z/x∈A}. Let J=J(X,Y) be arbitrary and R_xj={y∈A:J(x,y)=j}. For every z choose any forecast law q_z on labels and for each j any public training proposal μ_j on A. The realized prices of [Round XVII](integer-round-17-product-forecast-controls.md) are

    f = −log q_Z(J),        t = log(1/(|R_XJ| μ_J(Y))).

For any nonempty event G of original probability ρ, write P for the uniform law on its ordered edges and h=log(1/ρ). Then

    E_P log |D_Z| ≤ E_P(f+t) + H_P(X|Y,J) + 2h.                (1)

The last entropy can be bounded by b if, for every y,j, a public list of ≤2^b possible x covers those edges of G. No requirement off G is needed. If |AA|≤n^(2−d), also

    dN ≤ E_P(f+t) + H_P(X|Y,J) + 2h.                         (2)

In particular, on f≤aN, t≤eN and a list of ≤2^b possible x, this event has probability at most min(1,2^((b−(d−a−e)N)/2)). For (1), a lower bound s on log|D_Z| on the event replaces dN by s, with NO global support hypothesis. One may interchange the roles of the operands (including the definition of the training price).

**Proof.** H_P(J|Z)≤E_P f. If G_xj is its surviving partner row, the cost of replacing Unif(R_xj) by Unif(G_xj) is E_P log(|R_XJ|/|G_XJ|)≤h: this is a nonnegative conditional term in the chain rule for D(P||U)=h after revealing X,J. Comparing to μ_j now gives

    I_P(X;Y|J) ≤ E_P[−log μ_J(Y)]−H_P(Y|X,J) ≤ E_P t + h.

In particular the price need not be nonnegative pointwise. Also H_P(X|Z)≤H_P(J|Z)+H_P(X|J) and H_P(X|J)=I_P(X;Y|J)+H_P(X|Y,J). Conditional relative entropy after revealing Z similarly gives E_P log |D_Z|−H_P(X|Z)≤h. This proves (1); for (2) use H_P(X|Z)=H_P(X,Y)−H_P(Z)≥(2N−h)−log|AA|. All the alternatives here are true ordered product factorizations by A, and the change of law is explicitly paid *twice*.

## A literal-control obstruction preserving both supports and any original mask

A deterministic resolution scan may be decorated as follows. Multiply the whole set by the product of enough fresh distinct primes not occurring anywhere in A. All old valuation bits, sum and product cardinalities, and product multiplicities are unchanged under the correspondences a↦Ma, z↦M²z. Reserve a fresh pair of constant-valued marker primes for each possible ordinal of the old finite scan. After reading each original paired bit, ask its two designated markers in one order or the opposite according to the X bit just read. Do not query these markers in the original protocol; unused tail markers can be read in any fixed final order if padding is required. If a resolving scan must stop immediately at identification, omit markers after the last original bit, losing at most one bit in the following list.

These queries are legal, have constant answers, and introduce no actual lights. Old survivor cells are unchanged: the chosen marker order depends only on the already observed ordinary prefix. Given Y and any literal control J (knowing J and the previous Y bits suffices to determine the queries), the entire schedule can be simulated. The marker orders give every queried X bit, with at most the last unknown, so H_G(X|Y,J)≤1 on every G. Thus (2) rules out simultaneous cheap forecasts and training for this decorated schedule up to any fixed margin below d, even if the original schedule had a sparse joint-light mask. This last assertion is an exact **conditional transformation** of any proposed both-deficit input and sparse schedule, not an exhibited sequence contradicting ES. The padding can be aligned away at zero semantic price and is not a semantic lower bound.

## Physical endpoint scan: no padding, and robustness to deletion errors

Take A to be the 2^r squarefree divisors of r distinct primes; n=2^r, |AA|=3^r, d=2−log_2(3)>0. Write x_i,y_i for the exponent bits. Query coordinate 1 first. Whenever at least one coordinate remains, ask the least remaining coordinate if the previous paired bits have XOR zero, and the greatest remaining coordinate otherwise. Every query is a fresh physical prime, and the scan resolves the pair. Given the full Y and the physical order, all the previously read X bits are identified by subsequent endpoint choices except the one preceding the final unambiguous choice and the final one. Thus each true order and driving operand admits at most four X vectors (r≥2). Both driving directions have this property. Under both uniform operands H(X|Z)=r/2, since each mixed coordinate has two equiprobable orientations and each unmixed one has only one. Hence even on the full square the combined mean price must be ≥r/2−2, strictly beyond d r asymptotically. This example does not have a sparse typical mask: with tie convention zero-heavy it has exactly #{i:x_i=y_i=1} actual joint-light primes.

More robustly, allow J and Y to specify any reference permutation of the r physical coordinates. Suppose that on G the true and reference orders have a common subsequence of length ≥r−k, with arbitrary post-hoc alignment for each pair. With Y,J given there are at most

    4 · 2^k (sum_(i=0)^k binom(r,i))²

possible X on G. Record deleted slots of each permutation and a binary least/greatest choice for each missing target slot; the matched target coordinate names are known from the reference subsequence. Reading the target slots in chronological order reconstructs an actual endpoint order, and the last two unidentified X bits cost a factor four. Thus (1)–(2) apply with b≤2+k+2r h_2(k/r) for k/r≤1/2, not with the factorial cost of arbitrary unmatched coordinate names. For a fixed gap d−a−e>0 choose k/r small; even approximate physical controls cannot meet both prices on substantial mass.

For an unlabelled fixed one-driver reference scan, condition on the complete driving operand Y. The order of first informative physical queries in the reference is then fixed, while X is uniform. Thus the probability of the above long common subsequence is bounded by the same list size divided by 2^r. Moreover in any public synchronization of the two scans every coordinate not first read in both scans at the same slot contributes at least two bits to the original [semantic edit charge](integer-round-15-semantic-information-edits.md) at its first exposure: the fresh pair of bits is uniform on four possibilities independently of past exposed coordinates and of a different current coordinate in the merged uniform rectangle. Two different fresh coordinates simultaneously exposed contribute separately, one in each direction. The simultaneously first-read equal coordinates form a common subsequence of the first-read orders. This gives linear semantic price with exponentially high probability for any fixed unlabelled one-driver. The claim for general J above is a **physical order** comparison; one cannot assert fresh independent bits after conditioning on an arbitrary J.

## Optimal allocation on actual products, coordinate by coordinate

Fix any subset F of cube coordinates; set J=(X_F,Z_(Fᶜ)), where Z_(Fᶜ) denotes the product exponents on the complement. This is an actual literal control of the endpoint scan: after observing Y's current bit the corresponding X bit is available directly or by subtraction from the corresponding product exponent. Use q_z=law(J|Z=z), μ_j=law(Y|J=j) in the original square. If m_E counts mixed coordinates in E at the sampled z, then **pointwise**

    f = m_F,       t = m_(Fᶜ),        f+t = log |D_z|.

Indeed on F the true X has 2^(m_F) equiprobable possibilities given z; on Fᶜ the product alone is in the label. For a fixed x,j the allowable Y are unrestricted on F and fixed on the complement, so the row size is 2^|F|. Given only j there are 2^(|F|+m_(Fᶜ)) equiprobable Y's. The formulas follow. Also H(X|Y,J)=0 exactly, hence these controls attain (1) at ρ=1. Varying |F| produces every mesh point (|F|/2,(r−|F|)/2) in the mean-price frontier for exact recovery. They need not be optimal to within the two final undetermined bits if only the physical order rather than full X is requested. For general A the endpoints persist at J=X or J=Z: one price is exactly zero and the other log|D_z|; no polynomial-time inference is asserted.

## Opposite physical fixture: additive cube, Sidon products

For each r choose distinct odd p_i and positive steps D_i with D_i≡p_i−1 mod p_i² and D_j≡0 mod p_i² for j≠i. Set A={a_u=1+sum_i D_i u_i:u∈{0,1}^r}; the designated low valuation bits are exactly u_i. CRT distinguishes every ternary coefficient vector for sums (p_i−1 is invertible and p_i²>2), so |A+A|=3^r. Choose positive representatives of these simultaneous step classes generically to ensure |AA|=2^r(2^r+1)/2. Here is why genericity is legitimate: as polynomials in the steps, the normalized nonconstant linear factors 1+sum D_i u_i are distinct and irreducible; the zero vector gives the constant 1. Unique factorization rules out identities from distinct unordered pairs, including those involving 1. The finitely many nonzero collision polynomials cannot vanish collectively in the sense of covering the whole Cartesian CRT grid: their product is a nonzero polynomial and some tuple in any Cartesian product of infinite positive arithmetic progressions avoids zero, by induction on the number of variables.

The same endpoint protocol on designated coordinates resolves both operands, so literal Y+J still nearly recovers X. But now any actual product identifies the unordered operands. J=X has f≤1 and t=0. Thus abundant representation on the relevant product fibers, not just a small additive support or the physical scan alone, is indispensable to the converse's force. No semantic lower bound using all undesignated primes of this second model is claimed.

[Executable integer checks](../experiments/round-18-forecast-converse.js): 21,840 ordered multiplicative-cube pairs (r=2,…,7); 167,472 pointwise split-price identities; 872 reference permutations in the deletion-list bound; 1,360 CRT pairs (r=2,…,5), where the exact sum/product support sizes are (9,10),(27,36),(81,136),(243,528). A further 232,842 restricted-graph/partition checks verify (1) using only integer products: at the optimal q,μ for the restricted graph one checks |G|^(2|G|) ∏_(G) |D_z| g_zj |R_xj| ≤ (n²)^(2|G|) ∏_(G) g_z g_j for edge counts g. Neither finite experiments nor the one-deficit examples establish the independent full conjecture.