# Rich true product charts: simultaneous rigidity of short additive and multiplicative relations

**PROVEN.** A statement about actual operands, conditional on a homogeneous integer-index chart, not an extraction from arbitrary simultaneous support deficits. It strengthens the [Astra index chart](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/2b7eb9ae9427f95ad51750b8dfb3f7b3dae291a0/proofs/astra-round-15-index-chart-spherical-code.md). No rank or probabilistic independence of Legendre symbols is assumed.

Fix a positive rational product P. Suppose M different noncentral unordered factor pairs of P have sums c t_i with c>0 rational and distinct integer indices 1<=t_i<=D. Write 4P/c²=U/V² in lowest terms, z_i=V sqrt(t_i²-U/V²)>0. Then z_i is an integer, coprime to V. Indeed one representation exhibits the reduced denominator as a square and all the square roots have this same denominator. In common units (multiply by 2V/c) the actual two operands are w_i^+ = Vt_i+z_i and w_i^- = Vt_i-z_i, with product U. Different pairs have disjoint operands.

For each odd p^e||V choose a fixed occupied unit square root of -U mod p^(2e), and let sigma_pi=+/-1 express z_i against it. The weight is e log p. For 2^e||V with e>=2 use the two opposite classes mod 2^(2e-1) of occupied roots and weight (e-1/2) log 2; omit 2 when e=1. Write W for total weight, assuming W>0, and eta=log(4D)/W. The vectors v_i with coordinates sigma_pi sqrt(weight_p/W) have absolute pairwise inner products at most eta: the matching moduli divide the nonzero z_i-z_j, the opposite moduli divide z_i+z_j, each at most 2VD in magnitude, and W>=log V-log 2. In particular for any s distinct indices and any real b_i one has
"weighted mean_p of (sum_i b_i sigma_pi)^2 >= (1-(s-1)eta) sum_i b_i²"
by the off-diagonal Gram bound. All logs in this note are natural.

Take any equality of two m-term sums of these operands, OR of two m-term products, allowing repetition. Let a_i^+,a_i^- be the signed multiplicity differences (left minus right), and d_i=a_i^+ - a_i^-. Put s=#{i:d_i!=0}<=2m.

**Claim.** All d_i vanish for either operation provided
\[
  (2m-1)\eta + (2m)2^{2m}\log(2mD)/W <1.                 \tag{1}
\]
In the additive case alone the second term may instead be replaced by (2m) times the sum of e log p over retained prime powers p^e<=2m, divided by W. The condition in either version is only sufficient.

For addition reduce the equality in w mod each p^e, to get sum_i d_i sigma_pi = 0 mod p^e since the reference root is a unit. The real integer on the left has magnitude <=2m. It therefore vanishes exactly for p^e>2m. Alternatively, among the at most 2^s sign patterns on nonzero entries, each nonzero value has all corresponding prime powers as divisors, so their total log-weight is <=2^s log(2m). In both arguments the 2-coordinate congruence is only needed mod 2^e.

For multiplication let p^e||V be a retained prime and f=v_p(2). Work in the units mod p^(2e+f); the constant -U is invertible. Exactly
\[
 (w_i^\pm)^2=-U \pm 2Vt_i z_i+2V^2t_i^2.
\]
The last term vanishes in this ring. Products of two first-order terms also vanish. Thus squaring the product relation and dividing by the total constant factor (the signed counts of ALL operands sum to zero) linearizes it. This works for negative exponents since (1+h)^{-1}=1-h if h²=0. After division by 2V we obtain sum_i d_i t_i z_i=0 mod p^e. Therefore sum_i d_i t_i sigma_pi=0 mod p^e, including for the retained prime 2. For each of at most 2^s sign patterns giving a nonzero integer L, the product of all distinct corresponding p^e divides |L|<=2mD. Their combined log-weight is <=2^s log(2mD). This charges primes by divisibility of ACTUAL small integers, not by formal sign independence.

If d is nonzero take b_i=d_i for addition or b_i=d_i t_i for multiplication. Exact vanishing has now been proved outside exceptional weight at most 2^s log(2mD), or the above small-prime weight in the additive-only version. By Cauchy, the squared linear form is everywhere <=s sum b_i². The weighted mean can therefore not attain the Gram lower bound under (1), a contradiction.

**Consequences.** If D<=n^K and M>=n^delta for fixed K,delta>0 and sufficiently large n, Astra's bound M<=2 omega(V)+exp(O(log(2D)/sqrt(log log(3D)))) implies omega(V)>=M/3. Hence W>>M log M, eta=O_{K,delta}(1/M). Condition (1) holds simultaneously up to m<=c_delta log n for any fixed positive c_delta with 2 c_delta log 2<delta. In particular either operation on a single choice of one operand per pair is B_m: the two multisets must coincide. On both orientations every relation has equal net orientation counts in each pair. At m=2 the full operand union is Sidon for addition: after cancellation its only possible nontrivial relation would equate two different complementary sums, which have different t_i. Its nontrivial two-factor equalities are exactly interchanges of complementary pairs, all of which do have the same product.

For an arbitrary iid law on the full operand union, write q_i for its total mass on the two elements of pair i. In any balanced m:m collision satisfying the conclusion above no index appears exactly once among the 2m draws. Partition the 2m positions into their equality blocks. Dropping distinctness between different blocks, a size-j block costs sum_i q_i^j <= (sum_i q_i²)^(j/2) for j>=2. Summing over at most (2m)^(2m) partitions bounds each of the additive and multiplicative collision probabilities by (2m)^(2m)(sum_i q_i²)^m. This does not assume the law assigns equal weight to the two orientations.

The result is local to each chart. As one unconditional transfer inside this setting, for a rich chart in A with N=|A|=n, let B select one orientation per pair. Its distinct m-sums and m-products number binom(M+m-1,m). Plünnecke's inequality applied with summand B (or multiplicative B) and base A yields |mB|<=n (|A+B|/n)^m and its multiplicative analogue. Consequently both |A+A| and |AA| are at least n M/(m n^(1/m)); taking m comparable to log n gives >>_{K,delta} nM/log n. This does not contradict small fixed deficits when the chart has size only n^delta for small delta, and no homogeneous chart cover is proved.
