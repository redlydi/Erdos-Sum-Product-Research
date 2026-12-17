"""Reproduce the sum-product experiments using only Python's standard library."""
from collections import Counter
from itertools import combinations, product
from math import comb, exp
import json
from pathlib import Path
from random import Random

SEED = 172939
RNG = Random(SEED)
KEYS = ("S", "P", "E+", "Ex", "M")

def measure(A):
    sums, products = {}, {}
    for i, a in enumerate(A):
        for j in range(i + 1):
            b = A[j]
            w = 1 if i == j else 2
            sums[a+b] = sums.get(a+b, 0) + w
            products[a*b] = products.get(a*b, 0) + w
    mixed = sum((1 if i == j else 2) * sums[a+A[j]] * products[a*A[j]]
                for i, a in enumerate(A) for j in range(i + 1))
    return (len(sums), len(products), sum(r*r for r in sums.values()),
            sum(r*r for r in products.values()), mixed)

def record(A, label=None):
    A = sorted(A)
    assert A and min(A) > 0 and len(A) == len(set(A))
    S = Counter(a+b for a,b in product(A, repeat=2))
    P = Counter(a*b for a,b in product(A, repeat=2))
    check = (len(S), len(P), sum(S[a+b] for a,b in product(A, repeat=2)),
             sum(P[a*b] for a,b in product(A, repeat=2)),
             sum(S[a+b]*P[a*b] for a,b in product(A, repeat=2)))
    assert check == measure(A)
    out = {'A': A, 'n':len(A), **dict(zip(KEYS, check))}
    return {'label':label, **out} if label else out

def families():
    out = []
    for n in (16, 32, 64, 128):
        out.extend([record(range(1,n+1), 'interval'),
                    record([10**12+17*i for i in range(n)], 'shifted AP'),
                    record([2**i for i in range(n)], 'GP'),
                    record(RNG.sample(range(1,n*n+1), n), 'random in [1,n^2]'),
                    record([2**i * 3**j for i in range(4) for j in range(n//4)],
                           'divisors of 2^3 * 3^(n/4-1)'),
                    record(list(range(1,n//2+1))+[2**(n+i) for i in range(n//2)],
                           'interval union GP')])
    for h in (2,3,4,5,6):
        out.append(record([(2*j+1)*2**i for i in range(h) for j in range(h*h)],
                          'odd interval times powers of 2'))
    for g in ((1,2,4,8,16,32,64,128),(1,3,7,17,37,97,197,401),(5,6,9,10,12,17,19,65)):
        A = {a*b for a in g for b in range(1,17)}
        out.append(record(A, f'G times [1,16], G={g}'))
    return out

def exhaustive(N):
    out=[]
    for n in range(2,N+1):
        optimum=10**9
        best_m=0
        count=ties=ties_m=0
        for A in combinations(range(1,N+1),n):
            s,p,ep,ex,m=measure(A)
            score=max(s,p)
            count+=1
            if score < optimum:
                optimum=score
                winner=A
                ties=0
            ties += score==optimum
            if m > best_m:
                best_m=m
                winner_m=A
                ties_m=0
            ties_m += m==best_m
        assert count==comb(N,n)
        out.append({'examined':count,'min_max_SP':record(winner),'min_ties':ties,
                    'max_M':record(winner_m),'max_ties':ties_m})
    return out

def anneal(n, objective, restarts=6, steps=2500):
    U=tuple(range(1,5*n+1))
    def cost(stats):
        s,p,_,_,m=stats
        if objective=='min_max_SP':
            return max(s,p)+(s+p)/(n*(n+1)+1)
        return -m/(n*n)
    optimum=float('inf')
    for t in range(restarts):
        A=list(U[:n]) if t==0 else RNG.sample(U,n)
        val=cost(measure(A))
        if val<optimum:
            best, optimum=A.copy(), val
        for k in range(steps):
            i=RNG.randrange(n)
            x=RNG.choice(U)
            while x in A:
                x=RNG.choice(U)
            old=A[i]
            A[i]=x
            cand=cost(measure(A))
            temp=(n/3)*(0.01**(k/(steps-1)))
            if cand<=val or RNG.random()<exp((val-cand)/temp):
                val=cand
                if val<optimum:
                    best, optimum=A.copy(), val
            else:
                A[i]=old
    return {'objective':objective, 'universe':len(U), 'restarts':restarts,
            'steps_each':steps, **record(best)}

def main():
    report={'seed':SEED, 'families':families(), 'interval_size':18,
            'exhaustive':exhaustive(18),
            'annealing':[anneal(n,target) for n in (12,20,32)
                         for target in ('min_max_SP','max_M')]}
    fn=Path(__file__).with_name('results.json')
    fn.write_text(json.dumps(report,indent=2)+'\n', encoding='utf-8')
    for row in report['exhaustive']:
        a,b=row['min_max_SP'],row['max_M']
        print(a['n'],max(a['S'],a['P']),a['A'],round(b['M']/b['n']**3,3),b['A'])
    for row in report['annealing']:
        print(row['objective'],row['n'],max(row['S'],row['P']),round(row['M']/row['n']**3,3),row['A'])

if __name__=='__main__':
    main()
