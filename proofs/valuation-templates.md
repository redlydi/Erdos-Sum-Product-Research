# Low-rank valuation templates with arbitrary coordinate errors

**PROVEN.** This is a separate extension of the entropy method to unions of unrelated affine valuation flats with arbitrarily large corruptions, with no bound on perturbation heights and no generic position assumption on pivots. It applies to positive rationals. Not peer-reviewed or Lean-verified.

Let \(A\subset\mathbb Q_{>0}\), \(n=|A|\ge2\), \(N=\log_2 n\), and regard the prime valuations \(v(a)\) as vectors in the finite real coordinate space of primes occurring in \(A\). Suppose every \(v(a)\) agrees, outside at most \(k\) coordinates, with some point in one of \(M\) real affine flats of dimension at most \(r\). Under \(\min(|A+A|,|A-A|)\le n^{2-\delta}\), we prove
\[
 \log_2|AA|\ \ge\ 2N-2\log_2 M-O(r\log_2(2+k))
                    -(2r+k)\bigl(\log_2 N+O(1/\delta)\bigr).
 \tag{1}
\]
In particular \(\log M=o(\log n)\) and \(r+k=o(\log n/\log\log n)\) suffice for the conjectured exponent \(2-o(1)\). Unlike an exact rank assumption, the flats need not contain the observed valuation vectors at all; arbitrary coordinate exceptions, including arbitrary signs and magnitudes, are permitted.

## 1. Recover a template from few uncorrupted coordinates

Fix one flat, parametrize it by \(t\in\mathbb R^d\), \(d\le r\), and write its coordinate functions \(c_p+\ell_p(t)\). Greedily choose \(k+1\) successive disjoint sets \(P_0,\ldots,P_k\), each a basis of the span of the row forms remaining after removal of all previous sets. An empty set is allowed if the remaining span is zero. Put \(J=\bigcup_i P_i\); then \(|J|\le(k+1)r\).

For each observed vector choose a witnessing flat point and an error set of at most \(k\) coordinates. One \(P_i\) is disjoint from the error set. Its row forms span every row outside \(J\), by their definition as a basis of the remaining rows. Thus the clean row forms inside \(J\) span **all** the clean row forms. Choose a basis \(I(a)\) among them, of size at most \(r\). Given the flat label, \(I(a)\), and observed valuations at those pivots, take a fixed canonical completion inside the flat, for instance the minimum Euclidean norm point in the consistent affine slice. Every such completion agrees with the witnessing point on all the clean rows: their linear forms lie in the pivot span, and each has a fixed affine constant. Consequently its baseline \(b(a)\) differs from the original observations at no more than \(k\) coordinates. All choices of labels and pivots can be made deterministically since \(A\) is finite. The number of pivot labels per flat is at most \(\sum_{j=0}^r\binom{(k+1)r}{j}\le 2^{O(r\log(2+k))}\).

## 2. Encode a factor of the product

For independent uniform \(X,Y\) on \(A\) and \(Z=XY\), begin by revealing both flat and pivot labels, at cost at most \(2\log_2 M+O(r\log(2+k))\) entropy bits. Reveal the actual pivot valuations of each **own factor**. The fixed-factor [inverse weight bound](few-prime-factors.md#6-quantitative-sharpening-using-average-prime-support), using denominator translation as in [the innovation theorem](valuation-innovations.md), costs at most \(B_\delta=\log_2 N+O(1/\delta)\) in expected cross-entropy for each query. Indeed for the queries of \(X\) first average over \(Y\) for each fixed \(X\), and vice versa. A factor's pivot indices were chosen from that factor alone, so there is no product-dependent selection. After this step both baselines are known, with total pivot cost at most \(2r B_\delta\).

For each prime \(p\), put \(\eta_p=\Pr(v_p(Y)\ne b_p(Y))\). The conditional error flag for \(Y\) costs \(O(\eta_p)\) bits on average: when \(v_p(Z)\ne b_p(X)+b_p(Y)\) at least one factor deviated (probability \(\le2\eta_p\)); otherwise a deviation of \(Y\) forces both to have deviated (probability \(\le\eta_p^2\) by independence). Use the same binary entropy bound as in the innovation proof. On a deviation reveal the real input valuation of \(Y\) using (2) of that proof, i.e. cost at most \(\eta_p B_\delta\) averaged first over \(X\) for each fixed \(Y\). The flag and this observation recover each valuation of \(Y\); the baseline need not itself have integral coordinates. Since \(\sum_p\eta_p\le k\), this bounds \(H(Y\mid Z)\) by the losses on the right of (1). The product identity \(H(Z)=2N-H(Y\mid Z)\) finishes.

The same counting argument yields a more general statement whenever labels and pivot observations of each separate input determine a baseline with small mean Hamming error. In that case \(k\) in the encoding cost can be replaced by the mean error count, and the label cost by twice the label entropy; the first section is one way of producing such labels from affine flats.

## Separation example

Let \(n=m^2\), choose a squarefree integer \(D\) with very many prime factors, and distinct primes \(p_1,\ldots,p_m\) outside \(D\) with \(\log p_i>\log n\log\log n\). Put \(A=\{D^j p_i:1\le i,j\le m\}\). The template \(jv(D)\) uses one rank-one flat and differs from each observed vector in one coordinate. The mean support is \(1+\omega(D)\), while the error from any fixed center on the primes of \(D\) alone is at least \(\omega(D)(1-1/m)\). The full rank is at least \(m\) by projection to the private primes. Moreover at heights \(L<\min_i\log p_i\) the perturbation in a one-flat rank/height model has zero \(p_i\)-valuations. Thus a rank-\(s\) such model can occupy at most \(s+1\) rows: the projections of occupied rows are distinct coordinate unit vectors, which are affinely independent. Here \(|AA|=\binom{m+1}{2}(2m-1)=\Theta(n^{3/2})\). The example separates this template hypothesis from global low-rank and small-support hypotheses, not from every other theorem in the branch.
