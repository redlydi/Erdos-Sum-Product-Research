"""Small exact regression checks for the structural attack (not proofs)."""
from collections import Counter
from fractions import Fraction
from itertools import product
from math import gcd, prod
from random import Random


def valuation(x, p):
    count = 0
    while x % p == 0:
        count += 1
        x //= p
    return count


def piece(x, old, new, law):
    a = sum(c for y, c in law.items() if y % old == x % old)
    b = sum(c for y, c in law.items() if y % new == x % new)
    return Fraction(b, a) if a else Fraction(0)


def shifted_checks():
    rng = Random(20261217)
    cases = 0
    for _ in range(40):
        A = rng.sample(range(1, 200), 12)
        B = rng.sample(range(1, 200), 7)
        # Uniform on an arbitrary dense graph (possibly nonuniform marginals).
        H = {y: rng.sample(A, rng.randint(2,len(A))) for y in B}
        left = Counter(x for v in H.values() for x in v)
        all_products = Counter(x*y for x,y in product(A,B))
        order = rng.sample((2,3,5,7), 3)
        lengths = [rng.randint(2,5) for _ in order]
        masks = [[rng.randrange(2) for _ in range(k)] for k in lengths]
        for y in B:
            local = Counter(H[y])
            yl = Counter(y*x for x in H[y])
            m, m2 = 1, 1
            r1 = {x: Fraction(1) for x in H[y]}
            r2 = dict(r1)
            for p,l,mask in zip(order,lengths,masks):
                m2 *= p**valuation(y,p)
                for want in mask:
                    for x in H[y]:
                        u = piece(x,m,m*p,local)
                        w = piece(y*x,m2,m2*p,yl)
                        assert u == w and gcd(y,m2)*m == m2
                        if want:
                            r1[x] *= piece(x,m,m*p,left) / u
                            r2[x] *= piece(y*x,m2,m2*p,all_products) / w
                    cases += len(H[y])
                    m, m2 = m*p, m2*p
            assert sum(r1.values()) <= len(H[y])
            assert sum(r2.values()) <= len(H[y])
    # Exact scalar normalization, including zeros and variable-size jumps.
    for _ in range(150):
        s = [Fraction(rng.randrange(0,30),7) for _ in range(40)]
        prefix = Fraction(0)
        q = []
        for v in s:
            prefix += v
            q.append(v/(1+prefix)**2)
        assert sum(q) <= 1
    return cases


def crt_checks():
    checked = 0
    for r in range(1, 7):
        ps = (2,3,5,7,11,13)[:r]
        m = prod(p*p for p in ps)

        def crt(a):
            return sum(x*(m//(p*p))*pow(m//(p*p),-1,p*p)
                       for x,p in zip(a,ps))%m

        g, t = [], []
        for i,p in enumerate(ps):
            a = crt([p-1 if j==i else 0 for j in range(r)])
            b = crt([p if j==i else 1 for j in range(r)])
            a += max(0,(2*sum(t)-a)//m+1)*m
            b += max(0,(2*prod(g)-b)//m+1)*m
            while gcd(b,prod(g)) != 1:
                b += m
            g.append(b)
            t.append(a)
        M = 1+m*(1+sum(t)**2//m)
        codes = list(product((0,1), repeat=r))
        A = [M+sum(a*b for a,b in zip(w,t)) for w in codes]
        B = [prod(a**b for a,b in zip(g,w)) for w in codes]
        assert all((a-b)%m==0 for a,b in zip(A,B))
        assert len({x+y for x,y in product(A,repeat=2)}) == 3**r
        assert len({x*y for x,y in product(B,repeat=2)}) == 3**r
        assert len({x*y for x,y in product(A,repeat=2)}) == len(A)*(len(A)+1)//2
        assert len({x+y for x,y in product(B,repeat=2)}) == len(B)*(len(B)+1)//2
        checked += len(A)**2
    return checked


def kernel_checks():
    rng = Random(807)
    cases = 0
    for _ in range(128):
        dim = rng.choice((1,2,3))
        space = list(product(range(5), repeat=dim))
        A, B = [rng.sample(space,rng.randrange(2,min(len(space),10)+1)) for t in (0,1)]

        def energy(C,D,cap):
            cnt = Counter(tuple(a-b for a,b in zip(x,y)) for x,y in product(C,D))
            if cap:
                return sum(c*c * prod(max(Fraction(1,(1+abs(j))**5),
                                            Fraction(1,2**10)) for j in q)
                           for q,c in cnt.items())
            return sum(Fraction(c*c,prod((1+abs(j))**5 for j in q))
                       for q,c in cnt.items())

        for cap in (False,True):
            assert energy(A,B,cap)**2 <= energy(A,A,cap)*energy(B,B,cap)
            cases += 1
    return cases


if __name__ == '__main__':
    print("mixed-prime exact digit likelihood checks:",shifted_checks())
    print("matched CRT pair checks:",crt_checks())
    print("exact weighted cross-energy checks:",kernel_checks())
