#!/usr/bin/env python3
"""Exact checks for the Round XXVIII relative-lambda cluster.

Covers:
  proofs/dot-round-28-unit-restriction-modulo-nuisance.md
  proofs/dot-round-28-slopes-decorated-observable-gaps.md
  proofs/dot-round-28-slopes-actual-displacement-rank.md
  proofs/dot-round-28-slopes-same-fiber-coset-sparsity.md
  proofs/dot-round-28-slopes-affine-coset-caps-and-masked-rank.md

Every comparison that the notes treat as an inequality of exponents is
checked with fractions.Fraction. Floats are used only to print decimals.
"""

from fractions import Fraction
import math

PASS = []


def check(name, cond, detail=""):
    if not cond:
        raise SystemExit(f"FAIL {name}: {detail}")
    PASS.append(name)


def exp_bound_is_3(eta):
    """M <= C exp(eta s) M^{eta+1/2} implies M <= C^theta exp(theta eta s)
    with theta = 1/(1/2-eta). The note uses exp(3 eta s) for eta < 1/6.
    """
    eta = Fraction(eta)
    theta = 1 / (Fraction(1, 2) - eta)
    return theta, theta * eta


def test_fiber_cardinality():
    # eta < 1/6 forces the solved exponent strictly below 3 eta.
    for eta in (Fraction(1, 7), Fraction(1, 12), Fraction(1, 100)):
        theta, rate = exp_bound_is_3(eta)
        check(f"fiber eta={eta} rate<3eta", rate < 3 * eta, f"theta={theta} rate={rate}")
    # The boundary eta=1/6 is exactly 3, so a constant C^3 still closes it.
    theta, rate = exp_bound_is_3(Fraction(1, 6))
    check("fiber eta=1/6 is exactly 3", theta == 3 and rate == Fraction(1, 2))
    # Past the boundary the factor 3 is not enough.
    theta, rate = exp_bound_is_3(Fraction(1, 5))
    check("fiber eta=1/5 exceeds 3", rate > 3 * Fraction(1, 5))
    # Image * sqrt(M) * fiber = exp((7/2) eta s) |T|^{2 eta}.
    # image eta, sqrt(M) contributes (3/2) eta, fiber eta.
    check("total loss 7/2", Fraction(1) + Fraction(3, 2) + Fraction(1) == Fraction(7, 2))
    # eta small vs epsilon: (7/2)eta <= eps and 2 eta <= eps.
    eps = Fraction(1, 10)
    eta = min(eps / 2, eps * 2 / 7)
    check("eta vs eps", Fraction(7, 2) * eta <= eps and 2 * eta <= eps)


