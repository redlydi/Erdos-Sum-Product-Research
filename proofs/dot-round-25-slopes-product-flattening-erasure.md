# Dyadic product flattening on one high-mixed-posterior core, and product-conditioned erasure costs

**PROVEN unrestricted necessary condition on genuine fixed-m failures; not full Slopes.** In addition to [masked-volume multiplicity](dot-round-25-slopes-sharp-mixed-erasure-volume.md), one can pay separately for the genuine numerical product and for the remaining planar equations. On a SINGLE core of 1−o(1) original collision posterior probability the actual pure product mass drops by an absolute power beyond N^{-1}, uniformly in fixed m≥8. This does not assume that the full slope set has small doubling, nor substitute a favorable slice for the failed original law.

Let H=N², p=2m, ρ=1/300000, E=E_m(U)≥N^{-ρp} for the original uniform physical law, and C=2m−1. Identify numerical multiplicative slopes with full rational prime-exponent vectors in a finite-rank free abelian group. A valuation flat means a rational affine subspace in its rational span. Constants below are absolute unless marked.

## 1. Peel low-dimensional concentration at the cost of o(1) true posterior

Put r_0=floor(log N/(16 log C)). Repeatedly remove all remaining rows of any flat of dimension ≤r_0 containing at least N^{1/2} remaining rows, until none exists. There are at most N^{1/2} pieces. Let A be the names left, α=|A|/N, and U_A the UNNORMALIZED original physical restriction. Each removed piece carries its whole point bank in every row. The [weighted low-rank coset inequality, XXIII §2](dot-round-23-slopes-common-defect-rank.md) gives for a removed piece of original mass α_j
```
 ||hat U_j||_p ≤ H^{-1/2} α_j+
                  C^{r_0/2} H^{-1/(4m)} N^{-θ} α_j^{1−θ},
                           θ=(1+1/m)/4 .
```
Different pieces may have different rational spans; use the single-coset inequality on each and sum by triangle, with Σα_j≤1 and Σα_j^{1−θ}≤N^{θ/2}. The removed norm is at most N^{-1}+N^{-3/32}. By Fourier Hölder, under the true original collision each one specified slot has probability ≤||hat U_removed||_p/E^{1/p}=o(1) of having been removed. Hence E_A:=||hat U_A||_p^p≥(1−o(1))E and the conditioned law given all names in A differs from the original collision posterior in total variation o(1). Since ||hat U_A||_p≤α, one also has |A|≥N^{1−2ρ} for large N. Its normalized row-law ν is uniform on A and every rank ≤r_0 affine flat has ν-mass <N^{-1/2+2ρ}.

## 2. A fixed power from log m scales of genuine row-product flattening

For every fixed m≥8, with the SAME positive absolute η for all these m and N sufficiently large depending on m, the original mass of the event that all 2m row names belong to A and their actual signed product is one satisfies
```
                  Π_A = α^{2m} ||ν^{*m}||_2² ≤ N^{-1−η}.          (1)
```
Here the convolution and counting ℓ² norm are in actual multiplicative exponent space; no formal torus or finite-modulus replacement is involved.

