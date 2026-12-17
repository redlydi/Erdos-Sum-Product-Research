"""Strict numerical inequalities for proofs/boxes-spherical.md."""
from fractions import Fraction as Q


def ln_series(x, n=30):
    """Bounds for ln(x) for 1 <= x <= 2."""
    assert 1 <= x <= 2
    z = (x - 1) / (x + 1)
    lo = 2 * sum(z**(2*j+1) / (2*j+1) for j in range(n))
    tail = 2*z**(2*n+1) / ((2*n+1)*(1-z*z))
    return lo, lo + tail


def log2_bounds(x):
    k = 0
    while x < 1:
        x *= 2
        k -= 1
    while x > 2:
        x /= 2
        k += 1
    lo, hi = ln_series(x)
    a, b = ln_series(Q(2))
    return k+lo/b, k+hi/a


def h_lower(xs):
    return -sum(x*log2_bounds(x)[1] for x in xs)


p, q, d, b = map(Q, ("0.42975", "0.2598", "0.31045", "0.25452"))
t, k = map(Q, ("0.01745", "0.0001523"))
assert p+q+d == 1 and max(p, q) < Q(1, 2)
v = p*p+q*q
assert v-q+t*(p-(v-q)) == Q("0.000013189761375")
assert (1+k)**2*(1-t*t) > 1
R_upper = (2+k)*log2_bounds(2+k)[1] - 2 - k*log2_bounds(k)[0]
exponent_lower = h_lower((b,1-b))+(1-b)*(h_lower((p,q,d))-R_upper)
assert exponent_lower > Q("1.9741638316")
print("Certified cube exponent > 1.9741638316 > 1.97416")