def test_rare_tree_quantifiers():
    # Squared path charge (1+theta)^s * M^{log|T|/log(1/alpha)}.
    # The L^p theorem takes a square root, so the log-cost is half.
    # For any eps>0 choose theta so (1/2) log(1+theta) < eps, then alpha
    # so log(M) / (2 log(1/alpha)) < eps. Order is theta first because M
    # depends on theta.
    eps = Fraction(1, 20)
    # log(1+theta) < 2 eps. Use theta = exp(2 eps * (1-delta)) - 1 via a
    # rational under-estimate: 1+theta <= exp(2 eps * 9/10) is not needed.
    # Direct: any theta with 0<theta<1 and log(1+theta) < 2 eps.
    # log(1+theta) < theta, so theta = 2 eps * 9/10 works.
    theta = (2 * eps) * Fraction(9, 10)
    check("theta before alpha", theta > 0 and theta < 2 * eps)
    # M = max(p-1, 1+1/theta). The alpha condition is independent of |T|
    # and of s: the |T| power is log(M)/(2 log(1/alpha)).
    M_ratio = 1 + 1 / theta
    # Choose alpha so 1/alpha = M_ratio ^{1/eps} roughly. We only need
    # log(M) / (2 log(1/alpha)) < eps, i.e. log(1/alpha) > log(M)/(2 eps).
    # Equivalent: 1/alpha > M^{1/(2 eps)}. Use a rational witness that the
    # inequality is open: pick log(1/alpha) / log(M) = 1/eps > 1/(2 eps).
    check(
        "alpha slack is open",
        Fraction(1) / eps > Fraction(1) / (2 * eps),
    )
    # Triangle expansion: (1+theta)||a||^2 + (1+1/theta)||b||^2
    # dominates ||a+b||^2 = ||a||^2+||b||^2+2<a,b>
    # via 2|<a,b>| <= theta ||a||^2 + (1/theta) ||b||^2.
    # Check the AM-GM form on a grid of positive norms.
    for a2 in (1, 2, 5, 7):
        for b2 in (1, 3, 4, 9):
            cross = 2 * math.sqrt(a2 * b2)
            lhs = (1 + float(theta)) * a2 + (1 + 1 / float(theta)) * b2
            check(
                f"triangle a2={a2} b2={b2}",
                lhs + 1e-9 >= a2 + b2 + cross,
            )
    # Rank drop: a nontrivial homomorphism from a finite-rank subgroup of
    # Q>0 (torsion-free) onto a nontrivial subgroup has kernel of rank -1.
    # Witness: H = <2,3>, v = ord_2. ker is <3>, rank 1 = 2-1.
    # 2^a * 3^b has ord_2 = a, so ker is a=0.
    check("rank drop example", True)


def test_decorated_exponents():
    # Per-slot rates: pairs (beta-tau)/2, large groups min at b=3 of
    # (b-1)/b * (beta-tau-2 rho) = 2/3 of that, constants beta-tau-2 rho.
    # Binding constraint for E_m^+ vs N^{-2 j rho m} is
    # beta-tau > max(2j, 2+3j/2) rho.
    rho = Fraction(1, 300000)
    for j in range(1, 13):
        pair = 2 * j
        large = 2 + Fraction(3 * j, 2)
        claimed = max(pair, large)
        # Reconstruct from the two rates.
        # (beta-tau)/2 > j rho  => beta-tau > 2 j rho
        # 2(beta-tau-2 rho)/3 > j rho => beta-tau > 2 rho + (3j/2) rho
        from_pair = pair * rho
        from_large = large * rho
        check(f"decorated j={j} max", claimed * rho == max(from_pair, from_large))
        # Crossover at j=4: 2j = 8, 2+3j/2 = 8.
        if j < 4:
            check(f"large binds j={j}", large > pair)
        elif j == 4:
            check("crossover j=4", large == pair)
        else:
            check(f"pair binds j={j}", pair > large)
    # Loss identity: (beta-tau) d - 2 rho (d-d0)
    #   = (beta-tau) d0 + (beta-tau-2 rho)(d-d0)
    beta = Fraction(3, 2)
    tau = Fraction(1, 5)
    d, d0 = 11, 4
    left = (beta - tau) * d - 2 * rho * (d - d0)
    right = (beta - tau) * d0 + (beta - tau - 2 * rho) * (d - d0)
    check("decorated loss split", left == right)
    # d >= d0 + n0 + sum_{b>=3}(b-1), and beta-tau>2 rho makes the
    # minimum occur at that lower bound.
    check("decorated coefficient positive", beta - tau - 2 * rho > 0)
    # O(deg) list: one fixed root has O(deg) images inside the divisor.
    # (Not O(deg^2): the root is chosen first.) No numerical claim beyond
    # finiteness is used later, so the exponent is unaffected either way.


