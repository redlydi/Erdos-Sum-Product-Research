# Two-point saturation of hereditary rainbow Slopes palettes

**PROVEN inverse, not unrestricted AC.** Set `D=N²`, let the fixed original moment be m, and write s for the upper bound on the size of any rainbow physical B_m set (at most one label per row). Under all-law Slopes failure one may take `s=floor((m!)^(1/m) N^(2ρ))`: the uniform law of a B_m set has energy at most `m! |P|^(-m)`. Distinct rows have distinct positive rational slopes, and each consists of D distinct points on its own affine line. This argument uses actual point choices and genuine B_m extension, not merely a small physical dictionary.

There is a rainbow B_m prefix Q of at most s anchors, with a reservoir of at least ND/2 actual points on unused rows, each individually extending Q to a B_m set. **Every** point of the reservoir conflicts with at least ND/(4s) reservoir points on *other* rows: while either singleton extends Q, putting both in does not. Constants hold for sufficiently large N at fixed m. The very same Q supplies short, two-point, exact mixed certificates for all these edges, and each certificate necessarily involves both free endpoints. The result holds on any adversarially restricted family of R rows with H arbitrarily prescribed actual points per row, replacing (N,D) by (R,H), whenever R is sufficiently larger than s (e.g. R≥8s+8). The cap s refers to the original failure, not the restricted size.

## A greedy stopping argument

Start with Q empty. Among unused rows keep available precisely those points v for which Q+v is B_m. If the pool has at least RH/2 points and contains a point with fewer than RH/(4s) distinct-row conflicts inside the available pool, adjoin this point. Delete its own row (cost at most H) and all its conflicts. Other available points stay available; this follows from the definition, not an independence approximation. After at most s additions the total losses would be at most sH+RH/4<RH/2. With a nonempty available pool at size s we could exceed the cap, a contradiction. Hence the process stops earlier with the claimed pool and minimum distinct-row conflict degree. For m=1 in a legitimate large configuration the cap hypothesis is false.

## Exact row matching for each anchored word

Orient the conflict edges, once per undirected edge. A forbidden m:m equality after cancellation yields
```
 a L(v) + c L(w) = Σ_{i∈Q} b_i L(i),
 L(v)=(1,x_v,y_v,(ord_p(r_v))_p).
```
Here a,c are signed nonzero integers of absolute value at most m: if either vanishes, a single extension would already be forbidden (pad to m if needed). The coefficient weight is `||b||_1 ≤ 2m-|a|-|c|` and `Σ b_i=a+c`. Order rows externally and orient towards the larger row for definiteness. Fix one certificate per edge. A common ordered coefficient pair (a,c), at cost only a factor depending on m, covers ≫_m (RH)²/s edges.

For fixed b, the multiplicative-coordinate equation `r^a u^c=∏ r_i^{b_i}` determines u from r and r from u, even for signed nonzero a,c, by positivity. Once the two rows are known, the additive equation prescribes the sum of two scaled points on nonparallel affine lines, whose decomposition is unique. Thus this same b labels at most R edges in total, one per ordered initial row and one per ordered final row. It is a matching between the two copies of the direction set, not just between copies of the point set. In particular at least ≫_m RH²/s *distinct* b are needed for this color (a,c).

There are ≫_m R²/s ordered row pairs each supporting ≫_m H²/s edges with this same (a,c): pairs below a sufficiently small fixed multiple of H²/s cannot contribute half the edges. On each rich pair, augmented-slope words b obey the same fixed valuation and coefficient-sum constraint, and are all distinct. If u_Q denotes the nullity over Q of the augmented valuation columns of Q, the projection onto u_Q pivot coordinates for the kernel is injective on each of these affine solution sets. Consequently on every rich pair,
```
 (1+u_Q)^(2m-|a|-|c|) ≫_m H²/s .
```
Together with the total distinct-word bound this also yields `(1+|Q|)^(2m-|a|-|c|) ≫_m RH²/s`. These counts do not amount to a large low-rank direction flat.

## Cartesian grids of genuine two-point relations

For each rich row pair let η be the density of its fixed-(a,c) graph; η≫_m1/s. For any fixed h with ηH ≥ 2h, choose h distinct points of the first row uniformly. The expected number of common second-row neighbors is `Σ_y binom(deg(y),h)/binom(H,h)`; by convexity/discrete averaging this is at least `H(η/2)^h` (with harmless rounding when ηH=2h). Thus the graph contains a complete physical h-by-Ω_{m,h}(H/s^h) bipartite grid. For the original R=N,H=N² the second side is polynomial for every fixed h<1/ρ, independent of how large the original fixed m is. No independence of different row pairs is assumed.

Write b_ij for the distinct anchored words of a grid. For every rectangle,
```
 e=b_ij-b_ij'-b_i'j+b_i'j',      Σ e_t L(t)=0.
```
Either e=0 coefficientwise or ||e||_1 ≥ 2m+2: its coordinate sum is zero, so a shorter nonzero relation would contradict B_m on Q. In particular if `4(2m-|a|-|c|)<2m+2`, the entire matrix is formally separable, `b_ij=b_i1+b_1j-b_11`. Without that inequality, any nonformal rectangle requires a long genuine anchor relation. This is different from postulating one sparse representative per output without B_m control.

**Limitation.** The prefix and its reservoir need not be the same on different restricted inputs. We cannot force large |a|+|c|, a common row pair across different prefixes, or any excessive number of the short slope words above at large fixed m. In particular this inverse does not prove that the maximal-palette escape always wins or make the projection at the original multiplicative pin nonexceptional. Astra's [pin/jet bound](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/605e7a0d0697427c77049e6c28ab3d9982fe3093/proofs/astra-round-15-projective-pins.md) applies to iid conditional laws; the conflict edge distribution here is not such a law. No transfer to its original collision energy is asserted.