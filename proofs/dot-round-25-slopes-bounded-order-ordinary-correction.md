# A bounded-order finite correction for the original top packet group across all primes

**Proved.** For an actual true Slopes dictionary with \(b\) coordinates, actual rank \(h\) (\(1\le h\le2b-1\)), and original unsaturated top packet-ratio group \(H_0\le\Gamma\), there is a FINITE genuine subgroup
\[
  T\le (\Gamma/H_0)_{\rm tor},\qquad |T|\le(2\sqrt h)^{h-1},
\]
such that the occupied slopes use at most \(b^2\) cosets of \(T\) in \(\Gamma/H_0\). This is a joint bound on the ENTIRE ORDER of the needed finite correction, not per-prime bounds on exponents or on one selected cyclic character. One may in addition choose every prime factor of \(|T|\) at most \(\binom{2b}{b}\). The full torsion of the actual \(\Gamma/H_0\) need not obey either bound. The proof uses an auxiliary short integral presentation and pushes forward its finite correction; it never equates formal and actual Smith invariants.

## Construct the bounded-column presentation on an actual target basis

Fix any actual rank basis \(B\) of rows. By [ordinary cofactor transfer](dot-round-25-slopes-ordinary-cofactor-ternary-transfer.md), choose for each occupied \(i\) a genuine representative \(\sigma_i\in\{-1,0,1\}^h,\ \sum\sigma_i=1\) of its color \(r_i H_0\), in the coordinates of the \(h\) basis names. Take \(\sigma_a=e_a\) on \(B\). The forward homomorphism sends the standard generators of \(\mathbb Z^h\) to these true quotient names.

For each \(i\notin B\) and each fundamental \((h+1)\)-minor on \(B,i\), expand the determinant in the actual row slope variables. Every individual spelling in this expansion has vector equal to the sum of its subset's \(\sigma\)'s. Put two types of differences of spelling vectors into a single relation lattice \(\Lambda\le\mathbb Z^h\):

1. differences between spellings of the same actual numerical product in this minor (include products with zero collected coefficient);
2. differences of representatives of any two surviving true numerical products from the SAME chosen ordinary zero packet in this minor.

Zero determinants with no surviving grouped term only require the first tests. By construction every generator maps to zero in \(\Gamma/H_0\); no relation outside the actual group is imposed there. Every difference has coordinate sum zero by the equal degree of the determinant terms. Every coordinate has absolute value at most TWO: differences of squarefree basis subsets have coordinates in \(\{-1,0,1\}\), and only ONE possible extra name \(i\) occurs, once on at most one side after canceling any common occurrence. This is the reason to use fundamental minors instead of all new rows at once.

Write \(F=\mathbb Z^h/\Lambda\), with the induced homomorphism to \(\Gamma/H_0\), and \(r=\operatorname{rk}\Lambda\le h-1\). Choose \(r\) independent actual generators of \(\Lambda\). Their exterior volume is at most \((2\sqrt h)^r\). The covolume of the saturation of \(\Lambda\) in its span is at least one, by nonzero integer exterior coordinates. Comparing these two lattices (and using that the selected generators are in \(\Lambda\)) bounds
\[
  |F_{\rm tor}|=[\operatorname{sat}\Lambda:\Lambda]\le(2\sqrt h)^r.
\]
At rank zero this is 1. This bound is independent of every true prime valuation or integer coefficient in the physical calibration.

## Cover theorem in the auxiliary model

First use \(F/F_{\rm tor}\). Choose a homomorphism \(\lambda:F/F_{\rm tor}\to\mathbb Z\) separating its finitely many distinct occupied \(\sigma_i\)-colors. Deform \(r_i\) to \(r_i t^{\lambda(\sigma_i)}\) over \(\mathbb Q((t))\). Each fundamental determinant remains zero: equal numerical products cancel in their common weight and each remaining true numeric zero packet has one weight, by the two lists above. An actual nonzero pivot of \(M_B\) and any actual nonzero \((h+1)\)-minor of \([M_B;g_i]\) survive because their Laurent polynomials have nonzero value at \(t=1\). Hence the twisted basis still has rank \(h\), *all* extra rows lie in its span simultaneously, and the same kernel permits each live denominator individually. Avoid the finitely many proper guard hyperplanes to choose one kernel vector for all rows. Its two linear maps on the rational word domain of dimension \(b\) each attain at most \(b\) distinct finite Laurent orders, since elements of distinct orders are linearly independent over the constants. The slope orders \(\lambda(\sigma_i)\) thus have at most \(b^2\) possibilities. In particular there are at most \(b^2\) occupied \(F_{\rm tor}\)-cosets in \(F\). Taking its true image \(T\) proves the stated finite order estimate and cover. If \(K=|T|\), in particular the actual powers \(r_i^K\) have at most \(b^2\) distinct colors modulo the ORIGINAL \(H_0\).