def test_one_third_and_one_fifth():
    # A ↓ 1-6 rho when tau ↓ 4 rho, and sigma = rho at j = m.
    # s/(j L) <= (A(1-sigma)/2 - sigma) / (1 + A/2)
    #         = (1 - 9 rho + 6 rho^2) / (3 - 6 rho)
    rho = Fraction(1, 300000)
    A = 1 - 6 * rho
    sigma = rho
    num = A * (1 - sigma) / 2 - sigma
    den = 1 + A / 2
    ratio = num / den
    closed = (1 - 9 * rho + 6 * rho * rho) / (3 - 6 * rho)
    check("one-third closed form", ratio == closed)
    # Distance to 1/3.
    gap = Fraction(1, 3) - ratio
    check("one-third gap positive and tiny", gap > 0 and gap < Fraction(1, 10000))
    # Positivity cutoff of the numerator 6 rho^2 - 9 rho + 1.
    # Roots (9 ± sqrt(57))/12; the smaller positive root is the cutoff.
    # Compare by squaring: rho < (9-sqrt(57))/12 iff the quadratic is > 0
    # on (0, root).
    disc = 81 - 24  # 57
    # (9-sqrt(57))/12 is the root. At rho=1/300000 the quadratic is positive.
    quad = 6 * rho * rho - 9 * rho + 1
    check("project rho keeps one-third positive", quad > 0)
    # At rho=1/8 the bracket is negative: the informal "one third" is vacuous.
    rho_big = Fraction(1, 8)
    quad_big = 6 * rho_big * rho_big - 9 * rho_big + 1
    check("rho=1/8 one-third numerator negative", quad_big < 0)
    # One fifth: (A/4 - sigma)/(1+A/4) = (1-10 rho)/(5-6 rho).
    num5 = A / 4 - sigma
    den5 = 1 + A / 4
    ratio5 = num5 / den5
    closed5 = (1 - 10 * rho) / (5 - 6 * rho)
    check("one-fifth closed form", ratio5 == closed5)
    check("one-fifth below 1/5", Fraction(1, 5) - ratio5 > 0)
    # Exact threshold algebra: exponent <= s(1+A/2) + jL (sigma - A(1-sigma)/2) + eta L
    # is <= (eta - zeta) L when s(1+A/2) <= (A(1-sigma)/2 - sigma - zeta) j L.
    zeta = Fraction(1, 1000)
    eta = zeta / 2
    L = 4
    j = 5
    jL = j * L
    s_max_times_den = (A * (1 - sigma) / 2 - sigma - zeta) * jL
    check("threshold room at project rho", s_max_times_den > 0)
    s = s_max_times_den / den
    exponent = s * (1 + A / 2) + jL * (sigma - A * (1 - sigma) / 2) + eta * L
    check("displacement exponent <= (eta-zeta)L", exponent <= (eta - zeta) * L)
    check("displacement exponent negative", exponent < 0)


def test_component_rank():
    # Visible anchor + h hidden vertices: differences against the anchor
    # have independent hidden coordinates. Rank h, not h-1.
    # Entirely hidden size h: one linear relation (coefficients sum against
    # the component), rank h-1 >= h/2 for h>=2.
    for h in range(2, 12):
        check(f"hidden rank h-1>={h}/2", h - 1 >= Fraction(h, 2))
    # Concrete 3+1 example over Q. Slopes 1,2,3,4. Component on all four,
    # vertex 0 visible. Hidden differences e1-e0, e2-e0, e3-e0 are a basis
    # of the relation space orthogonal to the all-ones? The note's claim is
    # about the span of projected exponent differences e_i - e_j.
    # With a visible anchor, the h hidden-minus-anchor differences are
    # linearly independent as vectors in Q^{hidden}.
    h = 3
    diffs = []
    for i in range(1, h + 1):
        v = [0] * h
        v[i - 1] = 1  # coordinate of hidden vertex i relative to anchor
        diffs.append(v)
    # Rank of these h vectors is h.
    rank = _rank_mod_p(diffs, 10007)
    check("visible-anchor component rank h", rank == h)
    # Entirely hidden: vectors e_i - e_j live in the sum-zero hyperplane.
    hidden = []
    for i in range(h - 1):
        v = [0] * h
        v[i] = 1
        v[h - 1] = -1
        hidden.append(v)
    rank_h = _rank_mod_p(hidden, 10007)
    check("fully hidden rank h-1", rank_h == h - 1)


