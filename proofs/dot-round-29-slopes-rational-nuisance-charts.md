# Round XXIX: bounded rational charts with arbitrary multiplicative nuisance variables

**PROVEN from relative (U)** ([Round XXVIII](dot-round-28-unit-restriction-modulo-nuisance.md), the auxiliary Goel--truncated Vojta compressed stopping lemma) and the original common slope/physical dual. This extends [decorated observable gaps](dot-round-28-slopes-decorated-observable-gaps.md) from scalar multiplicative factors to completely general fixed-format rational functions with moving nuisance coefficients. It is not unrestricted Slopes.

Suppose all laws on the original Slopes configuration fail at its fixed m. Let H be a saturated subgroup of positive rationals of rank at most C log N. Suppose every H-coset contains at most \(N^\tau\) actual slope names (as in XXVIII; this follows for rank \(\le c_{m,\tau}\log N\) from the earlier coset law for any fixed \(\tau>4\rho\), with rank cutoff sufficiently small). Fix one rational function
\[
          F(X,Z_1,\ldots,Z_b)\in\mathbb Q(X,Z_1,\ldots,Z_b)
\]
of fixed bounded numerator and denominator degrees and variable count b, with arbitrary rational coefficient heights. For each selected actual row \(r\in S\subset R\) choose an arbitrary \(\gamma_r\in H^b\). Assume \(F(r,\gamma_r)\) is defined and the rational specialization \(f_r(X)=F(X,\gamma_r)\) is **nonconstant**. The \(\gamma_r\) may have arbitrarily large exponents/heights and may depend on the actual physical labels. Let \(b_r=F(r,\gamma_r)\) and M=|S|. For M≥\(N^{2\rho+\tau}\), each fixed auxiliary moment \(\ell\) and \(\varepsilon>0\) satisfy
\[
       E^+_\ell((r\mapsto b_r)_*U_S)
         \ll_{m,\ell,C,\varepsilon,\mathrm{format}}
                  (N^{2\rho+\tau}/M)^\ell N^\varepsilon .       \tag{1}
\]
Hence if each selected row has a genuine ordered j-record tuple whose one prescribed *common* rational additive linear output equals \(b_r\), the failing original Slopes configuration has
\[
                  |S|<N^{\tau+(2j+2)\rho+\delta}                 \tag{2}
\]
for every fixed \(\delta>0\) and then all sufficiently large N. Neither the nuisance variables nor the coefficients of F must have bounded height. In particular it need not be a monomial correction of a fixed rational observable: sums of several independently moving unit coefficients, arbitrary quotients of such sums, and bounded polynomials in them are all permitted.

## Proof

Let \(k=2\ell\). An additive collision is exactly
\[
           \sum_{i=1}^{k}e_i F(r_i,\gamma_{r_i})=0,\qquad e_i\in\{1,-1\}.
\]
Write F=P/Q with fixed-degree rational polynomials; clear all denominators, including scalar rational constants if needed. The expanded numerator is a fixed format finite list of terms, each a preassigned nonzero rational coefficient times a monomial in \(r_1,\ldots,r_k\) times a monomial in nuisance elements (hence in H). **Do not combine equal slope monomials** if their nuisance terms differ; retain separately indexed terms. All denominators are nonzero at the actual tuple. With the chosen nuisance values held fixed, the resulting polynomial in the k independent slope variables is nonzero: otherwise the sum of the k separately nonconstant rational functions of independent variables is identically zero, contradicted by differentiation in the first variable. This point is essential; constant specializations do not belong in this assertion.

