# A fixed-word secant dictionary pays simultaneously for planar multiplicity and slope product

**PROVEN.** In [original Slopes](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/605e7a0d0697427c77049e6c28ab3d9982fe3093/proofs/affine-collision-test.md), let U be uniform on all NH physical records, N slopes and H=N² distinct points on each actual affine line. Let E=E_m(U), m≥2 fixed. Write σ_i=+1 on the first m slots and −1 on the other m. Two conclusions are (i) a direct finite-moment upper bound on this very uniform law, using at most 2m actual row names to describe the slope product multiplicities, and (ii) high-probability localization on the true uniform collision under E≥N^{-2ρm}. A consequence is a near-N^{-m} canonical bound for arbitrary row-specific rational images with short inputs. This is not a full Slopes proof.

### 1. The paid dictionary

For named slots B⊂[2m] with specified rows, put P_B=Σ_{i∈B}σ_i C_{r_i}, the actual planar Minkowski sum, and let D(B) be the occurring row directions which are nonvertical secant slopes of P_B. The nonzero differences of P_B do not depend on the σ_i, since each C−C is symmetric. For any remaining signs and u>0 let
```
 T(B,u)=N^{−(2m−|B|)} # { (r_i)_{i∉B} ∈ D(B)^{2m−|B|} : ∏ r_i^{σ_i}=u }.
```
For the empty remaining list take T=1_{u=1}. Define I_B as injectivity of the signed Cartesian sum of actual row point draws on B; a repeated row name is allowed in the definition. Then
```
 E ≤ Σ_{∅≠B⊂[2m]} H^{−|B|} E_{rows of B}[1_{I_B} T(B, ∏_{i∈B}r_i^{−σ_i})].      (1)
```
Here B is allowed to be the entire index set; all row names sampled for the expectation are iid uniform. No deletion of multiple occurrences or division by an unreported search cost.

Proof: fix the original word of 2m row names and extend some injective subset greedily to a maximal injective B. Singletons are injective. For each i outside B, adjoining C_{r_i} destroys injectivity. Two witnessing tuples with equal sum must use two distinct i-points; otherwise their B-entries agree by injectivity. Their nonzero i-secant is a difference of two actual B-sums up to sign, so r_i∈D(B). Conditional on this word and the point draws outside B, the two real coordinate equalities determine at most one assignment of the |B| points. Thus they cost H^{−|B|}. The slope-product condition is still the actual exact one. Sum over B (or take a deterministic maximal choice first and subsequently drop that selection test) and condition on B row names to obtain (1). The test in (1) overcounts possible rows by discarding whether the exact *length* of one of their secants works, not by using hidden witnesses at no cost. One can shrink D(B) to rows with an actual nonzero secant in P_B−P_B without changing the proof.

In particular, with μ_D=N^{-1}Σ_{r∈D}δ_r on positive rationals, Fourier inversion and Hölder on normalized Haar give
```
 T(B,u)≤||hat μ_{D(B)}||_{2m}^{2m−|B|}.
```
This uses the signed k-fold moment coefficient of one scalar law and is uniform in u; the exact T in (1) can be sharper.

A useful convention: when there are two different row directions in the full word, choose an injective pair in those directions first and extend it (nonparallel lines have injective pair sum). Then t=|B|≥2 on these words. The all-equal words contribute at most N^{1−2m}/H by pinning one planar draw, while the slope product is automatic there.

### 2. A direct quantitative row-chart theorem

