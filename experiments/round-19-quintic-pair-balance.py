"""Exact finite action checks for the unordered-pair quintic example (Python 3)."""
from itertools import combinations, permutations
V=range(5)
E=frozenset(combinations(V,2))
S5=list(permutations(V))
def act(g,edge):
    i,j=edge
    return tuple(sorted((g[i],g[j])))
def move(g,E0):
    return frozenset(act(g,e) for e in E0)
C=frozenset(tuple(sorted((i,(i+1)%5))) for i in V)
cycles={move(g,C) for g in S5}
def balance(O):
    return all(10*len(O&Q)==len(O)*5 for Q in cycles)
counts={r:sum(balance(frozenset(c)) for c in combinations(sorted(E),r))
        for r in range(11)}
assert len(cycles)==12 and counts[2]==0 and counts[4]>=5
for omitted in combinations(sorted(E),2):
    Q=frozenset(omitted); G=[g for g in S5 if move(g,Q)==Q]
    assert all(len({act(g,e) for g in G})<=4 for e in E)
print("S5 elements:",len(S5),"unordered pairs:",len(E),"pentagons:",len(cycles))
print("balanced subset counts by size:",counts)
print("all 45 omitted-edge-pair stabilizers: no edge orbit exceeds 4")
