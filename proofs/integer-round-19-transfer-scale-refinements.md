# Round XIX: graph projections, first-unit names and a sharp local/global distinction

Use the local decoders, notation and grids from [transfer-scale packing](integer-round-19-transfer-scale-packing.md). In this note a graph is an arbitrary set of actual operand pairs, not a graph selected independently of the digits. All logs in the entropy proof are base two.

## No rectangle or independence after restriction is needed (PROVEN)

Let A,B be finite sets of positive rationals of size at most n, N=|A||B|. For each q in a finite positive rational menu, choose its OWN graph G_q⊂A×B of density β_q=|G_q|/N>0 and let S_q={x+qy:(x,y)∈G_q}. If each |G_q|/|S_q|≥n^δ, δ>0, then

    Σ_q β_q ≤ C_δ log(2n)

whenever the q have distinct v_p(q) at a chosen prime p, or lie in distinct real shells [L^k,L^(k+1)) with the common L from the companion paper. In the first-unit refinement below we give a third option. Each G_q can depend adversarially on the coefficient, including on both entire operands. Variation of a translation b_q in the observable x+qy+b_q has no effect on the conclusion.

In particular, when |A+A|≤n^(2−d), these scale conclusions apply with h(q) replaced by the maximum over rational shifts b of |{y∈A:qy+b∈A}|, under the same h≥n^(1−τ) cutoff. Take the graph of all independent choices x∈A and y in such a domain: the q-projection lies in (A+A)−b. Taking a maximum over all per-slope translations within this corollary does not require the translations or overlap domains for different q to agree.

### Proof by universal reference costs

Work first with independent uniform reference X∈A, Y∈B. At aligned prefixes, let U,V be their respective fine labels b0 levels forward, with local laws μ,ν; target labels advance one level. Let f_i,g_j be the respective reference fine entropies averaged over prefixes (Σf,Σg≤b0 log n). For any graph, the uniform law on it is the reference joint law conditioned on membership. Though independence then fails, the same following *prescribed* local messages decode target labels with the observation Z=x+qy.

If the modal departure probability s for μ exceeds ε, specify V using ν; if t for ν exceeds ε but s≤ε, specify U using μ. The assigned negative-log-probability costs are nonnegative, with local reference expected cost at most 2 H(μ)H(ν)/b where b=−log(1−ε).

If s,t≤ε, send the both-depart flag with reference probabilities st,1−st. If both departed send U using μ conditional on nonmodal. If not both and Z is compatible with simultaneous modal fine labels, no message is needed. Otherwise one orientation bit suffices. For each pair and each level the latter bit is used only if one input's actual fine label has conditional reference probability at most ε. For a fixed true input x, the sum along its whole reference path of the fine-label surprisals is at most b0 log|A|: each successive one-level surprisal is counted at most b0 times and the unblocked sum telescopes to log|A|. Similarly for y. Thus the *total orientation cost is bounded pointwise*, including on any selected graph, by 2b0 log n/log(1/ε).

All other low/low costs are nonnegative and have local reference expectation at most C H(μ)H(ν) for an absolute C. Indeed h₂(st)≤t h₂(s)+s h₂(t)+2st; s≤(ln 2)H(μ), t≤(ln 2)H(ν) from modal min-entropy, and st H(μ|nonmodal)≤tH(μ). Zero-probability prescriptions are only used on impossible events; the zero-departure case is interpreted by continuity. Independence of the two prefix values under the reference law gives an unconditional per-level bound C_ε f_i g_(i+k) for the non-orientation cost. Dominating the graph law by β_q^(−1) times the reference transfers every such nonnegative cost to that graph.

For rigor there is no rounding overhead for tiny flag probabilities at arbitrarily many empty levels. At each step the true conditional message entropy is at most its cross-entropy against the prescribed reference probabilities known at that context; this remains true after conditioning on Z and prior decoded target prefixes. The messages determine the targets; summing their entropy bounds is justified by chain rule. With independent reference alphabets fixed, the resulting inequality under the actual uniform graph law is

    log(|G_q|/|S_q|) ≤ H_G(X,Y|Z)
             ≤ 2b0 log n/log(1/ε) + C_ε β_q^(−1) Σ_i f_i g_(i+k).