Assume every row's x-values lie in an arbitrary row-specific rational image
```
 x=F_r(u_1,...,u_a),    Hgt(u_i)≤N^C,
```
where the arity a, numerator and denominator degrees of F_r, and C are fixed; the rational coefficients have **no** height bound. Evaluations use nonzero denominators. Arbitrary subsets of each image are allowed. No common generators, steps, rational charts or intercepts are imposed across rows. The number of actual points per row remains H=N². Then
```
 E_m(U) ≪_m N^{−m−3+o(1)}+N^{−2m−1},          m≥2 fixed.     (2)
```
For each word prefix B of t named rows, a secant direction of P_B is
```
 r = [Σ_i σ_i r_i(F_i(u_i)−F_i(v_i))] / [Σ_i σ_i(F_i(u_i)−F_i(v_i))].
```
Only finite quotients are used. Upon clearing the finitely many denominators this is a ratio of two fixed polynomials in a bounded number of short rational parameters of bounded degrees. The coefficients depend arbitrarily on these particular row names, not on the direction being represented. After writing each parameter as a reduced fraction and homogenizing, the outputs are ratios of two common rational linear forms on a fixed-dimensional integer monomial vector with entries ≤N^{O_{a,C,m,deg}(1)}. Hence the [Round XIII slope-carrier moment estimate, §§1–2](dot-round-13-sublogarithmic-slopes.md) gives uniformly
```
 ||hat μ_{D(B)}||_{2m} ≤ N^{o(1)} sqrt(|D(B)|)/N ≤ N^{-1/2+o(1)}.
```
This appeal needs only the unweighted bounded-dimension carrier theorem, not an external proof of ES or a many-law solution. Measure is normalized by N even for a sparse D. Apply (1), with the t≥2 convention, and sum its bounded number of terms: each is ≤N^{−2t−(2m−t)/2+o(1)}. The all-equal term above finishes (2). In particular full canonical uniform iid AC holds for these configurations at every fixed moment. This strengthens the quantitative canonical conclusion, not the claim of unrestricted AC; previous work had the related existential Slopes result for row-local progression subsets.

More generally if D(B) is covered by at most L_t short-parameter bounded-complexity rational charts for every relevant B of size t, the same term costs at most N^{-2t}(L_t/N)^{(2m−t)/2}N^{o(1)}, capped by N^{-2t}. Assign each covered row to one chart, use the carrier bound on each disjoint subset, sum the Fourier norms and apply Cauchy. No regularity is needed from the target rows not in B.

### 3. What is observable on a true collision, without the row model

