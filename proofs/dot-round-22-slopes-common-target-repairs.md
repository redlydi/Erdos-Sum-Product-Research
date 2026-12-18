# Slopes common source palettes repair typical original physical targets

**PROVEN companion to [hierarchical spread](dot-round-22-slopes-spread-physical-grids.md).** Two distinctions matter. For a fixed number of target slots the common pin can be kept **independent** of the target. For an entire target word a few hidden exceptional slots may instead depend on the target, but the small source palettes remain common to all targets. The relations are equalities in both additive coordinates and the original rational slope product. No input is replaced by an iid law on the palettes.

### Fixed target block, same common pins

Start with any success cell and its maximizing pin as in the main manuscript, with density \(\delta_*\) relative to that cylinder. Choose \(t\ge1\) fully free slots as targets, and give their full original point records \(Z\) their law conditional on this successful cell. Fix \(\kappa,\epsilon>0\), put \(w=t(\alpha+\beta)+\kappa\), and assume
\[
  w+2\alpha<1,\quad \alpha+w+\epsilon<1,\quad \beta+w+\epsilon<2.
\]
Use \(L=\lfloor N^{\alpha+w+\epsilon}\rfloor\) rows per still row-free source slot, \(D=\lfloor N^{\beta+w+\epsilon}\rfloor\) points per available source row, and \(K=\lfloor N^\gamma\rfloor\) grids where
\[
 0<\gamma<\min(\epsilon,1-\alpha-w-\epsilon,2-\beta-w-\epsilon).
\]
There are common source grids, with mutually disjoint free-row palettes over **all source slots and all grids**, such that for \(1-o(1)\) of the physical target-block mass, **every** grid supplies completions with source-grid density at least \((1-o(1))N^{-\kappa}\delta_*\). The surviving free source rows in each chosen completion differ from every target row and every known row. The same pins and same sources work for these many targets, not a separately chosen palette per target. The target's own actual coordinates and product are retained.

Indeed the target block has at most \((NQ)^t\) possible values. The conditional target mass of atoms smaller than \(N^{-\kappa}(NQ)^{-t}\) is \(\le N^{-\kappa}\). For any other realized target \(z\), the conditional success density on the remaining original coordinates is at least \(N^{-\kappa}\delta_*\) by Bayes. The spread estimate for any additional prescribed fields after conditioning on \(z\) has at most the single overhead \(N^w\): append all \(t\) rows and \(t\) points to the prescription and divide by the target mass. Thus the loss from deleting free source rows that coincide with each other, with target names, or with known names is \(O_m(N^w(N^{2\alpha-1}+N^{\alpha-1}))=o(1)\). Sample common source palettes excluding **only** the old pin-known rows, not any target-dependent names. Retention was imposed on successful tuples, not on the sampling pool. The variance proof in the main manuscript applies with \(N^w\) multiplying the nonempty overlap terms once, giving relative variance \(O_m(N^{-\epsilon}+N^{-1})\). For any fixed \(0<\xi<(\epsilon-\gamma)/2\), the probability this target fails relative concentration by \(N^{-\xi}\) on any grid is \(O_m(N^{-\epsilon+\gamma+2\xi})\). Average this probability over the true target mass and then choose a single realization: the exception mass is \(o(1)\). No union bound over the potentially \((NQ)^t\) target values is used.

### Half-word repair with target-dependent exceptions but common grids

Here one need not spend \(t(\alpha+\beta)\) in palette size when revealing an entire \(m\)-slot target word, provided a bounded *fraction* of hidden slots can be exceptional. Return to the original law and any prechosen target positions \(T\), for example the entire first list of \(m\) positive slots. Write \(E\ge N^{-d}\) for the failure density. For each target tuple \(z\), let \(e(z)\) be the true success probability with the other original slots filled independently and uniformly. Conditional on the original collision, targets with \(e(z)<E N^{-\kappa}\) have mass \(\le N^{-\kappa}\), since their unconditional weighted success mass is at most that threshold. For every other \(z\) run the maximizing pin on its *hidden* success relation. The resulting target-dependent pin satisfies
\[
 \alpha|I_z|+\beta|J_z|\le d+\kappa,\qquad
 \delta_z\ge e(z)N^{\alpha|I_z|+\beta|J_z|}\ge E N^{-\kappa}.
\]
It is the same pin for this target on all grids, but not promised to be the same across targets.

