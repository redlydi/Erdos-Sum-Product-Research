# Slopes XXVI: linear-in-m decay from a one-coordinate short model, with row-dependent scales and intercepts

**Proved for this class at every fixed moment.** The row slopes themselves have no arithmetic restriction. It suffices that on each row the abscissae, after an arbitrary row-dependent affine change, lie in a **common bounded-format rational chart** on polynomial-height arguments. More generally the abscissae may have arbitrarily different coefficients in bounded-dimensional balanced dense digit boxes. The dense-box extension below also permits unbalanced side lengths. The ordinates need satisfy only the true lines and the original distinctness conditions. We do not prove existence of a short one-coordinate model in arbitrary Slopes data.

Let $N$ rows have $Q=N^2$ points each, with their original uniform physical law $U$. A short chart is the image of a fixed-format rational function of boundedly many polynomial-height rational arguments; its rational coefficients may vary with the entire input and have arbitrary height. A fixed finite list is allowed. All constants, complexity bounds and the moment $j\ge1$ are fixed before $N\to\infty$.

**Scalar control.** Suppose on each row $r$ the relevant abscissae have the form $b_r+a_r u$, with arbitrary rational $b_r,a_r\ne0$ and all $u$ in a common short chart. For every fixed $j$, the true positive mixed terminal probability satisfies
\[
           \sup_t p_j(t)\ \ll_j\ N^{-2j/5+o(1)},\qquad
           E_j(U)\le\sup_t p_j(t).                              \tag{1}
\]
If just a subfamily of physical records has this description, the same statement applies to the **unnormalized probability** that every slot belongs to that subfamily and has the prescribed terminal, with denominator still $(NQ)^j$. In particular rowwise arithmetic progressions with arbitrarily different offsets and gaps qualify. Swapping the two physical coordinates and replacing $r$ by $1/r$ gives the same conclusion for corresponding ordinate models.

**Balanced multidigit version.** For a fixed integer $D\ge1$, suppose each relevant record on row $r$ has a selected description
\[
      x=b_r+\sum_{a=1}^D A_{r,a}u_a
\]
with arbitrary row-dependent rational coefficients, at least one $A_{r,a}\ne0$ on every relevant row. Every digit appearing lies in the same fixed short chart (or fixed finite list); each **individual** digit bank on that row uses at most $Q^{1/D}N^{o(1)}$ different values. Then
\[
                         \sup_t p_j(t)\ll_j N^{-2j/(D+4)+o(1)}. \tag{2}
\]
Use the subfamily interpretation when appropriate. Bounded-rank dense balanced generalized arithmetic progressions with entirely different step sizes on each row are included; the model need not be proper if one description per distinct recorded $x$ is selected. For $D=1$ the bank-size hypothesis is automatic. For $D\le299995$, (2) beats the specified $\rho=1/300000$ target strictly at every fixed $j$. For any fixed $D$ it gives positive linear decay with the displayed rate.

### Why short charts control the hidden physical slots

We use the existing independent [weighted rational-chart Fourier estimate](dot-round-23-slopes-hybrid-chart-quotient.md), only in its pure-chart case: distinct positive numeric chart values support a weighted multiplicative $\Lambda(p)$ bound of $N^{o(1)}$ times the coefficient $\ell^2$ norm at every fixed even $p$. Consequently for the original unnormalized restriction $\mu_\mathcal C$ to any such chart of row slopes,
\[
                     \|\widehat\mu_\mathcal C\|_{p}\le N^{-1/2+o(1)}.
\]
Indeed condition on the two additive characters: the coefficient of each distinct slope has modulus at most $1/N$ and there are at most $N$ slopes. Average the weighted bound over those first two characters. The same norm works for any fixed finite union by Minkowski, arbitrary row subbanks, and all input-dependent chart coefficients. Thus if $h\ge1$ independent uniform slots must each lie in a predeclared chart of bounded format and sum to a specified mixed terminal, their unnormalized probability is at most $N^{-h/2+o(1)}$ by Fourier inversion and Hölder, with any fixed even $p\ge h$ (also for $h=1$). The chart and terminal may depend on already exposed slots; here they will not depend on the still hidden values.

### Cheap Cramer forecast from a dense point-filling family

Fix a physical terminal $t$. Ignore all words outside the relevant subfamily. For a fixed ordered tuple of true rows, lift each of its allowed point fillings at this terminal to its selected digit vector in $\mathbb Q^{Dj}$; distinct fillings give distinct vectors. Let $d$ be the affine dimension of their hull and put $c=Dj-d$. A projection onto $d$ pivot coordinate positions is one-to-one on this hull. Thus the number of such fillings is at most $(Q^{1/D}N^{o(1)})^{Dj-c}$. For any integer $1\le k\le j$, all row tuples with $c\ge k$ together have original unnormalized probability at most
\[
                  N^{o(1)}Q^{-k/D}=N^{-2k/D+o(1)}:                \tag{3}
\]
sum over the at most $N^j$ ordered row tuples, with original word denominator $(NQ)^j$.