Choose ε for 2b0/log(1/ε)≤δ/2 and sum over distinct alignment shifts as in the companion note. This proof in particular does not condition individual actual summands on having independent switched partners.

### Residue-sensitive packing (PROVEN)

At a fixed prime, suppose each nonempty one-step digit node of the physical reference A and B has at most K possible F_p digits. Ratios may be selected with distinct pairs (v_p(q), ac_p(q)), where ac_p(q)∈F_p^* is the leading unit. Then the graph theorem holds with right side C_δ K^4 log(2n). More precisely K^4 can be replaced by any uniform upper bound for the number of slopes causing a local collision on a pair of physical child supports. If this bound is zero, every local sum is injective and no graph has the stipulated deficit.

Proof: at each fixed pair of prefix values with respective child supports U*,V*, local loss is zero unless two distinct pairs satisfy u+cv=u'+cv'. The equalities force u≠u', v≠v', hence each ordered choice names at most one c. There are at most K^4 eligible c in F_p^*. The decoder knows both supports; use zero messages on injective nodes. In the preceding reference-cost proof all non-orientation costs at a prefix pair can be multiplied by that exceptional-slope indicator. After weighting with β_q this bound no longer depends on the restricted law. For each shift and prefix pair sum over the actual leading units before averaging: each contributes identical local upper bound but at most K^4 units contribute. This proves the assertion. This does not claim that a prime with small branching and separated leading units exists for every rich menu.

## Why place projections need not separate the many rich directions (PROVEN)

For any fixed small e>0 and fixed 0<γ<1 choose a sufficiently large integer M, depending only on e,γ. For each r take r distinct primes p_i between T and 2T with T a common power of two, and set g_i=p_i/T. Their choices can be made so that the monomials g^a with a∈{0,…,M−1}^r form an additive Sidon set, including repeated summands. Indeed distinct unordered pairs of exponent vectors give a nonzero polynomial in r variables expressing the difference of the corresponding monomial sums after substituting p_i/T; no monomial coefficient vanishes identically apart from term cancellation. For fixed r,M and T the degrees and number of exclusions are bounded independently of T. There are arbitrarily many primes in [T,2T] along powers of two (e.g. by the prime number theorem). A nonzero polynomial of total degree D vanishes on at most D times the (r−1)st power of the size of a finite Cartesian alphabet, by induction/root counting. Include the equal-prime diagonals among the exclusions and take T large. In particular T can exceed any desired function of n=M^r.

Let A be these monomials scaled by a common denominator to positive integers, so |A|=n, |AA|=(2M−1)^r≤n^(2−d) for any prescribed d<1 once M is chosen large. The ratios q=g^b, 0≤b_i≤floor(M/4), are physically distinct by prime valuations. Each has h(q)=∏(M−b_i)≥n(3/4)^r≥n^(1−e); there are ≥n^γ such directions if M is large enough. Yet across the ENTIRE menu the individual v_(p_i) take at most M values; v_2 takes at most Mr+1 values since all denominators T are equal; all other valuations are zero. All real ratios lie in [1,2^(Mr)], covering only O_M(1) polynomial-width shells. Relative heights between distinct directions exceed any prescribed power n^C if T>n^C, since some p_i divides the reduced numerator or denominator of their quotient. Thus polynomially many heavy directions, even pairwise globally huge, need not force many layers at any single finite or real place. This example has *maximal additive support*, not both deficits and not opposite flat codes for all its operands. It need not have sparse unit-sensitive names at a high-branching prime.

An additive support deficit genuinely forces placement of the transfer scales, but the available unrestricted arguments do not force a separated place among the rich ratios, nor bounded rank of the residual p-adic units.