For clarity the two external inputs are ordinary additive combinatorics, NOT any full sum-product theorem. The [weighted BSG/flattening lemma, Tao, Lemma 1](https://terrytao.wordpress.com/2012/01/13/254b-notes-4-the-bourgain-gamburd-expansion-machine/) gives for a finitely supported symmetric probability ω on any discrete group: either ||ω*ω||_2≤||ω||_2/K, or some translate of a finite O(K^{O(1)})-approximate group D has ω-mass ≥cK^{-O(1)}. By [Gowers–Green–Manners–Tao, *On a conjecture of Marton*, Th. 1.3](https://escholarship.org/content/qt0f281831/qt0f281831.pdf), in torsion-free integer lattices a subset S⊂D of relative size ≥cK^{-O(1)} lies in an affine flat of dimension O(log(2K)) when |D+D|/|D|≤O(K^{O(1)}). This also COVERS D by O(K^{O(1)}) translates of one linear flat of that dimension: greedily select disjoint D-translates d+S (d∈D), all inside D+D; maximality gives D⊂X+(S−S) with |X|≤|D+D|/|S|. Thus nonflattening forces ω-mass ≥cK^{-C_1} in one affine flat of rank ≤C_2 log(2K), for absolute C_1,C_2. No assumption on heights or ambient rank.

Let λ=ν*~ν. Every convolution ω=λ^{*j}, j≥1, has at most sup_F ν(F) mass on a translate of a linear subspace F (convolve ν with the remaining probability). Take K=N^{c_0/log C}, where c_0>0 is absolute and sufficiently small that C_2 log(2K)≤r_0 and cK^{-C_1}>N^{-1/2+2ρ} for all fixed m and large N. The concentration alternative is impossible on A. Consequently each dyadic step j→2j gains K^{-2} in ||λ^{*j}||_2². Write e_t=||ν^{*t}||_2²; e_{2j}=||λ^{*j}||_2², while e_2≤e_1=1/|A| by Young. By monotonicity and the dyadic stages,
```
             e_m ≤ |A|^{-1} N^{-2c_0(floor(log_2 m)−1)/log(2m−1)}.
```
For m≥8 the displayed exponent after |A|^{-1} is uniformly positive; choose one absolute η>0 below its infimum. Multiplying by α^{2m} gives (1) since α^{2m}/|A|≤1/N. The numerical size of η is NOT claimed to be large.

There is also a simultaneous quotient form for every saturated subgroup D of rational rank ≤r_0/2. For the probability ν projected modulo D, any flat of dimension ≤r_0/2 still has original preimage of dimension ≤r_0. Repeat the argument with a smaller absolute c_0 if needed. If v is the maximum original ν-mass of a coset of D, the initial projected e_1 is ≤v and the projected e_m≤v N^{-η}. This holds uniformly over all such D on this SAME A, which may be useful for testing quotient-prediction rules. Saturation ensures that the quotient is torsion-free. It is not asserted for arbitrary high-rank defect groups.

## 3. The actual residual product at every mixed mask

Work under the normalized physical bank on A; conditioned on the true mixed collision this is exactly the original true posterior conditioned on all names in A. The prior probability of the full mixed collision divided by the prior probability of the full product collision is E_A/Π_A. Thus by (1) the true conditional probability of planar balance given genuine product balance on this core is ≥(1−o(1)) N^{-2ρm+1+η}.

For each mask of k point-only and f fully free records freeze its ordinary outside data and the specified pinned row names as in the erasure note. Let b be the independent-bank conditional probability of the required numerical product under the (normalized) A banks, and q the corresponding mixed success probability (so q≤b). On the true posterior b>0. For every fixed γ>0, with 1−o(1) of the original collision mass, simultaneously on all such masks,
```
     q/b ≥ N^{-γ} E_A/Π_A ≥ (1−o(1)) N^{-2ρm+1+η−γ}.             (2)
```
Indeed under the prior already conditioned on full product balance, freeze the data. The conditional planar success probability is precisely q/b. The event that this is smaller than N^{-γ} times its global mean costs at most N^{-γ} after further conditioning on planar success, by integrating over the product-conditioned frozen-data law. Union over 3^p masks. In particular there are at least the factor in (2) times H^{k+f}|A|^f b actual mixed completions (the latter quantity counts actual product-valid candidates). When every remaining row name is fixed, b=1: at least H^k N^{-2ρm+1+η−γ}(1−o(1)) real point completions are forced at each typical frozen packet. When b is small one must retain the b factor; it is not legal to multiply this gain by the full unfiltered physical bank. Independently the unconditional-prior estimate remains available. The split uses the same successful law as the arithmetic peeling, not merely a large product-energy set that need not carry the mixed collision.

**Boundary.** The log m dyadic gains compensate the 1/log m allowed rank cost and deliver a fixed absolute product power, not a power linear in m. The remaining planar entropy budget can still be ≍ρm. The earlier finite-moment fixture and the growing-m sharp erasure example are not ruled out, and unrestricted rational Slopes has not been proved.