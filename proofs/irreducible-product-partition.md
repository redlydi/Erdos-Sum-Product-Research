# An irreducible product partition, without restricting the labels

**PROVEN.** A greedy information partition for any finite set strips off cheaply recoverable labels, not just homomorphisms or prime valuations. Under both support deficits a positive fraction of the inputs belong to large cells in which **every individual prime coordinate** has at most \(O_\delta(\log\log n)\) bits of entropy, while all cells resist every further cheap deterministic refinement. This is necessary structure, not an exponent improvement for arbitrary sets.

Write \(X,Y\) for independent uniform elements of \(A\subset\mathbb Q_{>0}\), \(Z=XY\), and \(N=\log_2|A|\). Fix \(0<\theta<1\). Begin with the trivial partition \(U\). Whenever a deterministic label \(f=f(Y)\) genuinely refines \(U\) and satisfies
\[
 H(f(X),f(Y)\mid Z,U(X),U(Y))<\theta H(f(Y)\mid U(Y)),
\]
append it to \(U\). Any such chain terminates after at most \(|A|-1\) steps. By both entropy chain rules,
\[
 H(U(X),U(Y)\mid Z)\le\theta H(U(Y))\le\theta N.
 \tag{1}
\]
At the terminal partition, for every cell \(C\) and every deterministic function \(g\) on that cell, we have
\[
 H(g(Y)\mid Z,U(X),Y\in C)
 \ge \tfrac{\theta}{2} H(g(Y)\mid Y\in C).
 \tag{2}
\]
To see this, set \(f=g\) on \(C\) and constant outside \(C\). In the test for an additional label the right side is \(\theta\Pr(Y\in C)H(g(Y)\mid Y\in C)\). The left side is at most twice the corresponding conditional entropy of \(f(Y)\), by subadditivity and symmetry of the two operands. That entropy is the conditional entropy on \(C\), multiplied by \(\Pr(Y\in C)\). Since the label cannot be appended if nonconstant on \(C\), this proves (2); constant labels cost zero on both sides.

