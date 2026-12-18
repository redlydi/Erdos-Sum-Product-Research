# Round XX: dual p-adic transfer packing for valuation-changing translations

**PROVEN.** A dual to the [Round XIX multiplicative-transfer scale theorem](integer-round-19-transfer-scale-packing.md). Small PRODUCT support restricts the distribution of true heavy additive translations across p-valuation layers, provided many physical pairs change their p-valuation. The estimate concerns actual rational inputs of arbitrary height and does not assume that all additive overlaps change valuations.

Let U,V be finite sets of positive rationals, m=|U|, M=|V|, m,M≤n, with |UV|≤mM n^{-d} for fixed d>0. Fix a prime p, 0<e<d, and for each nonzero rational translation t define
$$
 D_t=\{y\in U:y+t\in U,\quad v_p(y)>v_p(t)\},\qquad \alpha_t=|D_t|/m.
$$
Here a negatively oriented t is allowed; the translated points are positive because y+t∈U. For any collection of t with |D_t|≥m n^{-e} and at most one t per value k_t=v_p(t),
$$
                 \sum_t |D_t|\ \le C_{d-e}m\log(2n).
$$
All constants uniform in p, t and absolute heights. At each signed direction t whose overlap has unequal valuations on its endpoints, the endpoint of strictly larger valuation belongs to D_t or D_{-t}, because v_p(t) is the smaller valuation. For at most one unsigned direction per layer, choose the orientation realizing at least half the valuation-changing overlap. If that overlap is ≥m n^{-e}, the chosen domain has ≥(m/2)n^{-e}; absorb the factor 2 and its constant entropy loss into d−e for sufficiently large n. This gives the same weighted bound (up to constants) for those unsigned directions. Overlaps of equal valuation need not satisfy this test.

## 1. Product digits become an affine two-label decoder

Fix t. Let X uniform V and independently Y uniform D_t. Put Z=X(Y+t), an element of UV. Write k=v_p(t). Since v_p(Y)>k, B=1+Y/t is a p-adic unit with first digit 1. The observed product Z/t=XB reveals l=v_p(X) exactly. Condition on l, and set A'=p^{-l}X, a p-adic unit; W=p^{-l}Z/t=A'B is the observed normalized product. Its digit at place 0 determines A'_0 exactly, since B_0=1.

Now decode least-significant-first digits j≥1 of A' and B, using the lower digits of both already revealed to the decoder. Equivalently decode raw p-adic Y at indices j+k, since multiplication by the known p-adic unit p^{-k}t to form B is a predictable invertible affine digit recoding at each next position. In base p, the jth digit of W is
$$
 A'_j+A'_0 B_j+c_j\pmod p ,
$$
where c_j is determined by the lower digits (including carry from the previous product expansion). Both coefficients of the unknown digits are invertible. Thus observed W and one of the two fine labels determine the other, and simultaneous modal compatibility plus either modal digit identifies the pair. These are precisely the one-level local decoder conditions of XIX §1. The prefixes can start below the minimum raw valuation; within D_t all Y digits up through position k are fixed zero. Inserting irrelevant trivial levels before either operand becomes distinguishable, and stopping once both finite sets are distinguished, is harmless. Conditioned on l and the two separate prefixes the actual X and Y remain independent. No conditional independence of inputs given the product is used.

For completeness the local entropy bound we need is this: if two independent fine digits have entropies h_1,h_2 and modal departure probabilities s,t', the remaining pair uncertainty given the observed affine digit is at most min(h_1,h_2), and also at most h₂(st')+s+t'+min(t'h_1, s h_2). Send the both-depart indicator, one digit on that branch, or only an orientation bit on the other nonmodal branch. Therefore whenever both departures ≤ε, the cost is ≤η(ε)(h_1+h_2) with η→0. If either is >ε, the exceptional indicator is at most the corresponding h divided by b_ε=−log₂(1−ε). Averaging over independent prefix values bounds the exceptional contribution by 2 times the product of their mean entropies divided by b_ε. This is the XIX estimate, reused here for multiplication of normalized units, not an independence assumption about actual product fibers.

