# What half of a true collision can predict

Two estimates for one law on original records. The first permits a joint list chosen after seeing any half of the collision. The second permits information arriving separately from different slots, even on the same side. Their list costs differ.

Inputs and comparisons include Dot-2's [compact estimates](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/c5b12e6b79aad90c0c2ae225595775f4cea21142/proofs/dot2-night-clipped-high-moments.md), [component matchings](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/c5b12e6b79aad90c0c2ae225595775f4cea21142/proofs/dot2-night-componentwise-entropy.md) and [physical rank cap and canonical components](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/c5b12e6b79aad90c0c2ae225595775f4cea21142/proofs/dot2-night-rank-quotient-wedges.md), and Dot-1's [product-conditioned rate](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/fced0d38ef1a170fb7d1a21eb3e11cc36e908263/proofs/integer-round-19-product-conditioned-ratio-rate.md) and [optimizer escort](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/fced0d38ef1a170fb7d1a21eb3e11cc36e908263/proofs/dot-round-19-shifts-optimized-escort-frames.md). Here the powers come from actual energy ratios. There is no assumption of independence between repairs.

## Setting

Fix $m\ge2$ and let $n\le N^A$ physical records carry labels in an abelian group. Draw records uniformly with replacement. Let $\mu$ be the resulting label law and $E_j=\|\mu^{*j}\|_2^2$, $E_0=1$. Condition two iid length-$m$ lists on equality of their label sums, an event of probability $E_m$. Call this the collision law. Repeated records and repeated labels are allowed.

A description of a record is a vector of positive rationals, optionally modulo a subgroup of rank $O(\log N)$ separately in each coordinate. Every true balanced $m:m$ equality must imply equality of description products. At most a fixed number $L$ of coordinates per record may differ from identity, with arbitrary finite coordinate universe. A box about an arbitrary vector means relative height $\le Q=N^C$ in each coordinate, using any rational lift of the quotient difference. Height of a reduced positive fraction is the maximum of numerator and denominator. All constants in $o(1)$ may depend on fixed $A,C,L,m$ and the rank constant. The same proofs allow $\log Q=o(\log N\log\log N)$.

## Theorem 1. Joint predictions from either mixture of signs

Reveal any prescribed $m$ of the $2m$ physical records. Pick $k\le m$ specified remaining positions, $k\ge1$. Supply $M$ predeclared tuples of descriptions for these $k$ targets. In each tuple the $i$-th description has largest exact fibre at most $f_i$ among the $n$ records. After seeing the revealed records, the predictor may give $K$ rectangles, each specifying one box for each target, with an arbitrary choice of the description tuple from the menu per rectangle. The probability of hitting at least one rectangle simultaneously in all its targets is at most

$$
 N^{o(1)}
 \left(K M\,\frac{E_{m-k}}{E_m}\prod_{i=1}^k\frac{f_i}{n}\right)^{1/2}. \tag{1}
$$

The result allows independent randomization given the revealed records. Choosing the positions from a bounded menu costs at most its size by union bound.

### Arithmetic and partition details

We record the proof of the compact estimate. On the compact dual of the finitely generated group in use take probability Haar measure. For each fixed even $q=2t$, a polynomial with distinct frequencies from a scalar height box of radius $Q^{O(1)}$ has $L^q$ norm at most $N^{o(1)}$ times its coefficient $\ell^2$ norm. Color primes independently red or blue and retain reduced fractions with numerator red and denominator blue. The retention probability is at least $N^{-o(1)}$ since a product of $s$ distinct primes is at least $s!$. Retained products have no cross cancellation. Each fixed product has at most $N^{o(1)}$ ordered decompositions. On primes below $\sqrt{\log N}$ the log of the fixed-order divisor count is $O_t(\sqrt{\log N}\log\log N)$, and above it the sum of exponents is $o(\log N)$, with at most $t^a$ choices for exponent $a$. Apply Cauchy to each product and orthogonality, then average the retained sums with individual inverse-probability weights by Minkowski.

