# Shifts: combine partial row bounds before testing AC

This gives an exact inverse on the distribution of fixed-row optima and a weighted version of the [center trace](dot-ac-shifts-twisted-center-trace.md) for all rows at once. Neither is a universal lower or upper bound on the individual optima.

## 1. Additive shift energy and arbitrary normalized-pair laws

Fix a moment \(m\). Let \(e_h>0\) be the minimum energy on the normalized pairs \((u,v)\) in row \(h\) (the first coordinate is fixed on that row). More generally choose any row laws \(\mu_h\) and use their actual energies \(e_h\). For any test law \(\lambda\) on shift values, choose the actual row probabilities
\[
 \pi_h=\frac{\lambda_h e_h^{-1/(2m)}}{Z},
 \qquad
 Z=\sum_h\lambda_h e_h^{-1/(2m)}.
\]
Draw each label by choosing its row with law \(\pi\) and drawing independently from \(\mu_h\). Then
\[
 \boxed{\quad E_m(\mathrm{joint})\le E_m^+(\lambda)/Z^{2m}.\quad}
\]
Indeed condition on the complete ordered row tuple. If it is not additively balanced it contributes zero. Otherwise the probability of normalized pair equality is at most \(\prod_i e_{h_i}^{1/(2m)}\) by Fourier integration on the common multiplicative pair group, taking absolute values and applying Hölder with exponents \(2m\). Multiply by \(\prod_i\pi_{h_i}\), then sum over additively balanced tuples. The physical law is one iid law throughout; there is no assumption that the pair draws stay independent after imposing their product equality.

**A quantitative necessary condition for failure.** For any nonempty set \(T\) of distinct shifts, uniform \(\lambda\) on \(T\) satisfies \(E_m^+(\lambda)\le1/|T|\) by fixing all but one draw. Therefore if the full Shifts (AC) threshold fails at this moment, its genuine row optima must satisfy
\[
 \sum_{h\in T} e_h^{-1/(2m)}\le N^\rho |T|^{1-1/(2m)}
 \quad\text{for every }T.
\]
In particular the \(j\)-th smallest row optimum obeys \(e_{(j)}\ge j N^{-2\rho m}\). Hence more than \(N^\delta\) rows each falling just \(\delta\) exponents short of the target would already suffice collectively. This requires neither small common denominators across rows nor a strong growth assumption on the shifts; the crude \(1/|T|\) gain remains valid on arithmetic progressions.

If stronger additive shift energy is available, the multiplication of rates becomes more useful. For example bounds \(E_m^+(\lambda)\le N^{-a m+o(1)}\) and \(e_h\le N^{-q m+o(1)}\) on its support suffice when \(a+q>2\rho\), even if neither \(a\) nor \(q\) individually exceeds \(2\rho\). The formula also permits heterogeneous row proofs and row energies.

## 2. A many-row character trace with weighted witnesses

An alternative joint count uses witnesses on the *raw* endpoints. Use arbitrary row probabilities \(\pi_h\) and conditional physical edge laws \(\mu_h\). In the common bipartite graph of the at most \(b\) left and \(b\) right centers, suppose a symmetric relation on physical edges has the following property: whenever two raw \(m\)-products on the first side and two on the second side respectively coincide, every slot has a partner among the other slots in this relation. Repeated edges may witness each other. Let \(d_*\) be the largest mass, under any one \(\mu_h\), of edges incident to one prescribed center on one side. Let \(q_*\) be the largest mass, under any one \(\mu_h\), of neighbors of a prescribed physical edge (that prescribed edge may belong to a different row).

Define the character-weighted center matrix as before but on the **full** label group including \(h\), with physical weights \(\pi_h\mu_h(e)\). The Haar trace counts closed alternating center walks with additive shift balance. On a surviving walk the normalized products also balance, so covering factors cancel and both of the raw products balance. For fixed ordered shifts, pick one witness neighbor per slot and keep a spanning forest with \(c\le m\) components. Join those components by \(c-1\) directed or reversed consecutive-slot adjacencies from the walk cycle, producing a spanning tree. These choices cost only \(C_m\). Expose edges in tree order: choose one starting center (at most \(b\) possibilities), the associated root edge costs conditional mass at most \(d_*\), each walk adjacency fixes a shared incident center by slot parity and costs at most \(d_*\), and each witness adjacency costs at most \(q_*\) in its preassigned row. This gives \(C_m b\,d_*^c q_*^{2m-c}\le C_m b(d_*q_*)^m\) when \(q_*\le d_*\). Otherwise counting only the walk adjacencies gives \(b d_*^{2m}\le b(d_*q_*)^m\).

The trace-to-energy factor is at most \(b^{2m}\). Sum the preceding bound over additively balanced row sequences with weights \(\prod_i\pi_{h_i}\):
\[
 E_m(\mathrm{joint})\le C_m b^{2m+1}(d_*q_*)^m E_m^+(\pi).
\]
For uniform edge laws on full rows this reads \(C_m b(DQ/N^4)^m E_m^+(\pi)\), where \(D\) caps physical incidence at one center **in one row** and \(Q\) caps symmetric witness neighbors **in one target row**. A fixed-row witness incidence bound is not silently a symmetric cross-row bound. When independent row certificates are already available, §1 usually removes the need to check this stronger cross-row condition. In either form an inverse forcing the requisite savings in arbitrary rational Shifts remains open.
