# Round XX: off-axis mixed-switch pencils and the smaller-shore overlap alternative

**PROVEN.** A refinement of the [Round XIX weighted mixed-switch moment](integer-round-19-mixed-switch-moment.md), based only on the rich-grid-line inverse already used there. It separates off-axis concurrency from parallel and axis pencils; the latter necessarily encode a genuinely rich additive or multiplicative direction on the physical smaller shore. No height assumptions, no full external sum–product theorem.

## 1. Uniform off-axis power saving

There are absolute constants κ>0 and C_0 such that, for every set U of m positive rational numbers and any fixed rational a,b with b≠0,
$$
 |\{(u,i,j)\in U^3:i=u-a+(b/u)j\}|\le C_0m^{2-\kappa}.
$$
The same holds for real nonzero U. The equations define one line for each u on U×U:
$$
 y=(b/u)x+u-a.
$$
All slopes differ (b≠0), and no three distinct lines can pass through a point (x,y), because u must solve the nonzero monic quadratic u²−(a+y)u+bx=0. Thus the maximum parallel count is one and maximum concurrent count two.

Here are the quantitative details using B. Murphy, [*Upper and lower bounds for rich lines in grids*, Theorem 4](https://arxiv.org/pdf/1709.10438), complex case in the same form as Round XIX. If the total count exceeds m^{2−ε} with ε>0 fixed sufficiently small, at least (1/2)m^{1−ε} of the lines have ≥(1/2)m^{1−ε} actual grid points: the other at most m lines contribute ≤(1/2)m^{2−ε}, and each line has at most m grid points. With α≥(1/2)m^{−ε} the theorem, for a fixed sufficiently large integer J with C/J<1/4 and then sufficiently small ε satisfying ε2^J<1/2 and ε(1+C2^J)<1/4, gives a parallel or concurrent subfamily of at least
$$
 \gg_J m^{1-\varepsilon-C2^J\varepsilon-C/J}>2
$$
for large m. Its size condition (α/2)^{2^J}≥1/m holds by the choice of ε. Contradiction. Absorb bounded m and constant factors in C_0 and take κ=ε (or any smaller positive constant). This proof imposes no restrictions on a or b or grid arithmetic.

## 2. Weighted true-switch moment with explicit exceptional pencils

Let U,V be finite sets of positive rationals, m=|U|, M=|V|, and G⊂U×V any actual pair graph. For every retained edge (u,v), count its genuine sum alternatives (i,v') with i≠u, and genuine product alternatives (j,v'') with j≠u, in the SAME G. Denote the counts by r_+^*(u,v),r_×^*(u,v). These exclude the unchanged alternative, so all resulting shifts and ratios below are nonidentity. Set
$$
 \Omega_*=(m^3M)^{-1}\sum_{(u,v)\in G}r_+^*(u,v)r_\times^*(u,v).
$$
Define actual within-shore maximum overlaps
$$
 H_+(U)=\max_{a\ne0}|U\cap(U+a)|,\qquad
 H_\times(U)=\max_{q>0,\ q\ne1}|U\cap qU|,\quad
 H=\max(H_+,H_\times).
$$
When m=1 the maximum is interpreted as 0 and Ω_*=0.

Fixing the ordered physical source/alternative triple (u,i,j), its simultaneous real anchors v∈V map injectively to points of V×V on the line
$$
 y=(u/j)(x-(u-i)).
$$
The total ordered triple-anchor mass is Ω_*m³M. As before at least Ω_*m³/2 triples each have ≥Ω_*M/2 anchors. Let each distinct resulting rich line have weight its number of these triples. For any parallel class the slope q=u/j is nonidentity, so at most mH_× triples contribute. For any concurrent pencil through (a,b), the equation is i=u−a+(b/u)j. If b≠0, §1 bounds all such triples by C_0 m^{2−κ}; if b=0 this reduces to i=u−a, and a≠0 since i≠u. Such an axis pencil contributes at most mH_+ triples. These bounds hold even with duplicated line names and arbitrary edge deletions. The exceptional axis is actual: we do not use the nonzero-b estimate at b=0.

Partition the line weights into dyadic bins. One bin carries ≫Ω_*m³/log(2m) triples, and every pencil in that bin occupies a fraction at most
$$
 \ll \frac{\log(2m)}{\Omega_* m}
           \max\{H/m,m^{-\kappa}\}
$$
of its distinct lines (weights differ by a factor at most two). Applying the Murphy theorem as in XIX yields, whenever Ω_*>0 and (Ω_*/4)^{2^J}≥1/M,
$$
 (\Omega_*/4)^{C2^J}M^{-C/J}
 \ \ll\ 
 \frac{\log(2m)}{\Omega_* m}\max\{H/m,m^{-\kappa}\}.                 \tag{★}
$$
In particular whenever the left side exceeds C m^{-1−κ}log(2m)/Ω_* (with the absolute hidden constant), one obtains the explicit real direction lower bound
$$
 H\gg \frac{\Omega_* m^2}{\log(2m)}
                (\Omega_*/4)^{C2^J} M^{-C/J}.
$$
Thus the line inverse yields a genuinely rich nontrivial ratio or difference direction in U, rather than an arbitrary concurrent pencil with no physical meaning. Indeed the supplied pencil class of comparable triple weight must be parallel or lie on the axis if the off-axis cap is surpassed.

Uniform near-threshold consequence. If m,M≤n, each retained actual edge has both true (including unchanged) degrees ≥n^s for a fixed s>0, and density ≥1/2, then Ω_*≫n^{2s}/m². Choose J large and m≤n^{s+e} with e small relative to s,κ,J. Equation (★) imposes an overlap lower bound in the regime before the original XIX contradiction, or independently can improve the shore-size obstruction when H≤m^{1−η} is supplied. In any quantitative use retain Ω_* and the actual size antecedent of (★); there is no claim that near-threshold leaves are forced to exist after any transcript.

## 3. Residual moment and heavy-switch mass

The same proof works after forbidding *any specified family* of source differences a=u−i and of source ratios q=u/j in the two respective switch lists at every actual edge. Indeed the selected triples are a subset of the previous ones; the parallel and axis weights are bounded by mH_×,res and mH_+,res, with H_res now the largest within-U multiplicity among the allowed labels. Off-axis bounds are unchanged. In particular forbid all directions of multiplicity >m^{1−η}. With Ω_res defined using the residual switches and θ=min(η,κ), (★) implies
$$
 \Omega_{\rm res}^{1+C2^J}\ll_J
 M^{C/J}m^{-1-\theta}\log(2m)
$$
whenever the same size condition holds. Below that condition Ω_res<4M^{-1/2^J}, which is already an explicit upper bound. Hence large original simultaneous-switch moment must carry genuine mass on switches whose **actual smaller-shore** direction is heavy (as defined here). Quantitatively the drop of the two products of switch counts upon deleting such directions equals r_+^*r_×^*−r_+^{res}r_×^{res}; sum over actual source pairs. This measures the union of simultaneous switch choices with at least one forbidden direction, without double counting those where both are forbidden. This residual conclusion is stronger than existence of a single direction and does not assume the two neighbor processes are probabilistically independent.

The improvement over XIX should be understood in the band of parameters between the refined threshold with θ>0 and the original threshold θ=0; above the old threshold the earlier contradiction already applies. It is not a new inference about leaves whose existence is unknown.

## 4. Remaining issue

The off-axis improvement is unconditional but axis pencils and parallels can be large in actual sets. Neither of the two support deficits alone guarantees H≤m^{1−η} for a fixed η. Further, a mixed rectangle's full support bound is not automatically a comparable doubling bound for its individual smaller shore. One can now combine (★) with actual overlap entropy estimates and residue-refinement identities, but it does not by itself force efficient descent or rule out arbitrary simultaneous deficits. This sharpens the universal physical mixed-switch mechanism rather than asserting a new complete sum–product exponent.
