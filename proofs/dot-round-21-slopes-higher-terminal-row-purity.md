# A populous signed Slopes terminal with high simultaneous row Rényi entropies

**Conditional inverse for the canonical physical law.** This is about the existence of one terminal, and a specified change in the distribution of terminals. In particular it does not strengthen Astra's posterior estimate *on its original two-word collision law*. It supplies no independent unrestricted Slopes or Erdős–Szemerédi proof.

Suppose that the physical uniform law U on N rows of H=N² points satisfies E_m(U)≥N^{-2ρm}. Write the mixed abelian group additively. Take m=2a even; one may pass from a failed odd moment to the next even moment, since Fourier L^p norms are nondecreasing. All moment orders are fixed as N grows.

A word now has a positive and a negative half of length a each. Its signed terminal law is p_a=U^{*a}*check(U)^{*a}; set p_0=delta_0. Although the *signed* individual terminal differs from an ordinary positive m-word, sum_z p_a(z)^2=E_m(U). Fix any integer l≥2 and let Q_{a,l}=sum_z p_a(z)^l. Select a signed terminal with l-fold weight p_a(z)^l/Q_{a,l}, and, given z, draw physical signed word completions independently from the true uniform conditional law. The sampling of a word is iid only before conditioning.

Fix j of the a positions from each sign, k=2j, and denote by pi_z the law of their ordered exact row tuple in one z-completion. Then
$$
 \mathbb E_z\sum_v\pi_z(v)^l
 \le N^{-(l-1)k}\frac{Q_{a-j,l}}{Q_{a,l}}
 \le N^{-(l-1)(1-2\rho)k}.
$$
For exact physical addresses instead of row names the first inequality is an equality with (NH)^{-(l−1)k} in place of N^{-(l−1)k}. More generally replace N^{-1} by an upper bound on the largest atom of any same-slot description and allow different descriptions per tested slot.

**Proof.** Sample l independent unconditioned words. Their signed terminals all agree with probability Q_{a,l}; conditional on this event the common terminal has exactly the displayed law. For the selected k positions the l tuples of uniform row names agree with probability N^{-(l−1)k} before terminal conditioning. With all their selected physical points fixed, the remaining signed totals are independent translates of p_{a-j}; summed over the possible common terminal, the product of these translated probabilities is at most Q_{a-j,l} by l-factor Hölder on the counting measure of the group. For matching full addresses the translates coincide and the bound is exact. For descriptions the unconditioned equality chance in each slot is sum of lth powers of its probabilities, at most its maximum mass to the power l−1. No independence of rows and point coordinates after conditioning is claimed.

The needed ratio has a positive Fourier integral even when U is not symmetric. The compact-dual integral of the product of |Uhat|^{2a} at l−1 independent characters and at their inverse product is Q_{a,l} (expand, then match the l signed sums). Thus Q_{b,l}=integral W^b, with one function 0≤W≤1 independent of b, and Hölder gives Q_{a-j,l}≤Q_{a,l}^{1−j/a}, also at j=a. By Jensen under p_a, Q_{a,l}≥(sum p_a²)^{l−1}=E_m(U)^{l−1}. Combine these facts and 2j=k to obtain the stated bound.

**One shared terminal, all queries.** Under the l-fold tilt, the probability of p_a(z)<E_m(U)/4 is at most 4^{1−l}. For the bounded collection of all balanced choices of erased positions, Markov and a union bound give positive terminal mass where p_a(z)≥E_m(U)/4 and all their row l-purities are simultaneously ≤C_{m,l}N^{−(l−1)(1−2ρ)k}. The same conclusion holds for exact address purities with (N^{2ρ}/(NH))^{(l−1)k}. Hence there is a *single* signed terminal with ≥(NH)^m E_m(U)/4 ordered physical words and the stated purity controls. At this terminal, for each such projection, even the best K-row-tuple list catches at most
$$
 C_{m,l}^{1/l}(K N^{-(1-2\rho)k})^{1-1/l}
$$
of its actual uniform completions. This is simply Hölder on the K entries of pi_z. The list may use any number of further, independently sampled completions at that same known terminal, since they are independent of the tested one conditional on z. It may not use any of the tested word's other slots unless a new conditioning cost is supplied. In particular a degree-D variety of dimension d in the k slope coordinates accounts for at most D N^d candidate tuples (hyperplane slicing), so every such variety obeys this bound with K=D N^d on this single terminal, with arbitrary heights of the coefficients. Take arbitrarily large **fixed** l for a list exponent as close to linear as desired; neither the terminal nor the constants are asserted uniform in l. This gives many row tuples at one rich terminal, not a way to predict them or to upper bound all full physical collision energies.