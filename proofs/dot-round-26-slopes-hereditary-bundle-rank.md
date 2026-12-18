# Hereditary actual rank in randomly constructed closed positive palettes

**PROVEN necessary condition at an unrestricted failed fixed moment, not full Slopes.** The previous [terminal-adaptive arithmetic rank expansion](dot-round-25-slopes-terminal-arithmetic-rank-expansion.md) controlled actual source rank for a typical positive word. Here the bound is hereditary on *every* sufficiently low-rank subset of the random source palettes themselves, including sets chosen after seeing all the bundles and the terminal. It gives quantitative separation of arithmetic spans between disjoint internal positive bundles and deterministic expansion of repair descendants up to a logarithmic rank threshold.

Fix \(j,m\) as in the XXV closed-core theorem and \(\sigma=\rho m/j\). Perform the single original physical low-rank peel of the preceding note with any fixed \(\tau>4\sigma\), \(\tau<1\). On the remaining set \(R\) of actual distinct slopes, every rational affine valuation flat of dimension at most \(r_0=\lfloor a\log N\rfloor\), for some fixed \(a>0\), contains at most \(N^\tau\) names. The original \(j\)-collision posterior has all its rows in \(R\) except a polynomially small event. Work in the actual rational-prime valuation vector space.

## 1. Sampling and exact affine or quotient spans

Take a prescribed collection of random row books/bundles of size \(M\le N^{\lambda+o(1)}\), where \(0<\lambda<1-\tau\). Each marginal sampling is uniform without replacement of actual original row names. A uniform random original row permutation, split into disjoint bundles, has this property for each specified union of a fixed number of bundles; independence between such unions is not required. Draw original uniform physical points within the selected rows if desired; the rank assertion concerns only the actual selected slopes. Discard sample labels outside \(R\) in reporting the property, not in the sampling law.