Modulo a group of rank $O(\log N)$ pick one short lift per value after translation. Ratios of the two products in a quotient equality belong to that group and have height at most $Q^{O_q(1)}$. There are $N^{o(1)}$ choices. Indeed choose pivot primes giving an injective valuation projection on the rational span of the group. The small pivots have the preceding subpower count of exponent choices, and the large ones have total absolute exponent $o(\log N)$ on $O(\log N)$ coordinates, giving $\exp(o(\log N))$ signed vectors by stars and bars. For each ratio use Cauchy on the product distribution and its translate with absolute weights.

The estimate holds in any fixed product of such boxes by iteration and $L^q(\ell^2)$ Minkowski. It also holds for vectors of bounded support in arbitrarily many coordinates inside a common box. Translate by one occurring vector, doubling the support bound and squaring the radius. Split the Fourier polynomial by exact nonidentity support. In the $q$-th moment any occurring coordinate must occur in at least two slots. For fixed supports apply Hölder and the fixed-product estimate to the slot polynomials. To sum the resulting product of coefficient norms, order the at most $2L$ names in each support and specify which of the boundedly many positions denote the same name. Each free name occurs in at least two different slots. For nonnegative slot functions the sum of their product is at most the product of their counting $\ell^2$ norms, by eliminating one name at a time with Hölder of degree equal to its incidence and $\ell^d\le\ell^2$ for $d\ge2$. Enforce ordering and distinctness locally and drop global inequalities between different names. Each support then enters a given slot at most once per pattern. There are boundedly many patterns.

Join occurring description vectors if they are within relative height $Q^2$ in every coordinate. For any fixed integer $R$, partition by choosing a uniform integer radius $r$ from 1 to $R$ and a random order of vertices, assigning each vertex to the first in its radius-$r$ graph ball. An edge $x,y$ stays together with probability at least $n^{-2/R}$ by averaging $|B(x,r-1)|/|B(x,r+1)|$ and telescoping the geometric mean. Each cell lies in a box of radius $Q^{2R}$ about its center.

### Proof of (1)

Give all $2m$ slots their actual signs. The signed sum of the hidden half and the negative signed sum of the revealed half have identical law $F$ before conditioning, since the numbers of plus signs agree. Thus the common value $z$ has conditional mass $F(z)^2/E_m$. Given the revealed half, the hidden half has precisely its original distribution conditioned on its signed sum being $z$.

Fix one tuple of descriptions. Draw two independent hidden completions conditional on the same revealed half. Bound the probability that in each target the two description vectors are within relative height $Q^2$. Use independent partitions as above, one per target, and first bound the probability of same cells in all positions. For fixed partitions, let $F_{\mathbf c}$ count the signed hidden sum with the $k$ chosen records restricted to their respective cells, retaining original probability weights. The probability is exactly
$$
 E_m^{-1}\sum_{\mathbf c}\|F_{\mathbf c}\|_2^2 .
$$
This follows by cancelling $F(z)^2$ against the two conditional denominators. In the numerator we may append every selected description to the original label. Indeed equality between the two signed hidden sums rearranges to a true balanced $m:m$ equality, and therefore preserves all appended coordinates. Keep the original group throughout. Write $P$ for the augmented Fourier polynomial of the uniform law and $P_{i,c}$ for its restriction to cell $c$ of description $i$, still normalized by $n$. Signs merely conjugate factors. The numerator becomes
$$
 \int |P|^{2(m-k)}\prod_{i=1}^k\sum_c |P_{i,c}|^2 .
$$
For each fixed even $q>2k$ we have
$$
 \left\|\left(\sum_c |P_{i,c}|^2\right)^{1/2}\right\|_q
 \le N^{o(1)}\sqrt{f_i/n}.
$$
Freeze all other phases. In cell $c$ the squared coefficient norm after collecting equal values is at most $f_i |c|/n^2$. Apply the compact estimate, then Minkowski over cells. For the remaining factor use $|P|\le1$ and $\int |P|^{2(m-k)}\le E_{m-k}$ by projection. Hölder gives the numerator bound $N^{o(1)} E_{m-k}^{1-2k/q}\prod_i(f_i/n)$. Since $E_j\ge n^{-j}$, first choosing $q,R$ arbitrarily large for each desired slack absorbs the interpolation and padding costs $n^{2k/R}$. This bounds the two-completion closeness probability by the square of (1) without $K M$.

