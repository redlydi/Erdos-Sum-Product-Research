# Round XIX: a single ambiguity budget across all places, and the truncation price

**Proven.** This is a joint version of the [graph packing theorem](integer-round-19-transfer-scale-refinements.md). Fully resolving a finite set at the first prime and then counting the entropy of its later prime names as if still new would be incorrect. The theorem uses a genuine ordered filtration with finite packets, charges unequal top precisions explicitly, and budgets all the packets with a single input entropy.

Let X,Y be independent uniform reference operands in finite A,B of sizes at most n, N=log₂ n. Fix any ordered list of distinct primes p_1,…,p_s. At prime p_l choose fixed top precisions I_l,J_l for the X,Y sides, respectively, meaning equivalence modulo p_l^(I_l), p_l^(J_l) in Q_p. At the final prime take both top precisions infinite (only finitely many levels distinguish any pair). This makes both inputs resolved. Previously completed prime packets are part of each side's own prefix. Put f_(l,i)=H(next X digit at i | earlier X packets, lower digits at this p_l), for i<I_l, and put it zero elsewhere. Define g_(l,j) analogously for Y at j<J_l. Then Σ_(l,i)f_(l,i)=log|A|, Σg=log|B|; constant low digits and infinite constant tails add nothing.

For q>0 rational set k_l=v_(p_l)(q) and m_l=min(I_l,J_l+k_l) (infinite at the last prime). The boundary price in reference bits is

    B(q)= Σ_l [Σ_(m_l≤i<I_l) f_(l,i) + Σ_(m_l−k_l≤j<J_l)g_(l,j)].

For any actual graph G_q of density β_q and projection S_q={x+qy:(x,y)∈G_q}, and any ε∈(0,1/4), the following holds with C_ε independent of all primes, packet widths and their number:

    β_q log₂(|G_q|/|S_q|)
       ≤ 2β_q N / log₂(1/ε) + B(q)
           + C_ε Σ_l Σ_(i<m_l) f_(l,i) g_(l,i−k_l).             (1)

At each prime advance actual paired digits in lockstep at indices i,i−k_l until i=m_l. The true Z=x+qy determines the modular digit U+ac(q)V with lower-digit carry as before, regardless of earlier packets. Use the universal-reference code proved in the graph packing note on these steps. If one side has not reached its desired top precision, send its remaining digits from their own canonical conditional laws. The expected reference cost of these leftover messages is exactly B(q); the graph-weighted cost is at most B(q) by nonnegativity. The two sides then have precisely their prescribed, q-independent packet data before advancing to the next prime. All nonorientation costs at matched steps have expected reference cost ≤C_ε f g since each canonical input prefix depends on that operand only. The orientation costs at low/low steps are bounded *pathwise* as before: along the whole sequence each input's reference digit surprisal is counted at most once, totaling at most N. Finally the graph ambiguity is at least log₂(|G_q|/|S_q|). This proves (1).

For a law μ on actual directions, let a_l be the largest μ-mass of one v_(p_l) layer, F_l=Σ_i f_(l,i), D_l=Σ_j g_(l,j). Summing (1), any family with log₂(|G_q|/|S_q|)≥δN necessarily satisfies

    (δ/2) N E_μ β_q ≤ E_μ B(q) + C_δ Σ_l a_l F_l D_l.          (2)

Indeed for each actual pair of digit indices the alignment fixes v_(p_l)(q); use ε with 2/log₂(1/ε)≤δ/2. There is **no factor s** from summing entropy budgets. For matched truncations I_l−J_l=k_l on the whole menu for l<s, B(q)=0 exactly. For nonaligned truncations it is only the entropy in the drifted window that costs, not the number of primes times the full input logarithm. Formula (2) is a sufficient-lemma test: to rule out a purported simultaneous projection loss one may exhibit packets and a direction law for which both right-hand costs are strictly below the displayed lower bound in total. Small one-coordinate marginals of directions alone are not this test.

### A second version: predictable interleaving for a fixed scalar

For a fixed q, a public scan can choose its next prime at each prefix pair, observing matched next digits at i and i−v_p(q) in increasing order for each prime independently. Start below possible valuations on both sides, or with trivial lower prefixes, so the carry is determined; do not skip unseen lower digits. Suppose the scan terminates resolving both actual operands on the finite square. Its prefix cells are rectangles under the independent reference full-pair law: after a chosen next prime each observed pair is an intersection of one cylinder on each shore, and the deterministic choice of prime is a function of public history. Let h_X(C),h_Y(C) be the actual two next-digit entropies at a visited nonterminal prefix rectangle C. Then for any graph G of density β and its projection S,

    β log₂(|G|/|S|) ≤ 2βN/log₂(1/ε)
            + C_ε E_ref Σ_(visited C) h_X(C) h_Y(C).            (3)

The same code works one node at a time; the expected cost of the high/flag/raw parts factors locally because the two actual prefix shores are independent under the reference conditional on C. Orientation costs are still pathwise bounded: for each pair the product of successive **joint** reference transition probabilities is 1/(|A||B|), and each joint transition is the product of its two conditional digit probabilities. No independence of digit innovations at separate nodes or under G is assumed. The law of observed public prefixes is used only to account for decoding the two operand names; no new data are given to the observer for free. Chain rule on the finite tree (or after removing deterministic unary steps) completes the proof.

In particular any resolving scan such that on every nonterminal rectangle at least one actual digit entropy is ≤u has E_ref Σ h_X h_Y ≤ u(log|A|+log|B|). Thus choosing u sufficiently small in terms of a fixed δ rules out |A+qB|≤|A||B| n^(−δ) for the full graph. An analogous graph statement uses u sufficiently small in terms of βδ. This is a genuinely adaptive exact-digit criterion, not a proof of the existence of such a scan. The dense-unit/dense-valuation fixtures in the companion notes prevent inferring low right-hand cost merely from many physical transfer identities.
