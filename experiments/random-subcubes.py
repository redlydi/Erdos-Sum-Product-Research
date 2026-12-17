"""Exact small-pool experiments, not tests of the asymptotic constants."""
from collections import Counter
from math import isqrt
from random import Random


def primes(n):
    out=[]
    k=2
    while len(out)<n:
        if all(k%p for p in out if p<=isqrt(k)):
            out.append(k)
        k+=1
    return out


def words(gs):
    a=[1]
    for g in gs:
        a += [g*x for x in a]
    assert len(set(a))==len(a)
    return a


def audit_rank(pool,r,reps,rng):
    d=(1<<r)
    energies=[]
    resolutions=[]
    for _ in range(reps):
        a=words(rng.sample(pool,r))
        S=Counter(x+y for i,x in enumerate(a) for y in a[i:])
        R=Counter(x+y for i,x in enumerate(a) for j,y in enumerate(a) if i&j==0)
        assert sum(S.values())==d*(d+1)//2
        assert sum(R.values())==3**r
        total=sum(v*v for v in R.values())
        assert total>=2*3**r-1
        energies.append(total)
        resolutions.append(len(S))
    return r,reps,min(resolutions),max(resolutions),min(energies),max(energies)


def main():
    pool=primes(256)
    rng=Random(3112026)
    print("r trials min_sumset max_sumset min_primitive_energy max_primitive_energy")
    for r in (5,6,7,8,9):
        print(*audit_rank(pool,r,12,rng))


if __name__=="__main__":
    main()
