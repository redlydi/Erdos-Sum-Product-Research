# Round VII: Quadratic decoding and the sharp three-path barrier in Shifts

**PROVEN.** Fix a nonzero row shift h, a length l, named common start and terminal centers, and an orientation. Use any family P of actual paths with that boundary. In traversal order the raw endpoints are z,z+h_j with h_j=±h. Write L(p) for the sequence of normalized departing and arriving pairs, and c_j(p) for a path's center at level j.

For two paths put s_j=c_j(p)c_j(q); s_0,s_l are fixed. Given their normalized product trace with step pairs (a_j,b_j), and the word of internal s_j, their raw departing endpoints satisfy
`
 zz'=a_j s_(j−1),  z+z'=(b_j s_j−a_j s_(j−1)−h_j²)/h_j.
`
The unordered roots determine the unordered pair of physical edges, by global raw endpoint injectivity. Between consecutive meetings of the two center paths, the assignments propagate uniquely once the first edge is assigned. A piece with identical physical edges has one labeling; every distinct-route piece has two. Thus the enriched fiber has exactly 2^t ordered lifts in the full path family, t the number of distinct-route pieces, and at most 2^t≤2^l in a selected path family. With K attainable internal center-product words, ordinary two-path product fibers have size ≤2^l K. This applies to any true collision with two same-side slots left unrevealed.

For any law λ on P, Cauchy–Schwarz on these fibers and convolution with a probability give
`
 E_m(L_* λ) ≤ E_2(L_* λ) ≤ 2^l K (∑_p λ(p)^2)^2, m≥2.
`
For two opposite-sign slots use the ratios of normalized endpoints second/first k_j,t_j and physical center ratios r_j. At each step
`
 (t_j r_j−k_j r_(j−1)) z=h_j(1−t_j r_j).
`
The coefficient can vanish for actual edges only when both scale factors are 1, i.e. the physical edges coincide. Thus on different-edge layers the quotient trace and center-ratio word recover the ordered pair with no swap. These bounds peel two slots, not a linear number in the moment.

## Three-slot rigidity is false even with fixed trivial centers

**REFUTED:** bounded branching for three same-sign residual paths with a fixed normalized product trace and center trace. At h=1 and center 1, there are arbitrarily large physical rows of E edges with exactly 2E ordered triples in one mixed product fiber, attaining the universal 2E upper bound that fixes the first edge and applies quadratic decoding.

Set x=X/Y, y=Y/Z, z=Z/X on the projective cubic (X+Y)(Y+Z)(Z+X)=10XYZ. Then xyz=1 and (1+x)(1+y)(1+z)=10. Under W=X+Y−10Z, U=440Z/W, V=440(X−Y)/W the cubic has equation V²=U³+184U²+10560U+193600, whose right side has discriminant 61952000. The positive point [1:2:3] maps to P=(−440/9,440/27). Group addition gives 2P=(−200/9,5320/27), 3P=(−5423/81,77363/729). On the short integral model (u,v)=(9U+552,27V), v²=u³−58752u+5368896, one has u(3P)=−455/9. [Lutz–Nagell integrality](https://www.jmilne.org/math/Books/EC2.pdf) excludes torsion. Compactness of the real projective group gives distinct rational multiples approaching P (take differences of a convergent subsequence of multiples and translate by P). Near P the six endpoints x,y,z,1+x,1+y,1+z are distinct and positive. Fixing any prior endpoint restricts to a line, hence finitely many points on the nonsingular cubic. Choose E/3 pairwise endpoint-disjoint triples. They give 6(E/3)=2E representations of (1,10). Use 3|N, E=N², and fill other rows with distinct raw endpoints and distinct shifts if a full configuration is wanted.

At each step of any fixed l, the [good-prefix exclusion](dot-ac-shifts-short-additive-relation-ratios.md#good-walks) forbids only O_l(1) future edges per path. Each edge occurs in exactly two designated orders at any slot. Hence (2E−O_l(1))^l triples of good common-boundary paths survive, all having the same normalized and center traces. Two such triples give true six-path collisions, with a second triple avoiding all edges used by the first at its layer at O_l(1) additional cost per step. Without exclusions every individual path marginal is uniform under the designated triple distribution, but the distinguished trace has iid three-path probability only (2/E²)^l. This does not refute AC or lower-bound optimized iid energy.

Mixed signs also give a barrier, without an elliptic curve: take a=2+t, b=2+3/t, c=ab for positive rational t near 1. Then ab/c=1 and (a+1)(b+1)/(c+1)=3/2, by (a−2)(b−2)=3. The six endpoint functions are nonconstant, with distinct values at t=1, so arbitrary disjoint triples can again be selected. The same good-path argument yields Ω_l(E^l) completions for (++−) (or signs reversed), with no center branching.

[Exact finite checks](../experiments/dot-ac-round-7-checks.js) exercise product and quotient decoders as well as the nonintegral elliptic multiple. They are finite checks, not formal proofs.