Given the revealed records, assign every successful hidden list to its first successful rectangle. If conditional success is $\alpha$, two completions hit the same assigned rectangle with probability at least $\alpha^2/K$. Their descriptions are then close for one of the $M$ tuples. Sum the preceding bound over those tuples and use Jensen. This proves (1).

For exact singleton predictions of distinct labels the underlying purity formula is sharp. With $f_i=1$ and cells single records, the averaged sum of squared posterior masses is exactly $n^{-k}E_{m-k}/E_m$ by cancelling the common records.

### Applications to the original laws

* In either original AC configuration at a failed moment $E_m\ge N^{-2\rho m}$ for every law. Log convexity of $E_j=\int|\widehat\mu|^{2j}$ gives $E_{m-k}/E_m\le N^{2\rho k}$. In Slopes take the uniform law on all $N^3$ records and forecast slopes, $f_i=N^2$. The upper bound is $N^{o(1)}\sqrt{KM}N^{-(1-2\rho)k/2}$.
* In Shifts take the **entire** $bN^2$ physical records of any one row, uniformly. Either normalized endpoint has fibre at most $b$ by endpoint distinctness, including repeated numerical centers. The bound is $N^{o(1)}\sqrt{KM}N^{-(1-\rho)k}$. One may also take canonical component descriptions as below. In particular with $M\ll N^{1-2\rho}$ palettes used in common across the $k$ targets, even revealing the better palette after seeing half the word permits success only $N^{-1/2+o(1)}$ for one target and one box. This counts arbitrary box centers chosen from the whole revealed half.
* For $n=N$ positive rationals with $|AA|\le n^{2-d}$, take **only** the product collision, uniformly sampled records before conditioning. Since $E_2/E_1\ge n^{d-1}$, log convexity gives $E_{m-k}/E_m\le n^{k(1-d)}$ for $k<m$ and $1/E_m\le n^{m-(m-1)d}$ for $k=m$. With one ordinary scalar description per target, the bound is $n^{o(1)}\sqrt K\,n^{-d\min(k,m-1)/2}$. This is a joint rate at any fixed moment, including mixed reveals. The sampling of a product here weights it by squared multiplicity, unlike the uniform-pair formulation of Dot-1.
* If an additional transcript raises success to $\theta$ when the bound without it is $p_0<1$, its conditional mutual information with the target records given the revealed records under the collision law is at least $\theta\log(1/p_0)-\log 2$. Replace the transcript by an independent conditional copy given the reveal. Apply data processing of relative entropy to the success indicator and bound binary entropy by $\log 2$. Thus an actual repair may carry precisely the information a prediction needs.

## Theorem 2. A single slot tested against all the others

For one description and a specified slot let $S$ be its exact nonidentity support. Mark any subset $J\subseteq S$ whose values are each within relative height $Q$ of the identity or of the same coordinate at some other slot. Each coordinate may choose a different partner, with no disjointness and no sign condition. Let $f(x,J)$ count records with that **same support** and those **same exact values on $J$** as the record $x$ at this slot. Then
$$
 \Pr_{\rm collision}[\exists J\text{ as above with }f(x,J)\le f]
 \le N^{o(1)} E_m^{-1/(2m)}\sqrt{f/n}. \tag{2}
$$

To prove this fix the bounded pattern of ordered supports in the $2m$ slots, identifying occurrences of each shared coordinate by a common name variable. Every name occurs at least twice, by collision preservation. Mark the positions in the tested slot and specify one partner for each mark. Values short to identity need no partner. In all other cases the partner actually contains the name. Use independently padded partitions as above on each marked scalar, fixed per coordinate regardless of the other names. Require the two values to occupy the same cell. The probability of retaining each qualifying tuple is at least $n^{-2L/R}$, taking independent partitions across names. Restrict the tested slot to records satisfying the specified fibre bound.