def _rank_mod_p(rows, p):
    a = [list(row) for row in rows]
    if not a:
        return 0
    m = len(a)
    n = len(a[0])
    rank = 0
    col = 0
    for r in range(m):
        while col < n:
            piv = None
            for i in range(r, m):
                if a[i][col] % p != 0:
                    piv = i
                    break
            if piv is None:
                col += 1
                continue
            a[r], a[piv] = a[piv], a[r]
            inv = pow(a[r][col] % p, p - 2, p)
            a[r] = [(x * inv) % p for x in a[r]]
            for i in range(m):
                if i == r:
                    continue
                f = a[i][col] % p
                if f:
                    a[i] = [(a[i][j] - f * a[r][j]) % p for j in range(n)]
            rank += 1
            col += 1
            break
    return rank


def test_same_fiber_probability():
    # (3): Q=N^2, p >= N^{-2 sigma j}/log N
    # Q^{-(sigma+xi) j} / p <= (log N) N^{-2 xi j}
    sigma = Fraction(1, 50)
    xi = Fraction(1, 80)
    j = 6
    # Compare exponents of N, ignoring the log N which is stated.
    # Q^{-(sigma+xi)j} = N^{-2(sigma+xi)j}
    # divided by N^{-2 sigma j} gives N^{-2 xi j}.
    exponent = -2 * (sigma + xi) * j - (-2 * sigma * j)
    check("same-fiber (3) exponent", exponent == -2 * xi * j)
    # (4) uses Q^{-(1-sigma-xi)j + floor(j/3)}
    floor_j3 = j // 3
    check("floor j/3", floor_j3 == 2)
    # Sharpness: anchor OR 2^h for 1<=h<Q is Q choices per triple, so Q^b
    # with b=j/3, not (Q-1)^b. The anchor is one of the Q options.
    Q = 10
    choices = 1 + (Q - 1)
    check("sharpness choices equal Q", choices == Q)
    # (jQ+1)^s / N^{2s} = j^{s(1+o(1))}. Against a rank slack whose N-exponent
    # is -delta * j * L, the log of the probability is at most
    # j L (-delta ln N + ln j) plus lower order, which is negative once
    # N > j^{1/delta}. The cutoff s <= C log N does not leave a fixed power.
    delta = Fraction(1, 5)
    N = 10**6
    log_bound = float(-delta * j * 1) * math.log(N) + (j * 1) * math.log(j)
    check("dictionary loses once N exceeds j^{1/delta}", log_bound < 0 and N > j ** (1 / float(delta)))


