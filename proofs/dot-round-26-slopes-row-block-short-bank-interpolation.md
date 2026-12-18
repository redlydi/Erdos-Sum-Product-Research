# Slopes XXVI: arbitrary row-specific bounded linear banks, without balance, with the scalar rate

**Proved all-moment subclass.** Let each relevant physical record be assigned abscissa
\[
          x=b_r+\sum_{a=1}^{D_r} A_{r,a}u_a,\qquad 1\le D_r\le D,
\]
where $D$ is any fixed integer, $b_r$ and the coefficient vectors are arbitrary rationals, independently chosen for every original row, and each digit $u_a$ belongs to a common bounded-format short rational chart or fixed finite list. As in the [scalar chart-bank note](dot-round-26-slopes-one-coordinate-chart-banks.md), the common charts may have arbitrary-height rational coefficients, and boundedly many polynomial-height rational arguments. Give records one fixed choice of their descriptions; no properness, density, independence or per-digit bank-size hypothesis is imposed. Assume each relevant row has a nonzero coefficient; a singleton row can also be represented with a zero-valued digit and nonzero coefficient.

Then at every fixed $j\ge1$ and every mixed physical terminal $t$,
\[
 \boxed{\quad \Pr_{U^{\otimes j}}[\text{all slots relevant and their true terminal is }t]
                        \ll_{D,j,\mathrm{format}} N^{-2j/5+o(1)}.\quad}      \tag{1}
\]
In particular if all rows admit these models, the full original uniform $E_j(U)$ obeys the same linear-in-$j$ bound, **independent of the fixed $D$ in the exponent**. This includes arbitrary row-dependent bounded-rank generalized progressions with polynomial-height digits (even sparse subbanks), and arbitrary row-dependent bounded-degree polynomial parametrizations on short arguments: absorb their finitely many monomials as digits. This does not allow an unknown row-specific nonlinear denominator in the digit chart or rank increasing with $N$.

### 1. Synchronized finite eliminations

All chart families below are common to the instance, not to an unrevealed row choice. Any collection of defined straight-line rational expressions using a bounded number of arithmetic operations, fixed rational constants and boundedly many elements of a fixed short-chart family is again a finite union of short charts. Indeed compose the rational templates independently in their finitely many bounded-height arguments. The outputs need not themselves have small numerical height.

Starting with the given common family $\mathcal C_0$ (adjoin $0,1,-1$), predeclare $jD+1$ elimination stages. At a stage with current common digit family $\mathcal C_s$, let $\mathcal E_s$ be the common rational-expression closure of bounded complexity large enough to include all coefficients produced by ordinary pivot Gaussian elimination on matrices of size $O(jD)$ over differences of $\mathcal C_s$-values and $0,\pm1$. This requires only a function of $j,D$ operations: allow all pivot masks, solve for a basis by setting free variables to $0$ or $1$ and back substitution, ignoring zero denominators. In particular it covers the intersection witnesses explicitly used below, including multiplication by a basis-of-moves matrix. Allow each coordinate of a relation to use an independent expression from this same family.

In **each** row, if there is a nonzero vector $(h_a)$ with all entries in $\mathcal E_s$ annihilating the current coefficient vector, choose one by any fixed deterministic rule on that row and stage, and eliminate one index $l$ with $h_l\ne0$. Preserve the actual abscissa by replacing the other digits by $u_a-(h_a/h_l)u_l$ and deleting $u_l,A_l$. The surviving coefficients are the original uneliminated coefficients. If no such relation exists leave the row unchanged. A nonzero coefficient vector never becomes identically zero under a legitimate elimination: otherwise the relation would force the eliminated coefficient to vanish as well. Choose $\mathcal C_{s+1}$ to include $\mathcal C_s$ and all the displayed new digit expressions. Its complexity is still fixed, although it may grow very rapidly with $D,j$. The transformations applied to a visible row at any specified stage are determined by that row and the initial deterministic choices, not by hidden records.

For any ordered tuple of $j$ rows (repetitions allowed), there is a stage $s$ at which **none** of those rows undergoes elimination: their total number of dimension drops is at most $jD$. At this stage every nonzero vector with $\mathcal E_s$ coordinates in one of their coefficient-index spaces pairs nontrivially with its row's coefficient vector. This is only independence against the bounded catalog, not rational linear independence of rational numbers. The stage can be counted among constantly many choices in estimates.

### 2. A row-block selection that either determines original point choices or forecasts slopes

