# Can one reach exponent two on binary cubes?

## CONJECTURED — an average bound on disjoint supports

Let $g_1,\ldots,g_m>1$ be pairwise coprime integers. In their binary multiplicative cube let $R(s)$ count ordered pairs $x+y=s$ with $\gcd(x,y)=1$. There are exactly $3^m$ such pairs in total. The proposed estimate, uniformly in the generators, is

$$
 \sum_s R(s)^2\le 3^m\,2^{o(m)}. \tag{C}
$$

The single-pair multiplicity matters only in a size-biased average. A weaker sufficient conjecture is
$$
 \mathcal L(g_1,\ldots,g_m)=3^{-m}\sum_{s:R(s)>0}R(s)\log_2 R(s)=o(m).
$$
Indeed Jensen bounds this by $\log_2(3^{-m}\sum_s R(s)^2)$. These statements have not been proved.

## PROVEN — entropy identity and CONDITIONAL implication

In a full cube on $r$ generators, choose $X,Y$ uniformly and independently. Put $S=X+Y$ and $J=\{i:g_i\mid X,\ g_i\mid Y\}$. With entropy measured in bits, one has

$$
 2r-H(S)=
 \mathbb E_J\mathcal L((g_i)_{i\notin J})+o(r).
 \tag{1}
$$

The error is nonnegative and uniform. In particular either conjecture above would imply $|A+A|\ge 2^{2r-o(r)}=|A|^{2-o(1)}$ on these cubes.

**Proof.** The set $J$ is nearly determined in entropy by $S$. To check this use the [modular estimate](../proofs/boxes-strong.md) with all digit probabilities $1/4$. We need an unweighted count here. In the increasing order of generators, at most $m_0+1$ of the first $m_0+1$ indices are bad for the order test with fixed $D_0,m_0$. Every other bad generator is at least $g_{m_0+1}$ and their product divides
$\prod_{j\le m_0+1}(g_j^{D_0!}-1)<g_{m_0+1}^{(m_0+1)D_0!}$.
Thus the number of bad indices is bounded in terms of these two parameters alone. For each good index the conditional probability of an accidental division given type 00 is at most $1/D_0+C/\sqrt{m_0}$. First letting $r$ tend to infinity and then increasing both parameters proves
$$
 \mathbb E|E|=o(r),\qquad E=\{i:g_i\mid S\}\setminus J .
$$
Mixed digits cannot cause divisibility. Since $J$ is determined by $S,E$, subadditivity and concavity of binary entropy $h_2$ give
$$
 0\le H(J\mid S)\le H(E)\le r h_2(\mathbb E|E|/r)=o(r).
$$
Given $J$, divide both summands by $\prod_{i\in J}g_i$. The remaining independent coordinates are uniform on the three digits 00, 01, 10. Given also $S$, the compatible ordered pairs are equiprobable. Thus $H(X,Y\mid S,J)$ equals the expected logarithm of their count, precisely the expectation on the right of (1). The chain rule and the fact that $J,S$ are functions of $X,Y$ give (1) with error $H(J\mid S)$. A uniform $o(m)$ bound passes to the expectation by splitting at a fixed large $m$ and using $\mathcal L\le m\log_2 3$ on bounded sizes. Finally $H(S)\le\log_2|A+A|$.

## REFUTED — constant upper bound on the largest multiplicity

Even on disjoint supports the largest $R(s)$ is unbounded. For any $k$ choose $k$ distinct primes $p_i$ in $(T,2T)$ for sufficiently large $T$ by the prime number theorem. Take $s>4T$ divisible by every prime at most $T$, and modulo each $p_i$ avoid all $k$ residues $p_j\bmod p_i$. This is possible by the Chinese remainder theorem with $T>k$. The $2k$ numbers $p_i$ and $s-p_i$ are pairwise coprime. The mixed gcds are one by construction. A common prime in two complements would divide $0<|p_i-p_j|<T$ and hence $s$, contradicting coprimality with $p_i$. Using these numbers as generators gives $R(s)\ge2k$. This obstruction to a maximum bound does not disprove (C).

## Reproducible tests

Run `python3 experiments/disjoint.py` to regenerate [disjoint.json](../experiments/disjoint.json). It searches all 1708 pairwise coprime subsets of $\{2,\ldots,21\}$ of sizes 2 through 6, and tests three families up to rank 9. For the first nine primes, $3^9=19683$, the restricted energy is 72717, and the loss is 1.604405 bits. The sum 463 has 16 ordered primitive representations, all listed up to swapping. These finite computations establish neither asymptotic conjecture. The independent single-generator overlap estimate in [the cube proof](../proofs/boxes-strong.md) has negative margin at the uniform digit law. To improve it, the three remaining digit choices must be controlled jointly, or a different argument must be supplied.