Fix any \(\lambda'>\lambda,\ \tau'>\tau\) with \(\lambda'+\tau'<1\), and constants \(\gamma\ge0,\ \epsilon>0\). Suppose there are at most \(N^{\gamma+o(1)}\) such specified sample sets or unions. Fix a rational subspace \(W\) before the row sampling, of dimension \(w\le r_0\); it may depend on the input and on a fixed actual positive terminal \(t\), and in particular \(W=\mathbb Q v(t)\). For every tested set \(P\), for EVERY subset \(I\) of its retained actual row names with
\[
           d=\dim_{\mathbb Q}\operatorname{span}(v(I)\bmod W),
                \qquad d+w\le r_0 ,
\]
one has with probability \(1-N^{-\epsilon+o(1)}\) simultaneously
\[
                    \boxed{\quad
       (1-\tau') (|I|-d)\ \le\ \lambda'|I|+\gamma+\epsilon .
                           \quad}                                      \tag{1}
\]
The case \(W=0\) is ordinary numerical multiplicative rank. An affine-span version instead takes \(d\) as affine dimension modulo \(W\) and replaces each occurrence of \(d\) outside that definition by \(d+1\), for nonempty \(I\).

Proof: choose \(d\) sampled actual names spanning the image of \(I\) modulo \(W\). Once these \(d\) sample positions and their rows are exposed, every other row in \(I\) lies in the specific rational subspace spanned by \(W\) and their valuations. Its dimension is at most \(r_0\), and its occupancy in the original \(R\) is at most \(N^\tau\). Conditional on exposed sample values, each further specified unexposed row is sampled uniformly from the remaining population. Since \(M=o(N)\), for every specified \(h\) further positions the conditional chance that all fall in this fixed subspace and in \(R\) is at most \((N^\tau/(N-M))^h\). The choice of the subspace may depend arbitrarily on the exposed \(d\) names, not on the unknown \(h\) labels. Union over the at most \(M^{d+h}\) choices of positions. Thus
\[
        \Pr[\text{there exist such }d\text{ spanning positions and }h
                       \text{ further positions}]
        \le M^{d+h}\big(N^\tau/(N-M)\big)^h.
\]
Use the smallest positive integer \(h\) satisfying \((1-\tau')h>\lambda'(d+h)+\gamma+\epsilon\), for each \(d\) (the threshold monotonicity means any larger violating set contains such a witness). For \(N\) large this is bounded by \(N^{-\gamma-\epsilon}\); union over at most \(r_0+1=O(\log N)\) values of \(d\) and the predeclared sets. A zero-dimensional span uses no basis labels and is covered. For the affine version choose an affine basis of \(d+1\) names; the rank-cap applies to its affine preimage. This proves (1), with a harmless \(o(1)\) in the failure exponent from the number of specified sets. No coefficient enumeration, position independence after collision conditioning, or unknown modulus assumption is used.

In particular for \(h=1\), there is no nontrivial numerical relation in a retained sample of support size \(q=d+1\) when \(\lambda' q+\gamma+\epsilon<1-\tau'\). More generally the same rank bound holds for every set of size \(q\le r_0-w\), not just for a typical word or a prescribed small relation. It allows unbounded integer exponents and all relations simultaneously. For large \(q\) within this range, the relative nullity is at most approximately \(\lambda' q/(1-\tau')\). A subspace chosen from unobserved values is not free, but if its basis is among the sampled names it has already been charged. An extra menu of fixed \(W\)'s of size \(N^\xi\) costs \(\xi\) in the budget.

## 2. Intersections between two genuinely disjoint source palettes

Apply (1) to the union of two actual disjoint palettes \(P_1,P_2\). Write \(V_A=\operatorname{span}(v(A)\bmod W)\) for any \(A\subseteq P_1\cap R\), \(V_B\) for \(B\subseteq P_2\cap R\). For any adaptively chosen \(A,B\) with \(\dim(V_A+V_B)+w\le r_0\), put \(t_0=\dim(V_A\cap V_B)\) and \(q=|A|+|B|\). Then the exact identity
\[
 q-\dim(V_A+V_B)= (|A|-\dim V_A)+(|B|-\dim V_B)+t_0
\]
and (1) give
\[
 \boxed{\quad (1-\tau')
       \big(t_0+|A|-\dim V_A+|B|-\dim V_B\big)
           \le\lambda' q+\gamma+\epsilon .\quad}                       \tag{2}
\]
This controls the actual common span on small subsets, not the intersection of two artificial independent free groups. For \(B_{\rm tot}\le N^{1+o(1)}\) disjoint bundles in a global random permutation, all individual bundles can be tested using \(\gamma=1\); all pairs simultaneously using \(\gamma=2\). If a bounded or smaller selected collection is used, these constants can improve. The positivity or magnitude of real slopes has not been used to treat rational linear relations as generic.

## 3. Randomness compatible with the exact closed positive core

At a good original positive terminal \(t\) take the retained closed-core setup from [XXV](dot-round-25-slopes-closed-positive-terminal-cores.md), after discarding all words touching the common original peeled row set's complement. The retention cost is negligible for typical terminal, even relative to a prescribed \(N^{-o(1)}\) retention. The closed-core proof first fixes the core \(H\) and then uses the randomness of disjoint row bundles to find all repairs and an internal anchor with conditional failure \(O(n^{-10})\) per bundle. Use its same sampling of uniform disjoint-row bundles in a global permutation. For this fixed \(t,H\) the rank property of §1 has failure \(o(1)\) uniformly over all tested sets, including all pairs; \(W=\mathbb Q v(t)\) is fixed before sampling. The two high-probability events intersect. Thus a deterministic realization of the many closed bundles satisfies the hereditary rank property at the SAME time as every actual label's internal positive repair. We have not treated the distribution of bundles *conditional on a particular successful repair* as unconditionally uniform. There is also no union bound over all possible adversarial retentions: for each good \(t\) and its fixed retention a realization exists.

Let \(P_1,P_2\) now be two of these bundles, retaining only their internal core labels. All have rows in \(R\), and each bundle has one actual point per row. Take any subset \(A\) of the first bundle and choose any true positive repairs for each of its labels inside the second bundle. Let \(B\) be the actual union of supplier row names of these selected repairs. Since \(z+\sum B_z=t\), in the quotient by \(W\) each \(v(r_z)\) lies in the rational span of its actual chosen suppliers. Hence \(V_A\subseteq V_B\). If \(\dim V_B+w\le r_0\), then the left nullity in (2) is at least \(|A|\), giving the deterministic expansion bound
\[
             \boxed{\quad |B|\ge
             \left(\frac{1-\tau'}{\lambda'}-1\right)|A|
                      -\frac{\gamma+\epsilon}{\lambda'} .\quad}         \tag{3}
\]
This holds for EVERY adaptive subset and EVERY choice of actual internal positive repairs within these two selected bundles. If the bound cannot hold, the actual relative span of \(B\) already exceeds \(r_0-w\). The result is not just that a randomly sampled target word needs new addresses.

For sufficiently large fixed \(j\), a nontrivial seed set \(A\) with size greater than \(2(\gamma+\epsilon)/(1-\tau'-2\lambda')\), when \(\lambda'<(1-\tau')/2\), grows geometrically by a factor \(>1\) under iterative repairs alternating between the two distinct bundles, unless an actual relative rank beyond \(r_0-w\) is already reached. Because every repair stays inside the same positive core, the recursion is valid. In fact (1) implies each set with relative rank at most \(r_0-w\) has at most \(O(r_0+\gamma)\) labels, so after \(O_m(\log\log N)\) steps its actual rank must exceed that threshold. For near-optimal books \(\lambda\approx2\rho\), the expansion factor in (3) can approach \((1-\tau)/\lambda-1\), almost 150,000 when \(\tau\) is small. This is an arithmetic rather than merely physical-address growth statement for the closed cores.

**Limit.** The low-rank cap was proved only up to \(r_0\asymp_m\log N\); (3) is not valid for arbitrary large-dimensional subspaces. The common universal integral group generated by the full bundles can have dimension \(N^{2\rho+o(1)}\), and the expansion can run into that high-rank regime. It provides a definite obstruction to a low-rank recursive closure from bounded seeds, not a contradiction in the unrestricted case. No external full solution or Lean assertion used.
