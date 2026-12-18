# Slopes: lossless amplification in disjoint physical row palettes after a small common pin

**PROVEN inverse, not unrestricted AC.** This amplifies actual balanced completions without raising their already small density to the number of copies. It is not the Hölder bound for untrimmed replicas in [the grid obstruction](dot-round-22-slopes-trimmed-replica-grid.md). All growth here is with fixed \(m\), large \(N\). Let \(p=2m,\ Q=N^2\), and use uniform independent original physical records at the \(p\) signed slots. Let \(F\) be their true mixed collision relation, imposing both affine sums and the actual signed product, of density \(E\ge N^{-d}\) (under AC failure \(d=2\rho m\)). More generally begin with any subset \(F'\subset F\) of density \(\delta>0\). All densities refer to the indexed original records.

## The common pin and its spread

Choose \(0<\alpha<1/2,\ 0<\beta<1\). A hierarchical pin specifies the actual rows on a set \(I\) of slots and the actual points also on \(J\subset I\). Its unconditional iid cylinder probability is \(N^{-|I|}Q^{-|J|}\), regardless of repeated row names. Choose a pin maximizing
\[
 {\mathbb P}_{F'}(\text{pin})/
 [(N^{\alpha}/N)^{|I|}(N^\beta/Q)^{|J|}],
\]
where \(\mathbb P_{F'}\) is uniform on the successful words of \(F'\); the empty pin is allowed. At this maximizer:
\[
 \alpha|I|+\beta|J|\le\log_N(1/\delta),\qquad
 \delta_*:=\operatorname{density}(F'\mid\text{pin})
 \ge\delta\, N^{\alpha|I|+\beta|J|}.
 \tag{1}
\]
Indeed the maximizing score is at least one, and \(\mathbb P_{F'}(\text{pin})\le N^{-|I|}Q^{-|J|}/\delta\). Moreover under the conditional uniform successful law, any *new* prescribed row and point assignments have joint probability at most \((N^{\alpha}/N)^a(N^\beta/Q)^b\), where \(a,b\) count newly specified rows and points, with the row required if not previously known. This follows by appending to the maximizing pin. In particular it holds for a combination of many slots simultaneously, not just for individual marginals.

Put \(H=[p]\setminus I\) (row free), \(V=[p]\setminus J\) (point free). Exclude from these remaining solutions any using a pin-known row at a slot in \(H\), or the same row at two slots of \(H\). By spread and union bounds, the retained fraction \(\eta\) is \(1-O_m(N^{\alpha-1}+N^{2\alpha-1})=1-o(1)\). For equality of two free rows, sum the joint point-free double pin bound over \(N\) row names. Thus all *free* rows of a retained word are distinct from each other and from the known rows. Repeated row names in the original pins are allowed. Conditioning once more on retention multiplies every nonempty spread upper bound by at most \(1/\eta\).

## Disjoint random physical grids

Choose \(L=\lfloor N^{\alpha+\epsilon}\rfloor,\ D=\lfloor N^{\beta+\epsilon}\rfloor\) with \(0<\epsilon<\min(1-\alpha,2-\beta)\). In each free-row slot provide a uniform \(L\)-row palette drawn from the rows outside the pin-known names. In a grid the free row palettes are drawn **disjointly across all slots**, by blocks of a random permutation. Within each provided row select a uniform \(D\)-point subset of its original \(Q\) points. In each row-pinned but point-free slot select \(D\) original points of the known row. Point subsets at distinct slots may be independently sampled (also at different pinned slots whose known row happens to coincide). Keep both the fixed records and all signed targets: a sampled completion still uses genuine record values in every coordinate. The candidate grid size is \(L^{|H|}D^{|V|}\).

For the number \(Y\) of retained solutions in this grid,
\[
 \mathbb E Y=(1+O_m(1/N))\eta\delta_* L^{|H|}D^{|V|},
 \qquad
 \frac{\operatorname{Var}Y}{(\mathbb EY)^2}
 \ll_m N^{-1}+\frac{N^\alpha}{L}+\frac{N^\beta}{D}.
 \tag{2}
\]
For the mean, the fraction of all original completions after pinning that is retained is \(\eta\delta_*\). Each retained tuple has distinct free rows, so its inclusion probability is \(L^{|H|}/(N_{\rm pool})_{|H|}\) times \((D/Q)^{|V|}\), where \(N_{\rm pool}=N-O_m(1)\), and \((n)_h\) is the falling factorial. This differs by a factor \(1+O_m(1/N)\) from independent row probabilities.

For the variance, take two independent retained words \(v,w\). A row requested in different free slots across these words makes their joint inclusion impossible; discard such pairs only in this upper bound. Let \(A\subset H\) denote positions sharing the row, \(B\subset V\) positions sharing the full point-record. Counting disjoint permutation slots as just above, their joint inclusion probability divided by the square of the one-word probability is at most
\[
 (1+O_m(1/N))(N/L)^{|A|}(Q/D)^{|B|}.
\]
Different points requested in the same slot/row are negatively correlated in a uniform subset; all other sampled point requests are independent when they have different slot/row keys. For subsets \(A_0\subseteq H,\ B_0\subseteq V\), fixed \(v\), and nonempty combined prescription, probability that \(w\) matches the proposed rows and full records there is at most
\[
 \eta^{-1}(N^\alpha/N)^{|A_0\cup(B_0\cap H)|}(N^\beta/Q)^{|B_0|}.
\]
Expand each overlap factor as \(1+(\mathrm{factor}-1)1_{\mathrm{match}}\), use the last bound, and discard the extra row savings at \(B_0\cap H\) when not already charged. The empty term is exactly one, not \(1/\eta\). The nonempty sum is \(O_m(\eta^{-1}(N^\alpha/L+N^\beta/D))\). This proves (2).

Now choose \(K=\lfloor N^\gamma\rfloor\) for any
\[
 0<\gamma<\min(\epsilon,\ 1-\alpha-\epsilon,\ 2-\beta-\epsilon).
\]
Provide **mutually disjoint free-row palettes over all slots of all \(K\) grids**, using blocks of the same permutation. Each single grid has exactly the preceding distribution. On each row-pinned but point-free slot one can also make its point sets disjoint across grids by a separate random permutation of that row; no cross-slot disjointness is claimed on already pinned rows. At free rows disjointness is automatic between grids. For any fixed \(0<\xi<(\epsilon-\gamma)/2\), Chebyshev and union bound now give \(Y=(1+O(N^{-\xi}))\mathbb E Y\) on every grid simultaneously with probability tending to one. The \(\eta=1-o(1)\) factor is retained in the mean; a faster rate for it is not asserted. Thus the original post-pin density \(\delta_*\), not its \(K\)th power, survives up to \(1-o(1)\) on polynomially many disjoint actual grids with the same pins. For the all-pinned corner the grid is a singleton with zero variance. The laws on the several grids or on their slots need not be iid copies of \(U\); the claims are counts on restrictions of the known iid collision relation.

For typicality rather than existence, greedily remove all successes in each chosen pin cylinder from the remaining relation. While at least \(N^{-\tau}\) of the original successes remain, each residual \(F'\) has density \(\delta\ge E N^{-\tau}\), so (1) costs \(\alpha|I|+\beta|J|\le d+\tau\). This gives a partition of at least \(1-N^{-\tau}\) of the actual original conditional law into disjoint successful cells with the same conclusions. A later cell may be the difference of a pin cylinder and previously removed words; it is not reinterpreted as all solutions of its cylinder. The grids and their labels are relative to their cell; no small entropy or common pin across different cells follows. To require the unpredictability class of [the preceding trimming lemma](dot-round-22-slopes-trimmed-replica-grid.md), start instead with \(F\cap G\); the stated marginal loss remains explicit.

**Missing step.** The many independent row palettes certify actual robust solutions with a common target, not a cheap description of the pins or of a representation. Distinct slots in a grid use different populations. An estimate for collisions of iid uniform labels inside just one palette cannot be multiplied over the slots: all \(p\) draws obey one shared mixed equation. No bound ruling out these jointly spread, disjoint row/point grids in arbitrary rational data has been proved.
