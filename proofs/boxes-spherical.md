# Spherical codes improve the binary cube estimate

**PROVEN.** Uniformly for pairwise coprime integers \(g_1,\ldots,g_r>1\), let \(A\) be their binary multiplicative cube and \(n=2^r\). For all sufficiently large \(r\),
\[
 \min(|A+A|,|A-A|)\ge n^{1.97416}.
\]
This improves [the previous \(1.97272\) on this branch](boxes-strong.md). No priority claim. The proof uses a classical spherical-code bound of [Kabatiansky–Levenshtein](https://www.mathnet.ru/eng/ppi1518); a version sufficient here is derived below. This does not give exponent \(2-o(1)\) on arbitrary cubes.

## Representation vectors

Fix either sign. Set \(b=0.25452\) and choose a set \(J\) of \(\lfloor br\rfloor\) coordinates which appear in both summands. Divide both by their common generator product \(\prod_{i\in J}g_i\). On the remaining \(m=r-|J|\) coordinates the pairs \((x,y)\) are primitive. Write \(w_i=\log g_i/\sum_{j\notin J}\log g_j\). With independent choices, let a coordinate appear only in \(y\) with probability \(p=0.42975\), only in \(x\) with probability \(q=0.2598\), and neither with probability \(d=0.31045\). Let \(Y\) and \(X\) denote the total weights of these first and second types. Put
\[
 v=p^2+q^2,\qquad S=2pY+(2q-1)X-v,
 \qquad
 u_{i,1}=\sqrt{w_i}(\mathbf 1_{i\text{ only in }y}-p),\quad
 u_{i,2}=\sqrt{w_i}(\mathbf 1_{i\text{ only in }x}-q).
\]
Then \(\ell=\|u\|^2=Y-S=v+(1-2p)Y+(1-2q)X\ge v>0\). For two distinct primitive pairs representing the same signed value, the product of generators shared by the first members or by the second members divides the nonzero difference \(x-x'\), and the two types are disjoint. Since \(|x-x'|<\max(x,x')\), their total weight is at most \(\max(X,X')\). Subtracting the centering terms yields
\[
 \langle u,u'\rangle\le -(S+S')/2+|X-X'|/2 .
\]

Take \(t=0.01745\). Direct rational arithmetic gives
\[
 \mathbb E(S+t\ell)
 =v-q+t\bigl(p-(v-q)\bigr)=0.000013189761375.
\]
Since these variables are bounded independently of the weights, at least a fixed positive fraction of the probability lies in \(S+t\ell\ge 0.000006\). Independently of the weights, atypical words below the entropy surprisal \(mH(p,q,d)-m^{2/3}\) have probability \(o(1)\) by Chebyshev. We may also discard words for which more than \(o(m)\) of the absent generators divide \(x\pm y\). Indeed the unweighted modular argument in [the primitive entropy identity](../conjectures/primitive.md) works with this ternary law: the exponents in the ratio have independent probabilities \(p,q,d\), all positive. For fixed order parameters only boundedly many indices are bad, and on the rest the congruence probability is uniformly at most \(1/D_0+C/\sqrt{m_0}\). This gives an expected \(o(m)\) accidental count uniformly in the generators, and Markov yields a uniform \(o(m)\) cutoff excluding only \(o(1)\) probability. These exclusions leave \(2^{mH(p,q,d)-o(m)}\) words per \(J\).

