# Round IX: Slope expansion with both product labels fixed

**PROVEN.** Fix p,q>0 with p≠q, and let D_p={a∈A:p/a∈A}, r_p=|D_p|. For a∈D_p,d∈D_q put c=p/a,b=q/d and define the actual two-cycle slope u=(a+d)/(b+c). It equals F(a,d)=ad(a+d)/(qa+pd). If r=min(r_p,r_q), then for any list L of candidate slopes, uniform independent a,d satisfy
`
 Pr[u∈L] ≪ r^(−6/7) max(r,|L|)^(4/7) + sqrt(max(r,|L|))/r.
`
In particular ≥c r^(3/2) values occur. Under a product deficit |AA|≤n^(2−δ), on almost all actual four-cycles no per-(p,q) list of n^(3δ/2−ε) slopes captures a positive fraction. Indeed for independent actual products, r_p,r_q≥n^(δ−η) except probability ≤2n^(−η), and p=q has mass ≤1/n. Take η sufficiently small in terms of ε. No restrictions on heights enter.

Proof. The rational graph of F has defining polynomial (qa+pd)u−ad(a+d), primitive and irreducible since its leading and constant coefficients are coprime for p≠q (the linear form is not proportional to a, d, or a+d). It depends on all three coordinates. If it locally encodes an additive group law, then nonzero partial derivatives imply ∂_a∂_d log(F_a/F_d)=0 on an open set. Direct differentiation gives
`
 F_a/F_d = R(t)=(q t²+2p t+p)/(t(q t²+2q t+p)),   t=a/d .
`
The mixed derivative condition is exactly (t(log R)')'=0, so R must be a power of t up to a constant. This conclusion applies locally via rational differentiation; tR'/R is then a constant rational function globally. Since R~1/t at both zero and infinity that power is 1/t with constant 1, forcing p=q. The [Solymosi–Zahl real grid theorem](https://arxiv.org/pdf/2211.13294), Theorem 1.4, therefore applies. Randomly restrict the two input lists to uniform r-element subsets and pad a smaller output list to r. Apply the theorem to sizes r,r,max(r,|L|) and average the resulting normalized bound; every input pair has unchanged relative weight. This gives the claimed inequality. At p=q the map reduces to ad/p and is group type.

## All product-pair fibers combined

Write N_(p,q)(u) for its multiplicity and C(p,q)=∑_u N². Another estimate, better adapted to unequal side sizes, is
`
 C(p,q) ≪ (m h)^(4/3)+m²+h²,  C(p,q)≤mh min(m,h),   m=r_p,h=r_q,  p≠q.
`
Strict monotonicity in either input gives the second. For the first take curves Γ_(a,a') given by F(a,x)=F(a',y) in the positive quadrant, a≠a'. Each is a smooth analytic graph on all x>0. As x→∞, F(a,x)=(a/p)x+((p−q)/p²)a²+O(1/x). Therefore its graph slope and intercept at infinity determine a,a': slope a/a', intercept ((p−q)/p)(a²−a'²)/a'. No two such graphs agree on a positive subarc. Clearing denominators gives degree ≤3 and the equations are nonsingular on their positive branches, so Bézout bounds pairwise positive intersections by 9. Two distinct off-diagonal points determine at most 9 curves by the identical dual argument F_(p,q)(a,x)=F_(q,p)(x,a); diagonal points lie on none. Apply the [Pach–Sharir two-degrees-of-freedom incidence theorem](https://doi.org/10.1017/S0963548397003192) to ≤m² curves and ≤h² points and add the mh repeated-input pairs.

For the unconditional collision count of the full observable (p,q,u), sum C(p,q) over product pairs. The diagonal costs ∑r_p³≤n⁴. By symmetry for m≤h the off-diagonal estimates combine to give O((mh)^(4/3)+min(h²,m²h))≤O((mh)^(4/3)+mh^(3/2)). Thus the total is O(n^(14/3)) as ∑r_p=n²,r_p≤n. The joint observable supports Ω(n^(10/3)) distinct values. Neither this bound nor the individual pair expansion controls the number of different per-pair lists under both support deficits. [A companion note](integer-round-9-projective-companions.md) gives exact linear large fibers at one prescribed slope despite two fixed distinct products.
