# Round XIX: simultaneous cross-prime residue refinement with a one-sided unit budget

**PROVEN.** A new conditional descent step for a true pair rectangle, complementary to [p-adic minimum forecasts](integer-round-19-padic-minimum-forecasts.md). One may reveal arbitrarily many residue digits of the lower-valuation operand, across primes and both orientations, with a product-forecast charge controlled by the *joint unit profile of the opposite operands*, not the number of primes or digits. With a deterministic support budget the resulting typical rectangles retain their FULL sum and product support deficits, not merely a restricted graph. This does not guarantee efficient residue cuts in an arbitrary configuration.

## 1. Exact local identity

Let U,V be finite sets of positive rationals, and X,Y independent uniform on their true rectangle. At a prime p, suppose every u∈U has fixed valuation k_p (an integer, possibly negative) and every v∈V has v_p(v)≥L_p>k_p. Let b_p=L_p−k_p>0. Define the unit residues
$$
 R_p(u)=p^{-k_p}u\bmod p^{b_p},\qquad
 T_p(v)=p^{-v_p(v)}v\bmod p^{b_p}.
$$
These are in the finite group of units modulo p^{b_p}; for rational p-adic units the residues use the inverse of the denominator prime to p. For the actual sum s=u+v and product z=uv, one has
$$
 R_p(u)=p^{-k_p}s\bmod p^{b_p},\qquad
 p^{-v_p(z)}z\bmod p^{b_p}=R_p(u)T_p(v).
$$
The sum identity follows since v has valuation at least L_p; the product identity follows by adding valuations. Both identities are exact for arbitrary rational heights. They hold with U,V interchanged if V is the fixed lower-valuation shore.

Choose any finite sets P_U,P_V of primes oriented respectively to U and V satisfying these hypotheses, with possibly different cut depths b_p. Reveal simultaneously the two residue vectors
$$
 R_U(X)=(R_p(X))_{p\in P_U},\qquad R_V(Y)=(R_p(Y))_{p\in P_V}.
$$
The label partitions U×V into the true rectangles defined by the respective unit-residue conditions. The entire label is an exact deterministic function of the SUM, once the public node data (prime sets, orientations and cut depths) are known. With the PRODUCT z given, the label is determined by the two opposite unit vectors
$$
 T_V(Y)=(p^{-v_p(Y)}Y\bmod p^{b_p})_{p\in P_U},\quad
 T_U(X)=(p^{-v_p(X)}X\bmod p^{b_p})_{p\in P_V}.
$$
In particular there are at most
$$
 C_\mathrm{list}=|\operatorname{supp} T_V|\,|\operatorname{supp} T_U|
$$
possible output labels for any z, independent of how large the residue alphabets are. Empty vectors have one possible value. Given z, map the product of the two empirical distributions of the opposite unit vectors forward under coordinatewise division; this is a normalized product forecast. Its log loss on any actual pair is no larger than −log₂ Pr(T_V(Y))−log₂ Pr(T_U(X)), hence the average charge under the node's uniform true pair law is at most
$$
 C_\mathrm{ent}=H(T_V(Y))+H(T_U(X)).
$$
No independence of coordinates inside either vector is assumed; the two operand laws at a true rectangle are independent. Using joint unit profiles rather than summing marginal entropies or support sizes can be a substantial saving. The sum forecast cost is exactly zero.

Such a node arises naturally after the min comparison in the preceding note: if U attains a strictly lower p-level k, it is fixed at that level and V is restricted to v_p>k. Later cuts may use any certified larger lower bound L for V and may concatenate many already oriented primes.

## 2. Adaptive deterministic-budget descent keeps whole supports

Start from a true rectangle U_0×V_0 inside positive rationals (initial size mM, m=|U_0|, M=|V_0|, n≥max(m,M)). Suppose
$$
 |U_0+V_0|,\ |U_0V_0|\le mM n^{-d}.
$$
A publicly specified decision tree may choose at any node any prime sets, orientations and admissible bounds as above. Every split reveals the exact two residue vectors. At a node charge the integer b=ceil(log₂ C_list), with charge 0 if C_list=1. The next node and stopping rule depend only on public transcript, not the hidden original pair. Stop before taking a split that would raise the total charge above B. All leaves are true rectangles, and every initial pair belongs to exactly one leaf.

