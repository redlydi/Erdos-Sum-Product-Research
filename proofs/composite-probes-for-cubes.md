# Composite congruence probes detect near-full unit residues of a multiplicative cube

**PROVEN.** A full binary cube with pairwise coprime generators cannot imitate the [all-moduli additive obstruction](all-moduli-residue-obstruction.md), even after extracting a near-full congruence class whose residue is a unit. The nonunit case and the extension to arbitrary simultaneous deficits are open.

Let \(A=\{\prod_{i=1}^r g_i^{\epsilon_i}:\epsilon_i\in\{0,1\}\}\) with pairwise coprime \(1<g_1<\cdots<g_r\). Let \(B=A\cap(b+M\mathbb Z)\) be of size \(2^{r-o(r)}\), possibly with \(M,b\) changing with \(r\), and assume \(\gcd(b,M)=1\). For uniform \(X\in A,\,Y\in B\) there is a composite modulus \(D\) with
\[
  \frac{H(X\bmod D\mid X\bmod M)}
       {1-\log_2\Pr(D\mid Y)}\longrightarrow\infty .
\]
Thus this class does not satisfy the all-moduli bound with any fixed coefficient.

## Transport the close words and remove the old modulus

Let \(U\) be the uniform independent bit vector of \(X\), and \(V\) the word of uniform \(Y\in B\). The KL divergence of \(V\) from uniform is \(k=r-\log|B|=o(r)\). Couple \(U_i\) maximally to \(V_i\) one bit at a time: given the joint past, \(U_i\) is fair, and \(V_i\) has its prescribed conditional law given its own past. This gives both required joint marginals. By Pinsker, the entropy chain rule and Cauchy–Schwarz, the expected number of differences is at most \(\sqrt{(\ln2)rk/2}=o(r)\).

The old residue \(X\bmod M\) is a deterministic function of the ternary difference word \(E=U-V\). Indeed any generator not a unit modulo \(M\) is absent from every \(V\), because \(b\) is a unit, so its contribution may appear only as an insertion. Other generators may be multiplied or divided by their unit residues. Starting from the fixed \(Y\bmod M=b\) therefore reproduces \(X\bmod M\) from the signed edits. If the mean fraction of edited coordinates is \(\rho=o(1)\), then \(H(E)\le r(h_2(\rho)+\rho)=o(r)\) by subadditivity and concavity. We have proved \(H(X\bmod M)=o(r)\) globally, not just in the extracted fiber \(B\).

## A composite top-block probe

Take the upper half of the generator order as a pool and pick \(m=o(r)\), \(m\to\infty\), large enough that \(H(X\bmod M)=o(m)\). There is an \(m\)-subset \(J\) of the upper pool for which the probability that \(Y\) contains all its bits is at least \(2^{-C m}\) for an absolute \(C\). Indeed under uniform full words, upper-pool weight below one third the pool size has probability \(e^{-\Omega(r)}\) by a binomial tail; conditioning onto \(B\) multiplies this by at most \(2^{o(r)}\). For a word of weight at least one third, a uniform \(m\)-subset is contained with probability \(\binom{w}{m}/\binom{\lceil r/2\rceil}{m}\ge c^m\) for an absolute \(c>0\). Average and choose \(J\). Put \(D=\prod_{j\in J}g_j\); then \(D\mid Y\) exactly on the chosen inclusion event.

For the full uniform \(X\), condition on **all upper-pool bits**. Let \(s\) be the number of unselected bits in \(J\), and let \(D'\) be the product of those \(s\) generators. After canceling the known upper-pool factors modulo \(D'\), which are units there, the residue distinguishes sufficiently close words of the lower block. Indeed lower words at Hamming distance at most \(s\) with equal residues would, upon canceling common factors, give two different products, each of at most \(s\) lower generators, both less than \(D'\). They cannot have equal residues modulo \(D'\). If the lower block size is \(r_0=\lfloor r/2\rfloor\), each residue fiber in it thus has cardinal at most \(2^{r_0}/\sum_{j\le\lfloor s/2\rfloor}\binom{r_0}{j}\) by Hamming-ball packing. The conditional residue entropy is at least the logarithm of that ball volume. Typically \(s\ge m/3\), since \(X\) is uniform on the full cube, so
\[
 H(X\bmod D)\gg m\log(r/m).
\]
Subtract \(H(X\bmod M)=o(m)\) to bound the new conditional information below. The chosen restriction costs only \(O(m)\) bits, proving the result.

For intuition at \(M=1\) even the largest single generator suffices to obtain a diverging ratio. Half the words are zero modulo \(g_r\); the others consist of independent products of \(r-1\) distinct units. Remove at most one member of each distinct inverse pair; the remaining subproduct residue fibers have Hamming distance at least three, since two single generator residues are never equal or mutual inverses. Sphere packing gives largest atom at most \(1/(1+\lfloor (r-1)/2\rfloor)\); taking independent products with the removed block cannot increase it. Thus the residue entropy already is at least \(\tfrac12\log r-O(1)\) with a one-bit restriction cost.

The transport argument fails in a nonunit class: dividing out inserted or removed nonunits may reveal information that was not present in \(Y\bmod M\). This is a genuine distinction, not a removable cancellation in the proof.


For a sharp example of the nonunit caveat to entropy transport, take \(g_r>\prod_{j<r}g_j\), \(M=g_r\), and \(B\) the zero class. It has density \(1/2\), but in the other half every subset product is distinct and below \(M\), so \(H(X\bmod M)=1+(r-1)/2\). This only refutes extension of the *transport estimate* to nonunit \(b\); it does not prove that no other modulus can break that class.
