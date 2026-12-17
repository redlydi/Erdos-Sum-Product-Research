# Round IX: Dense exact-unit hits force compatible product pieces

**PROVEN.** Let X_1,...,X_d be independent discrete positive rational torus variables written as homogeneous vectors (1,x_1,...,x_k); countably infinite supports are allowed. Fix a translate, absorbed into nonzero coefficients b_0,...,b_k. Let p>0 be the probability that
```
F(X_1,...,X_d) = sum_(j=0)^k b_j prod_(i=1)^d X_(i,j)=0
```
with no nonempty proper zero subsum. Put D=k+1, eta=p/(4d), theta=p/(8d 2^D). For each source there is a subset of its values of mass at least eta theta^(D−1) such that **every** product on the resulting Cartesian box satisfies F=0, the box contains a nondegenerate base, and the conditional nondegenerate probability on the box is at least 1−p/8. This does not claim that every point of the box is nondegenerate.

### Spread decomposition

Peel each law separately. Regard unassigned mass as a subprobability nu. While its total mass is at least eta, choose a rational vector subspace V of smallest dimension r among those satisfying
```
nu(V) ≥ eta theta^(D−r).
```
The ambient space always qualifies. Take all remaining atoms in V as one part, then delete them from nu. We have r≥1 since 0 is not a normalized atom. For any proper vector subspace W of V of dimension r'<r, minimality gives nu(W)<eta theta^(D−r')≤eta theta^(D−r+1). Thus immediately before deletion its mass is <theta times this part's mass. The normalized part spans V (else apply the last inequality to its span), and assigns any proper subspace of its own span probability ≤theta. Every part has mass ≥eta theta^(D−1), so there are at most 1/(eta theta^(D−1)) parts and the discarded residual is <eta. This is a finite stopping argument irrespective of support cardinality.

For independent such parts, a multilinear scalar form not identically zero on the product of their linear spans vanishes with probability ≤d theta. Indeed the vectors in the first span whose specialization is identically zero on all remaining spans form a proper linear subspace. Pay at most theta there; for every other specialized form apply induction. This also applies to every partial-subsum form. Multilinearity implies that vanishing identically on the spans is equivalent to vanishing on all tuples of the corresponding support sets.

Independent sampling hits discarded mass in any source with probability <d eta. The combined weight of nondegenerate hits in tuples of parts where F is not identically zero is ≤d theta, by averaging the preceding estimate over indices. Since p>d eta+d theta, some tuple of parts has F identically zero and contains a nondegenerate hit. In that tuple no nonempty proper subsum form vanishes identically; their union of zero events costs at most (2^D−2)d theta < p/8 under its independent conditional laws. This proves the assertion.

### Consequences

1. **Linear-in-arity hit exponent.** If d=k and alpha is the largest atom of any input, then p ≤ C_k alpha^(1/(k+1)), uniformly in all heights and all rational coefficients. Otherwise alpha < eta theta^(D−1), so every extracted source contains at least two points. Base the full box at a nondegenerate hit and select one second value from each source. Its k nonidentity directions give a k-cube lying on the hyperplane with a nondegenerate base, impossible by [strict dimension drop](dot-ac-round-9-unit-product-tests.md). In explicit terms alpha≥p^D/[(4k)(8k 2^D)^(D−1)]. For d>k group the independent inputs into k nonempty blocks: each product's largest atom is no larger than the largest atom of any one component in that block. The sharper box-CS bound from that note can be retained when preferable at low arity. If the hit additionally requires membership in a fixed s-dimensional linear subspace V of the hyperplane, apply the same reasoning with all the defining linear forms of V after componentwise multiplication (reject non-identical containment using any one nonzero form on a tuple of parts). Then d≥s sources are impossible on the extracted box if all pieces are nonsingletons. The ambient dimension in the quantitative exponent is still D.

2. **Compatible near-saturation.** For d=k−1 and alpha<eta theta^(D−1), the simultaneous large pieces have the saturated polynomial-evaluation hierarchy in [the exact product test](dot-ac-round-9-unit-product-tests.md). Its proof only requires the full equation at every point and *one* nondegenerate global base. Choose that tuple as the source bases. The span-growth and classification arguments always use its nondegeneracy; each local or global subsystem has a nondegenerate inherited base (a vanishing base subsum would be a vanishing union of original base subsums, or, if its constant lies in the subsum, use the zero complement among its original variables). No claim that degeneracy at some other corner can be inferred away is needed. Thus the compatible subsets, not merely unrelated one-source marginals, acquire the classification. Their individual normalized lines and separate fixed-order Sidon assertions are unchanged.

**OPEN.** Failure of the original iid Shifts energy has not been shown to supply such a high-probability hit by diffuse independent inputs. This is an exact unconditional obstruction to a specified inverse model; it does not prove that the model arises or settle unrestricted AC.

### Doubling corollary with polynomial arity dependence

Let T be a finite nondegenerate unit population in an s-dimensional homogeneous span with k+1 coordinate positions, and K=|T·T|/|T|. Use s independent uniforms on T. As in the preceding note, averaging over T/(T^(s)) gives a translate with hit probability ≥K^{−s−1}, using [Plünnecke–Ruzsa](https://arxiv.org/abs/1101.3507). Require membership in the same V as well as the nondegenerate unit equation. For each source the spread decomposition starts in its s-dimensional span, so its extracted part has mass ≥ηθ^(s−1) (the subsum count still uses k+1 coordinates). No full box with s nonsingleton sources can land in V by strict dimension drop. Therefore p≤C_k |T|^(−1/s), yielding K≫_k |T|^[1/(s(s+1))]. This strengthens the elementary cube-CS doubling estimate, not the original high-order AC threshold.