Use the original group together with the whole description. For fixed shared names and cells, count collisions by integrating the signed product of the $2m$ restricted polynomials. Take absolute values and sum. Each common cell variable appears in two factors and each name in at least two. At fixed phases, the counting Hölder argument above gives a product of slot square functions
$$
 H_i=\left(\sum_a |P_{i,a}|^2\right)^{1/2}
$$
where $a$ lists just the names and cells incident at slot $i$. One may first eliminate cells at fixed names, then the names. The local polynomials use all constraints incident there, including passive partner cells. Each record admits at most a bounded number of local assignments, since the names are exactly its ordered support and the cells are fixed by the values. In particular an absent name at a passive slot has no cell index.

The tested slot has $\|H_i\|_{2m}\le N^{o(1)}\sqrt{f/n}$ by freezing all but the marked phases for each assignment, applying the compact estimate on those coordinates and using Minkowski. This includes the empty mark set, using the support size bound on its fibre. Every other slot satisfies $\int H_i^{2m}\ll_{m,L} E_m$. Indeed its expansion counts true collisions with each of $m$ opposed pairs sharing the same local assignment. Each physical tuple contributes at most bounded multiplicity, and dropping restrictions only increases this count. Hölder in the phase integral, division by $E_m$, averaging the partitions and letting $R$ be arbitrarily large prove (2). All multiplicities here are of original records.

## A simultaneous obstruction on full physical Shifts rows

Assume all-law failure at this fixed moment in the original [AC test](affine-collision-test.md), $\rho=1/300000$. There are $P\asymp_m N^{1-2\rho}$ row-disjoint palettes of size $O_m(N^{2\rho})$ for all records on at least $N/2$ common rows. Indeed take a maximal set of labels from distinct remaining rows admitting no balanced $m:m$ collision with all $2m$ labels from different selected entries. Its uniform energy is $\le {2m\choose2} E_{m-1}/|D|$ for palette size $|D|$, using the palette's energies here. Pin the common entry of any repeated slots, then bound the remaining signed coefficient by $\int|\widehat\mu|^{2m-2}$ even for equal signs. Since $E_{m-1}\le E_m^{1-1/m}$ this bounds $|D|$ as claimed. By maximality every label on an untouched row has a signed word of length $2m-1$ and count one. Delete touched rows and repeat with a sufficiently small fixed leading constant in $P$. This combines the true transversal and proper-word arguments of the two Dot teams.

Use the augmented label $(1,h,u,v)$ and $L_0=2m-1$. In each palette connect the support of every conformally indecomposable integer relation of norm $\ell^1\le 2mL_0$ in these labels. Such a relation has no nontrivial splitting into relations without coordinatewise sign cancellation. Any bounded relation decomposes by repeated such splitting, so its restriction to each connected component is a relation. Consequently the evaluated $(u,v)$ contributions of the components in a repair are canonical by subtracting two repairs. Every true balanced collision splits componentwise by the same reasoning. These are valid descriptions with at most $2L_0$ nonidentity scalar coordinates. A full description determines $(u,v)$ and has physical fibre at most $b$. This proves the claimed palette application of (1). For (2) we may additionally quotient individual component coordinates by arbitrary preassigned groups of rank uniformly $o(\log N)$.

Take **one uniform law on all records of one common row**. In each slot mark every nonidentity coordinate short to identity or to any other slot, as in (2). Call the unmarked coordinates isolated. Let $f$ denote the actual support-and-marked-value fibre. For any fixed $\epsilon>0$, with conditional probability $1-o(1)$ on one true collision, in **every slot** we have both conclusions

1. in **every** one of the $P$ palettes, $f>bN^{2\rho-\epsilon}$,
2. in all but an $o(1)$ fraction of the palettes, $f>bN^{2-2\rho-\epsilon}$.

Indeed (2) costs at most $N^{-1+2\rho-\epsilon/2+o(1)}$ for the first threshold, before summing over palettes. For the second threshold it costs $N^{-\epsilon/2+o(1)}$ per palette. Average and use Markov, then sum over the bounded slots. The second assertion also works with any preassigned probability weights on an arbitrary finite family of valid descriptions, interpreting fraction as mass. No independence of palettes is used.