For a fixed signed value and \(J\), bin \(X\) and \(\ell\) into intervals of width \(10^{-6}\), a bounded number of bins. For distinct pairs in a bin, the last inner-product estimate gives
\[
 \langle u,u'\rangle\le
 t(\ell+\ell')/2-0.000006+|X-X'|/2
 \le t\sqrt{\ell\ell'} .
\]
The last step uses \((\ell+\ell')/2-\sqrt{\ell\ell'}\le|\ell-\ell'|/2\). Thus the unit vectors form a spherical code in \(\mathbb R^{2m}\) with distinct inner products at most \(t\).

For a fixed **original** signed value, every selected \(J\) is contained in the set of its generator divisors. No mixed coordinate can divide the signed value, and an absent coordinate divides it exactly when it divides the reduced \(x\pm y\), since it is coprime to the product on \(J\). Consequently the divisor set differs from each selected \(J\) by at most \(o(r)\) accidental positions, so there are at most \(\sum_{j\le o(r)}\binom rj=2^{o(r)}\) possible \(J\). This argument also applies if the value is zero; such a value has no selected typical primitive word for large \(m\).

## The spherical code bound used here

For \(D=2m\), let \(Q_j\) be the orthonormal polynomials with positive leading coefficients for the sphere's dot product measure, of density proportional to \((1-z^2)^{(D-3)/2}\) on \([-1,1]\). The kernel \(Q_j(\langle x,y\rangle)\) is positive semidefinite and \(Q_j(1)^2\) is the dimension of sphere polynomials of degree at most \(j\) orthogonal to lower degrees. To see this, the reproducing kernel of that space is rotation invariant and hence polynomial in \(\langle x,y\rangle\) (average a polynomial over the rotations fixing \(x\)). Its orthogonality and its constant diagonal equal to the dimension identify it as \(Q_j(1)Q_j(\langle x,y\rangle)\), with \(Q_j(1)>0\). Its squared \(L^2\) norm for fixed \(x\) equals its diagonal, establishing the dimension formula.

The standard Gegenbauer recurrence is \(zQ_j=a_j Q_{j+1}+a_{j-1}Q_{j-1}\), with
\[
 a_j^2=\frac{(j+1)(j+D-2)}{(2j+D)(2j+D-2)} .
\]
Truncate multiplication by \(z\) to degrees \(0,\ldots,h\), where \(h=\lceil km\rceil\) and \(k=0.0001523\). Testing the top eigenvalue \(\lambda\) on the normalized all-ones vector on its last \(\lfloor\sqrt m\rfloor\) coordinates shows
\[
 \liminf_{m\to\infty}\lambda\ge\frac{\sqrt{k(k+2)}}{k+1}>t.
\]
The strict inequality is equivalent to \((1+k)^2(1-t^2)>1\). Take a nonnegative unit eigenvector (replace a maximizing vector by its absolute values). The corresponding polynomial \(f=\sum_{j=0}^h c_jQ_j\) is a positive semidefinite kernel and satisfies \((z-t)f=(\lambda-t)f+a_hc_h Q_{h+1}\). Thus the kernel \(F=(z-t)f^2\) satisfies \(F-(\lambda-t)\) positive semidefinite: the extra term is a Schur product and \(f^2-1\) is positive semidefinite because the positive semidefinite kernel \(f^2\) has spherical row mean \(\int f^2=1\). Subtracting the constant kernel is the same as centering its feature vectors around their mean.

For a code with \(M\) points the off-diagonal entries of \(F\) are nonpositive. Evaluate the positivity on the all-ones vector to get \((\lambda-t)M\le F(1)\). Also \(F(1)=(1-t)f(1)^2\le\sum_{j=0}^h Q_j(1)^2\le\binom{D+h}{h}\) by Cauchy–Schwarz and the dimension of ordinary polynomials. Since \(\lambda-t\) stays bounded away from zero, Stirling gives
\[
 \log_2 M\le m(R+o(1)),\quad
 R=(2+k)\log_2(2+k)-2-k\log_2 k.
\]

## Count the values

There are \(\binom r{\lfloor br\rfloor}=2^{rh_2(b)-o(r)}\) choices of \(J\). Each has the number of selected words above, and each original signed value has at most \(2^{mR+o(r)}\) selected words across all choices, including the bins. Thus
\[
 |A\pm A|\ge
 2^{r[h_2(b)+(1-b)(H(p,q,d)-R)]-o(r)}.
\]
The bracket is greater than \(1.97416\); see [exact-arithmetic certificate](../experiments/cube-code-certificate.py). All errors are uniform in the generator sizes. This route pays a small spherical-code loss instead of insisting on a positive unrelaxed representation score.
