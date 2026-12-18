# Deterministic stress checks for the local finite sieve and bin-pair deletions.
# Python 3; finite corroborations, not a proof of Slopes.
from itertools import combinations
from math import comb
from fractions import Fraction
import random
rng=random.Random(241218)
sieve=hit=0
for n in range(2,11):
    X=range(n)
    for D in range(1,n+1):
        U=[sum(1<<j for j in v) for v in combinations(X,D)]
        for q in range(1,D+1):
            for _ in range(40):
                charts=[rng.randrange(1<<n) for j in range(1+rng.randrange(10))]
                b=max(c.bit_count() for c in charts)
                found=sum(any((c & z).bit_count() >= q for c in charts) for z in U)
                bound=len(charts)*comb(b,q)*comb(n-q,D-q)
                assert found<=bound
                if found==len(U): assert comb(n,D)<=bound;hit+=1
                sieve+=1
# Exhaust all graphs on 3+3, all assignments to 2 bins on 3, 2x2 boxes.
n=3; h=2; bins=0
for mask in range(1<<9):
  G={(x,y) for x in range(n) for y in range(n) if mask>>(3*x+y)&1}
  for L in range(8):
    for R in range(8):
      good=set()
      for a,b in combinations(range(n),h):
        if (L>>a & 1)!=(L>>b & 1):continue
        for c,d in combinations(range(n),h):
          if (R>>c & 1)!=(R>>d & 1):continue
          B={(a,c),(a,d),(b,c),(b,d)}
          if B<=G:good |= B
      bad=G-good
      for i in [0,1]:
        for j in [0,1]:
          xs=[x for x in range(n) if L>>x&1==i]
          ys=[y for y in range(n) if R>>y&1==j]
          ds=[sum((x,y) in bad for y in ys) for x in xs]
          assert sum(comb(z,2) for z in ds)<=comb(len(ys),2)
      bins+=1
print(f'sieve instances: {sieve}; all-samples-hit instances: {hit}; colored bipartite graph instances: {bins}')
