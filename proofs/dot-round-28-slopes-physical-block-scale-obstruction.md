# Slopes XXVIII: sharp surviving block scales on a genuine, row-diffuse, point-rich positive terminal

**Unconditional rational fixture.** Fix k≥2, h≥5 and j=kh. On one actual uniform positive terminal, every compatible ordered role tuple has Θ_j(Q^{j−k−1}) actual point fillings (Q=N²); almost every word has ≥N^{k−1−o(1)} other compatible choices of numerical rows obtained by independent common dilations on its same k blocks. Conditional one-slot record atoms are uniformly ≤N^{-3+o(1)}, the j slopes of every word are multiplicatively independent, and every bounded-rank multiplicative coset contains at most N^{o(1)} available slopes. Nevertheless the original positive-terminal probability is only N^{-j−k−3+o(1)}. This is a sharpness example for the k−1 block-scale loss of shape decoding, not an all-law AC failure or a counterexample to common row-disjoint repair cores.

**Rows.** Let d→∞, M=2^d+1 odd, N₀=M^d, N=jN₀. There are h roles i in each of k blocks b and one actual row of each role for each exponent vector e∈[0,M−1]^d. Choose distinct fixed ordinary primes c_{bi}, one private marker per role. Introduce mutually distinct primes p_b,g_l disjoint from all these markers and set
\[
           z_{b,e}=p_b\prod_{l=1}^d g_l^{e_l},\qquad r_{bi,e}=c_{bi} z_{b,e}.
\]
All N slopes are distinct. Their intersection with an arbitrary coset of a multiplicative group of rank D is ≤j M^D: within a role an injective projection on ≤D coordinates for the affine span of the g-prime valuation tuples gives that bound. The product of m members has at most O_{m,j}((mM)^d)=N^{1+o(1)} values for every fixed m. Thus **every** probability law on this projected alphabet has multiplicative m-collision ≥N^{-1-o(1)}, sufficient for the projected all-law failure premise alone if 2ρm>1. Each actual role-complete tuple is multiplicatively independent by its private role valuations. None of these properties bounds the full physical energy from below at its required rate.

**Tags and actual points.** Root the desired word at slope product
\[
 R_*=\big(\prod_{b,i}c_{bi}\big)\big(\prod_b p_b^h\big)
              \prod_l g_l^{\,h k(M-1)/2}.
\]
The c-markers require each role once in a word of length j. For every (b,e), assign independent formal integer tags t_{b,e,i} (i<h); the tag of role h equals minus their sum. Encode these tags numerically as distinct powers of an integer radix >4j, including the negative sums as specified, and multiply by a common integer >2jQ. Add the same large translation to all for positive abscissa baselines x⁰. On each row take the actual Q points with x=x⁰+q, y=y⁰+r q for Q consecutive integers q centered at zero. Choose the rational y baselines with common constant sum across each h-tuple (b,e), avoiding coincidences of physical ordinate values: every unwanted cross-row equality gives a proper rational hyperplane on this free space since h≥3; translate positively after making the choices. Within a row the nonzero slope gives distinct ordinates. Baseline abscissae are mutually distinct and separated by >2Q, so all physical abscissae also differ.

At the common planar target of any block-complete baseline sum, the large-tag abscissa condition forces the tag sum to vanish formally (radix domination), hence all h roles within each block have the *same* e_b, and ∑_{b,i}q_{bi}=0. The remaining product condition is precisely
\[
              \sum_b e_b=(S,\ldots,S),\qquad S=k(M-1)/2 .
\]
Choose the p_b,g_l so large and arithmetically separated that, simultaneously for all e_b and all integers u_b of magnitude ≤jQ max c_{bi},
\[
          \sum_b p_b\prod_l g_l^{e_{b,l}}u_b=0\ \Longrightarrow\ all\ u_b=0.
\]
Only finitely many nonzero polynomials for each d must be avoided: the p_b are distinct independent variables prior to specialization. Cartesian products of the infinite set of primes are Zariski dense, as follows inductively by finite root avoidance; also exclude all equalities of primes and the finite list of fixed role markers. This uses large heights legitimately, not a purported uniform bound on them. The ordinate equation now splits exactly into k equations ∑_i c_{bi}q_{bi}=0, one per block. The joint k+1 equations on the displacements are independent and have coefficients fixed with j. Their integer kernel spans their entire rational kernel. Small independent integer multiples of an integer basis give ≫_j Q^{j−k−1} genuine physical fillings; pivot counting gives ≤Q^{j−k−1}. The admissible displacement set is *identical* for every allowed exponent tuple. Its differences span this kernel, so this is the exact row-tuple cofactor codimension k+1, an arbitrarily small proportion of j by choosing h large. For any one fixed q coordinate its atom under the uniform filling law is O_j(1/Q): after deleting that variable the k+1 coefficient rows remain independent (there are ≥2 distinct surviving c's even in that block), and the pivot bound applies to each slice.

**True posterior.** Each exponent coordinate is independently uniformly chosen from the finite k-tuples in [0,M−1]^k of sum S. There are Θ_k(M^{k−1}) such k-tuples: choose k−1 exponents in a central interval of width c_k M to ensure the final one is admissible, and upper bound by fixing them arbitrarily. Any one coordinate entry has atom O_k(1/M). There are thus N^{k−1+o(1)} compatible ordered role tuples, up to j! orderings, each with the same number of physical fillings. Hence at the chosen true terminal
\[
 p_j(t)=(NQ)^{-j} N^{k−1+o(1)}Q^{j-k-1}=N^{-j-k-3+o(1)} .
\]
The conditioned row marginal has maximum O_k(1/M)^d=N^{-1+o(1)} (that expression denotes (C_k/M)^d), independently of the displacement vectors. Combined with the preceding q-calculation this yields the claimed ≤N^{-3+o(1)} one-slot record mass.

With conditional probability 1−O_k(1/d) every one of the kd coordinate entries has distance at least M/d² minus additive rounding from either boundary, by the entry atom bound. Choose integer vectors v_b for b<k from a symmetric box of coordinate radius floor(M/(2k d²)), then take v_k=−∑_{b<k}v_b. Replacing e_b by e_b+v_b preserves every row role, the summed exponents and the product R_*, and all planar filling constraints. It multiplies all h numerical slopes in block b by the common actual rational ∏g_l^{v_{b,l}}. The distinct choices give
\[
                 \bigl(\Theta_k(M/d^2)\bigr)^{d(k-1)}
                         = N^{k−1−o(1)}
\]
distinct ordered word choices, even keeping the same admissible q vector. This is maximal in exponent: with block shapes fixed in this model, the first k−1 e-vectors determine the last. For a typical ordered word not initially in role order, permute the prescribed grouping with it; one may equivalently condition on role order at constant cost.

**Limit.** The example defeats any proposed removal of the final Torus scale losses using just row-product entropy, bounded-rank spread, high per-row-tuple filling rank, near-full one-slot conditional entropy and genuine positive words at a common terminal. Its absolute terminal mass is low. It also fails the XXV simultaneous closed repair premise: the h−1 partners of a tagged role are forced onto specific row names with that same e, precluding even two row-disjoint suppliers repairing the same label. The partition into h-tuples leaves only k−1 independent exponent vectors, so this poor *row-word* mass cannot be hidden behind its large number of x-fillings.