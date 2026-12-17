"""Evaluate primitive sums in coprime cubes. No external packages."""
from collections import Counter
from itertools import combinations
from math import gcd, log2
from random import Random
from pathlib import Path
import json

def primitive(G):
    assert all(g>1 and gcd(g,h)==1 for g,h in combinations(G,2))
    pairs=[(1,1)]
    for g in G:
        pairs += [(x*g,y) for x,y in pairs]+[(x,y*g) for x,y in pairs]
    sizes=Counter(x+y for x,y in pairs)
    n=3**len(G)
    assert sum(sizes.values())==n
    loss=sum(c*log2(c) for c in sizes.values())/n
    s=max(sizes,key=sizes.get)
    return dict(G=list(G),pairs=n,sums=len(sizes),energy=sum(c*c for c in sizes.values()),
                max_r=sizes[s],fixed_sum=s,witness=[(x,y) for x,y in pairs if x+y==s and x<=y],
                entropy_loss_bits=round(loss,8))

def full(G):
    A=[1]
    for g in G:
        A += [a*g for a in A]
    S=Counter(x+y for x in A for y in A)
    P=Counter(x*y for x in A for y in A)
    return dict(n=len(A),S=len(S),P=len(P),Eplus=sum(v*v for v in S.values()),
                Etimes=sum(v*v for v in P.values()))

def run():
    primes=[2,3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71]
    rng=Random(739157)
    rows=[]
    for r in range(2,10):
        for G in [primes[:r],[p*p for p in primes[:r]],sorted(rng.sample(primes,r))]:
            rows.append({**primitive(G),**full(G)})
    scans=[]
    for r in range(2,7):
        worst=None
        count=0
        for G in combinations(range(2,22),r):
            if any(gcd(g,h)!=1 for g,h in combinations(G,2)):
                continue
            row=primitive(G)
            count+=1
            if worst is None or row['energy']>worst['energy']:
                worst=row
        scans.append(dict(checked=count,largest_energy={**worst,**full(worst['G'])}))
    report=dict(families=rows,search=scans)
    Path(__file__).with_name('disjoint.json').write_text(json.dumps(report,indent=2)+'\n')
    for s in scans:
        a=s['largest_energy']
        print(s['checked'],a['G'],a['energy'],a['pairs'],a['max_r'],a['witness'])
    for a in rows[-3:]:
        print(a['G'],a['energy'],a['pairs'],a['entropy_loss_bits'])
if __name__=="__main__":
    run()
