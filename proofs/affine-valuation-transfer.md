# Small signed sumsets force growth under adaptive affine dilations

**PROVEN.** A transfer of the [valuation inverse theorem](few-prime-factors.md) to affine images. This is not a proof of the unrestricted sum–product conjecture. No claim of priority or formal verification.

Let \(A\subset\mathbb Q_{>0}\), \(n=|A|\ge2\), and let \(B\) be a finite index set of \(M\ge1\) affine maps \(x\mapsto a_bx+c_b\) with \(a_b\in\mathbb Q^\times,c_b\in\mathbb Q\). Repeated maps are allowed. Put \(W=\bigcup_{b\in B}(a_bA+c_b)\), \(N=\log_2 n\), \(T=\log_2(nM)\). Suppose that one of \(|A+A|,|A-A|\) is at most \(n^{2-\delta}\), \(0<\delta<1\). Let \(Y\) be uniform on \(B\), and let a finite [valuation decision tree](adaptive-valuation-queries.md) query valuations (or functions of valuations) of \(a_Y\). Write \(L\) for the terminal node, \(h_u\) for the entropy of the answer given a visit to node \(u\). Then
\[
 \log_2|W|\ge T-H(Y\mid L)-\mathbb E_Y\sum_{u\text{ visited}}\min(h_u,B_\delta),
 \qquad
 B_\delta=\log_2 T+O(1/\delta)+O\big((1+\log_2 M)2^{-\delta N/12}\big).
 \tag{1}
\]
In particular when \(M\le n^K\) and \(\delta>0\) are fixed, \(H(Y\mid L)=o(\log n)\) and expected \(o(\log n/\log\log n)\) queries give a union of size \(nM\cdot n^{-o(1)}\).

For example let \(a_b=q^{i_b}\) with distinct integer \(i_b\) and fixed rational \(q\notin\{0,\pm1\}\), and allow arbitrary rational translations \(c_b\). For any prime with \(v_p(q)\ne0\), one query identifies \(Y\). Thus for \(M\le n^K\),
\[
 \left|\bigcup_b(q^{i_b}A+c_b)\right|\ \gg_{\delta,K}\ nM/\log_2 n .
\]
This need not be a progression of exponents or a family of homothetic sets about a common point.

## Proof

Let \(X\) be uniform on \(A\), independent of \(Y\), \(Z=a_Y X+c_Y\). First use a common scaling of input and a separate common scaling of output so that input points, slopes and intercepts are integers. The scaled slope valuations differ from the original ones by a known constant at each prime, so each tree query can be translated back. Since slopes are nonzero, \(H(Z)=T-H(Y\mid Z)\). Every output point has probability at least \(2^{-T}\), so its total digit surprise is at most \(T\).

Fix a prime \(p\). Keep the input digit entropies \(e_j(X)\) after scaling. As in the weighted inverse theorem, for \(2^{-\delta N/12}\le\gamma\le1\) the positions \(S=\{j:e_j(X)\ge\gamma\tau_\delta\}\), \(\tau_\delta=2^{-C/\delta}\), carry at least \(\delta N/3\) selected surprise along \(X\) except with probability less than \(\gamma\). This conclusion concerns only the input and the small signed sumset; choose the same absolute \(C\) as in the inverse proof.

For each fixed \(b\), put \(t=v_p(a_b)\ge0\) after scaling. The first \(t\) output digits of \(Z_b=a_bX+c_b\) are fixed. The remaining digit string is that of a \(p\)-unit multiple of \(X\) plus the fixed integer obtained by removing the first \(t\) digits of \(c_b\). This is a compatible bijection on each \(p\)-power residue space, even with negative input or intercept interpreted via residues. Consequently the selected next-digit surprise for the conditional law \(Z_b\) on positions \(S+t\) equals the original selected surprise along \(X\). The likelihood-product argument between \(Z_b\) and \(Z\) applies with the same bound: on these fixed positions, each ratio of unconditional to conditional next-digit probabilities has conditional mean at most 1 under \(Z_b\). Outside probability \(\gamma+2^{-\delta N/12}\) the unconditional surprise over \(S+t\) is at least \(\delta N/4\).

Writing \(s_j(z)\) for unconditional digit surprise, define
\[
 w_p(z,t)=\frac{\sum_j e_j(X)s_{j+t}(z)}{2NT}
            +\frac{\mathbf 1_{t\in\{v_p(a_b):b\in B\}}}{2M}.
\]
It sums to at most 1 over \(t\ge0\): the surprise sums to at most \(T\) and the input entropy to \(N\). At the true \(t\) it is at least \(1/(2M)\), and outside the exceptional event just bounded it is at least \(\gamma\tau_\delta\delta/(8T)\). Integrate the lower-tail estimate with \(\gamma=2^{-u}\), \(0\le u\le\delta N/12\), then use the floor for the remaining tail, to get
\(\mathbb E_X[-\log w_p(a_bX+c_b,v_p(a_b))]\le B_\delta\), uniformly for each \(b,p\). This argument does not require the slopes to divide output values.

Push \(w_p\) forward by the node's answer map. Conditional cross-entropy bounds the entropy of that answer given \(Z\) and a visit. Since visits are fixed for each \(b\) before averaging over \(X\), the bound is at most \(B_\delta\) at each node. It is also at most \(h_u\) by dropping the output conditioning. The transcript chain rule and the residual entropy \(H(Y\mid L)\) now give (1).
