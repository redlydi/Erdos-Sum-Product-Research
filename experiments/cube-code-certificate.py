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

p, q, d, b = map(Q, ("0.42756", "0.2618", "0.31064", "0.25448"))
t1, t2, k1, k2 = map(Q, ("0.0292", "0.0068", "0.0002133", "0.00001157"))
assert p+q+d == 1 and max(p, q) < Q(1, 2)
v = p*p+q*q
a1 = (25*p*(1-p)+40*p*q+16*q*(1-q))/41
a2 = p+q-v-a1
assert Q("0.00000381932") < v-q+t1*a1+t2*a2 < Q("0.00000381933")
assert all((1+2*k)**2*(1-t*t)>1 for k,t in ((k1,t1),(k2,t2)))
R_upper = sum((1+k)*log2_bounds(1+k)[1]-k*log2_bounds(k)[0] for k in (k1,k2))
exponent_lower = h_lower((b,1-b))+(1-b)*(h_lower((p,q,d))-R_upper)
assert exponent_lower > Q("1.9746931982")
print("Certified two-sphere exponent > 1.9746931982 > 1.97469")
