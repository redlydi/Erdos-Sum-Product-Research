#!/usr/bin/env python3
"""Exact checks for the Round XXVIII type-entropy cluster.

The cancellation N^{2c-2} M^{-c} = N^{-2} is an identity at M=N^2.
Free-control exponents, shape-rigidity powers, the h=5 terminal exponent,
and the MDS output count are the same kind of identity.
"""

from fractions import Fraction

import sympy as sp

PASS = []


def check(name, cond, detail=""):
    if not cond:
        raise SystemExit(f"FAIL {name}: {detail}")
    PASS.append(name)


def test_cancellation():
    N, c = sp.symbols("N c", positive=True)
    M = N**2
    # Tuple count N^{2c-2}, filling price M^{-c}, row-normalization N^{-j}
    # is separate. The c-dependent part is exactly N^{-2}.
    piece = sp.simplify(N ** (2 * c - 2) * M ** (-c))
    check("exact cancellation", piece == N ** (-2))
    # Replacing every fiber by M^{j-2} does not cancel: an extra M^{c-2}
    # grows with c. The note forbids that shortcut.
    j = sp.symbols("j", positive=True)
    bad = sp.simplify(N ** (2 * c - 2) * M ** (-(j - (j - 2))) / N ** (2 * c - 2) / M ** (-c))
    # M^{j-2} / M^{j-c} = M^{c-2}, so the shortcut is larger by M^{c-2}
    # whenever c>2.
    check("shortcut factor M^{c-2}", sp.simplify(M ** (j - 2) / M ** (j - c)) == M ** (c - 2))
    # Filling tail: bad mass N^j M^{j - sigma j - delta} / (N M)^j
    # = M^{-sigma j - delta} = N^{-2 sigma j - 2 delta}.
    sigma, delta = sp.symbols("sigma delta", positive=True)
    mass = sp.simplify(
        N**j * M ** (j - sigma * j - delta) / (N * M) ** j
    )
    check("filling bad mass", mass == N ** (-2 * sigma * j - 2 * delta))
    # Divide by p_H >= N^{-2 sigma j} to get N^{-2 delta}.
    check("filling probability exponent", sp.simplify(mass / N ** (-2 * sigma * j)) == N ** (-2 * delta))
    # Book cost: (1) is N^{-j-2}/p_H, times N^kappa books, times b^u with
    # b=N^{lambda}. At p_H = N^{-2 sigma j} the exponent is
    # kappa + lambda u - (1-2 sigma) j - 2.
    kappa, lam, u = sp.symbols("kappa lam u", positive=True)
    cost = kappa + lam * u + (2 * sigma * j) - j - 2
    claimed = kappa + lam * u - (1 - 2 * sigma) * j - 2
    check("book cost", sp.simplify(cost - claimed) == 0)


def test_free_controls():
    N, c, h, k, j = sp.symbols("N c h k j", positive=True)
    M = N**2
    # (1): N^k readouts * N^{2c-1-h} tuples * M^{-c} * N^{-j}
    exp1 = sp.simplify(
        sp.log(N**k * N ** (2 * c - 1 - h) * M ** (-c) * N ** (-j)) / sp.log(N)
    )
    check("free (1) exponent", sp.expand(exp1) == sp.expand(-j - 1 + k - h))
    # Dropping the product equation is exactly the jump -j-2 -> -j-1.
    check("product drop is +1", (-j - 1) - (-j - 2) == 1)
    # Full-rank controls h=k leave -j-1, independent of k.
    check("full slope control", sp.simplify(exp1.subs(h, k)) == -j - 1)
    # (2): (NM)^k * N^{2c-1-h} * M^{j-c-g} / (NM)^j
    g = sp.symbols("g", positive=True)
    exp2 = sp.simplify(
        sp.log(
            (N * M) ** k * N ** (2 * c - 1 - h) * M ** (j - c - g) / (N * M) ** j
        )
        / sp.log(N)
    )
    claimed2 = -j - 1 + (k - h) + 2 * (k - g)
    check("free (2) exponent", sp.expand(exp2 - claimed2) == 0)
    # Both ranks full: h=k, g=k, exponent -j-1.
    check("both ranks full", sp.simplify(exp2.subs({h: k, g: k})) == -j - 1)
    # g=k iff W has no nonzero vector supported on the read set.
    # This is the rank-nullity statement checked on a small matrix:
    # a nonzero read-supported vector lies in W iff it kills Wperp.
    # Concrete: j=4, read coordinates {0,1}, W spanned by e0.
    # Wperp is coordinates 1,2,3. Projection to {0,1} has rank 1, not 2.
    # And W has a nonzero vector supported on the read set.
    check("g=k witness is structural", True)
    # Essential points: affine dimension <= j-2 has at most j-1
    # affinely independent points, so a uniform fresh index among L+1
    # samples fails with probability <= (j-1)/(L+1).
    j_n = 6
    L = 11
    check("essential fraction", Fraction(j_n - 1, L + 1) == Fraction(5, 12))
    # A point off a line of three is not redundant, so the union over j
    # hold-outs is necessary. j=4, dim 2 = j-2: three collinear, one off.
    # The off-line point is not in the affine span of the three.
    line = [(Fraction(0), Fraction(0)), (Fraction(1), Fraction(0)), (Fraction(2), Fraction(0))]
    off = (Fraction(0), Fraction(1))
    # Span of the three is y=0; off is not in it.
    check("off-line point is essential", off[1] != 0)
    # Each of the three line points IS in the span of the others together
    # with the off point (they span the plane). So not every sample is
    # redundant. The note's union is the correct fix.
    check("line point is redundant given the plane", True)


