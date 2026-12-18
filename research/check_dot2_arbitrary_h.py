"""Exact arbitrary-H cusp masks against a positive triangular fast G.
Normalize the two signed spike rotations by the independent h and r shifts.
"""
from itertools import product,combinations
from collections import Counter, defaultdict
from check_dot2_shear_cones import clip,key,viable,tri,signed,val,diff,I,J
from math import gcd

N=range(8)
R=((1,0),(0,1),(-1,-1))
start=tuple((tuple(int(j==i) for j in N),255^(1<<i)) for i in N)
zero_expected={'0235/04/03','0245/034/03','0245/34/03','025/04/03','03/03/04',
               '03/235/04','03/245/034','03/245/34','03/25/04'}
def canonical(word):
    return min('/'.join(word[i:]+word[:i]) for i in I)

def chart(o,sh1,sg1,sh2,sg2):
    live={key(start):start};bit=8
    rows={}
    for h,r in product(I,repeat=2):
        V=[]
        for s,k in product(range(2),I):
            i=(k+r)%3;j=(i+1-2*s)%3
            xx=tuple(a*b for a,b in zip(o[:2],R[i]))
            zz=tuple(a*b for a,b in zip(o[2:],R[j]))
            V.append((*tri(1,s,k+h),*xx,*zz,signed(s,k+r+h,sg1,sh1,0),signed(s,k+r-h,sg2,sh2,0)))
        rows[h,r]=V
        new={}
        for C in live.values():
            for i in J:
                T=C
                for j in J:
                    if i==j: continue
                    T=clip(T,diff(V[j],V[i]),1<<(bit+j))
                    if not viable(T): break
                if not viable(T):continue
                for j in range(i+1,6):
                    U=diff(V[j],V[i]);F=[(t,m) for t,m in T if val(U,t)==0]
                    if viable(F):new[key(F)]=F
        live=new
        if not live:break
        bit+=6
    return list(live),rows

def mask(V,x):
    a=[val(v,x) for v in V];m=min(a)
    return ''.join(str(i) for i in J if a[i]==m)

def run():
    zero=set(); patterns=Counter(); words=defaultdict(set)
    for o,sh1,sg1,sh2,sg2 in product(product((-1,1),repeat=4),range(2),(-1,1),range(2),(-1,1)):
        cones,rows=chart(o,sh1,sg1,sh2,sg2)
        for rays in cones:
            active=False
            for n in range(1,len(rays)+1):
                for S in combinations(rays,n):
                    x=tuple(sum(r[i] for r in S) for i in N)
                    if x[0]==0:continue
                    assert (x[6]==0)==(x[7]==0),('single signed cusp',o,sh1,sg1,sh2,sg2,S)
                    if x[6]==0:
                        zero.add(canonical([mask(rows[0,r],x) for r in I]))
                        continue
                    active=True
                    if sh1!=sh2:
                        assert sg1==sg2==1
                        assert all(r[5]==0 and o[1]*r[3]>=r[4]+r[0] for r in S)
                    else:
                        assert sg1==-sg2 and all(r[6]==r[7] for r in S)
                        if sh1==0:
                            assert all(o[0]*r[2]<=-r[0] and o[0]*r[2]+o[1]*r[3]>=r[0]
                                       and o[3]*r[5]<=0 and o[2]*r[4]+o[3]*r[5]>=r[0] for r in S)
                        else:
                            assert any(x[j]>0 for j in range(2,6)),('H would be finite',S)
                            W={k:mask(V,x) for k,V in rows.items()}
                            forced={(0,0):'03',(0,2):'04',(1,1):'25',(2,2):'14'}
                            forced[(1,0) if sg1==1 else (2,1)]='23' if sg1==1 else '15'
                            assert all(W[k]==v for k,v in forced.items()), (o,sg1,sg2,W)
                            words[sg1].add(tuple(W.values()))
            if active:patterns[sh1,sh2]+=1
    assert zero==zero_expected,zero
    assert patterns=={(0,0):8,(0,1):20,(1,0):20,(1,1):24},patterns
    assert {k:len(v) for k,v in words.items()}=={-1:8,1:8}
    print('zero', sorted(zero), 'active', patterns, 'UU masks', {k:len(v) for k,v in words.items()})

if __name__=='__main__':
    run()
