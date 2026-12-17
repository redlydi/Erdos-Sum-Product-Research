# Round XI: global contact levels of rational slope pairs

**PROVEN.** Under original Slopes AC failure at a fixed m with p=N^(−ρ), fix any ε>0. At each finite prime ℓ there are at most N^(12ρ+ε) distinct values of v_ℓ(r−s) across **all** unequal pairs of slopes in the configuration, with uniform threshold in ℓ. At the real place all these differences together occupy at most N^(12ρ+ε) absolute dyadic shells. Consequently the nonzero projective cross ratios of distinct physical slopes, and their complements, occupy at most N^(48ρ+ε) depths/shells at each place. The pairs, and even all four entries of the cross ratios, may vary; this is not just a uniform estimate on individual pinned sets. These are sufficient AC tests by contraposition, not the unrestricted AC theorem.

## Multiplicative close-contact palette

Project the common minimax affinity from the [original statement](affine-collision-test.md#converse-check-using-i-and-ii) to the positive multiplicative coordinate. It gives Aff(τ_r P,Q)≥p for every actual slope and laws of N^O_m(1) support. For any quotient q=r/s, tensor this affinity with Aff(τ_(1/s)Q,P)≥p and push forward by multiplication. Thus Aff(τ_q W,W)≥p² for the same W=P*Q and all quotients. Set f=√W. For any law ν on these quotients the Fourier weight |f̂|² has mass 1 and Haar density ≤|supp W|. Jensen and Parseval give at every positive integer k
$$
 E_k(\nu)\ge p^{4k}/|\operatorname{supp}W|.
$$
Indeed Re ∫ν̂|f̂|²≥p². In particular any multiplicative B_k palette of M quotients (equal k-term products only up to permutation) obeys M ≤ (k! |supp W|)^(1/k) p^(−4). We may choose k arbitrarily large but fixed after m, independent of ℓ.

Consider all q≠1 with v_ℓ(q−1)>0. Remove depth 1 when ℓ=2. For every integer 0<|b|≤k and remaining q one has
$$
 v_\ell(q^b-1)=v_\ell(q-1)+v_\ell(b).
$$
For an exponent prime to ℓ the linear term in the binomial expansion has strictly smallest valuation. Raising to the ℓth power adds exactly one to the valuation by the same expansion, using depth at least two at ℓ=2; inverses do not change the depth. Choose one q at each of a subsequence of represented depths separated by more than log₂ k+1, losing only an O_k(1) factor in the number of depths. In a nontrivial balanced product identity cancel equal terms. The least selected depth of an unmatched q remains uniquely least after raising each unmatched q to its signed multiplicity b. The product cannot be 1: the linear term with least valuation in the expansion ∏(1+(q^b−1))−1 cannot cancel. This gives a multiplicative B_k palette. Hence there are ≤N^(4ρ+ε') positive close-contact depths over **all** q for any fixed ε'>0 and large N.

At the real place map q to log q, excluding 1. Pick one quotient per selected absolute dyadic shell of |log q| separated so the actual magnitudes have successive ratios >2k. A nonzero balanced sum with largest unmatched term cannot vanish (the sum of magnitudes of all other terms with multiplicity is strictly smaller). This again bounds the number of occupied shells by N^(4ρ+ε').

## Assemble absolute differences, with a place-independent bound

From the [physical secant-depth bound](dot-ac-round-9-secant-specialization.md#the-secant-depth-obstruction-at-every-fixed-place), the whole slope family occupies ≤N^(8ρ+ε') depths v_ℓ(r) or shells of positive real r: each slope is an actual vertical secant divided by a horizontal one, and each secant alphabet has ≤N^(4ρ+ε'/3) levels. This is the step requiring actual Slopes, not just small multiplicative energy.

At a finite prime, when v_ℓ(r)≠v_ℓ(s), the difference has the smaller depth. Otherwise q=r/s is a unit and v_ℓ(r−s)=v_ℓ(s)+v_ℓ(q−1), the latter nonnegative. At the real place write M=max(r,s) and t=|log(r/s)|. Then |r−s|=M(1−e^(−t)). For t≥1 the factor is bounded between 1−e^(−1) and 1; for 0<t<1 it lies between (1−e^(−1))t and t. Products of dyadic shells occupy O(1) dyadic shells per pair. Multiplying the two level counts and choosing ε' with slack proves the 12ρ bound, uniformly in the place. A cross ratio is a quotient of products of two differences on each side; its complement is another cross ratio by the determinant identity. Adding or subtracting four depth/shell indices costs at most the fourth power of the count times an absolute constant, proving the 48ρ bound.

More abstractly the multiplicative palette proof can use different places along a single ordered chain: if H₀⊃H₁⊃⋯ are subgroups of Q^×_+ and each quotient H_j/H_(j+1) has no nontrivial element of order ≤k, one witness q=r/s from each occupied shell H_j\H_(j+1) gives a B_k palette. The earliest unmatched witness remains nontrivial modulo the next subgroup, all later ones being trivial there. Thus for every such chain the total occupied shell count, not the length of one pinned trajectory, is ≤(k! |supp W|)^(1/k) p^(−4). This does not justify adding independent single-prime level counts across arbitrary unordered places.

Nothing bounds the sizes of the attained depths, the rational heights, or the number of primes in the data. A family may meet every one of these single-place or chain tests without violating AC.
