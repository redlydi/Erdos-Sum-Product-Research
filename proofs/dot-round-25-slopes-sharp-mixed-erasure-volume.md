# Sharp mixed erasure volume on a true Slopes collision: abundant completions can form a high-distance code

**PROVEN universal upper-side inverse and an asymptotically matching growing-m obstruction on the actual full physical posterior. NOT a counterexample to fixed-m Slopes.** This addresses the [protected source control boxes](dot-round-24-slopes-protected-source-control-boxes.md) and [carry-entropy inverse](dot-round-24-slopes-point-adaptive-digital-carries.md): large numbers of true alternate words do not imply bounded-size switches between them. The obstructing example has genuinely large original mixed energy; it is not a planted exceptional word or an unrelated digit law.

Let H=N², n=NH=N³, p=2m and ρ=1/300000. A mixed erasure pattern freezes every slot except k slots where the row is fixed but its actual point is free, and f slots where the entire record is free. Its logarithmic prior volume is W=2k+3f. Keep the signs and the true mixed terminal. A pure permutation within the positive slots and within the negative slots is trivial. On words without repeated row names, equality of the signed record multisets means precisely such a permutation, even if a candidate alternative was not stipulated to have distinct rows: the original signed multiset has full ℓ¹ norm p, so no opposite-sign cancellation in the alternative is possible either.

## 1. Above 2ρm: actual required multiplicity on all masks of the same word

Assume E=E_m(U)≥N^{-2ρm}. For a fixed erasure pattern let q be the prior chance of the true zero mixed terminal on the free banks given the frozen data (including the specified pinned names). The unconditional chance of true collision and q<E N^{-γ} is at most E N^{-γ}, by conditioning on the frozen data. Markov/union over the ≤3^p patterns shows that outside conditional collision probability 3^p N^{-γ}, every one of those genuine fibers contains at least
```
                   N^W E N^{-γ} ≥ N^{W−2ρm−γ}                 (1)
```
physical completions. No restricted posterior law is substituted. For fixed m each γ>0 is allowed; the same calculation works at growing m whenever the error still tends to zero. A pattern selected from the observed word uses its ordinary frozen-data fiber; no additional conditioning on the selection rule is implicit.

## 2. Below 2ρm: an actual high-energy law where all nontrivial local repairs cost almost this much

For every fixed 0<ε<1, there is a sequence N→∞, m→∞, log N≫m log m, of full rational Slopes configurations of mixed energy E≥N^{-2ρm} such that on 1−o(1) of the original conditional collision words there are NO nontrivial masked repairs for ANY W≤(1−ε)2ρm. In particular for fixed-name updates the requisite number of changed point slots can be as high as (1−ε)ρm; for fully free slots it can be as high as (1−ε)2ρm/3. The conclusion concerns all masks at once, not only random independent masks.

Use the [prime-layer size regime](dot-round-24-slopes-growing-m-common-rank.md): even d→∞, N=binom(d,d/2), m=floor(d^{1/3}), and all products of exactly d/2 of the first d primes as distinct row slopes r_i, for i=0,...,N−1. V=max r_i has log V=O(d log d) by the elementary prime bound for this construction, and a product of m row slopes has ≤(m+1)^d possibilities. Put M=ceil(N^{(1−ε/2)ρm}). For each of the n labelled physical records a=(i,j), 1≤j≤H, draw an independent uniform integer X_a in [1,M]. Use the actual plane coordinates
```
              x_a=i M+X_a,        y_a=i K+r_i x_a,
              K=1+2 V N M .
```
All cross-row x intervals and y intervals are disjoint, and the chance of any within-row repetition is at most NH²/(2M)=o(1). Restrict ultimately to a draw with no repetition.

Uniformly in every draw (on the indexed law even before conditioning on distinctness), an m-fold mixed sum/product has at most
```
 Q=(1+m N M)(1+4m V N² M)(m+1)^d = M² N^{o(m)}
```
as an upper bound on its support (the expression denotes an asymptotic upper bound; constants are harmless). Thus E≥1/Q≥M^{-2}N^{-o(m)}≥N^{-2ρm} for large d. In particular the cost of normalizing a joint event to the true posterior is ≤Q, with this deterministic Q, at every draw. Also for every draw the probability of repeated row names under the true collision is at most binom(p,2) N^{-1} E^{-2/p}. Indeed freeze a specified pair of iid records with matching names (prior probability 1/N); for any fixed two labels the remaining p−2 signed slots have any specified mixed terminal with probability ≤||Û||_p^{p−2}=E^{1−2/p}, by Fourier inversion/Hölder. This true-posterior exception is N^{-1+2ρ+o(1)}.

