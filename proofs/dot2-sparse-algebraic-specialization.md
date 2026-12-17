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