For each sum s there is at most one possible terminal path, since the current node and s determine the next label exactly. Consequently the sum of FULL leaf sum-support sizes is at most |U_0+V_0|. For a fixed product z, at each node use a fixed enumeration of the opposite unit-profile pairs to encode a candidate by b bits, breaking ties if several give the same label. The resulting label follows by division. The decoding of later bit lengths is public and the stopping rule is public. Finite terminal paths with total length ≤B admit a binary prefix-tree bound of at most 2^B possibilities (2^{B+1} would suffice even with a nonprefix variable length convention). Zero-charge steps either stop or have a single possible next label; they cause no branching. One may require every nontrivial step reduces at least one shore size or impose a fixed finite depth cap. Thus
$$
 \sum_\ell |U_\ell+V_\ell|\le |U_0+V_0|,\qquad
 \sum_\ell |U_\ell V_\ell|\le 2^B|U_0V_0|.
$$
These are FULL supports of each physical rectangle; there is no deletion of pairs or approximation in this counting argument.

Under the original uniform pair law, leaf ℓ has mass |U_ℓ||V_ℓ|/(mM). Taking mass-weighted means and applying Markov, for every η>0 all but at most 2n^{−η} original pair mass lies in leaves with
$$
 |U_\ell+V_\ell|,\ |U_\ell V_\ell|\le
 |U_\ell||V_\ell| n^{-d+\eta+B/\log_2 n}.
$$
In particular if B=o(log n), a cheap adaptive unit refinement retains the original relative deficit on almost all true rectangles (up to arbitrary fixed η). This result applies without a bound on the number of tree branches, residue alphabet size or physical heights.

One immediate obstruction is that every such surviving leaf has both shore sizes at least n^{d−η−B/log₂ n}, because either support has size at least the larger shore size. The stronger [mixed incidence theorem](integer-round-19-mixed-switch-moment.md) applies after iterative deletion of all edges in any current sum or product bin whose retained degree is below n^{d_0}. Each original bin is charged at most n^{d_0} removed edges once, so the support bounds give o(|U_ℓ||V_ℓ|) deletions; final degrees are measured in the final retained graph. A single deletion of initially low bins would not guarantee this. Thus for any smaller fixed positive d_0<d−η−B/log₂ n one obtains both shore sizes at least n^{d_0+c(d_0)} for its stated constant (for sufficiently large n). Thus an efficient unit-residue procedure driving a shore below that threshold gives a genuine contradiction. No assertion that this must happen for general A is made.

## 3. Entropy drift for choosing efficient cuts

At a node the expected logarithmic size reduction of the rectangle is exactly
$$
 G=H(R_U(X))+H(R_V(Y)),
$$
by independence and the uniform conditional laws. If we only use nontrivial cuts with G≥g>0 and deterministic charge b≤ε G, then the unrestricted expected total charge (before a public stopping rule or exit when no such cut is available) is at most ε log₂(mM). This follows by conditional expectation of the successive size reductions; along each path the total reduction is telescoping and bounded by log₂(mM). Similarly expected number of cuts is at most log₂(mM)/g. Truncate at a public charge cap B; the probability of stopping solely because the next cut would cross B is at most ε log₂(mM)/B, by applying Markov to the total unrestricted charge on the same path. For example B=√ε log₂ n and ε→0 gives o(log n) charged paths and o(1) truncation mass, while except on that mass the process reaches a genuine rectangle where no cut of this type remains. Combine with §2 for true support retention.

For an entropy rather than deterministic support budget, the same expected-charge drift works with C_ent and its pointwise forecast price. However that realized charge depends on the hidden product, not just the public transcript; low-charge paths alone need not contain the full leaf rectangles. Use the actual pair pruning/forecast procedure of the preceding note in that version. It would be invalid to assert §2's exact full support partition bound for an entropy-budget truncation without this qualification.

## 4. Exact limitation

The mechanism uses one direction's large residue dispersion and the opposite direction's small *joint normalized-unit* profile at the same place and scale; labels determined by sums remain cheap to forecast from products. It expands the allowable shared signals beyond prime valuations and min levels. If opposite units have equally high entropy, division by a product unit does not determine the desired low-shore residue without paying that entropy; no claim of automatic cheapness, nor of successful descent from arbitrary simultaneous support deficits. Shared small support must somehow force an efficient cut or a different contradiction in rectangles stable to all these cuts. That remains open.