## 2. Sum the aligned profiles

Define F_j to be the mean conditional entropy of the jth normalized unit digit of X given l and its prior unit digits, using X uniform V; start j≥1. Their sum ≤log₂ M by chain rule. Let G_i be raw p-adic digit conditional entropy of a uniform element of U given earlier raw digits (indices signed). Its sum ≤log₂ m. For Y uniform D_t let G^t_i be its raw profile. By conditioning the U-uniform law also on membership in D_t and dropping the complementary contribution,
$$
                 \alpha_t G^t_i\le G_i .
$$
This holds for conditional entropies of the same raw prefix partition; no assertion that a subset has the same atom probabilities as U is made.

Chain rule conditioned on the true Z, with l and the initial digit already known, and the local affine-digit decoder give
$$
 H(X,Y\mid Z) \le \eta(\epsilon)(\log_2 M+\log_2 |D_t|)
       +(2/b_\epsilon)\sum_{j\ge1}F_j G^t_{j+k}.
$$
On the other hand
$$
 H(X,Y\mid Z)\ge \log_2(M|D_t|)-\log_2|UV|
       \ge(d-e)\log_2 n .
$$
Choose ε depending only on d-e so the first upper term is at most (d-e)log₂ n/2. Multiply by α_t and use the subset-profile bound to obtain
$$
 \sum_{j\ge1}F_j G_{j+k_t}\ \ge c_{d-e}\alpha_t\log_2 n .
$$
The sum of these correlations over all chosen distinct k_t is at most (ΣF_j)(ΣG_i)≤log₂ M log₂ m≤log₂² n. This proves the claimed total overlap bound.

## 3. Arbitrary affine multipliers

The identical proof applies to a stronger setting: take an arbitrary choice of nonzero rational q_t per direction (positive if desired) and actual domain D_t⊂U such that v_p(y)>v_p(t) and q_t(y+t) belongs to a fixed target set W for every y∈D_t, with |VW|≤mM n^{-d}. Take Z=X q_t(Y+t), then divide the observation by t q_t at the start; all unit-digit arguments and entropy lower bounds are unchanged. The coefficient-height or multiplicative complexity of q_t is completely unrestricted. The overlap size is now the actual domain cardinality, not a claim about a mere algebraic line without points.

For true rich mixed-switch lines (small shore U, opposite shore V), the map v'→(u/j)(v'−(u−i)) on V from the physical anchors is one such affine transfer. If the opposite shore has a small product support with a fixed comparison shore (e.g. original A or a genuine mixed-forecast rectangle with that full deficit), the above estimate bounds total domain mass across distinct valuations of t=i−u in the valuation-dominant source subdomains. Reversing the genuine transfers exchanges the intercept magnitudes as in the actual inverse affine map and gives the corresponding output-oriented restriction. No product support for V with itself is silently assumed.

## 4. Application and limitation

In the [off-axis mixed-switch pencil refinement](integer-round-20-mixed-switch-pencils.md), when a genuine rich axis pencil yields a nonidentity within-U additive direction t, this theorem supplies a dual place-layer restriction if a sufficiently large fraction of its actual overlap pairs has differing p-valuations and the containing rectangle has the full mixed product support deficit above. Together with the XIX ratio-layer bound from the full mixed SUM deficit, one now has place-scale packing for both types of heavy direction, but with asymmetric hypotheses. Neither direction is manufactured from a mere ambient representation count.

A translation can preserve a prime valuation on all but a small part of its overlap, e.g. if all operands and translated operands lie in a fixed unit class at p. The argument does not bound such a direction at that prime; in particular one cannot count all high overlaps by summing automatically over many p. A product deficit alone can coexist with many structurally restricted additive directions. No assertion that a useful prime, or an efficient adaptive choice of primes, always exists. The simultaneous-deficit contradiction remains open.