Fix the row tuple, such a stage, and the set of its relevant true point fillings at $t$ (an empty set contributes nothing). Put $E=\bigoplus_i E_i$, $E_i=\mathbb Q^{D_{r_i,s}}$, the spaces of the surviving digit coordinates at its slots. Let $L\subset E$ be spanned by differences to an anchor of all digit vectors of these true point fillings; a basis of $L$ consists of at most $jD$ actual difference vectors, with coordinates in $\mathcal C_s-\mathcal C_s$. Write $\pi:E\to E/L$ for the quotient and $V_i=\pi(E_i)$. Both linear forms with block coefficients
\[
                (A_{r_i,a})_{i,a},\qquad (r_i A_{r_i,a})_{i,a}
\]
annihilate $L$, because all these physical fillings have the same two planar sums and fixed rows. They descend to the same quotient.

The map $E_i\to V_i$ is injective for every slot. Otherwise a nonzero vector in $L\cap E_i$ can be chosen with $\mathcal E_s$ coordinates by Gaussian elimination: solve for a combination of the selected basis rows of $L$ annihilating the columns outside $i$, and select one resulting nonzero vector on $i$. It pairs to zero with $A_{r_i}$, contradicting the choice of stage.

Greedily select a set of slots $P$ whose $V_i$ are in direct sum, adding a new slot whenever $V_i$ has zero intersection with the span of those already selected. At termination:
* Projection $\bigoplus_{p\in P}E_p\to E/L$ is injective. Once the other original physical records are fixed, at most **one** choice of records on $P$ can occur in a filling: the difference of two choices belongs both to $L$ and to that direct sum. Equality of digits forces equality of the described abscissae and thus equality of the records on the specified rows. Therefore the whole row tuple has at most $Q^{j-|P|}$ admissible fillings, where $Q=N^2$; no product bound on its digit bank sizes is used.
* For every $i\notin P$ there are vectors $v_i\in E_i\setminus\{0\}$ and $v_P\in\bigoplus_{p\in P}E_p$ with $v_i-v_P\in L$, all coordinates selectable in $\mathcal E_s$. Indeed the projected intersection is nonzero, and the linear system expressing $v_i-v_P$ as a combination of the fixed basis for $L$ has a basis of solutions by the Gaussian operations above. Choose a basis member with nonzero $v_i$, whose image is nonzero by injectivity. At this no-elimination stage $A_{r_i}\cdot v_i\ne0$. Evaluating the two linear forms on the very same equality in the quotient gives the true formula
\[
       r_i=
      \frac{\sum_{p\in P}r_p A_{r_p}\cdot(v_P)_p}
           {\sum_{p\in P} A_{r_p}\cdot(v_P)_p},                 \tag{2}
\]
with nonzero denominator. Although the actual witnesses can depend on the complete hidden tuple and all its true fillings, their **values at the displayed coefficients** are covered by the predeclared common chart family. Once the stage and the exposed pivot rows are fixed, all outputs of (2) lie in a bounded-format short rational chart menu obtained by allowing independent $\mathcal E_s$ parameters in the visible blocks. In particular one need not describe the hidden row's coefficients, the elimination choices in a hidden row, its actual point alternatives, or the successful Gaussian minor.

### 3. Count before conditioning

Set $k=\lceil j/5\rceil$. For the row tuples with the selected $|P|\ge k$, bound fillings by $Q^{j-k}$ per tuple and sum over at most $N^j$ ordered original tuples: their unconditioned mass is $\le Q^{-k}$. In the other case union bound over the constantly many stages $s$ and possible pivot masks $P$, expose the indicated original **records** under the iid law, and permit every hidden slot to use the chart forecast (2). The chart coefficients then depend only on visible rows and the fixed input. All $j-|P|$ hidden records have the specified remaining full mixed terminal. The unconditional pure-chart Fourier bound recalled in [the chart-bank note](dot-round-26-slopes-one-coordinate-chart-banks.md) gives at most $N^{-(j-|P|)/2+o(1)}$ conditional probability for these remaining iid slots. Integrating the exposed records has no $N^{|P|}$ fee. Since $|P|\le k-1<j/5$, the two bounds imply (1).

Applied to a closed positive terminal core of retained original word mass $\beta p_j(t)\ge N^{-2\rho m-o(1)}$ at the late moments, this excludes **every fixed-dimensional independently row-weighted linear short-digit model of its actual abscissae**, even a model chosen after the core is known. The estimate is uniform over its common bounded chart formats and arbitrary rational coefficients. There is no demonstration that arbitrary rational abscissae have such a bounded model.