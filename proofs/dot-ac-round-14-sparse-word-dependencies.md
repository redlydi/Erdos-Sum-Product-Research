# Sparse-word collision rigidity and disjoint short dependencies (Round XIV)

**PROVEN.** An elementary consequence of the exact-support Shifts compression, not a proof of unrestricted AC. The collision lemma applies to any abelian group and does not require bounded heights, a lattice basis, or independent generators.

## 1. Energy of genuinely free short words

Let \(G\) be an additive abelian group, \(g_1,\ldots,g_s\in G\) a dictionary, and \(U\subset a+G\) a set of \(M\) distinct elements. Choose, once per point, a word
\[
u=a+\sum_{j=1}^s w_j(u)g_j,\qquad
w(u)\in\mathbf Z^s,\quad \|w(u)\|_1\le L.
\]
Let \(m,L\ge1\) be fixed integers. Assume no nonzero \(c\in\mathbf Z^s\) with \(\|c\|_1\le2mL\) satisfies \(\sum c_jg_j=0\). Then
\[
\#\{(u_1,\ldots,u_{2m})\in U^{2m}:\ \sum_{i\le m}u_i=\sum_{i>m}u_i\}
\le C_{m,L} M^m
\]
where the constant is independent of \(s,G\), and the word heights and chosen representation.

**Proof.** In any colliding tuple, the signed sum of the coefficient vectors is a relation of \(\ell_1\)-norm at most \(2mL\), hence is zero coefficientwise. Consequently each symbol occurring in the union of word supports must occur in at least two slots: a symbol occurring only once would have nonzero signed coefficient.

Use a finite template recording the number of nonzero entries in each slot (at most \(L\)), their nonzero signed integer coefficients (each of absolute value at most \(L\)), and the equality partition of all at most \(2mL\) symbol positions. In each slot order the entries by dictionary index. There are \(C_{m,L}<\infty\) such templates independent of dictionary size; retain only templates having every symbol in at least two slots. For a fixed template, write \(J_1,\ldots,J_k\) for the actual indices assigned to its abstract distinct symbols. A complete choice of these indices determines the word and hence the point in each slot. Conversely, for each slot its projection to the corresponding \(J\)'s has at most \(M\) possibilities: the selected word of a point and the template determine the indices in their recorded order. Apply Shearer's entropy inequality to the uniform law on all valid index choices. Each index is covered by at least two slot projections, so
\[
2H(J_1,\ldots,J_k)\le\sum_{i=1}^{2m} H(J_{I_i})\le2m\log M.
\]
Thus there are at most \(M^m\) choices for this template. Sum over templates. No assumption of independence of the words, or of generic values of any coefficients, is used.

## 2. A hitting-set version; necessary many disjoint dependencies

Let \(\mathcal R=\{\operatorname{supp}(c):c\ne0,\ \|c\|_1\le2mL,\ \sum c_jg_j=0\}\). Let \(T\subseteq [s]\) hit every support in \(\mathcal R\). The restriction \(w|_T\) has at most \((2|T|+1)^L\) possibilities (encode as an ordered length-\(L\) list of signed unit vectors and zeros). There is a class of at least
\[
M_T\ge M/(2|T|+1)^L
\]
points having the same restriction. On this class the fixed coordinates and the common translate cancel between the two equal-size halves of every balanced collision. The remaining dictionary has no short nonzero relation, by the hitting property. The previous proof gives an iid uniform law of normalized order-\(m\) energy \(\le C_{m,L} M_T^{-m}\). This argument does not assert that a hit relation can be eliminated globally without growing word lengths.

Suppose **every** iid law on \(U\) has collision probability at least \(N^{-2\rho m}\). Then each hitting set must satisfy
\[
(2|T|+1)^L \ge M/(C_{m,L}^{1/m} N^{2\rho}).
\]
In particular a maximal collection of pairwise disjoint short nonzero relation supports has union a hitting set (otherwise another disjoint support can be added), each of size at most \(2mL\). The collection therefore has cardinality at least
\[
\frac{(M/(C_{m,L}^{1/m} N^{2\rho}))^{1/L}-1}{4mL}.
\]
This is a disjoint-relations conclusion, not just a bound on total rank.

