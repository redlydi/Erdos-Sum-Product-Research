# Round IX: Crossed rough common divisors in actual product fibers

**PROVEN.** Let A⊂Z₊ have n elements, and suppose |A+A|,|AA|≤n^(2−δ). Put G=gcd(A), H=gcd(A−A), with n≥2. For each fixed 0<ε<δ there are c,κ>0 such that all but n^(1−κ) vertices have at least n^(δ−ε) neighbors b≠a satisfying both
`
 omega(gcd(a/G,b/G,|a−b|/H)) ≥ c log n,
 r_{A/A}(a/b) ≥ n^(δ−ε).
`
This is an affine-gap-normalized common-divisor condition; it does not assert that a random edge in A² is rough.

For xy=x'y' and distinct nonswapped choices write x=u d, x'=v d, y'=u e, y=v e with coprime u,v. Then G|d,e. Both u(d−e) and v(d−e) are divisible by H and d≠e, so H|(d−e). Thus u divides every term in the gcd for (x,y'), and v every term for (x',y). Their ratios agree, x/y'=x'/y=d/e. Distinct crossed pairs coming from a fixed anchor yield distinct neighbors. The [linear Hamming packing](integer-robust-prime-blocks.md#hamming-packing-in-almost-every-product-fiber) of M≥n^(δ−ζ) first factors gives, after anchoring one ordered pair and removing its swap, at least (M−2)/2 rough neighbors of one of its two endpoints: the two coprime sides of each reduced ratio together have ≥c' log n primes. Taking one orientation per unordered factorization in the entire packing also leaves ≫M vertices; all their scales give representations of that product, but ratios across two packing elements need not be popular solely from the packing argument. The popularity-and-degree assertions follow from the posterior version below.

## Quenched anti-concentration and arbitrary gauges

For each product z take its largest valuation Hamming ball of radius t=c₀ log n in the first-factor fiber. The union of these cells has at most n^(2−κ₀) edges, for sufficiently small constants c₀,κ₀ depending on δ. Otherwise uniform edges of this graph have H(X|XY)≥(δ−κ₀)log₂ n by product support while the [hereditary cluster entropy estimate](integer-robust-prime-blocks.md#hamming-packing-in-almost-every-product-fiber), with diameter 2t and one cluster per z, gives strictly less than δ log₂ n/2. Thus two independent conditional replicates (X,Y),(X',Y') from a product sampled from uniform A² are within distance t with probability at most n^(−κ₀). This is a weighted bound on large local balls, not merely the existence of a packing.

Write μ for the distribution of the crossed edge (X,Y'); by symmetry the other crossed edge has the same law. Swapped replicas have probability |AA|/n²≤n^(−δ) and are discarded (they can give a diagonal crossed edge even when far). On the high-probability far and nonswapped event at least one is rough in the normalized gcd above. More generally the crossed edges have the same raw quotient q, and their scales on that ray are separated by the identical Hamming distance. Thus for any separately prescribed q-dependent scale gauge and any Hamming ball center for the rescaled points, the two edges cannot both be in balls of radius t/2 around the common per-ray center. At least half the crossed mass, less a polynomially small error, lies outside those per-ray balls. Gauges can be of arbitrary height and chosen separately on every ray.

For ordered (a,b), the exact crossed law is
`
 μ(a,b)=n^(−2) ∑_(z∈aA∩bA) 1/r_Z(z).
`
Under the original sampling, products with r_Z(z)<n^(δ−ζ) have probability ≤n^(−ζ). On the retained products μ(a,b)≤n^(−2−δ+ζ)|aA∩bA|. Since |aA∩bA|=r_(A/A)(a/b), crossed mass from slopes with multiplicity <n^(δ−2ζ) is at most n^(−ζ). Hence a fixed positive mass lies on rough crossed edges of popular slopes, and the sum of their ratio multiplicities is ≫n^(2+δ−ζ). In particular there are ≫n^(1+δ−ζ) such ordered pairs, since each weight is ≤n. For the degree statement take any B of ⌈n^(1−κ)⌉ hypothesized low-degree vertices. Its inherited deficit is at least δ_B=(δ−2κ)/(1−κ), ignoring a harmless rounding gain. Apply the mass bound to B choosing ζ,κ small: its graph has average degree ≫|B|^(δ_B−ζ)≥n^(δ−ε), its popular ratio threshold scales to ≥n^(δ−ε), and the cutoff c log n is obtained by reducing c. B's G,H are multiples of A's so every certified gcd prime remains. This contradicts B having all low degrees.

The previous section yields a special-class criterion without a raw height cap: if every normalized nonzero difference has o(log n) distinct prime factors (or the resulting rough common-gcd graph has insufficient degrees), simultaneous deficits are impossible. The crossed weighting and popular ratio condition are essential in the unrestricted argument.

## REFUTED: the bare hereditary rough graph does not conflict with small sums

Fix r and assign disjoint sets of L arbitrary large odd primes to each coordinate i∈[r] and bit e∈{0,1}; write Q_(i,e) for their products. Choose by CRT x_ε=b+∑ε_j d_j with x_ε≡ε_i−e mod Q_(i,e). Add common positive multiples of the total modulus to ensure all entries positive. The residues distinguish all ternary digit-sum words, so |A+A|=3^r for n=2^r. Translate the entire cube by one sufficiently generic integer multiple of the modulus to ensure product-Sidon: equality between distinct unordered pair products after translation either rules out one translation or has equal original sums and unequal products. Thus |AA|=n(n+1)/2. In every induced B, if two vertices agree at e in a B-varying bit then Q_(i,e) divides both entries and their difference, but no prime of that block divides G_B or H_B since the bit takes both values in B. At most one other vertex is differing from a given vertex in all B-varying bits. Consequently the rough normalized gcd graph on every B has min degree ≥|B|−2, even with arbitrary large L. This falsifies using that graph and small sums alone; it has no true product deficit and is not a counterexample to Erdős–Szemerédi.

## Third-moment dichotomy for the unweighted ratio energy

Write E=∑_z r_z²=∑_q M_q², M_q=r_(A/A)(q), and W₃=∑_z r_z³. Let C count equal-product ordered collisions whose first factors are Hamming-close at radius 2t, with t chosen small as above. Write C_z for the fiber count. Quenched anti-concentration gives ∑ C_z/r_z≤n^(2−κ). By Cauchy and C_z≤r_z², C≤n^(1−κ/2)sqrt(W₃). For arbitrary centers of ratio gauges let B_q be the largest size of a radius-t scale-ball in the q fiber. Then ∑ B_q²≤C: two scale choices on the same ray give an ordered product collision via crossing and distance ≤2t, with distinct source data recovering the ratio and the two scales. Consequently
`
 ∑_q (M_q²/E)(B_q/M_q)² ≤ sqrt(n^(−κ) n² W₃/E²).
`
Either n²W₃/E²≥n^(κ/2), a power loss of third-moment regularity, or for all but n^(−Ω(κ)) of the unweighted ratio energy even the best scale-ball holds an n^(−Ω(κ)) fraction. A maximal separated net then gives polynomial-sized scale packings on those actual slopes. This is stronger than the fixed one-half posterior statement when the multiplicity profile is not too spiky. No proof excludes the spiky case.
