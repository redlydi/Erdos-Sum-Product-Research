# Dot-2: Near-diagonal moments for sparse algebraic specializations

These are conditional on a supplied low-rank parameter group, not
an extraction theorem or a proof of rational AC. Crucially the
coefficients' heights and horizontal character exponents are
unrestricted. The input parameters can be multiplicatively
dependent; numerical identities are included.

## Sparse positive polynomial images of arbitrary torus dimension

Fix m, n, s. Let S⊂G≤(Q_{>0})^n, with G of rank r, and let f
be a positive-coefficient Laurent polynomial with at most s
terms whose exponent support affinely spans Q^n. Let M be the
number of distinct positive output values f(S), choosing one
input witness per value. Their uniform order-m multiplicative
energy is at most
  exp(O_(m,s,n)(1+r)) M^(−m).
In particular for r=o(log N) and M≥N^(2ρ+ε), this proves
the required bound if these are distinct values of one true
multiplicative coordinate of actual labels. Coefficients and
exponents may vary with N. The same proof applies to a sparse
rational f under the factor-transversality condition below.

Expand a product equality of two m-lists and clear denominators
(for f=P/Q), obtaining at most 2s^(2m) Laurent monomial terms
with nonzero coefficients; identically cancelling terms may
be deleted. If the expansion were identically zero in the
independent parameter blocks, f would be constant; it is not
in the claimed nontrivial cases. For any solution, partition
the terms into minimal vanishing sums. In each block divide
by one term. The ratios of its monomials lie in a group of
rank at most 2mr, since they are characters of G^(2m).
By the
[Evertse–Schlickewei–Schmidt unit-equation bound](https://annals.math.princeton.edu/2002/155-3/p04),
there are exp(O_(m,s)(1+r)) choices of ratio tuples across
all blocks and partitions. The coefficient ratios affect
the linear equation but not the uniform rank bound.
After fixing these ratios the conditions are binomial monomial
equations, and the original cleared equality holds identically
there.

Each nonempty positive binomial stratum has the form cH_+,
where H is the connected split torus whose vanishing character
lattice is the saturation of the equation exponents. Indeed
divide by a positive point c and use real logarithms. Torsion
ambiguities disappear on positive points. Write π_i for the
projection of H to each block of original coordinates, with
W_i the rational image of the pullback of its characters.
For each slot, reduce the Laurent numerator and denominator
of f(c_iπ_i(z)) and ignore units. The relevant transversality
condition is that the spans of differences of exponents of its
irreducible factors, taken together, span W_i, on every such
positive translated torus where f is defined and nonzero.
Those individual spans always lie in W_i by Newton polytope
widths, since the unreduced polynomials have support in
translates of W_i and a product adds Newton polytopes. For a
positive Laurent polynomial with affinely full support this
transversality is automatic: coalescing exponents under
projection cannot cancel, so the projected support still
affinely spans W_i. The product formula for Newton polytopes
then gives the spanning condition for its irreducible factors.

On a stratum the product identity means each nonunit factor
must occur in some other slot (each slot is already reduced).
Its exponent-difference space therefore lies in at least
two W_i. These shared spaces span the full rational character
space of H because the block coordinate characters generate
it. Select an independent full basis of integral character
directions from their union. Each basis value is determined
by the input block of at least two slots: use an integral
multiple to express it in the block lattice, and take the
unique positive root. The full basis values determine the
positive point. On the finite set of actual input tuples in
the stratum, give uniform probability to those tuples and
apply Shearer's entropy inequality to the basis values.
Each slot sees a subset of basis values with entropy at most
log M by our choice of input witnesses; each basis value is
seen at least twice. Thus the number of tuples is ≤M^m.
Multiply by the number of strata, divide by M^(2m).

For example 1+X^A+Y^B for positive integers A,B may be evaluated
on any correlated finite subset of a low-rank multiplicative
group, not merely a generic product grid. This theorem concerns
the evaluated energies, not whether arbitrary Slopes can be
parametrized in this form. A Laurent monomial is an essential
exception and transfers no new multiplicative spread.

## Sparse implicit one-parameter curves, including nonrational branches

Let F(X,Y) be an absolutely irreducible Laurent polynomial over
C with ≤s monomials and (after shifting by a monomial) Y-degree
1≤d≤D, with nonzero extremal Y coefficients. Assume its torus
curve is not a translate of a subtorus (equivalently it does not
have a Laurent binomial defining equation). Suppose M distinct
positive rational y have actual witnesses x in a fixed rank-r
multiplicative group, with F(x,y)=0. Apart from O_(s,D)(1)
exceptional values, the uniform order-m energy is at most
  exp(O_(m,s,D)(1+r)) M^(−m).
Neither the degree in X nor any height is bounded. An input may
lie on any of the positive rational branches.

Discard roots of the leading and constant coefficients in Y.
A nonzero t-term complex Laurent polynomial has at most t−1
positive roots: multiply by a monomial and use Descartes on a
nonzero real or imaginary component. Thus there are at most
s−2 exceptional x and at most D(s−2) outputs. A fiber is never
identically zero, since an identically zero fiber would give
the irreducible curve a vertical component.

In 2m independent X variables form the tensor product of the
algebras given by F(X_i,Y_i) divided by its leading coefficient,
and take the determinant of multiplication by
∏ Y_left−∏ Y_right. Over an algebraic closure it is the product
over all choices of roots (with multiplicities), also for a
specialization with multiple roots. This follows by triangularizing
each companion multiplication matrix. Clear its leading
coefficient denominators. The resulting eliminant is a polynomial
of bounded complexity in the coefficients of the F(X_i,Y_i),
as dim of the tensor algebra is d^(2m). In particular as a
Laurent polynomial in the X variables it has only
O_(m,s,D)(1) monomials independently of the X-degrees.
It is nonzero generically: if a tuple of algebraic branches at
independent X_i had a product identity, differentiating in any
single X_i would force that branch constant (the other branch
derivatives vanish in characteristic zero), giving a horizontal
component, excluded by assumption.

Apply the same ESS minimal-block partition to this eliminant,
giving exp(O_(m,s,D)(1+r)) positive binomial strata. On each
stratum with retained data, the extremal coefficients are
generically nonzero; the determinant supplies a tuple of nonzero
algebraic branch functions ξ_i over the stratum's function field
with a product identity. Write the i-th named coordinate as
X_i=c_i z^(v_i) on its torus. If v_i≠0 and no other nonzero
v_j is proportional to it, choose a logarithmic torus derivative
D_w with w·v_i nonzero. Logarithmically differentiating the
product identity gives a signed sum of (w·v_j) h_j, where
h_j=(X_j dξ_j/dX_j)/ξ_j on each nonconstant slot, and constant
slots contribute zero. For each other nonconstant slot choose a
direction orthogonal to its v_j but not to v_i, and apply all
these additional derivatives. They commute, also on the
algebraic extension, and eliminate each other summand. Thus
θ_i^k h_i=0 for some k≥0, θ_i=X_i d/dX_i.

In a finite extension of C(X), ker(θ^k)=C for k≥1:
otherwise iterating reduces to θ g being a nonzero constant,
so dg is a nonzero multiple of dX/X, impossible by residues
above X=0. For k=0 the assertion is h_i=0. Therefore h_i is
constant, and looking at the residue of dξ_i/ξ_i above X=0
shows that constant is rational a/b. Now ξ_i^b/X_i^a is constant,
again by the derivation. This forces the irreducible Laurent
curve to be a torus coset, contrary to hypothesis. Hence all
nonzero v_i directions are repeated up to proportionality,
and there are at most m independent character directions.
Projection to independent named X coordinates is injective
on the positive stratum, so at most M^m possible input tuples
occur, each with at most D^(2m) output choices. This proves
the estimate. The bounded exceptional outputs can be discarded,
or the triangle inequality for the Fourier L^(2m) norm can
include their singleton contributions in the same bound.

For perspective, published shifted-product and polynomial
expansion results include
[Hanson–Roche-Newton–Zhelezov](https://arxiv.org/abs/1801.07982)
and [Mudgal](https://arxiv.org/abs/2303.15910). No exhaustive
priority claim is made here. What the argument yields is an
explicit conditional estimate for already supplied parameter
groups with fixed sparse complexity, including dependent
specializations, but not a full rational AC or ES proof.

## Bounded positive ratios remove the transversality hypothesis

There is a second unconditional case for sparse rational functions:
assume f is bounded above in absolute value on the positive orthant
where defined, or bounded away from zero there. These constants may
depend on the input coefficients and on N. The same energy conclusion
holds without needing the full-character transversality of the
factors. In particular P/Q of positive Laurent polynomials with the
same support is between the least and greatest ratios of their
corresponding positive coefficients, and qualifies for arbitrary
dependencies. This includes finite weighted-mean root carriers
  f(z)=(∑ R_j z_j)/(∑ z_j),  R_j>0,z_j>0
with a fixed number of terms and any actual rank-o(log N) parameter
group, even when the image slopes themselves have large rank.

Indeed on any positive ESS torus stratum, let U be the sum of all
factor exponent-difference spaces in all slots. As before each
nonunit factor is shared, so U has an integral rational-basis
selection with every basis character visible in at least two
slots. Each slot function, after extracting a monomial z^(a_i),
is a rational expression in characters of U: normalize the
individual factors by Laurent units to see this.
Along any positive one-parameter subgroup annihilating U, starting
at a defined nonzero point, the rational expression is unchanged.
The whole value scales by t^(a_i·w), which would violate the assumed
upper or lower bound as t ranges over positive reals unless
a_i·w=0. Thus a_i∈U over Q. All output values on the stratum are
determined by the selected basis values of U, even if they do not
determine the full torus point. Since the dataset uses one witness
per output, the tuple of actual input witnesses is determined too.
The same Shearer two-cover bounds its cardinality by M^m.
This works even on special subtori where some slots become constant.

Independent audit checked the sparse implicit and positive
multivariate proofs, including coefficient degeneracies, logarithmic
derivations, rank budgets, and statistics on positive torus strata.
This is a theorem for supplied sparse parametrizations rather than
a result producing a root carrier or a low-rank parameter family
for all Slopes. In particular the term budget here is fixed and is
not permitted to grow like log N in the current exponent estimate.

## Arbitrary signs: a quotient alternative for Slopes

Let L≤Q_>0 be the scalar group generated by all the coordinate
projections of the rank-r parameter group G, so rk L≤nr.
For any fixed-sparsity rational f with signed coefficients,
choose one actual output witness per distinct coset f(x)L.
If there are T such cosets, there is a uniform law on this
transversal with energy at most exp(O_(m,s)(1+r)) T^(−m).

On a positive ESS stratum cH take c to be an actual input
tuple. As above choose a shared basis of character differences
U from the nonunit factor spaces. Write the reduced functions
as a monomial character times a rational function of the
basis values (allowing uniquely specified positive roots
where a rational character basis is used). An integral
character of the connected split subtorus H lifts to an
integral ambient character, since its character group is
the quotient of the ambient lattice by a saturated
sublattice. At two actual tuples in this stratum the ratio
of its character values is in L, since all coordinates
of those tuples are in the parameter group. Therefore
the basis values determine the entire tuple of output
*cosets*, even when the monomial factors in invisible
directions do not determine actual outputs on the whole
stratum. With one fixed representative per coset, the
tuple of actual labels is determined. Shearer counts at
most T^m tuples per binomial stratum as before.

If M≥N^β actual rich Slopes directions, β>6ρ, are modeled
by one such fixed-sparsity rational map on a rank-o(log N)
parameter family, this proves their original joint AC.
Indeed either there are ≥N^(2ρ+ε) output cosets for a
sufficiently small fixed ε and the above law suffices, or
some scalar L-coset contains ≥N^(β−2ρ−ε) directions.
That exceeds N^(4ρ+ε') for some ε'>0. On a slope coset of
rank o(log N), choose at most rank-many pivot primes and
query both actual point differences at those primes.
The [weighted difference tree](https://github.com/redlydi/Erdos-Sum-Product-Research/blob/research/sum-product-investigation/proofs/dot-ac-weighted-trees-one-sided-obstruction.md)
then gives a law at each fixed m, since its constant
branch penalties over o(log N) levels cost only N^(o(1))
and the tensor difference lift costs a square root of
energy. This dichotomy allows arbitrary signs and exceptional
numerical dependencies **inside the supplied chart**. It
does not extract any such chart from an unrestricted input.

## Additive energies: two-stage entropy without transversality

For **any** sparse Laurent rational f=P/Q, including arbitrary
signs and unbounded values, take M distinct outputs with one input
witness each from G of rank r. For each fixed m, their unnormalized
additive m-energy is at most exp(O_(m,s)(1+r)) M^m. This has no
exceptional torus-coset case. In particular |f(S)+f(S)| is at least
M² exp(−O_s(1+r)) by Cauchy–Schwarz. This is a direct conditional
case of the original sum-product exponent when A (or a sufficiently
large subset of it) already has this sparse parameter chart.

Clear denominators in ∑ε_i f(x_i)=0, expanding at most
2m s^(2m) terms. The same unit-equation argument partitions its
true solutions into exp(O_(m,s)(1+r)) positive binomial strata,
on each of which the rational sum identity holds. Trivial
constant-output cases give M≤1. For a stratum cH retain only data
tuples at which the original denominators are nonzero. As above let
W_i be the slot i character span on H. For each reduced f_i, any
nonunit irreducible pole factor must also occur as a pole at some
other slot; otherwise its unique negative valuation would survive
the sum. Its exponent differences lie in both of their W_i.
Choose an independent integral character basis B0 of the span of
those shared exponent-difference spaces. Each basis value can be
read from at least two slots.

Fix the values of B0 at any actual data tuple within the stratum.
This defines a translate of the connected saturated kernel H0
on positive points. On it each reduced pole factor collapses to a
Laurent monomial times a nonzero constant: the factor's exponent
differences vanish as characters on H0, and the factor is nonzero
at the chosen actual tuple. Thus the f_i on that fiber are Laurent
polynomials. Every nonconstant live monomial character occurs in
at least two slots, since their signed polynomial sum is zero.
It can be read from either such slot (with the fiber fixed):
f_i is invariant under the connected kernel of the slot projection
on H0, so its live characters are in that slot's rational character
span. On each B0 fiber choose an integral basis B1 from these
shared live characters. Its values determine all f_i, hence all
actual input witnesses on the fiber. Its locally read subsets
again cover each basis value twice.

Let X be a uniform tuple on the finite solutions in one stratum,
with slots X_i. Shearer at the first stage gives
  2H(B0) ≤ ∑_i I(X_i; B0),
because the subset of B0 visible at each slot is a deterministic
function of both X_i and B0. On each B0 fiber the shared B1
basis determines the tuple, and Shearer gives
  2H(X | B0) ≤ ∑_i H(X_i | B0).
Adding avoids double counting and yields
  2H(X)≤∑_i H(X_i)≤2m log M.
Thus at most M^m solutions occur per stratum. Independently
audited using saturated positive kernels, nonvanishing pole
factors at the chosen tuple, and both entropy inequalities.

For implicit curves the additive variant is simpler: in the
tensor-algebra determinant use multiplication by ∑ε_i Y_i
instead. On the resulting stratum an algebraic branch sum
identity cannot have an unpaired nonzero coordinate direction.
Differentiate first to eliminate constants and then kill the
other directions as before; this yields θ^k ξ_i=0 and hence a
constant branch, impossible on a nonhorizontal irreducible
curve. The dimension count ≤m now also applies to nontoric
and toric nonvertical/nonhorizontal sparse irreducible curves
of bounded vertical degree. These bounds handle one shift
coordinate directly if many actual shifts lie in the stated
input chart (take one physical edge per shift). They do not
force such a chart for arbitrary configurations.

## Keep quotient and within-class decay simultaneously

The signed sparse rational quotient argument in fact bounds
collisions of the **quotient labels** in Q_>0/L at the same
rate. Introduce a variable w∈L for the product ratio and
expand ∏f_left=w∏f_right. The ESS tuple rank increases by
rk L, and w is only a monomial so all nonunit factors must
still cancel in other slots. Shared basis values determine
the output cosets exactly as before: the integral torus
characters lift to ambient characters and the new witness
coordinate w also has ratios in L. The actual tuple
(including w) is determined since w is unique once the
representatives are chosen. Thus on K distinct output cosets
the order-m quotient law has energy
exp(O(1+r+rk L))K^(−m).

For M rich Slopes directions after dyadic grouping, choose
K classes of comparable size T with KT≥M/O(log M).
Within one class the additive difference-tree and tensor
argument above supplies a law on actual points with
order-m additive energy ≤N^(o(1))T^(−m/2), uniformly.
Use one iid law: draw a uniform class then its actual point
law. A genuinely colliding class tuple must be balanced in
the quotient (probability ≤N^(o(1))K^(−m)). Conditional on
a class tuple, ignore the slope-product condition and bound
additive balance by N^(o(1))T^(−m/2) using Fourier Hölder
on the additive pair. Thus E_m≤N^(o(1))M^(−m/2), proving
the Slopes threshold already for β>4ρ in such a chart.
No extraction from unrestricted failure follows.

In the sparse implicit binary product proof one can similarly
replace equality by product ratio in any group Δ of small
rank, using a witness w∈Δ in the determinant. The log
derivative of its monomial is constant, so the argument
forcing repeated directions among the x-characters is
unchanged (take one extra derivative if needed). Count by
the dimension of the projection of the stratum to x's only;
the witness is uniquely determined by the actual y tuple.
The bound costs exp(O(1+r+rk Δ)). It thus tolerates arbitrary
multipliers from one low-rank covering-factor coset on the
chosen endpoint side of a Shifts row, for sufficiently many
distinct raw values from the implicit chart. The horizontal
and vertical cases are trivial or outside this assertion;
the nonvertical torus-coset case in Slopes instead reduces
to a low-rank slope coset.