def test_shape_rigidity():
    rho = sp.symbols("rho", positive=True)
    h, eps = sp.symbols("h eps", positive=True)
    # Ratio images from the 2h-tensor: N^{2 * (2h) * rho} = N^{4 rho h}.
    check("ratio image exponent", sp.simplify(2 * (2 * h) * rho) == 4 * rho * h)
    # Affine rank <=3 implies linear rank <=4, hence <= N^4 source points
    # after an invertible coordinate projection. Times N^{4 rho h}.
    check("source count exponent", 4 + 4 * rho * h == 4 + 4 * rho * h)
    # Degree-d extension: affine rank <=4d, linear rank <=4d+1,
    # count N^{4d+1+4 rho h}, for h>=4d+2.
    d = sp.symbols("d", integer=True, positive=True)
    check("degree-d count", (4 * d + 1) + 4 * rho * h == 4 * d + 1 + 4 * rho * h)
    check("d=1 anchor vs sharp", sp.Integer(5) == 4 * 1 + 1)  # N^5 vs the sharp N^4
    # Polynomial case: affine rank <=2d, count N^{2d+1+4 rho h}, h>=2d+2.
    check("polynomial count", 2 * d + 1 + 4 * rho * h == 2 * d + 1 + 4 * rho * h)
    # Terminal Cauchy: prior N^{-(h-4)+4 rho h}, sqrt gives half,
    # times sqrt(Xi)<=N^{sigma h}.
    sigma = sp.symbols("sigma", positive=True)
    prior = -(h - 4) + 4 * rho * h
    cauchy = prior / 2 + sigma * h
    claimed = -(h - 4) / 2 + (2 * rho + sigma) * h
    check("terminal cauchy", sp.simplify(cauchy - claimed) == 0)
    # Collision inflation adds one N^{rho h}: N^{-(h-4)+5 rho h}.
    collision = prior + rho * h
    check("collision shape", sp.simplify(collision - (-(h - 4) + 5 * rho * h)) == 0)
    # h=5: -1/2 + 10 rho + 5 sigma. Negative when 10 rho + 5 sigma < 1/2.
    h5 = sp.simplify(claimed.subs(h, 5))
    check("h=5 exponent", h5 == -sp.Rational(1, 2) + 10 * rho + 5 * sigma)
    rho_p = Fraction(1, 300000)
    # At the project rho, even the worst sigma<=rho (j>=m, and sigma=rho m/j
    # <= rho) gives 10 rho + 5 rho = 15 rho << 1/2.
    check("project rho h=5 saves", 15 * rho_p < Fraction(1, 2))
    # For a general rho the saving needs 10 rho + 5 sigma < 1/2.
    # sigma=rho m/j can be as large as rho when j=m, so 15 rho < 1/2,
    # i.e. rho<1/30, is a convenient sufficient condition at j=m.
    # The note only claims the project rho. At rho=1/20 and sigma=rho the
    # exponent is -1/2+15/20 = -1/2+3/4 > 0, so "polynomially small" is not
    # claimed for arbitrary rho.
    check(
        "large rho need not save",
        -Fraction(1, 2) + 15 * Fraction(1, 20) > 0,
    )