Now sample an indexed iid original word independently of the random coordinates. Fix a resulting word with all row names distinct, any mask of u=k+f active sites of W≤(1−ε)2ρm, and any one fully specified candidate alternative allowed by it. There are exactly N^W such candidates. We claim that if its signed multiset differs nontrivially, then, on the eligible physical coordinate draws, the chance of the original true collision AND the candidate preserving the terminal is at most M^{-4}.

In fact subtract the two signed record-count vectors. If the reduced difference is supported on just one row, equality of the physical terminals is impossible at eligible draws. Every other original record (all other rows) must retain its signed multiplicity, consuming at least one of the p slots each. At most one slot remains on the disputed row, since the original has distinct names (zero slots remain if that row is absent). A replacement by a distinct record on this one slot cannot give the same abscissa. If the reduced difference has at least two row names, the two local terminal equations have linearly independent columns (c_a,r_i c_a) and (c_b,r_j c_b) in the independent variables X_a,X_b, with c_a c_b≠0 and distinct r_i,r_j. Fixed translations do not affect these columns. The ORIGINAL full-word terminal equations add two more independent rows: among the ≥p−u original frozen records, at least p−2u are not introduced by any active replacement and are outside the reduced local support. For the stated W and large d this leaves at least two, on distinct rows. Their columns in the global equations form an invertible 2-by-2 block, with zero columns in the local equations. These four planar equations together have rank four; condition on every independent X except the four pivot variables, whose values are then uniquely determined if consistent. This costs ≤M^{-4}. The required genuine product balances can be ignored in this upper bound, not in the lower bound on E. If the reduced signed difference is zero the change was the excluded permutation.

Average over iid original words and use a union bound over the masks and their candidates. The expectation, over coordinate draws, of the true conditional mass of distinct-name words having any nontrivial subcritical repair, counted only on eligible draws, is ≤
```
           Q 3^p N^{(1−ε)2ρm} M^{-4}
             ≤ N^{−ερm+o(m)}.
```
Because almost every draw is eligible, some sequence of eligible configurations has this exceptional mass at most N^{-ερm/2+o(m)}. Add the previous repeated-name exception. For example total bad posterior mass on the chosen configurations is ≤N^{-1+3ρ} for sufficiently large d. This proves the claimed all-mask isolation on the ORIGINAL high-energy law.

## 3. Above and below on the very same fibers

Call a true full word good if its row names are distinct and it has no nontrivial repair of subcritical W in any mask. For each frozen pattern, the expected conditional fraction of bad words after fixing its frozen data under the collision law is the original bad mass. By Markov followed by union over the 3^p=N^{o(1)} patterns, with true probability 1−o(1) EVERY frozen-data fiber through the sampled word has bad fraction ≤N^{-1/4}. Simultaneously (1) holds, for example with γ=1. Hence in each such actual mixed completion fiber there are at least
```
       (1−N^{-1/4}) N^{W−2ρm−1}/(p!)                         (2)
```
genuine full completions from different signed-permutation classes whenever the bound is useful. Take one good representative per class, each of size at most p!. For different representatives their point/row Hamming cost, charging 2 for a changed record with unchanged row and 3 for a changed row, MUST exceed (1−ε)2ρm: otherwise one is a forbidden local repair of the other. The same remains true after any sign-preserving reordering of the second word, whether or not that reordering keeps the chosen frozen data. Thus truly abundant alternatives above the volume threshold can form a separated code even after conditioning on exactly the same numerical product, both planar sums, pin data, and outside records.

**Limit.** Part 1 alone admits unbounded fixed-m asymptotics. Parts 2–3 vary m with N, and do not produce arbitrarily large failing configurations at one fixed m. Local compensators of bounded cost independent of m are not a consequence uniformly in m of genuine high energy and shared product/plane balance. The example does not invalidate nonuniform eventual-in-N arguments or rule out more global use of control boxes. No external full-theorem input or formal verification claimed.