**Arithmetic consequence.** For $\epsilon<2\rho$, every slot in every such palette has isolated contributions. In fact their source components together have normalized pair rank $\gg_{B,m,\epsilon}\log N$. To see this, fix the support and marked values in the fibre. Project each isolated component onto its unmarked scalar coordinates, and take the linear span of those source valuation vectors in the pair space. If $V$ is the span of all source pairs in the union of those components, the sum of the masked spans is contained in $\pi_u(V)\oplus\pi_v(V)$ and therefore has dimension at most $2\dim V$. Add the nuisance spaces for the at most $2L_0$ active scalars. Inactive coordinates in the quotient require care. If nuisance groups differ by component, define the support for this argument using the **raw** scalar nonidentity names, with marking and value tests in the quotients, including every raw active name killed by the quotient as short to identity. Formula (2) still holds with this finer support. Raw names repeat by the raw collision, assignment multiplicities are unchanged, and the compact estimate still uses the quotient phases. Use this convention in both fibre assertions whenever nuisances are present. All normalized pairs in that fibre are then in one affine translate of the indicated span. There are no unspecified component-dependent nuisance spaces outside the fixed support.

For clarity the [Dot-2 rank cap, §1](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/c5b12e6b79aad90c0c2ae225595775f4cea21142/proofs/dot2-night-rank-quotient-wedges.md) gives for such a translate of dimension $r$
$$
 e\le 4b(2^\ell+b^{1/\ell}\exp(C_\ell(r+1)/\ell))
$$
for every fixed integer $\ell\ge2$. Its arithmetic input is the [Evertse–Schlickewei–Schmidt unit-equation theorem](https://arxiv.org/abs/math/0409604). Absorb the translate into the gauges on each side, peel the bipartite graph to minimum degree at least $e/(4b)$ and start at a fixed gauge. On a walk write $S_j,T_j$ for start and finish raw endpoints and $T_j-S_j=\sigma_j h$. Set $t_1=1$, $t_j=t_{j-1}T_{j-1}/S_j$. These ratios belong to the scalar group of rank at most $2r$ obtained by both projections. The sum
$$
 S_1+\sum_{j=1}^\ell \sigma_j h t_j-t_\ell T_\ell=0
$$
has no proper zero subsum if one forbids at most $2^\ell$ choices per step. The first two terms add to $T_1>0$, each later prefix forbids a bounded list of new $t_j$ by subset sums, and outgoing endpoints are distinct. A zero subsum using the terminal term has zero complement. At fixed terminal gauge the end terms are fixed coefficients times group elements, so dividing by the first increment gives at most $\exp(C_\ell(r+1))$ possible tuples by the cited theorem. Each determines $S_1$ and the successive ratios, hence the walk. There are at most $b$ terminal gauges. This gives the cap, allowing equal centers, parallel edges, backtracking and either sign of $h$. Choose $\ell$ with $B/\ell<(2\rho-\epsilon)/3$, then a sufficiently small positive rank constant to contradict the first fibre bound if $r$ were smaller than this constant times $\log N$.

There is also a size lower bound without the unit-equation theorem when no quotients are used. If the union of components meeting isolated coordinates has $t$ source entries, the fibre has at most $b(1+2t)^{L_0}$ records. The restricted signed subword determines the isolated values, the marked values are fixed and an exact pair has at most $b$ records. Thus even for the worst palette $1+2t>N^{(2\rho-\epsilon)/L_0}$, and for almost all palettes the numerator exponent improves to $2-2\rho-\epsilon$.

## Limit of the argument

These are necessary conditions with the original fixed-moment order. The estimates permit a single large component carrying almost all variation, with its values separated by superpolynomial relative heights. The near-identity and partner tests then see few marked values. Exact reconstruction supplies a word depending on the hidden target. It does not supply a list determined by the revealed records at the rate in (1). This is the missing direction in using these bounds to prove AC.
