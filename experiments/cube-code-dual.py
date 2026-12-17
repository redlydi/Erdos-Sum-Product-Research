"""Exact rational certificates for the two-sphere mean-score KL optimum.
Run with Python 3 (no third-party dependencies, assertions enabled).
"""
from fractions import Fraction as Q

if not __debug__:
    raise RuntimeError("Run without -O")


def ln_unit(x):
    # 1 <= x <= 2. Tail <= 2*(1/3)^65/(65*(1-1/9)) < 10^-30.
    assert 1 <= x <= 2
    z = (x - 1) / (x + 1)
    return 2 * sum(z**i / i for i in range(1, 65, 2))


ln2 = ln_unit(Q(2))
assert Q("0.69") < ln2 < Q("0.699")
assert Q(2, 65) * Q(1, 3)**65 / (1 - Q(1, 9)) < Q("1e-30")


def lg(x):
    # Rational approximation: absolute error < 10^-28.
    x = Q(x)
    assert x > 0
    j = 0
    while x < 1:
        x *= 2
        j -= 1
    while x >= 2:
        x /= 2
        j += 1
    return j + ln_unit(x) / ln2


def entropy(*args):
    return -sum(x * lg(x) for x in args)


def rate(k):
    return (1 + k) * lg(1 + k) - k * lg(k)


p, q, a, b, w, mu, beta = map(Q, (
    ".427598247992", ".261904895346", ".014622805025",
    ".003391280680", ".796345331916", ".534410048641",
    ".254423713719"))
d = 1 - p - q
assert min(p, q, d) > 0 and max(p, q) < Q("0.5")
assert all(0 < x < 1 for x in (a, b, w, mu, beta))
assert (2 / Q(".7") - 2*mu) * (Q(8, 15) / Q(".7")) > 3*mu**2


def sphere(x):
    t = 2*x/(1+x*x)
    s = (1-x*x)/(1+x*x)
    k = x*x/(1-x*x)
    assert (1+2*k)**2 * (1-t*t) == 1
    return t, k, t*lg(1/(x*x))/(2*s**3)


t, k, fp = sphere(a)
u, j, gp = sphere(b)
T11 = (t + w*w*u)/(1+w*w)
T22 = t + u - T11
T12 = (u-t)*w/(1+w*w)


def score(x):
    return (x*x + q*q - q + x*(1-x)*T11 + q*(1-q)*T22
            - 2*x*q*T12)


# Upper bound: five gradient entries at the rational tangent point.
c11, c22, c12 = p*(1-p), q*(1-q), -p*q
m11 = (c11 - 2*w*c12 + w*w*c22)/(1+w*w)
m22 = c11 + c22 - m11
m12 = (w*(c11-c22) + (1-w*w)*c12)/(1+w*w)
grad = (
    lg(d/p) + mu*(2*p + (1-2*p)*T11 - 2*q*T12),
    lg(d/q) + mu*(2*q - 1 + (1-2*q)*T22 - 2*p*T12),
    mu*m11 - fp, mu*m22 - gp, mu*m12,
)
L = entropy(p, q, d) + mu*score(p) - rate(k) - rate(j)
# These comparisons leave > 10^-20 for the log approximation errors.
assert max(map(abs, grad)) < Q("1e-11")
assert L < Q("1.551122831") - Q("1e-20")
Hmax = Q("1.55112284")
assert Q("1.551122831") + 6*Q("1e-10") < Hmax
assert max(-lg(beta), Hmax-lg(1-beta)) < Q("1.974695") - Q("1e-20")

# Lower bound: shift p for strict score, increase both KL degrees.
eps = Q("1e-12")
P = p + eps
assert P < Q(".5") and 0 < eps < d
assert score(P) > Q("1e-13")
assert (1+2*(k+eps))**2 * (1-t*t) > 1
assert (1+2*(j+eps))**2 * (1-u*u) > 1
h = entropy(P, q, d-eps) - rate(k+eps) - rate(j+eps)
value = entropy(beta, 1-beta) + (1-beta)*h
assert value > Q("1.97469495") + Q("1e-20")
print("1.97469495 < optimal mean-score KL exponent < 1.974695")