## 3. Application to the genuine Shifts palette localization

Apply the exact-support/palette inverse of Round XIV at fixed \(B,m,t,\epsilon\) with \(t>\rho\). Under unrestricted Shifts all-law failure it gives a genuine subgraph of a physical row with minimum degree \(D\ge N^{2-2t-\epsilon-o(1)}\); all two-coordinate normalized labels lie in a translate of words of length \(L=O_{B,m,t,\epsilon}(1)\) on a dictionary of \(s=O_{B,m}(N^t\log N)\) genuine physical edge labels. Interpret the group operation additively in the pair of rational valuation vectors, equivalently multiplicatively in \(\mathbf Q_{>0}^2\).

At a fixed physical center in this subgraph the incident labels are distinct: its own normalized leg is injective by the raw endpoint distinctness of the original configuration. This remains true for a split center. Thus there are \(M\ge D\) distinct labels in one genuine star with chosen words of length \(L\). A law supported on them is an admissible physical law on the original Shifts configuration; the shift coordinate is constant there. Therefore all-law failure supplies exactly the hypothesis of Section 2.

For \(2-2t-\epsilon>2\rho\), the actual anchoring palette must contain at least
\[
N^{(2-2t-\epsilon-2\rho)/L-o(1)}
\]
pairwise disjoint nonzero bounded-integer-coefficient relations, each of \(\ell_1\)-length at most \(2mL\), holding **simultaneously in both normalized endpoint coordinates**. The estimates are uniform in raw heights. This adds a local arithmetic constraint to exact word localization; mere high rank alone cannot yield it.

**OPEN:** the exact localization gives only a polynomial dictionary size; the disjoint short relations have polynomial cardinality with an exponent depending on the fixed word length. They need not reduce the entire dictionary to sublogarithmic rank. An iterative elimination would need to control growth of coefficients/support, and the argument does not establish that. No complete AC or independent Erdős–Szemerédi proof is claimed.


## 4. Stronger one-piece conclusion

In fact the disjoint-relations conclusion need not use the bounded-radius subgraph. In the exact-palette proof, each side has at most \(bK\) pieces with \(K=O(N^t\log N)\) and retains a fixed positive fraction of \(bN^2\) edges. Some one left piece contains \(M\gg N^2/K=N^{2-t-o(1)}\) genuine retained edges. Its labels are distinct and all lie in a translate of a **single** test set (at most \(2m\) lists with at most \(O(N^t\log N)\) labels each). Thus one can take \(L=2m\) and obtain the stronger lower bound
\[
N^{(2-t-2\rho)/(2m)-o(1)}
\]
pairwise disjoint nonzero simultaneous relations of length at most \(4m^2\) in these lists. This removes the ball radius and the extra parameter \(\epsilon\) from this one-star consequence. Bounded-radius localization remains useful when cross-center constraints are needed. For arbitrarily large fixed \(m\), this matching may still be a vanishing fraction of the palette and does not close AC.


## Round XV cross-audit clarification: numerical deduplication

The [reciprocal audit](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/300f6ff7a35b9ce325e0ba31452396d83c63b6f7/proofs/astra-cross-audit-round-15.md) correctly notes that a sampled palette may list identical numerical joint labels under different indices. Before Sections 3–4, replace the palette by its set of distinct nonidentity group elements, retaining one genuine physical edge for each such value; combine equal-value coefficients in all chosen words and delete the identity. Their \(\ell_1\) lengths do not increase, and the same translates and distinct target-star labels remain available. Sections 1–2 then apply verbatim to this smaller common dictionary. The same quantitative lower bound on disjoint relation supports holds in the deduplicated actual values. In particular these cannot be the single-index identity relation or a difference of two duplicate copies of a numerical label. Relations supported on several distinct numerical labels may of course still be simple (e.g. doubling) and need not imply significant rank reduction.