Use the small palette sizes and grid count of the main manuscript: \(L=N^{\alpha+\epsilon},D=N^{\beta+\epsilon}\) up to integer rounding, \(0<\gamma<\min(\epsilon,1-\alpha-\epsilon,2-\beta-\epsilon)\). Before seeing which target is to be repaired choose **one common master array** of disjoint row palettes, one per hidden slot and grid, by permuting all original rows, and sample the within-row \(D\)-point pools for *every* original row keyed by slot/grid. Point pools can be disjoint across grids for a fixed slot/row; a separate permutation for every slot and every row retains the required within-one-grid independence. For a target and its chosen pin, fully pinned slots are fixed, row-only pins use the indicated point pool at their actual row (no row-palette requirement there), and fully free slots use their master row palette and point pools. For this target remove from the observed success relation any free source row equaling another, a pin row or a target row; this costs \(o(1)\) by its conditional spread. No target-dependent row name is removed from the global master permutation. The mean/variance proof applies unchanged per target/pin, since every retained word asks for different free names in the permitted universe. Markov/averaging over the original conditional target law as above gives the same master array supplying
\[
   \text{completion density }\ge (1-o(1))\delta_z
\]
on every one of its \(K\) grids for \(1-o(1)\) of original conditional target words. This density is relative to the hidden choices after the few named pins, not to an unrestricted grid that forces those pins through its master row palette.

For concreteness take \(\alpha=\beta=1/10,\epsilon=1/20,\gamma=1/100\) and fixed \(\kappa>0\). Under \(d=2\rho m\), at most \(20\rho m+10\kappa\) hidden slots have their row prescribed for each target; every other hidden slot samples one of \(N^{0.15}\) genuine rows and \(N^{0.15}\) genuine points in it on each of \(N^{0.01}\) common grids, and these free rows in successful tuples avoid the physical target names. All counts allow the harmless integer roundings. If an initial row-unpredictability trim is wanted, use its retained collision relation and corresponding density instead.

**Boundary prior to grouping.** The choice of the exceptional pin in the half-word statement can encode information about the entire target and includes its actual values, not just slot names. The numbers of distinct successful targets, or of disjoint common grids, do not imply that these exceptions are inexpensive on the original law. Nor do the many repairs force unrelated targets to have the same residual product parameter. We have not excluded these distributed configurations for arbitrary rationals.


### Fix the exceptional values on many targets; two families of disjoint grids

Take one whole \(m\)-slot target word, the numerical palette parameters above, and \(d=2\rho m\). The known exceptions across targets need not cost the full entropy of a word. There are at most \(3^m\) mask choices. Writing \(i=|I_z|,j=|J_z|\le i\), the actual specified values have at most \(N^{i+2j}\) possibilities. In general \(i+2j\le C(\alpha i+\beta j)\), \(C=\max(1/\alpha,3/(\alpha+\beta))\), since the ratio is maximized at \(j/i=0\) or \(1\). Here \(C=15\). Some SINGLE choice of the hidden pin, including all of its actual values, works on the same already selected master grids for a subfamily \(S\) of target words of original collision-conditional mass \(\gg_m N^{-15(d+\kappa)}\). Every target atom has conditional mass at most \(N^{-3m}/E\) (its initial mass times its conditional success probability at most one, divided by \(E\)). Hence
\[
 |S|\gg_m N^{3m-16d-15\kappa}.
\]
Each target in \(S\) has genuine mixed completions in EVERY one of the source grids at post-pin density at least \((1-o(1))E N^{-\kappa}\). The target and source palettes did not become iid laws. This counting allows even the case in which many or all these target words share a mixed terminal.

One may now take a second family of disjoint grids on the target side. Treat the concrete set \(S\subset(\text{physical records})^m\) as a relation of density \(\gg_m N^{-16d-15\kappa}\); the proof of hierarchical spread and (2) in the main manuscript required only a relation in the given product of points. It fixes another common pin on target positions of budget
\[
  (|I'|+|J'|)/10\le 16d+15\kappa+O_m(1/\log N).
\]
Its remaining actual target-word density is at least the displayed initial density. Remove solutions where a free target row lies among ANY of the already selected master source row palettes, known pin rows, or another free target name. The source palettes together contain \(O_m(N^{0.16})\) row names, and a free target row after the new maximizing pin has any specified value with probability \(\le N^{-0.9}\); this change costs \(o(1)\). Sample the second family's free palettes outside that union. The pool is \(N-O_m(N^{0.16})\), hence the earlier mean and relative-variance proof still applies (relative errors \(O_m(N^{-0.84})\) suffice). With \(N^{0.01}\) target grids of sizes as before, *each* contains density at least \((1-o(1))|S|/N^{3m}\) of selected physical target words after its target pins. Every such selected word in every target grid can be completed in every source grid, with the original fixed hidden exceptions and the density lower bound above. This is a genuine two-sided simultaneous \(K\)-by-\(K\) repair conclusion. No distinctness of the complete mixed outputs, bounded height for a common signed ratio, or entropy for one terminal follows just by counting the two families. It remains open whether such dense compatible families can exist under the original failure assumption.
