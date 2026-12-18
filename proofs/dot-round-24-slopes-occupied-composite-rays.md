# Slopes XXIV: large occupied projective rays on the true collision posterior

**Status.** Deterministic adaptive counting lemma and posterior consequence; independent audit requested. For the actual distinct positive rational slopes, a large divisor count on isolated pair determinants is not enough: a hypothetical full-uniform-law failure needs almost all collision operands in large common composite rays, with many *occupied* shallower valuation depths. No contradiction with unrestricted Slopes is claimed.

Let \(N\) be the number of slopes, \(S=\{x_i\}\), \(u_i\in\mathbb Z^2\) their primitive homogeneous representatives, \(\Lambda=\sum\mathbb Zu_i\). All \(u_i\) are also primitive in \(\Lambda\). For \(x\ne y\) let \(D(x,y)\) be their absolute determinant in a basis of \(\Lambda\). This is their ordinary absolute determinant divided by the gcd of all ordinary pair determinants. For \(C\subset S\) of size at least 2 put
\[
 q(C)=[\Lambda:\langle u_i:i\in C\rangle]=\gcd_{x\ne y\in C}D(x,y).
\]
For \(x\in C\) measure the number of distinct shallower depths actually occupied in the original alphabet:
\[
 d_p(x,C)=|\{v_p(D(x,y)):y\in S\setminus\{x\},\ v_p(D(x,y))<v_p(q(C))\}|,\qquad
 B(x,C)=\prod_p(1+d_p(x,C)).
\]
In particular \(1\le B(x,C)\le\tau(q(C))\). These definitions use only the original physical slope rows and do not involve a formal model.

### Truncated decoder

Fix a threshold \(2\le s\le N\), a subset \(R\subset S\), and assume \(B(x,C)\le W\) for every \(C\subset R\) of size at least \(s\) and every \(x\in C\). If \(\log W=o(\log N)\), then for every fixed \(m\) the number of balanced multiplicative ordered \(2m\)-tuples in \(R\) is bounded by
\[
                  |R|^m s^{2m} N^{o_m(1)}.
\]
There is also a quantitative version: for given \(m,\epsilon>0\), some \(c=c(m,\epsilon)>0\) permits \(W\le N^c\) with the final overhead \(N^{2m\epsilon}\) instead.

Run the Round XIII balanced-tuple valuation-trie decoder on \(R\) with independent numerator and denominator candidate programs per target operand. Each program initially has all \(R\). Each of the two common rational coordinate forms can be scaled to an integral primitive form \(F:\Lambda\to\mathbb Z\); the known scaling adds only a known constant to each queried valuation. There are no zero evaluations on these positive slope representatives. The decoder uses \(K\log N\) distinct prime queries on each operand, where \(K\) depends only on the fixed trie tolerance and \(m\).

At the start, if there are fewer than \(s\) candidates, send the index and stop. Otherwise, when queried at \(p\), order the attained valuations in increasing order and form the nested upper tails at these thresholds. If the target lies in the *first* such tail having size \(<s\), stop, sending its index in that known tail, instead of its ordinal. If not, report the ordinal of its attained level (the number of lower attained values, denoted \(b_p\)). The upper tail at the chosen level has at least \(s\) members. Narrow to the exact chosen level for the next step. If this exact set has size \(<s\), stop and send the target's index among its members. One stop in either form reveals the complete target identity and ends **both** programs, at cost \(s\), not \(s^2\). Encode the stop timestamp, mode, and which of the two programs stops at polynomial-in-\(\log N\) overhead. An empty small tail never contains the target.

In each program there is one terminal set \(C\ni x\) of at least \(s\) candidates nested inside all *reported* chosen-level upper tails. Take the last exact large set, except when the most recent reported ordinal narrowed to an exact set smaller than \(s\), in which case take its large chosen-level upper tail. In the stop-on-tail mode no ordinal was reported at that query; the preceding large candidate set suffices. The initially-small case needs no ordinal advice.

