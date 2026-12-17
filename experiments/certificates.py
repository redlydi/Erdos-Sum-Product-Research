"""Integer certificates for the two cube bounds and checks of the height obstruction."""
from math import prod, gcd
from fractions import Fraction
from itertools import product, combinations_with_replacement
from collections import Counter

def cubes():
    a,b,t=[Fraction(x,10**6) for x in (584380,283654,649585)]
    assert t*t-a*a-b*b == Fraction(1096109,10**12)
    assert (2*a*36352+(2*b-1)*17645+(2*t-1)*24551)/10**5-t*t==Fraction(7686275,10**12)
    for k,target in (([36352,17645,24551,21452],194614),([32480,19000,25477,23043],197272)):
        assert sum(k)==100000
        assert 100000**100000 > (2**target)*prod(i**i for i in k)
    p,q,c,d=k
    assert p*p+q*q-q*(100000-c)==13400
    print("Both score and entropy certificates passed.")

def audit(A):
    A=sorted(set(A))
    n=len(A)
    pairs=list(combinations_with_replacement(A,2))
    sums=Counter(x+y for x,y in pairs)
    products=Counter(x*y for x,y in pairs)
    bad=sum(1+(x!=y) for x,y in pairs if sums[x+y]>1)
    assert n*n<=2*len(sums)+bad
    assert len(pairs)-len(sums)<=bad
    triples=Counter(x+y+z for x,y,z in combinations_with_replacement(A,3))
    bad3=sum(triples[x+y+z]>1 for x,y,z in product(A,repeat=3))
    assert n**3<=6*len(triples)+bad3
    assert bad3>=bad*n
    S=Counter(x+y for x,y in product(A,repeat=2))
    P=Counter(x*y for x,y in product(A,repeat=2))
    return n,len(sums),len(products),sum(x*x for x in S.values()),sum(x*x for x in P.values()),bad,bad3

def run():
    cubes()
    print("family n S P E+ Ex B2 B3")
    for j in (1,2,3):
        N=prod([2,3,5][:j])
        C=[a for a in range(1,N+1) if gcd(a,N)==1]
        D=[a for a in range(1,N+1) if N%a==0]
        v=audit([c*d for c in C for d in D])
        assert v[0]==len(C)*2**j and v[2]<=N**2*3**j
        print("height-"+str(j),*v)
    for G in ([2,3,5,7,11,13],[4,9,25,49,121,169],[6,35,143,323,667,1147]):
        A=[prod(g**b for g,b in zip(G,bits)) for bits in product(range(2),repeat=len(G))]
        v=audit(A)
        assert v[0]==2**len(G) and v[2]==3**len(G)
        print("cube-"+str(G[0]),*v)
    for base in (2,11,10**6+3):
        print("rank1-"+str(base),*audit([b*base**i for i in range(8) for b in range(1,9)]))
    print("lattice Y n S P deficit E+ Ex")
    for y,expected in [(4,18),(8,279),(16,3293),(24,13459),(32,34937)]:
        A={i<<j for i in range(1,y+1) for j in range(y)}
        S=Counter(x+z for x in A for z in A)
        P=Counter(x*z for x in A for z in A)
        n=len(A)
        deficit=n*(n+1)//2-len(S)
        assert deficit==expected
        print("lattice",y,n,len(S),len(P),deficit,sum(c*c for c in S.values()),sum(c*c for c in P.values()))

if __name__=="__main__":
    run()
