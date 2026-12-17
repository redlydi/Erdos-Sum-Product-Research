# Round XIX: product-conditioned rate distortion for operand ratios of arbitrary height

**PROVEN.** This is a new elementary transfer of the [independently checked low-relative-height ratio estimate on the read-only companion branch](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/99eaf14c6c9908eca4ee22d944ee1147454f9a95/proofs/dot2-arbitrary-height-product-collisions.md), not a new proof of that input. Let U,V be finite sets of positive rationals, m=|U|, M=|V|, m,M≤n. Let G⊆U×V be an arbitrary set of g>0 true ordered pairs, let P={uv:(u,v)∈G}, and assume
```
|P| ≤ g n^(−d),     g ≥ θ mM.
```
Here d>0 is fixed and one can use any positive density parameter θ≤1. Sample (X,Y) uniformly from G and let Z=XY. The zoom radius n^C, for fixed C, refers to multiplicative *rational height*, h(a/b)=max(a,b) in lowest terms, not to ordinary numerical size. No height limit is imposed on U,V or the forecasts.

A forecaster told Z may choose an arbitrary list of up to K positive rational centers λ, potentially an entirely different list for every product. It succeeds if h((X/Y)/λ)≤n^C for at least one of its listed λ. Its success probability is at most
```
min(1, θ^(−1/2) K^(1/2) n^(−d/2+o_C(1))).
```
In particular even a product-dependent list of n^(d−ε) relative-height forecasts succeeds on only n^(−ε/2+o(1)) mass on a full rectangle. The same holds for forecasting the first operand X within rational-height radius n^C rather than the ratio: simply replace the success test by h(X/λ)≤n^C below, with the low-ratio parameter enlarged to 2C.

**Low-ratio input.** For any finite W of n^{O(1)} positive rationals, the sum of r_{W/W}(q)^2 over h(q)≤n^{O(1)} is ≤|W|² n^{o(1)} when |W| is polynomially large in n. Here m,M≥n^d: each product in the graph has at most min(m,M) preimages, and g/|P|≥n^d. Thus the cited bound applies uniformly using C/d instead of C when the cardinality argument is m or M. For arbitrary polynomial-sized sets in the upper-bound statement one can alternatively separate |W|=n^{o(1)} by trivial estimates. Cauchy gives
```
Σ_{h(q)≤n^C} r_{U/U}(q) r_{V/V}(q) ≤ mM n^{o_C,d(1)}.
```
The constants in o(1) throughout may depend on fixed d,C, not on G or on centers. This is a statement on actual ratios, not the height of the product Z.

**Proof.** For each z assign every successful pair to one of the eligible centers by deterministic tie-breaking; let a_{z,i} be the cell counts. If uv=u'v'=z and both ratios fall in the same height ball about λ, then
```
(u/u')²=[(u/v)/λ] / [(u'/v')/λ].
```
The rational-height product inequality and h(w²)=h(w)² show h(u/u')≤n^C. For operand forecasts directly one gets h(u/u')≤n^(2C). All the ordered pairs of factorizations counted by Σ_{z,i}a_{z,i}² are distinct, since we assigned each success to just one center. They have u/u'=v'/v=q for a low-height q, so their number is at most mM n^{o(1)} by the input. The number of cells is at most |P| K. Cauchy followed by g≥θ mM now gives
```
(Σ a_{z,i}/g)² ≤ |P| K mM n^{o(1)}/g² ≤ θ^(−1) K n^(−d+o(1)).
```
Independent public randomness cannot help because the bound holds after fixing it. An alternative variable-list version substitutes Σ_{z∈P}K_z for |P|K; this is a sum over distinct bins, not over their original pair masses.

**Conditional information loss with side information.** Suppose a finite or countable message T, possibly randomized and depending on the pair, allows a single center to be output using (Z,T) with success probability at least 1−η. For θ=n^(−o(1)), it must satisfy, in bits,
```
H(T | Z) ≥ (1−η−o(1))(d−ε) log₂ n
```
for every fixed 0<ε<d. Indeed retain, separately per z, the K=floor(n^{d−ε}) most probable messages given z. Their forecasts make a permissible list, so the probability of simultaneous decoding success and a retained message is at most n^(−ε/2+o(1)). Every message outside these K has conditional probability ≤1/K. Thus at least 1−η−o(1) total mass pays surprise ≥log₂ K. Public independent randomness may be included in the conditioning and fixed first. In particular for uniform success 1−o(1), the asymptotic entropy charge is ≥(d−o(1))log₂ n (in the liminf sense). This is a converse for *approximating actual operand ratios or operands at bounded relative height*, stricter than guessing the exact pair. It does not exclude cheap forecasts of different functions, such as a residue, a p-adic minimum, or a coarse unit profile that leaves widely separated factorizations possible.

This obstruction uses the product deficit alone and survives arbitrary product-dependent choice of centers, restricted pair domains, and nonuniform side messages. There is still no argument forcing a bounded-height ratio approximation from the independent sum deficit.