Split a particular numerical sum into its minimal vanishing blocks. There are finitely many indexed patterns of the fixed format, independent of all coefficients and nuisance values. Let L be the exponent-difference lattice of its within-block **slope** monomial ratios, d=rank L. On the connected translated torus annihilating the saturation of L write \(X_i=r_i t^{w_i}\) so the \(w_i\) span rank k−d. Each minimal block's actual signed sum remains identically zero: the nuisance values are now held fixed as constants, and its monomials acquire one common character. Denominators of every \(f_{r_i}\) remain not identically zero (at identity they are nonzero). Thus
\[
              \sum_i e_i f_{r_i}(r_i t^{w_i})=0
\]
is an identity of rational functions on the torus. Group the nonzero \(w_i\) by proportional rational directions. If one such class is a singleton, for each other nonzero direction apply a logarithmic derivative annihilating it but not the singleton direction (these choices exist over Q and commute). Constants are killed; the only surviving term is a nonzero constant times an iterate of the univariate Euler derivative of a nonconstant rational function. It cannot vanish identically, since its Laurent expansion at zero has a nonzero coefficient at a nonzero exponent. If there are no other directions, the singleton must already be constant by the identity. Thus each nonzero direction class contains ≥2 indices and
\[
                     d\ge k/2.                                  \tag{3}
\]

Now apply relative (U) to each minimal numerical block after division by one anchor term and sign normalization. Each true normalized ratio vector is a nondegenerate unit-equation tuple of fixed arity. Modulo the coordinatewise product of copies of H, the image of the tuple is a set of monomial ratios in the original slope names times **fixed** rational coefficients: all variable nuisance monomials disappear. For each desired distinct quotient image choose one genuine witness, not an arbitrary unrelated value. The product/fiber norm inequality and relative (U), with nuisance rank O(log N) and at most \(N^k\) actual tuples, give weighted Λ ≤\(O(N^\varepsilon)\) for these joint quotient images, with tolerance chosen before N. No rank or height restriction on individual nuisance exponent sizes is used.

Freeze k−d actual nonpivot slope names in S, using an independent column minor in L. Then quotient monomial images determine the d pivot H-cosets (invertible integer matrix in the torsion-free quotient). Select an actual representative for each quotient image; their free d actual slope coordinates carry norm at least \(N^{-d\rho}\) by tensoring the common real slope dual. Equality of their ordered original product words implies equality of their quotient monomial images, so the image norm is also at least \(N^{-d\rho}\). Relative (U) then bounds the number of images by \(O(N^{2\rho d+\varepsilon})\), adjusting the arbitrarily small epsilon. Per image there are at most \(N^{\tau d}\) actual pivot names in their prescribed H-cosets. Thus in a fixed numerical partition
\[
 \#\{\text{actual slope tuples}\}
       \ll M^{k-d}N^{(2\rho+\tau)d+\varepsilon}.
\]
The representation \(f_{r}\) need not be chosen uniquely or consistently before other records as long as chosen for each row in defining the law; for the counting bound even existence of one actual witness per tuple suffices because the format, H and coefficient catalog are common, and the witness merely supplies the toric pattern. Sum over finitely many patterns, divide by \(M^k\) and use (3) and \(M\ge N^{2\rho+\tau}\). This proves (1).

For (2), choose one actual ordered j-record representative per slope realizing \(b_r\) as the same additive functional. The original all-law real mixed dual tensored on j ordered slots yields norm at least \(N^{-j\rho}\); equal ordered tuple products imply equal scalar additive outputs after the common linear projection. Thus \(E_m^+\ge N^{-2j\rho m}\) for the actual uniform row law. Take \(\ell=m\) in (1). If \(M\ge N^{\tau+(2j+2)\rho+\delta}\), its power is strictly smaller for large N after choosing tolerance smaller than mδ, contradiction.

**Scoped boundaries.** Fixed subgroup/format is crucial. A different nuisance group per tuple must be paid for in a catalog; a finite or \(N^\gamma\) family adds its counting cost explicitly. This proof excludes nonconstant specialized charts, not values whose rational specialization is constant in X. It also does not improve the sharper two-member-pair refinement of the single multiplicative decoration, since the functions \(f_r\) now vary and their divisor symmetries need not be from a fixed finite catalog. Finally no argument here extracts such bounded-format multiplicative-calibrated actual outputs from a general failing physical configuration. The theorem supplies a broader precise forbidden structure for that extraction, not a proof of full Slopes.
