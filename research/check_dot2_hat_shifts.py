"""Exact arbitrary-H cusp masks against fast opposite-determinant hat g≥5.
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
            V.append((((-4,0,4),(-3,-2,5))[s][(k+h)%3],(-1,0,1)[(k+h)%3],*xx,*zz,signed(s,k+r+h,sg1,sh1,0),signed(s,k+r-h,sg2,sh2,0)))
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
    cones_h=Counter(); zero=set(); proof=True
    for o,sh1,sg1,sh2,sg2 in product(product((-1,1),repeat=4),range(2),(-1,1),range(2),(-1,1)):
        cones,rows=chart(o,sh1,sg1,sh2,sg2)
        for rays in cones:
            tags=set()
            for n in range(1,len(rays)+1):
                for S in combinations(rays,n):
                    x=tuple(sum(r[i] for r in S) for i in N)
                    if x[0]==0:continue
                    active=tuple(int(x[i]>0) for i in (6,7))
                    tags.add((active,sh1,sg1,sh2,sg2))
                    if not any(active):
                        zero.add(canonical([mask(rows[0,r],x) for r in I]))
                    else:
                        assert active==(1,1)
                        assert sh1!=sh2
                        assert all(v[5]==0 and o[1]*v[3]>=v[4]+v[0] for v in S)
            cones_h.update(tags)
    assert zero == {'0134/04/03','03/03/04','03/04/034','03/04/04','03/04/34','03/13/04','03/14/04'},zero
    assert {key:v for key,v in cones_h.items() if any(key[0])} == {
        ((1,1),0,1,1,1):10,((1,1),1,1,0,1):10}
    print('hat g>=5: zero masks',sorted(zero),'and 20 exact active-signed sectors, all determinant-excluded')
if __name__=='__main__': run()
