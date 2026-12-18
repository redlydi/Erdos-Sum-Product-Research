"""Exact arbitrary-H cusp masks against fast opposite-determinant hat g=3.
Normalize the two signed spike rotations by the independent h and r shifts.
"""
from itertools import product,combinations
from collections import Counter
from check_dot2_shear_cones import clip,key,viable,signed,val,diff,I,J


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
            V.append((((-2,0,2),(-1,-2,3))[s][(k+h)%3],0,*xx,*zz,signed(s,k+r+h,sg1,sh1,0),signed(s,k+r-h,sg2,sh2,0)))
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
    from collections import defaultdict
    zero=set()
    active=defaultdict(set)
    equal={'034/04/04','034/13/04','0134/04/034'}
    for o,sh1,sg1,sh2,sg2 in product(product((-1,1),repeat=4),range(2),(-1,1),range(2),(-1,1)):
        cones,rows=chart(o,sh1,sg1,sh2,sg2)
        for rays in cones:
            only=[v for v in rays if v[1]==0]
            for n in range(1,len(only)+1):
                for S in combinations(only,n):
                    X=tuple(sum(v[i] for v in S) for i in N)
                    if X[0]==0:continue
                    W=tuple(mask(rows[h,r],X) for h,r in product(I,repeat=2))
                    if X[6] or X[7]:
                        assert X[6] and X[7] and any(X[j] for j in range(2,6))
                        if (sh1,sh2)==(0,0):
                            assert sg1==-sg2
                            req={'04','23','13','24' if sg1==-1 else '05'}
                        else:
                            assert sh1!=sh2 and (sg1,sg2)==(1,1)
                            req={'14','03','04','23'}
                        assert req<=set(W),(W,req)
                        active[(sh1,sg1,sh2,sg2)].add(W)
                    else:
                        w=canonical(list(W[:3]))
                        zero.add(w)
                        if '/'.join(W[:3])!=w: continue
                        if w in equal:
                            assert any(X[j] for j in range(2,6))
                            assert all(o[0]*t[2]==o[2]*t[4] and o[1]*t[3]==o[3]*t[5] for t in S)
                        if w=='013/04/34':
                            assert all(o[0]*t[2]==t[0] and t[3]==0 and o[2]*t[4]==t[0]-2*o[3]*t[5] and o[3]*t[5]<=0 for t in S)
    assert zero==equal|{'04/04/04','03/14/04','04/34/13','013/04/34'},zero
    assert {k:len(v) for k,v in active.items()}=={(0,-1,0,1):4,(0,1,0,-1):4,(0,1,1,1):5,(1,1,0,1):5},active
    print('hat g=3 zero masks',sorted(zero),'and active words', {k:len(v) for k,v in active.items()})

if __name__=='__main__': run()
