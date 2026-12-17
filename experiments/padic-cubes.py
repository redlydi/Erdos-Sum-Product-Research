"""Exact checks for p-adic cube theorems; use --prime-rank 14 for extra scale."""
from argparse import ArgumentParser
from collections import Counter
from itertools import product
from math import gcd, prod


def cube(g):
    a = [1]
    for t in g:
        a += [t*x for x in a]
    assert len(set(a)) == len(a)
    return a


def prime_powers(g, p):
    def val(n):
        k = 0
        while n % p == 0:
            n //= p
            k += 1
        return k, n % p
    return [val(x-1) for x in g]


def construct(p, w, u):
    g = []
    for v, c in zip(w, u):
        h = prod(g)
        g.append(1+p**v*h*(c*pow(h, -1, p) % p))
    assert prime_powers(g, p) == list(zip(w, u))
    assert all(gcd(x, y) == 1 for i, x in enumerate(g) for y in g[:i])
    return g


def primitive_counter(g):
    def walk(i, x, y):
        if i == len(g):
            yield x+y
        else:
            yield from walk(i+1, x, y)
            yield from walk(i+1, x*g[i], y)
            yield from walk(i+1, x, y*g[i])
    return Counter(walk(0, 1, 1))


def energies(g):
    a = cube(g)
    f = Counter(x+y for x in a for y in a)
    c = primitive_counter(g)
    assert sum(c.values()) == 3**len(g)
    return sum(v*v for v in f.values()), sum(v*v for v in c.values())


def bounds(p,w):
    r = len(w)
    ds = (0,1) if p == 2 else (0,)
    sizes = [
        sum(any(w[i]+w[j] == w[k]+d for k in range(j+1,r) for d in ds)
            for j in range(i+1,r))
        for i in range(r)
    ]
    full = 2**r + 4*sum(2**i*4**(r-i-1-t)*6**t for i,t in enumerate(sizes))
    prim = 1 + 4*sum(3**(r-i-1-t)*5**t for i,t in enumerate(sizes))
    return full,prim


def main():
    parser = ArgumentParser()
    parser.add_argument("--prime-rank", type=int, default=12, choices=range(10,15))
    args = parser.parse_args()
    checks=0
    for p in (3,5,7):
        w = (1,2,3,4)
        limit = bounds(p,w)
        for u in product(range(1,p), repeat=len(w)):
            actual = energies(construct(p,w,u))
            assert all(x<=y for x,y in zip(actual, limit))
            checks+=1
    print("Prefix-energy bounds checked on",checks,"CRT families")
    for p,w,u in ((7,tuple(range(1,8)),3),(2,tuple(range(2,27,4)),1)):
        n=2**len(w)
        a=cube(construct(p,w,(u,)*len(w)))
        assert len({x+y for x in a for y in a})==n*(n+1)//2
        assert len({x-y for x in a for y in a})==n*(n-1)+1
        assert energies(construct(p,w,(u,)*len(w)))==(2*n*n-n,2*3**len(w)-1)
        print("Exact p-adic Sidon example:",p,n)
    for h,R in ((1,7),(2,4),(3,3),(4,2)):
        q,t=4**h,2**h
        a=cube([1+2**j*q**k for k in range(1,R+1) for j in range(h)])
        assert len({x+t*y for x in a for y in a})==len(a)**2
        assert len({x-t*y for x in a for y in a})==len(a)**2
    print("Composite block examples checked")
    primes = (2,3,5,7,11,13,17,19,23,29,31,37,41,43)
    expected = (216569,646445,1893361,5515669,16101377)
    for r in range(10,args.prime_rank+1):
        c=primitive_counter(primes[:r])
        energy=sum(v*v for v in c.values())
        assert energy==expected[r-10]
        print("First-prime cube:", r, energy, "max multiplicity",max(c.values()))


if __name__ == "__main__":
    main()
