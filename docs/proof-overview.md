# Proof overview

The public result is [`SumProduct.erdos_szemeredi_positive_integers`](../SumProduct/ErdosSzemeredi.lean). It gives a constant $c_\varepsilon>0$ for each real $\varepsilon>0$, before the finite set of positive integers is chosen. This note describes the proof at the [verified baseline](https://github.com/redlydi/Erdos-Sum-Product-Research/commit/856869244f76ae1c922bcdc788384b4d623ff551); implementation links below point to that fixed revision.

## 1. The affine-collision statement

An address identifies an actual point in a configuration. For a law $\mu$ on a finite address set, draw two independent ordered $m$-tuples, each with law $\mu^{\otimes m}$. Given a value map $F$ on tuples, the collision probability is

$$
\mathcal E_m(\mu,F)
 = \sum_{u,v:\ F(u)=F(v)}
      \prod_{i=1}^{m}\mu(u_i)\mu(v_i).
$$

Repetitions are permitted. Distinct tuples with the same value are not deduplicated. Equivalently, the collision is the squared $\ell^2$ norm of the pushed-forward tuple law.

- **Slopes.** There are $N$ distinct positive rational slopes $r_i$, arbitrary rational intercepts $t_i$, and $N^2$ rational points on each line $y=r_i x+t_i$. The $x$-coordinates are distinct across all addresses, and so are the $y$-coordinates, separately. For a tuple of addresses $u$, the value is
  $$
  F_{\mathrm{sl}}(u)
    =\Big(\sum_j x_{u_j},\ \sum_j y_{u_j},\ \prod_j r_{\mathrm{row}(u_j)}\Big).
  $$
  The formulation does not assert the stronger statement allowing repeated coordinates across different rows.

- **Shifts.** There are $N$ distinct nonzero rational shifts $s_i$, with $bN^2$ ordered endpoint pairs in each row, satisfying $y_a=x_a+s_{\mathrm{row}(a)}$. All endpoints are positive and pairwise distinct, including across the two endpoint collections. There are $b\ge1$ indexed positive rational gauges, not required to be distinct; $g_L(a)$ and $g_R(a)$ denote the gauges assigned to the two endpoints of address $a$. The value is
  $$
  F_{\mathrm{sh}}(u)
    =\Big(\sum_j s_{\mathrm{row}(u_j)},\
            \prod_j \frac{x_{u_j}}{g_L(u_j)},\
            \prod_j \frac{y_{u_j}}{g_R(u_j)}\Big).
  $$

Write $\rho=1/300000$. The AC statement is that for every integer $B\ge1$ and every lower bound $m_0$, there are $m\ge\max(1,m_0)$ and $N_0\ge1$ such that, for every $N\ge N_0$, each Slopes layout, and each Shifts layout with $b\le N^B$, admits a law with collision probability strictly below $N^{-2\rho m}$ for its own value map. The same $m$ and $N_0$ work for both statements. The proof in fact treats every positive **fixed** $m$; $N_0$ may depend on $B$ and $m$, not on the layout. Slopes uses the uniform address law. Shifts finds a row whose uniform law, extended by zero to the full layout, suffices; it does not assert the bound for every row or every law. These quantifiers and strict inequalities are [checked literally in Lean](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/856869244f76ae1c922bcdc788384b4d623ff551/formal/native-ac/src/ACClosedNativeBoundary.lean).

## 2. Slopes: one finite spectrum and an opposing residue count

Assume the uniform collision bound fails at the fixed moment $m$. A large step in the sequence of convolution norms gives a normalized convolution state from the original law. The proof obtains a finite cyclic spectrum from this same state, along with genuine differences between two distinct addresses on each of many rows and common finite return sets for the slope multipliers and the two secant coordinates. The finite encoding preserves the needed equality tests on bounded-length tuples. This step starts from the joint collision of two sums and one product, not from either marginal collision.

The proof applies relative prime-valuation sampling and digit bounds to these labels. It clips the retained row set at $\lfloor N^{0.52}\rfloor$ before selecting any frequency. Cumulative block keys specify a nested partition. At a frequency with large absolute Fourier sum, the proof finds one stopped block and many genuine exact cells with large absolute sums, without requiring their phases to agree. On a given residue fiber, the finite moment lower bound produces many ordered tuples of actual secants with equal planar sums. The signed simultaneous-congruence bound controls those tuples after normalization by fixed references; the table supplies the relevant support, height and units. This bounds the residue fiber by $N^{0.1}$.

The ordered cell list has a triangular property: a cell’s residue map sends the coordinates of all later cells to zero in its quotient. For equal summed tuples, the decoder reads the cells in order and pays the residue-fiber bound at each step. The finite bank of candidate cells is counted before using the frequency, so the proof pays for all candidate lists in one union bound. Orthogonality of characters converts the squared Fourier products into actual ordered collision counts. The endgame uses at most $N^{0.012D}$ candidate lists and a uniform-frequency average bound of $N^{0.620D}$ for the product of squared magnitudes per list. The captured peaks give a pointwise lower bound of $N^{1.002D}$ for that product, and the density costs at most $N^J$. For fixed $J$ and fixed $D>10(J+1)$, the resulting inequality is
$$
N^{-4/300000}\ \le\ N^{J-0.370D},
$$
which fails for sufficiently large $N$. See the [Slopes closure](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/856869244f76ae1c922bcdc788384b4d623ff551/formal/native-ac/src/SlopesUniformNative.lean) and the [table contradiction](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/856869244f76ae1c922bcdc788384b4d623ff551/formal/native-ac/src/SlopesNativeTableContradiction.lean).

## 3. Shifts: arithmetic records of actual walks

The Shifts argument uses the assigned gauges and genuine walks in the row configurations. Their products give Laurent monomials constrained by nondegenerate equations. The use of a monomial record is not an identification of all walks with the same terminal quantity: the proof counts the admissible records and uses them to recover the actual walks required by the collision estimate. The arithmetic bound comes from `Erdos52.Record.monomial_count` with the common-prime-support covering result discharged. The resulting row estimate is uniform over the allowed $b$ for fixed $B$ and $m$. The [AC closure](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/856869244f76ae1c922bcdc788384b4d623ff551/formal/native-ac/src/ACClosedNative.lean) combines the two layout estimates at the same chosen moment and eventual size threshold.

## 4. From AC to the sum–product bound

Suppose both two-fold images of a large finite $A\subset\mathbb Q_{>0}$ are at most $|A|^{2-\delta}$, for fixed $0<\delta<1$. Starting from the actual ordered pairs in $A\times A$, smoothing gives a dense grouped graph and finite return sets for additive and multiplicative moves. The weighted-walk reduction groups genuine equal-sum and equal-product edges, stratifies local sizes, and controls deletions by their actual weighted losses. It produces one of the two physical layouts and a finite return board. Lower bounds from returns on that board contradict the collision estimate at the chosen moment. Thus the [AC reduction](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/856869244f76ae1c922bcdc788384b4d623ff551/formal/native-ac/src/ACToInteger.lean) rules out simultaneous deficits for sufficiently large $A$.

The endpoint then absorbs the finitely many smaller cardinalities in $c_\varepsilon$, transfers the positive-rational estimate to signed integers by taking a positive or reflected-negative subset and handling the small cases, and restricts to positive integers for the public statement. See the [literal endpoint check](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/856869244f76ae1c922bcdc788384b4d623ff551/formal/native-ac/src/ESClosedNativeBoundary.lean).

## Verification and arithmetic inputs

The closed baseline imports the specified Qiu v11 arithmetic proofs, including `Erdos52.Cover.covering` and `Erdos52.laurent_cancellation`, and uses the associated monomial records, sampling and congruence bounds. It does not import the upstream final-answer modules or call a finished external Estimate I or II. The [dependency record](dependencies.md) gives the precise boundary. The [verification record](verification.md) distinguishes exact Lean statement checks and proof-term dependency audits from independent human review.