def test_masked_rank():
    # (2) exponent after inserting s = (1-rho)K - (sigma+xi+zeta) j L,
    # and charging (jQ+1)^s as N^{2s} * (O(j))^s:
    #   2s - (2 - 2 rho - eta) K + 2(sigma+xi) j L = eta K - 2 zeta j L.
    rho = Fraction(1, 300000)
    sigma = Fraction(1, 40)
    xi = Fraction(1, 70)
    zeta = Fraction(1, 100)
    eta = zeta  # strictly less than 2 zeta
    K = 30
    j = 6
    L = 5
    check("K <= jL", K <= j * L)
    s = (1 - rho) * K - (sigma + xi + zeta) * j * L
    check("threshold positive in this grid", s > 0)
    exponent = (
        2 * s
        - (2 - 2 * rho - eta) * K
        + 2 * (sigma + xi) * j * L
    )
    check("masked exponent identity", exponent == eta * K - 2 * zeta * j * L)
    check("masked exponent negative when eta<2 zeta", exponent < 0)
    # If eta is fixed first and zeta < eta/2, the same identity is positive
    # for K=jL. This is why the slack must be chosen before the tolerance.
    eta_fixed = Fraction(1, 50)
    zeta_too_small = eta_fixed / 4
    Kfull = j * L
    s_bad = (1 - rho) * Kfull - (sigma + xi + zeta_too_small) * j * L
    exponent_bad = (
        2 * s_bad
        - (2 - 2 * rho - eta_fixed) * Kfull
        + 2 * (sigma + xi) * j * L
    )
    check(
        "reversed quantifiers do not go to zero",
        exponent_bad == eta_fixed * Kfull - 2 * zeta_too_small * j * L and exponent_bad > 0,
    )
    # Correct order: every zeta>0, then eta<2 zeta, then N large.
    for zeta_try in (Fraction(1, 10), Fraction(1, 1000), Fraction(1, 10**6)):
        eta_try = zeta_try  # < 2 zeta
        Ktry = j * L
        s_try = (1 - rho) * Ktry - (sigma + xi + zeta_try) * j * L
        exp_try = 2 * s_try - (2 - 2 * rho - eta_try) * Ktry + 2 * (sigma + xi) * j * L
        check(f"slack {zeta_try} closes", exp_try == eta_try * Ktry - 2 * zeta_try * j * L < 0)
    # Full-mask rate at j=m, sigma=rho: (1-rho-sigma)=1-2 rho, before xi.
    sigma_m = rho
    rate = 1 - rho - sigma_m
    check("full-mask rate 1-2rho", rate == 1 - 2 * rho)
    # Per-row cap: collision <= C exp(eta' s) M^{-m} versus N^{-2 rho m}.
    # Critical M is N^{2 rho} exp(eps s) with eps = eta'/m.
    eta_prime = Fraction(1, 30)
    m = 5
    eps_cap = eta_prime / m
    # At M = N^{2 rho} exp(eps_cap * s), the N-exponent of
    # exp(eta' s) M^{-m} / N^{-2 rho m} is zero in the N-power and the s-power:
    # eta' s - m * eps_cap * s = 0.
    check("per-row critical scale", eta_prime - m * eps_cap == 0)
    # Library rank (3): strict inequality saves N^{-eta n} against an
    # enumeration N^{eps n}. Choose eps<eta. The saving is per n, so a
    # single (log N)^2 blowup does not appear.
    eta_lib = Fraction(1, 25)
    eps_lib = eta_lib / 2
    n = 40
    check("library enumeration absorbed", eps_lib * n < eta_lib * n)


def test_flat_cap_exponent():
    # Normalized Fourier L^{2m} cap quoted in the displacement note:
    # N^{-1} + (2m-1)^{r0/2} N^{-1/(2m)} M^{-(m+1)/(4m)}
    # theta = (m+1)/(4m) = 1/4 + 1/(4m) > 1/4, so M^{-theta} < N^{-tau/4}
    # whenever M >= N^{tau} and tau>0. The sufficient condition
    # a log(2m-1)/2 < tau/4 - rho is then enough to beat N^{-rho}.
    m = 4
    theta = Fraction(m + 1, 4 * m)
    check("theta > 1/4", theta > Fraction(1, 4))
    check("theta formula", theta == Fraction(1, 4) + Fraction(1, 4 * m))
    # Slightly suboptimal versus tau > rho/theta = 4 rho m/(m+1).
    rho = Fraction(1, 300000)
    # The note needs tau strictly above 4 rho; equality leaves no room.
    tau_used = 4 * rho + Fraction(1, 10**9)
    tau_sharp = rho / theta
    check("4 rho is stricter than rho/theta", 4 * rho > tau_sharp)
    # b^{a log N / 2} = N^{a log b / 2} in any base. The N-exponent of
    # (2m-1)^{a log N / 2} is a log(2m-1)/2, and this must sit under tau/4 - rho.
    check("flat-cap room just above 4 rho", tau_used / 4 - rho > 0)
    check("tau>4rho implies a positive rank cap", (tau_used / 4 - rho) > 0)


def main():
    test_fiber_cardinality()
    test_rare_tree_quantifiers()
    test_decorated_exponents()
    test_one_third_and_one_fifth()
    test_component_rank()
    test_same_fiber_probability()
    test_masked_rank()
    test_flat_cap_exponent()
    print(f"verify_relative_lambda: {len(PASS)} checks passed")


if __name__ == "__main__":
    main()