For a reported \(p\), suppose \(j\) is one of its \(b_p\) attained lower levels and \(y\) an actual candidate at that level. All \(z\in C\) satisfy \(v_p(F(z))>j\ge0\), so \(p^{j+1}\) divides \(D(z,z')\) for any pair in \(C\): complete the primitive coordinate \(F\) to a unimodular basis of \(\Lambda^*\) and expand this determinant. In that same basis the other coordinate of \(u_x\) is a \(p\)-unit, since \(u_x\) is primitive. Thus \(v_p(D(x,y))=j\) by the unique smaller valuation term in the determinant. Different lower levels give different occupied depths below \(v_p(q(C))\). Consequently
\[
                     \prod_p(1+b_p)\le B(x,C)\le W.
\]
The bound does not charge the size of any vacancy between occupied levels. In particular very large prime powers with only one previously attained depth cost only one marked level.

At most \(\log_2 W\) query times have positive ordinal, and their self-delimiting values require \(O(\log W)\) bits in total. Specify the marked positions among \(K\log N\) padded times. This costs \(o_K(\log N)\) when \(\log W=o(\log N)\), or an arbitrarily small preset multiple of \(\log N\) when \(\log W\le c\log N\) for sufficiently small \(c\). Apply this per program. The rest of the [Round XIII trie decoder](dot-round-13-sublogarithmic-slopes.md) is unchanged: at most \(|R|^m\) repeated-prime name assignments by double coverage and at most \(\exp(O_m(1+\log N/\log(1/\epsilon_0)))\) thin templates for tolerance \(\epsilon_0\). A revealed operand can still answer every subsequent prescribed query, or be filled as usual in forced and modal slots. Taking the tolerance small first, then the code rate small, proves the quantitative bound; its limiting version follows as usual.

### Consequence on the physical posterior

Let \(U\) be the full uniform labeled row/point law of the Slopes problem (each distinct slope weight \(1/N\)), and condition two independent \(m\)-tuples on their simultaneous collision in all physical coordinates. Suppose \(E_m(U)>N^{-2m\rho}\). Fix \(0<\delta<1/2-\rho\); set \(s=\lceil N^{1/2-\rho-\delta}\rceil\). Then for some \(c=c(m,\delta)>0\), with probability \(1-O_m(N^{-\delta/2})\) **every one** of the \(2m\) actual operands lies in a cluster \(C\ni x\) with
\[
                       |C|\ge s,\qquad B(x,C)>N^c.
\]
Clusters need not be common across operands. To see it, discard to \(R\) the rows admitting no such cluster in all of \(S\). The truncated lemma applies on \(R\) with \(W=N^c\) and overhead \(N^{2m\epsilon}\), \(\epsilon<\delta/3\). Projection onto the slope product only enlarges mixed collision energy; hence the Fourier \(L^{2m}\) norm of the restricted subprobability satisfies
\[
             \|\widehat {U_R}\|_{2m}\le N^{-1}|R|^{1/2}sN^\epsilon
                      \le O(N^{-\rho-\delta+\epsilon}).
\]
The probability under the collision conditioning that a specified slot belongs to \(R\) is at most \(\|\widehat {U_R}\|_{2m}/\|\widehat U\|_{2m}\) by Hölder in the collision integral. Union-bound over \(2m\) slots. This is a true-posterior estimate, not the existence of an exceptional repair.

Finally the lattice generated by \(C\) contains a primitive row \(u_x\). In a basis extending \(u_x\) it has the form \(\mathbb Z u_x+\mathbb Z q(C)v\). Hence its quotient in \(\Lambda\) is cyclic, and the reductions of all \(u_y\), \(y\in C\), generate the same rank-one direct-summand line modulo \(q(C)\) (each coefficient along that line is a unit, by primitiveness). In particular \(\tau(q(C))>N^c\) is forced, but the statement with \(B\) is stronger: only depths witnessed by *actual other rows* are counted. Arbitrary differing clusters may coexist and their moduli could be huge; this is not yet a low-cost opposing jet.