Fix an integer q between 1 and m. For a row word let t_* be the largest size of any injective Cartesian subset of its slots. The unconditional probability of the whole signed collision on words with t_*>q is ≤H^{-q−1}; condition on the word and pin an injective set of its slots after the other draws. Consequently, under E≥N^{-2ρm}, q=floor(ρm) suffices for t_*≤q with probability 1−o(1) (if q<1 the displayed estimate itself contradicts failure). Choose deterministically a maximum injective B given the row names. Expose a uniformly random q of the 2m original records. Conditional on the original word with t_*≤q this contains all t_* members with probability ≥1/binom(2m,q), independent of N. On that event **all 2m−q hidden slopes** belong to one member of the reveal-computable constant-sized menu {D(B'):∅≠B'⊂revealed slots}. The hidden identities of B need not be paid separately: a union over ≤2^q choices was displayed. For true incidence one may use the exact-length version of D; the whole row sets are known from the revealed slope names and original input. The output is a menu of row sets, not a reconstruction of actual hidden point or slope tuples.

For example, on failure the claimed constant-probability event cannot be supplied by only candidates each coverable by N^{1−4ρm/(2m−q)−ε} bounded-complexity short-parameter rational charts. Conditional on the revealed records and any fixed candidate choice, the probability of all hidden terms restricted to such a cover AND of the prescribed product (even ignoring its plane) is ≤N^{o(1)}(L/N)^{(2m−q)/2}. Divide by E and take the bounded union. Thus at least one of the actually successful dictionaries is not so coverable with positive probability. If D varies with the reveal one can choose its best cover canonically, since the finite set of row subsets has finitely many possible occupied chart pieces. To contradict failure by this test one must prove that every potentially successful D is cheaply coverable, or virtually exclude successful expensive D on the true law. Mere inability to find one proves nothing. Neither exclusion is established for arbitrary configurations. This argument differs from just issuing a prefix conflict certificate: the record probabilities here come directly from the iid full law by conditioning, and the number of hidden slots predicted is 2m−q on the same collision.

### 4. A high-multiplicity, observable terminal and genuine rich-line source variant

The preceding forecast also yields a high **weighted** moment on one of its genuinely successful dictionary restrictions. Indeed condition in the unconditioned iid model on the q revealed records. Their entire signed product and planar sum are known, so the residual u,v for the 2m−q hidden slots is now known *to the predictor*, unlike a residual computed using any other hidden points. For each of its ≤2^q candidate D, let W_D(u,v) be the unnormalized probability that the remaining signed iid word lies in D and exactly hits this residual in all three coordinates. On typical true collisions there is a successful candidate as above with constant probability (at least (1−o(1))/binom(2m,q)). The true collision probability of success for any candidate with W_D<c_m E is ≤c_m per candidate: fix the reveal, bound by c_m E under the unconditioned model, then average and divide by E. Choosing c_m sufficiently small, on an event of constant collision probability a genuinely successful candidate has
```
 W_D(u,v) ≥ c_m E,  hence at least c_m E (NH)^{2m−q} true completions at that known terminal.
```
With λ_D the restriction of the full physical law (row addresses included, no renormalization), signed Fourier inversion shows W_D≤||hat λ_D||_{2m}^{2m−q}. Its norm is at most that of the restricted scalar slope measure μ_D by projection of balanced 2m-tuples. Thus for the very same D, its physical and its slope Fourier norms are both ≥(c_m E)^{1/(2m−q)}; its large slope moment is not just an abstract support lower bound. If desired one may keep the witnesses B of maximum rank as hidden *annotations* when proving this statement: bound the excluded events by the same upper bound for all successes on that B's identified D. One does not reconstruct the hidden maximum test.

There is a rich-line variant with explicit loss. Fix 1≤Q<H. Call B admissible if for every nonempty subset of its slots and every assignment of signs, its actual signed Cartesian sum has maximum point multiplicity ≤Q^{size of subset}. This is a property of the specified row names alone. For a maximal admissible B and any remaining i, some subset of B together with i violates that bound. Its other s sources have ≤Q^s representations at each target; >Q^{s+1} total representations therefore imply >Q **distinct actual points** of row i in a single translate of their signed sum. (The empty source cannot produce a violation.) Bad signs at slot i are absorbed by reversing all source signs, and the sum can be padded using fixed actual points on unused B slots, changing only the translate. Accordingly use the new D_Q(B) consisting of directions whose actual row has >Q distinct points in one translate of one signed sum on B. In (1) replace H^{−t} by (Q/H)^t, I_B by admissibility, and D(B) by D_Q(B). The proof is identical: multiplicity of the fixed signed planar balance on B is at most Q^t, and the exact slope-product residual remains unchanged. One can use the proof even if Q=1; the rich-line requirement then means two target points with a true common translate. We did not drop multiplicity by compressing these sets to their lines.

For Q=floor(N^η), choose 0≤η<2 so that q=floor(2ρm/(2−η)) satisfies 1≤q≤m; not every η near 2 meets this restriction. The probability under true failure of maximum admissible size >q is ≤(Q/H)^{q+1}/E=o(1). The same q-slot random reveal and bounded union yield **all** hidden slopes in a single candidate D_Q and W_{D_Q}(u,v)≥c_m E at the reveal-known residual with constant probability. Every hidden target row now has an actual >Q-point translated block from one of the source signed sums on that same candidate B. The signs, translates and witnessing block points may depend on the target; they were not given to the predictor. In particular with η=1 the predictor uses only floor(2ρm) revealed slots and sees a genuinely successful restriction to N-rich row directions with polynomially many true terminal representations. The loss is in the number of source rows, not free information about the translates. This strengthens the interface but does not itself control the unrestricted word multiplicities.

**Boundary.** A short list of input *row names* need not have numerically few secant directions. Even two prescribed nonparallel real/rational rows with arbitrary clouds can encode N directions: for a nonzero x-gap 1 on r_0 and each r≠r_0,r_1 prescribe x-gap (r−r_0)/(r_1−r) on row r_1. Their planar sum differences have slope r. Both clouds can accommodate these gaps from a common anchor, be extended to H points, and translated to avoid all coordinate coincidences. This one-prefix example does not model all-law failure or force high true terminal weight. The missing result is a uniform control of weighted product completions in typical genuinely successful short secant dictionaries, not the formal existence of a short prefix. No new Lean certification or independent unrestricted Slopes result.

**Finite checks:** experiments/round-21-slopes-secant-word.js checks the exact per-word and summed bounds with signs (+,+,−,−), five physical fixtures at N=2,3 and Q=1,2,3 as applicable, 275 row-word cases and 1356 verified rich-line extensions. For N=3 the same exact collision count 2439 is bounded by the three computed numerator bounds 12636, 33048 and 86994. No finite check replaces the proof.
