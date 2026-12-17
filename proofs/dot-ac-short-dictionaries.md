# Sparse collision certificates with short-dependent dictionaries

The [sparse-coordinate proof](
https://github.com/redlydi/Erdos-Sum-Product-Research/blob/49b2a83833b4fff0481165cdec04f0bc37db64c9/proofs/affine-energy-sparse.md) does not need a linearly independent dictionary. Only the relations that can actually occur in a fixed moment collision need to be controlled. This is a sufficient condition for (AC) whose hypotheses need not hold in a general configuration.

## Setup and criterion

Work with the prime-valuation vectors of the multiplicative coordinates, in their finite-dimensional rational span. One may first pass to a rational-linear quotient \(\pi\) whose kernel has dimension \(d\), as in [the sparse-quotient variant](dot-ac-center-products.md). In the quotient use a finite dictionary \(v_j\) with index set partitioned into blocks. Assume:

1. Each block spans a rational subspace of dimension at most \(t\), and every integer relation \(\sum_j a_j v_j=0\) with \(\sum_j|a_j|\le2m k\) has **zero evaluated contribution separately in every block**. No restriction is imposed on longer relations or on relations internal to a block.
2. After a fixed rational center for each coordinate, each of the selected valuation vectors is written with **integer** dictionary coefficients whose total absolute sum is at most \(k\). A fixed nonzero rational scaling is allowed to make the representations integral; it may differ between the two Shifts coordinates since cancellation is checked separately in each. A block is active in a label if its evaluated contribution is nonzero (on either side for Shifts). Each label has at most \(s\) active blocks. Require \(s\le c\log N\) and \(d+st\le c\log N\), for sufficiently small \(c=c(B,m)>0\).
3. There are at least \(N^{1/2}\) selected distinct slopes, or at least \(bN^{3/2}\) selected pairs at one fixed shift, respectively, as in the original sparse theorem.

Then (AC) holds. The bound is on the total \(\ell^1\) norm per valuation vector, not on individual coefficients alone. The special case of single-atom blocks needs only the absence of nonzero short integer relations, not linear independence over \(\mathbb Q\). One way to find the required blocks is to take connected components of the hypergraph of supports of all nonzero relations of length at most \(2mk\); the hypothesis then requires their spans to have small rank, not that those supports be small in number.

**Proof.** In any \(m\)-term collision, the equality of each multiplicative coordinate gives an integer relation of coefficient norm at most \(2mk\). Centers disappear because both sides use \(m\) labels, and projection preserves the relation. By (1), every appearing block must occur in at least two of the \(2m\) label slots: if active in exactly one slot, on one coordinate its evaluated contribution is nonzero and cannot cancel.

If at least \(N^{1/10}\) distinct active-block supports occur, choose one representative per support. The entropy count in §2 of the sparse proof uses only that each support index occurs at least twice and at most \(s\) occur per label. Applied with blocks as indices, it gives \(E_m\le(2^{2m}+1)^{2ms}N^{-m/10}\), below the target for small enough \(c\). If fewer supports occur, one support contains at least \(N^{2/5}\) slopes or \(bN^{7/5}\) pairs, respectively. All their original centered valuations lie in a lift of the sum of those block spans, of dimension at most \(d+st\). For Slopes the p-adic Fourier argument in §3 uses at most this many actual prime coordinates to separate the slopes. For Shifts the unit-equation walk in §4 applies with that rank bound to all relative valuations at a vertex. The original constants suffice after replacing the used support dimension by \(d+st\). \(\square\)

## Why this differs from an ordinary sparse basis

For example, write \(q=\lfloor N^{1/4}\rfloor\) and let the \(N\) slope valuation vectors be
\[
 v_i=(T_i,T_i^2,\dots,T_i^q),\qquad T_i=Q^i,\quad i=1,\ldots,N
\]
on \(q\) distinct prime coordinates, for an integer \(Q>2m+1\). Take the \(v_i\) themselves as dictionary and one atom per label. There is no nonzero relation of total coefficient size at most \(2m\): in the first coordinate, the largest used power of \(Q\) cannot be canceled by the smaller ones. But the dictionary is highly linearly dependent over \(\mathbb Q\). Moreover, no rational basis and center make \(N^{1/2}\) of the slopes \(O(\log N)\)-sparse. Take \(q\) basis coordinate functionals whose restrictions to the intrinsic span are independent. Each centered functional is a nonconstant polynomial in \(T_i\) of degree at most \(q\) and has at most \(q\) zeros. If \(L\) vectors were \(s\)-sparse, they would give \(L(q-s)\le q^2\), so \(L<N^{1/2}\) for \(s=O(\log N)\) and large \(N\). These slopes can also be handled by the adaptive valuation tree; the example here shows that the dictionary hypothesis is not just sparsity in a disguised basis.

## Where the short-relation inverse does and does not apply

The [short-relation inverse](dot-ac-short-relations-long-walks.md) gives a small maximal dictionary with no relations up to a chosen length \(L\). An omitted move satisfies a relation of length at most \(L\), involving also that move; by pigeonholing the nonzero integer coefficient of the omitted move one can scale a subfamily uniformly. But this argument does **not** make the replacement dictionary free of relations up to \(2mL\), which is the threshold needed to prevent aggregate collisions.

An exact plateau would suffice: if the maximum dictionary cardinalities at lengths \(L\) and \(2mL\) agree, a maximum \(2mL\)-free dictionary is also maximum at \(L\). Then each omitted move has an \(L\)-length representation against that same higher-threshold dictionary after clearing its integer coefficient, and pigeonholing the coefficient (one per side for Shifts) gives a subfamily with fixed scaling in each coordinate. Provided enough labels remain and \(L\) fits the stated sparsity bounds, the theorem then applies. No such plateau or suitable block rank bound is presently forced for arbitrary failure witnesses.