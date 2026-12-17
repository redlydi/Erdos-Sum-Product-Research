# Dot-2: physical Slopes laws from Fourier-positive row envelopes

**PROVEN.** A positive-definite envelope cancels arbitrary intercept phases with no square-root loss from a physical pair map. A quantitative negative-spectrum version accepts certain nonpositive rows. Independent audits checked both transports and the distinction between iid-difference and general positive-definite envelopes. No envelope with the needed budget is known for arbitrary rational rows.

Fix \(M\) actual rows with uniform slope weight \(\pi_r=1/M\). Suppose a list of \(k\) projective-place valuation tests separates their slopes, in the sense of the [conditional-list model](dot2-intercept-syndrome-transport.md) without any intercept cost: in each coordinate change the valuation of the ratio of transformed secant legs distinguishes the slope in combination with the other tests. For row \(r\) choose a rational anchor \(a_r\) and a nonnegative probability \(\sigma_r\) on rational displacements with nonnegative real characteristic everywhere, and write \(X_r\) for the actual first coordinates. Assume
\[
  \alpha_r=\sigma_r(X_r-a_r)\ge\alpha>0,\quad
  \sigma_r(0)\le\theta.
\]
Use the **one actual iid law** choosing the uniform row and then \(\sigma_r\) conditioned on \(a_r+d\in X_r\). Its true label has the form \((a_r+d,t_r+r(a_r+d),r)\). Then
\[
 E_m(\mu)^{1/(2m)}\le
 \alpha^{-1}\big[B_m^{O(k)}M^{-1/2}+\theta E_m(\pi)^{1/(2m)}\big],
 \qquad B_m=\binom{2m}{2},
\]
where \(E_m(\pi)\) is energy on the multiplicative slope group. In particular with subpolynomial \(\alpha^{-1}\), bounded or sublogarithmic \(k\), \(M\ge N^{2\rho+\varepsilon}\) and \(\theta\ll N^{-\rho-\varepsilon}\), this achieves the correct threshold at every fixed moment.

To prove this, use the unconditioned translated model law as a coefficientwise envelope of \(\alpha\mu\). Expand its \(2m\)-energy first in the slope characters; only genuinely slope-balanced row words remain. Every within-row Fourier factor is then a phase from \((a_r,t_r+r a_r)\) times the nonnegative \(\widehat\sigma_r(\xi+r\eta)\). By triangle over the words and integration, dropping those phases only increases the energy. The dephased law is the same row weights on centered model labels \((d,rd,r)\). For \(d\ne0\) the two-leg repeated-minimum shell estimate at each local projective coordinate splits slopes, at squared-norm cost \(B_m^{O(k)}\). At the leaves the whole mass per row is at most \(1/M\), so the squared norm is at most \(B_m^{O(k)}/M\), without needing to identify within-row points. The atom \(d=0\) has norm at most \(\theta E_m(\pi)^{1/(2m)}\) by nonnegative coefficient domination on the slope group. Triangle adds these two norm terms. All auxiliary dephasing is in an energy bound; the sampling law remains on actual points in the original rows.

## A weaker sufficient condition: small negative-spectrum defect on the actual rows

