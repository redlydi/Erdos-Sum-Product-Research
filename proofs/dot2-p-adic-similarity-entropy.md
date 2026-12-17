# Dot-2: a direct p-adic similarity obstruction to small sumsets

This is an unconditional necessary condition on one input set,
independent of AC and of any height or coefficient bound. It does
not deduce that a general putative sum-product counterexample violates
the condition.

Fix ε>0 and let A be a finite positive rational set of size n,
with |A+A|≤n^(2−ε). At any prime p, let D_h⊂A have size at least
n^(1−ε/2), and suppose φ_h:D_h→A is an injective map satisfying
  v_p(φ_h(x)−φ_h(y)) = v_p(x−y)+h    (x≠y).
Then over distinct integer shifts h,
  ∑_h |D_h| ≪_ε n log(2n).
In particular this holds for independent, arbitrarily chosen affine
rational similarities at each shift. For a fixed product inversion
x↦P/x restricted to one v_p(x)=k class the shift is v_p(P)−2k.
There is no uniform bound on the rational heights or on p.

## A uniform local digit inequality

Use base-2 Shannon entropy, also for digits in Z/pZ. For independent
random variables U,V in any finite abelian group write
D=H(U)+H(V)−H(U+V)=H(U,V|U+V).
We have D≤min(H(U),H(V)) because observing one operand and the
sum determines the other. Let u,v be off-modal probabilities.
After translating the modes to zero, record whether both are
off-mode. If not, the sum is zero for two modal operands and
otherwise at most one bit specifies which operand was off-mode.
If both are off-mode the uncertainty about U given the sum and
this event is at most H(U|off-mode). The binary indicator of
both off-mode costs h_2(uv). Hence
  D ≤ h_2(uv)+u+v+v H(U).
For u,v≤η this is ≤[1/log₂(1/η)+O(η)](H(U)+H(V)):
use H(U)≥h_2(u)≥u log₂(1/u), and
h_2(uv)≤uv log₂(e/(uv)). No size of alphabet appears.
If H(U)≤h_2(η)<1 with η<1/2, the largest atom is >1/2
and u≤η (similarly for V). Given δ>0 choose η small enough
for this bound to cost at most δ(H(U)+H(V)). In the case
where one entropy is ≥h_2(η) and the other ≤τ=δ h_2(η),
use the minimum bound. In all remaining cases either both
entropies are small or both exceed τ, where the minimum is
≤H(U)H(V)/τ. This proves uniformly
  D ≤ δ(H(U)+H(V))+H(U)H(V)/τ_δ.

## Sum entropy over valuation shifts

For a finite rational random variable Z choose a common
valuation origin so all its p-adic lower prefixes are defined
as for p-adic integers. Let e_Z(k) be the mean conditional
entropy of digit k given its own lower digits (extend by zero
below the origin). Only finitely many prefix refinements
have nonzero entropy, and ∑_k e_Z(k)=H(Z).
For independent X,Y, conditioning on both lower prefixes fixes
the incoming carry and preserves independence of the two digits.
The lower sum prefix is determined by these prefixes. Applying
the digit inequality and summing the entropy chain rule gives
  H(X)+H(Y)−H(X+Y)
  ≤δ(H(X)+H(Y)) + τ_δ^(−1) ∑_k e_X(k)e_Y(k).
The product factorizes because the realized separate prefixes
are independent. A p-adic similarity of shift h moves the
entire prefix partition tree by h, hence moves this entropy
profile by h regardless of carries or how the digits are renamed.
In particular for dilations by distinct valuation shifts, the
sum of all the correlation remainders is at most
τ_δ^(−1) H(X)H(Y).

Take Y uniform on A and X_h uniform on D_h, independent of Y.
Apply the inequality to φ_h(X_h)+Y, a subset of A+A.
Put λ_h=|D_h|/n. Its entropy deficit is at least
(ε/2) log n. At every depth λ_h e_(X_h)(k)≤e_Y(k):
condition on membership in D_h in addition to the prefix,
which can only reduce the conditional entropy of Y's digit.
Taking δ=ε/8 gives
  (ε/4) λ_h log n ≤ τ_δ^(−1) ∑_k e_Y(k−h)e_Y(k).
Now sum over h; the sum of all nonnegative shifted correlations
is precisely (log n)². This gives the claimed weighted inverse.

For example, if A=⋃_(0≤j<L) r^j B with r≠1 positive rational,
no assumptions on B, choose the lower half of that union as D.
It has at least n/2 elements since A is covered by it and
one translate by a power of r. At each of ≍L consecutive
powers of r it maps into A. Choose a prime with v_p(r)≠0,
so the resulting shifts are distinct. If L/log n grows
without bound, the inverse excludes |A+A|≤n^(2−ε) for each
fixed ε. This includes arbitrary overlaps in that union and
does not impose a common multiplicative rank.

## A variant for unrelated valuation slices

Write the lower part of A as disjoint slices p^i B_i with B_i
p-adic units, below all valuations in an upper set of size n_H.
Let n_L be the lower size, w_i=|B_i|/n_L, X_i uniform on B_i,
and Y uniform on the upper part. For a fixed threshold τ let
b_i(k) be the probability that the realized conditional digit
entropy of X_i exceeds τ. Set R_τ=sup_k ∑_i w_i b_i(k−i).
The proof of the local inequality also gives
D≤δ(H(U)+H(V))+1_{HU>τ}1_{HV>τ}; just use the loss bound
when one entropy is small and the conditional uncertainty
bound ≤1 is only needed for binary digits. For p=2, averaging
losses over slices gives ≤2δ log n+R_τ H(Y)/τ.
Different lower slices produce disjoint sum supports with Y
by their output valuation. Jensen then yields
 |A+A|≥n_L n_H · 2^(−2δ log n−R_τ log n/τ)   (p=2).
Thus when both sizes are n^(1−o(1)) and R_τ=o(1) for every fixed
τ the bound is near quadratic. If all normalized slices are
binary prefix-tree isometric, their b_i are identical, and
R_τ≤max_i w_i·log(n)/τ. This illustrates the direct digit
mechanism beyond a common exact slice. The main similarity
inverse above holds at every prime and uses the entropy-product
bound, not the binary indicator bound.