Suppose now that both \(|AA|\) and \(\min(|A+A|,|A-A|)\) are at most \(2^{(2-\delta)N}\). Choose \(\theta=\delta/2\). Equation (1) gives \(H(Y\mid Z,U(X),U(Y))\ge\delta N/2\). In particular \(\mathbb E\log |A_{U(Y)}|\ge\delta N/2\), so a fraction at least \(\delta/4\) of the vertices is in cells of size at least \(n^{\delta/4}\) (bound the other cells' log sizes by \(\delta N/4\), and all log sizes by \(N\)).

For every cell \(C\), every prime \(p\), use \(g(y)=v_p(y)\) in (2). The same [valuation inverse weights](few-prime-factors.md#6-quantitative-sharpening-using-average-prime-support) apply uniformly for each fixed \(y\in C\): in the law conditional on \(Y\in C\), the first factor is still uniform on the full \(A\). Conditioning further on \(U(X)\) only reduces the entropy. Thus
\[
 H(v_p(Y)\mid Y\in C)
 \le (4/\delta)[\log_2(2+N)+O(1/\delta)].
 \tag{3}
\]
This bound holds individually for every cell, not merely on average over a chosen partition, and the sumset hypothesis is on the original \(A\), not the cell. Consequently each cell of size at least \(n^{\delta/4}\) has multiplicative difference rank \(\gg_\delta N/\log(2+N)\). Indeed choose that many pivot prime coordinates to inject the span of its relative valuation vectors; their entropy sum bounds \(\log |C|\).

More generally (2) applies to any function of any subset of valuations. Its conditional entropy on a cell cannot exceed \(2/\theta\) times the expected cost of encoding it from the independent full-product observation with the first operand's cell also revealed. This formulation identifies what stronger codes would buy: e.g. a uniformly efficient code for a determining set of projections would contradict the surviving conditional entropy. It does not show that such a code exists.

## A pointwise statement that cannot replace weighted control

It is false that a small full sumset alone confines **every** product fiber to a subpolynomial number of small valuation balls. Fix \(0<\delta<1\), let \(m\to\infty\), take \(r=\lfloor(1-\delta)\log_2 m/2\rfloor\) primes larger than \(m\), and let \(A=[1,m]\cup C\), with \(C\) their full squarefree divisor cube. Then \(n=|A|\sim m\) and
\[
 |A+A|\le 2m+m\,2^r+4^r \le n^{2-\delta}
\]
for all sufficiently large \(m\). Yet the product of those primes has \(2^r\) ordered factorizations within the cube. Its valuation fiber is a binary cube (the selected prime valuations are exactly 0 or 1), and any partition into sets of diameter at most \(r/10\) requires \(2^{(1-h_2(1/10))r-o(r)}\) classes, since each class sits inside a Hamming ball of the same radius. This is an exceptional fiber; it does not contradict a statement averaged over ordered pairs. Combined with the [surviving spread theorem](hamming-spread-product-fibers.md), it indicates that the open step has to use the simultaneous hypotheses or control how much pair mass such fibers carry, not simply rule out the existence of a single spread fiber under small addition.


## Every large surviving cell has a mixing product-switch walk

Fix a cell \(C\). Choose \(Y\) uniform on \(C\) and \(X\) uniform on \(A\), independently. Observe \(O=(XY,U(X))\), then let \(Y'\) be an independent posterior sample of \(Y\) given \(O\). This defines a reversible Markov chain on \(C\) with uniform stationary law: the joint law of \(Y,Y'\) is a mixture of iid pairs. Its operator is positive semidefinite because the quadratic form corresponding to a test function \(g\) is \(\mathbb E[(\mathbb E[g(Y)\mid O])^2]\).

For \(B\subseteq C\) of relative size \(b\le1/2\), let \(d=\Pr[\mathbf1_B(Y)\ne\mathbf1_B(Y')]\le1/2\). The binary error bit and the conditional independence of \(Y,Y'\) give
\[
 h_2(d)\ge H(\mathbf1_B(Y)\mid O)\ge (\theta/2)h_2(b).
\]
For \(0<v<1\) and \(b\le1/2\),
\[
 h_2(vb)\le v b\bigl[\log_2(1/b)+\log_2(1/v)+\log_2 e\bigr]
 \le v(1+\log_2(1/v)+\log_2 e)\,h_2(b).
\]
Choose \(v=c\theta^2\) with absolute sufficiently small \(c\); then \(d\ge c\theta^2b\). Reversibility gives \(\Pr(Y'\notin B\mid Y\in B)=d/(2b)\). Thus every terminal cell's walk has conductance \(\gg\theta^2\) and, by the usual conductance bound for a finite reversible chain, spectral gap \(\gg\theta^4\) if the cell is nontrivial. The product competition is therefore not locked in nearly isolated subsets of these cells.

There is also a bound at **every** element. Let \(r_{D,E}(q)\) count ordered product representations from sets \(D,E\), and let \(A_{U(X)}\) be the actual first-operand cell. Given \(O\), the posterior probability of \(Y\in B\) is \(r_{A_{U(X)},B}(Z)/r_{A_{U(X)},C}(Z)\). With \(b=|B|/|C|>0\), the complement term in its binary entropy is at most \(b\log_2 e\) on average, by \(-(1-s)\log_2(1-s)\le s\log_2 e\). The other term is \(b\) times the expected negative logarithm of that posterior probability conditional on \(Y\in B\). Equation (2) consequently gives
\[
 \mathbb E_{X\in A,\,Y\in B}
 \log_2\frac{r_{A_{U(X)},C}(XY)}{r_{A_{U(X)},B}(XY)}
 \ \ge\ (\theta/2)\log_2(|C|/|B|)-\log_2 e .
\]
In particular for \(B=\{y\}\) the denominator is one, so each \(y\in C\) sees at least \(|C|^{\theta/2}/e\) competitors in geometric mean over \(X\), with both cell labels held fixed. This is stronger than just knowing that the original average multiplicative energy was large.