Choose any actual within-row law with \(\mu_r(a_r)=0\), and set \(\psi_r(t)=\operatorname{Re}(e^{-i a_rt}\widehat\mu_r(t))\), \(g_r=(-\psi_r)_+\). Write \(\eta_m=\max_r\|g_r\|_{L^m}\) with normalized Haar measure of a common rational additive period. Then
\[
 E_m(\mu_{\rm true})^{1/(2m)}
 \le C_m B_m^{O(k)} M^{-1/2}
       +4\eta_m E_m(\pi)^{1/(2m)} .
\]
First dominate the actual law by twice its retranslated symmetric law. For the latter the balanced-row expansion is majorized by using \(|\psi_r|=\psi_r+2g_r\) and applying triangle to the two global Fourier polynomials. The \(\psi\)-law in the centered model is controlled by the shells. For the nonnegative \(g\) term, a \(2m\)-row word with no slope occurring more than \(m\) times can be matched into \(m\) pairs of distinct slopes (order the slots by slope and match the first and second halves). Two distinct rational linear arguments \(\xi+r\eta,\xi+r'\eta\), in common integral torus coordinates, have independent Haar images; Hölder across the \(m\) pairs bounds the integral by \(\prod_i\|g_{r_i}\|_m\). The exceptional row words have total probability \(O_m(M^{-m})\) and \(g_r\le1\). This yields the stated estimate. In particular all-law failure in the favorable profile regime forces a genuinely large negative-spectrum defect for every choice of such actual laws and anchors, unless the slope marginal already supplies the gain. No proof forces either alternative to yield a uniform estimate on arbitrary inputs.

## Difference envelopes versus general Fourier-positive measures

An iid-difference envelope is automatic from a real dense difference rectangle \(B-C+a\) hitting a row at density \(\delta\): for \(\nu=(U_B+U_C)/2\), the law \(\sigma=\nu*\tilde\nu\) has \(\alpha\ge\delta/4,\ \theta\le1/\min(|B|,|C|)\). This includes many product digit sets even when their own \(L E_2\) is small. But a Sidon row \(X\) imposes a uniform obstruction to **all** such iid differences: for every \(\nu,a\), \(\Pr(B-C\in X-a)\le4\sqrt{\sum\nu^2}\). The graph \(b-c\in X-a\) is rectangle-free by uniqueness of the nonzero ordered differences in \(X\). On two uniform prefixes of sizes \(n_1,n_2\) the bipartite rectangle-free bound gives density at most \(1/\sqrt{\max(n_1,n_2)}+1/\min(n_1,n_2)\). Decompose decreasing atom masses \(p_i\) into a mixture of uniform prefixes with weights \(j(p_j-p_{j+1})\). For two independent prefixes, the expectation of the inverse minimum is \(\le2p_1\le2\sqrt\theta\); the chance both prefix lengths are \(\le K\) is \(\le\min(1,K\theta)\) by Cauchy–Schwarz. Integrating gives expected inverse square root of the maximum at most \(2\sqrt\theta\). Thus the obstruction applies even with optimized anchor/positive iid source. It is not a lower bound for arbitrary Fourier-positive measures.

For a concrete strict separation, take \(L\) independent samples from \(U-U'\), with \(U,U'\) uniform integers in \([L^6]\). With positive probability they are distinct Sidon points not including 0, and their empirical cosine transform is uniformly within \(\eta=O(\sqrt{\log L/L})\) of the nonnegative expected transform \(|\widehat U|^2\). The first assertion is the union bound on all nontrivial four-point equalities, conditioning on a variable with nonzero coefficient; the second is Hoeffding on a net of size polynomial in \(L\) and the uniform Lipschitz bound at this height. Then \(\sigma=(\tfrac12(\mu+\tilde\mu)+\eta\delta_0)/(1+\eta)\) is a genuinely nonnegative Fourier-positive law, has atom \(O(\eta)\) at zero and captures a fixed fraction of this Sidon row. The individual raw row pair-sum support at moment \(m\) is only polynomial in \(L\) even for large fixed \(m\) (bounded heights), so this is not obtained by assuming tiny single-row high moments. This example separates the two envelope classes as certificate formats; it does not prove that a suitable Fourier-positive envelope exists on every raw row.

## A bounded-height obstruction to all positive-definite envelope laws

**PROVEN; independent audit.** Take a large odd prime \(q\), fixed \(d\), and the \(q^d\) vectors \(v(f)=(\text{coefficients of }f,\text{coefficients of }f^2)\) for polynomials \(f\) of degree \(<d\) over \(\mathbb F_q\). The dimension is \(D=3d-1\); choose digits in \(\{0,\ldots,q-1\}\) and encode the vectors as an integer row \(S\) using base \(B=100W,\ W=10Dq\). For **every** rational anchor \(a\) and every nonnegative probability \(\sigma\) with nonnegative characteristic function,
\[
 \sigma(S-a)\ll_d \sigma(0)\sqrt q+q^{-1/2}.
\]
The bounded-height row has raw additive energy \(\gg_{d,m}q^{-3d}\) for every law at each fixed \(m\), by the length of its integer sum interval. Thus it is not just a set with negligible raw higher moments.

Here are details of the positive Fourier test. Fix a finite anchor coefficient pair \(c=(A,C)\in\mathbb F_q^D\). At each evaluation point \(t\), the shifted target in \(\mathbb F_q^2\) is the parabola
\(S_t=\{(u-A(t),u^2-C(t)):u\in\mathbb F_q\}\).
Let \(P_t(w)=\sum_{s\in S_t}\cos(2\pi\langle w,s\rangle/q)\). The elementary quadratic Gauss-sum bound \(|P_t(w)|\le\sqrt q\) for \(w\ne0\) gives a nonnegative test density
\[
 1-P_t(w)/(2\sqrt q)+(\sqrt q/2)\,1_{w=0}.
\]
Normalize by its mean. Its coefficient at any nonzero \(s\) is proportional to \(-[1_{s\in S_t}+1_{-s\in S_t}]/(4\sqrt q)+1/(2q^{3/2})\); at a nonzero target it is \(\le-c/\sqrt q\), elsewhere \(\le O(q^{-3/2})\). Pull these positive-definite coefficient functions back by evaluation and average over \(t\), obtaining \(\Psi\) on the coefficient group, with \(\Psi(0)=1\). A nonzero pair of polynomials can vanish jointly at no more than \(2d-2\) evaluations. Thus for nonzero coefficient profiles the general positive part is \(O_d(q^{-1})\); for shifted targets \(v(f)-c\ne0\) the coefficients are \(\le-c'/\sqrt q\) for sufficiently large \(q\).

To cover *any* physical anchor, use integer frequencies \((v,z)\) with \(|v_j|\le W,\ |z|\le2\), and the homomorphism
\(\pi(v,z)=\sum_j v_j B^j+za\).
If there is a bounded alias relation \(\pi(v,z)=0\), \(z\ne0\), from differences of allowed frequencies, take \(c=-v/z\bmod q\); otherwise take \(c=0\). Every such relation gives the same \(c\): eliminate \(a\) from two relations, then signed radix uniqueness with digit bounds \(16W<B/2\) makes the two vectors proportional. For equal \(z\), equality of output frequencies forces equal digits. Consequently each fiber has at most five preimages, and all preimages share the profile \(v+zc\bmod q\). Multiply \(\Psi(v+zc)\) by the tensor product of triangular windows of width \(W\) in each \(v\)-coordinate and width 3 in \(z\), and push coefficients by \(\pi\). This is still a positive-definite test (product before pushforward, dual restriction after pushforward). Its coefficient at zero is between 1 and 5, so normalize by it. There are \(O_d(1)\) scalar frequencies in the window with zero finite-field profile, and at most one true target with that profile. Every other true frequency has the representation \((v(f),-1)\) of weight at least \(\tfrac23(1-Dq/W)>1/2\), and no other preimage can cancel its negative sign. Thus its test coefficient is \(\le-c_d/\sqrt q\), while all other nonexceptional coefficients are at most \(O_d(1/q)\). Pair the test with \(\sigma\); the pairing is nonnegative by Fourier positivity, and at each exceptional site \(\sigma(s)\le\sigma(0)\). This yields the asserted bound.

For \(M=q^2\) and \(N=q^{d/2}\) with \(d\) a fixed even integer, already \((M^{-1/2}+\theta)/\alpha\gg_d M^{-1/4}\) for *all* envelopes and anchors. Taking large fixed \(d\) can position \(M\) in the gap between \(N^{2\rho}\) and \(N^{4\rho}\). This limits a certificate, not AC. For example take genuine slopes \(2^i\), arbitrary row translations of \(S\) and arbitrary admissible intercepts. Retain every \(O_d(\log N)\)-th row: the 2-adic valuations of nonzero within-row \(y\)-differences lie in disjoint bands. Conditional on the fixed row word and all repeated-row variables, singleton rows inject into their \(y\)-sum by the unique least valuation. The elementary occupancy calculation gives a true energy bound \(O_m((M/\log N)^{-m})\) when the selected rows have \(q^d\ge\sqrt M\) actual points each. Thus the failure of every envelope of this specified form can coexist with a strong intercept-free physical law.

## Bounded mantissas and two different scale axes

A broader version of that direct law uses the **two** additive coordinates jointly. Select \(M\) actual rows of form
\[
 (x,y)=(a_i+2^{h_i}S_i,\ b_i+2^{j_i}c_iS_i),
\]
with \((h_i,j_i)\) distinct integer pairs, all nonzero \(c_i\) and elements of \(S_i\) of rational height at most \(N^C\), and choose \(|S_i|=\ell\ge\sqrt M\). There is no height limit on translations or integer scale exponents. Under the uniform law on actual rows and their selected points,
\[
 E_m\ll_{m,C}(\log N)^{4m} M^{-m}.
\]
The estimate uses only the true pair of additive sums. For a fixed signed row word, cluster the \(x\)-exponents by gaps at most \(W=C_{m,C}\log N\), separately for \(y\). Any two assignments with the same true sums give equal sums **within each cluster**: clear the bounded denominators of the differences; across a gap \(>W\) the previous integer cluster sum is smaller in magnitude than its required next power of 2 divisor, so is zero, inductively. Make the bipartite graph of the two cluster lists with the \(2m\) row-word slots as edges. Let \(T\) count distinct slots incident to a degree-one cluster. These slots are uniquely determined among all valid assignments, so conditional collision probability is at most \(\ell^{-T}\). To count row words satisfying fixed partitions, first record each offset from its cluster minimum in each coordinate, costing \(O_m(W^{4m})\). Each edge then constrains its two cluster-minimum variables to a binary relation with at most \(M\) entries, since the exponent pair identifies the row. Assign edge-cover weights 1 on leaf-incident slots and \(1/2\) on the rest; their sums at each vertex are at least 1. Shearer's entropy inequality bounds the number of such join assignments by \(M^{m+T/2}\). Divide by \(M^{2m}\) and use \(\ell\ge\sqrt M\). This is a separate positive theorem and does not assume any row envelope. The bound assumes bounded rational mantissas, not bounded total endpoints or spacing of every single scale.