Consider one of the remaining tuples, $c<k$. Choose an anchor filling and $d$ others whose differences give an independent $d$-by-$Dj$ matrix $M$ of **digit** differences. All of its entries are differences of two values of the predeclared common chart. There is a set of $d$ pivot columns on which $M$ is invertible. Let $J$ be the complementary $c$ free digit positions, and $P$ the physical slot positions they touch, so $|P|\le c$. On this true row tuple BOTH vectors
\[
    \boldsymbol A=(A_{r_i,a})_{i,a},\qquad
    \boldsymbol B=(r_i A_{r_i,a})_{i,a}
\]
are annihilated by $M$. Indeed every comparison fixing the rows keeps both planar sums; the translations and line intercepts disappear. Cramer's rule expresses every other coordinate of either vector as the same linear combination of its coordinates in $J$, with coefficients rational functions of the entries of $M$. For a hidden slot $i\notin P$ choose any $a$ with $A_{r_i,a}\ne0$. Taking the ratio of the two predicted coordinates recovers its actual slope $r_i$.

The crucial point is that the entire unknown matrix need **not** be sent as address advice. Its entries are themselves in a single fixed-format short chart (differences of two chart values). In the Cramer formulas allow separate short arguments for each such entry, or each of its two original values. All unknown entries are now covered at once by the parameter ranges of a bounded-format rational function; degrees and numbers of parameters depend on $D,j$ and the chart format, not on $N$. After the genuine slots in $P$ are exposed, every $A_{r_p,a}$ and $r_p A_{r_p,a}$ used in the formula is a known rational coefficient. Thus all hidden slopes lie in a single bounded-format short-chart menu, permitting finitely many templates for the column mask, hidden coordinate, or original chart labels. Restrict its rational output to defined positive values. No Gaussian elimination over arbitrarily tall unknown arguments or enumeration of all row names is being charged as free.

There are only $O_{j,D}(1)$ possible free masks $J$. For each mask expose the indicated original *records* under the unconditioned iid law and apply the preceding chart bound to the remaining $j-|P|$ slots and their required mixed terminal $t-\sum_{i\in P}z_i$. Drop the requirement that the exposed values were actually used as pivots; this is an upper bound and the chart now depends only on these visible row names and the fixed input. Integration over those records costs no factor $N^{|P|}$. Summing masks bounds the low-defect case by $N^{-(j-k+1)/2+o(1)}$. If no free positions exist then the asserted nonzero $\boldsymbol A$ cannot be in the kernel; that case is empty. Taking $k=\lceil Dj/(D+4)\rceil$ in (3) and this estimate proves (2), and $D=1$ proves (1).


### Anisotropic full banks: only the product of digit-bank sizes matters

There is no balance requirement in (2) for *full* $Q$-record row models: after dropping axes whose coefficient vanishes, suppose merely that the product of the digit-bank sizes in each row is at most $QN^{o(1)}$, uniformly. The description is still chosen once per record and at most $D$ axes are used. In this strengthening one only needs a common short chart for axes with at least $L=Q^{1/D}$ distinct values; the smaller axes may even have arbitrary values with no common chart.

Call these large axes active and fix an ordered row tuple. Partition its candidate fillings by the values of **all inactive digits** at its positions. In each resulting cell the abscissae are affine-linear in the active digits alone, with the original active coefficients and a cell-dependent translation. Each full row has at least one active nonzero axis: otherwise it can describe strictly fewer than $L^D=Q$ different abscissae. Write $c$ for the affine codimension of the true fillings in that cell's active digit space (there may be different numbers of active axes in different slots). A projection onto $d$ pivot positions, omitting $c$ free positions, now bounds the cell size by the product of **all active bank sizes divided by $L^c$**. For fixed rows, summing over inactive types multiplies by at most the product of the inactive bank sizes. Consequently all cells with $c\ge k$ across all rows together still cost at most $N^{o(1)}L^{-k}$ in original probability. For $c<k$ run Cramer entirely in the active space. The unknown fixed inactive values cancel in point differences. The chart used after exposing pivot rows is independent of those frozen values: it only uses the common active digit chart, the active-axis masks (finitely many for $D,j$ fixed), and the free active coefficients of the observed rows. Thus there is no union charge for the number of inactive **values** in this case. This proves precisely (2), even allowing entirely different side lengths and small-digit offsets in every row.

For arbitrary subfamilies described only on their retained points (the full original banks might have no such model), the anisotropic volume condition alone gives the slightly weaker $N^{-2j/(D+5)+o(1)}$. Take $L=N^{2/(D+1)}$ and again drop zero-coefficient axes. If $b$ slots have no active coordinates, their total bank volumes are at most $L^{Db}=Q^b L^{-b}$; they are extra exposed slots in the Cramer case. The combined projection and type count divides the full $Q^jN^{o(1)}$ budget by $L^{c+b}$, where $c$ is the free-column count in the other slots' active space. The number of positions to expose is at most $c+b$. Split at $c+b=\lceil (D+1)j/(D+5)\rceil$ to obtain the stated exponent by exactly the same chart argument. The original balanced subfamily estimate (2) still holds with its sharper rate.

### Consequence on an adversarially retained positive terminal

At a failed large moment, on a typical terminal of the [positive closed-core theorem](dot-round-25-slopes-closed-positive-terminal-cores.md), any admissible retained core has original unconditioned word mass $\beta p_j(t)\ge N^{-2\rho m-o(1)}$. Hence even its actual support cannot satisfy the above one-coordinate model when $2j/(D+4)>2\rho m$. In particular, if the abscissae of a single one of its internal positive repair bundles belonged to one short rational chart (or a common translate/dilate of one), every retained $x$ would itself be in a short chart by the genuine positive readout $x=t_x-\sum_{a\in B_z}x_a$. This contradicts (1) at the late moments in question. This is a genuine inexpensive forecast on that class, not an unrestricted rational proof or an assertion that arbitrary control abscissae have polynomial height.