For smoothness, take only the primary components of \(F_{\rm tor}\) at primes \(\le s_b=\binom{2b}{b}\). Different colors modulo this subgroup can be separated simultaneously in a finite quotient of \(F\) all of whose prime factors exceed \(s_b\): keep its remaining finite torsion and reduce its free part modulo a sufficiently large good prime. For every character of this quotient the prescribed zero fundamental determinants still vanish. Every nonzero basis pivot or guard determinant still survives: its Fourier polynomial has at most \(s_b\) distinct slope products and is nonzero at the trivial character; distinct roots of unity of order having only prime factors \(>s_b\) are linearly independent over \(\mathbb Q\) in lists of at most \(s_b\), by the [XXIV prime-power/cyclotomic argument](dot-round-24-slopes-large-prime-composite-pivots.md). Rank, span and guards therefore work for every such character. The XXIV full-support trace theorem bounds the occupied colors again by \(b^2\). The image of this smaller finite primary subgroup is an allowed smooth \(T\).

## A single bounded bad-modulus integer on the same true law

For the common thinned blocks \(j\) use the preimages \(H'_j\) of their chosen \(T_j\) in the COMMON actual ambient \(\Gamma\). Taking \(D=\prod_j |T_j|\) works simultaneously for every subcollection. In particular
\[
  \log D\le\sum_j (h_j-1)\log(2\sqrt{h_j})=O(s\log(2s)),
  \qquad \sum_j h_j\le 2\sum_j b_j\le2s.
\]
All directions lie in at most \(\prod_{j\in J}b_j^2\) true cosets of \(\bigcap_{j\in J}H'_j\). For EVERY integer modulus \(M\ge2\) coprime to this single \(D\), reduction of the ACTUAL intersection in rational-prime valuation coordinates satisfies
\[
  (\bigcap_{j\in J}H'_j)\bmod M
      =(\bigcap_{j\in J}H_{0,j})\bmod M .
\]
Indeed the latter is contained in the former, and for every true element of the former intersection before reduction, its \(D\)th power belongs to all the ordinary groups simultaneously. Invert \(D\bmod M\). This is NOT a substitution of an intersection of modular images for the actual intersection. Thus the usual [weighted composite pivot estimate](dot-round-24-slopes-large-prime-composite-pivots.md) applies using polynomial coset cost and the original ordinary top groups for every such \(M\). Any prime range \([P,\infty)\) contains at most \(\log D/\log P\) exceptional prime divisors. No guarantee that the good moduli separate the names with few physical pivot queries is obtained.

## Relative small correction after projection

More generally take any quotient \(G'\) of \(\Gamma/H_0\), fix a reference color \(c\), and let \(k=h-\operatorname{rk}\{M_i:\ [r_i]=c\text{ in }G'\}\). Choose \(B\) extending a basis of that color with \(k\) actual outliers. The relative ternary formula represents all translated true colors \([r_i]/c\) with vectors in \(\{-1,0,1\}^k\) on the outlier ratios alone, the in-coset basis rows having vector zero. Equal products and same-packet products in each fundamental minor have equal degree, so all imposed differences still map to zero despite the common translation. They again have entries of magnitude at most two. Apply the proof just given in \(\mathbb Z^k\), allowing rank up to \(k\) now. There is a genuine finite correction in \(G'\) of order at most \((2\sqrt{k})^k\) (1 when \(k=0\)), outside which all actual colors use at most \(b^2\) cosets. The rank-balanced posterior estimate in the transfer note controls \(k\) by the true original mass outside the reference coset. This relative result does not assume the ambient torsion is finite or bounded.