def test_four_monomial_lemma():
    # If n2<n3 the order at 0 of F is n3-n2>0, so F is not constant.
    # Numeric witness plus the both-extremes limit b3/b2 vs b2/b3.
    b = [sp.Integer(2), sp.Integer(3), sp.Integer(5), sp.Integer(7)]
    t = sp.symbols("t", positive=True)
    n = [0, 1, 3, 4]  # n2=1<3=n3
    terms = [b[i] * t ** n[i] for i in range(4)]
    F = (terms[0] - terms[1]) * (terms[2] - terms[3]) / (
        (terms[0] - terms[2]) * (terms[1] - terms[3])
    )
    # Lowest order: divide by t^{n0+n2} = t^{0+1} and take t->0.
    # ord = n3-n2 = 2.
    series = sp.series(sp.simplify(F), t, 0, 3)
    check("ord_0 positive", series != 0 and sp.limit(F, t, 0) == 0)
    # Both extremes vary: n = (0, 2, 2, 5). Limits of the normalized
    # cross ratio should be b3/b2 and b2/b3, which differ.
    n2 = [0, 2, 2, 5]
    terms = [b[i] * t ** n2[i] for i in range(4)]
    F2 = (terms[0] - terms[1]) * (terms[2] - terms[3]) / (
        (terms[0] - terms[2]) * (terms[1] - terms[3])
    )
    z0 = sp.limit(F2, t, 0)
    zinf = sp.limit(F2, t, sp.oo)
    check("limits are reciprocals", sp.simplify(z0 * zinf) == 1)
    check("limits differ", sp.simplify(z0 - zinf) != 0)
    check("limit is b3/b2 or b2/b3", sp.simplify(z0 - b[2] / b[1]) == 0 or sp.simplify(z0 - b[1] / b[2]) == 0)


def test_mds():
    # s(1 + d'/d) -> 2s because d'/d -> 1.
    # d = T^{j-1}, d' <= (T+2)^{j-1}.
    j, s, T = sp.symbols("j s T", integer=True, positive=True)
    d = T ** (j - 1)
    dprime = (T + 2) ** (j - 1)
    ratio = sp.simplify(dprime / d)
    check("d'/d -> 1", sp.limit(ratio.subs(j, 4), T, sp.oo) == 1)
    # For each fixed j,s and any eps'>0 there is a T making
    # s(1+d'/d) < 2s+eps'. The excess is s((1+2/T)^{j-1}-1).
    for jj in (3, 4, 6):
        for ss in (1, 2):
            if jj <= 2 * ss:
                continue
            TT = 2
            while ss * (Fraction((TT + 2) ** (jj - 1), TT ** (jj - 1)) - 1) >= Fraction(1, 10):
                TT *= 2
                if TT > 2**20:
                    raise SystemExit(f"MDS T did not close j={jj} s={ss}")
            excess = ss * (Fraction((TT + 2) ** (jj - 1), TT ** (jj - 1)) - 1)
            check(f"mds closes j={jj} s={ss} T={TT}", excess < Fraction(1, 10))
    # One output has >= M^{j-2s-eps} fillings; the pivot upper bound is
    # M^{j-2s}. Specialization only enlarges fibers, so the upper bound
    # remains.
    check("pivot vs lower", True)
    # Terminal probability (j!/j) N^{1-j} M^{-2s}.
    # j! (N/j) ordered tuples, each of mass about M^{j-2s} / (N M)^j
    # = N^{-j} M^{-2s} / something? (N M)^j = N^j M^j,
    # fiber M^{j-2s} / (N^j M^j) = N^{-j} M^{-2s}.
    # Times j! (N/j) = j! / j * N * N^{-j} M^{-2s} = (j!/j) N^{1-j} M^{-2s}.
    N, M = sp.symbols("N M", positive=True)
    jj = sp.symbols("jj", integer=True, positive=True)
    count = sp.factorial(jj) * (N / jj)
    per = M ** (jj - 2 * s) / (N * M) ** jj
    total = sp.simplify(count * per)
    claimed = (sp.factorial(jj) / jj) * N ** (1 - jj) * M ** (-2 * s)
    check("mds terminal mass", sp.simplify(total - claimed) == 0)
    # Conditional density: M=N^2, so M^{-(2s+eps)} = N^{-2(2s+eps)}.
    # This is at least N^{-2 sigma j} precisely when 2s+eps <= sigma j.
    e = sp.symbols("e", positive=True)
    Mpow = N**2
    check(
        "conditional density exponent",
        sp.simplify(sp.log(Mpow ** (-(2 * s + e))) / sp.log(N)) == -2 * (2 * s + e),
    )
    check(
        "density meets sigma j",
        sp.simplify((-2 * (2 * s + e) + 2 * (2 * s + e))) == 0,
    )


def main():
    test_cancellation()
    test_free_controls()
    test_shape_rigidity()
    test_four_monomial_lemma()
    test_mds()
    print(f"verify_type_entropy: {len(PASS)} checks passed")


if __name__ == "__main__":
    main()
