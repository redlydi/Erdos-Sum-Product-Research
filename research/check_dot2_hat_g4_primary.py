"""Exact arbitrary-H cusp masks against fast opposite-determinant hat g=4.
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
            V.append((((-3,0,3),(-2,-2,4))[s][(k+h)%3],0,*xx,*zz,signed(s,k+r+h,sg1,sh1,0),signed(s,k+r-h,sg2,sh2,0)))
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
    from math import gcd
    zero=set()
    active=Counter()
    words={6:('04','034','03','23','235','25','15','145','14'),
           7:('04','034','03','235','25','23','14','15','145')}
    for o,sh1,sg1,sh2,sg2 in product(product((-1,1),repeat=4),range(2),(-1,1),range(2),(-1,1)):
        cones,rows=chart(o,sh1,sg1,sh2,sg2)
        for rays in cones:
            only=[v for v in rays if v[1]==0]
            tags=set()
            for n in range(1,len(only)+1):
                for S in combinations(only,n):
                    X=tuple(sum(v[i] for v in S) for i in N)
                    if X[0]==0:continue
                    W=tuple(mask(rows[h,r],X) for h,r in product(I,repeat=2))
                    a=X[0]
                    x,y,z,t=(o[i]*X[i+2] for i in range(4))
                    if X[6] or X[7]:
                        if not X[6] or not X[7]:
                            j=6 if X[6] else 7
                            assert x==y==z==t==0 and X[j]==a and W==words[j]
                            assert (sh1,sg1) == (1,1) if j==6 else (sh2,sg2)==(1,1)
                            tags.add('single')
                        elif (sh1,sh2,sg1,sg2)==(1,1,-1,-1):
                            assert x==y==0 and z==t<0
                            tags.add('UU-')
                        elif (sh1,sh2,sg1,sg2)==(1,1,1,1):
                            assert x==-y==z<0 and t==0
                            tags.add('UU+')
                        else:
                            assert sh1!=sh2 and (sg1,sg2)==(1,1) and x==t==0 and y>=z>0
                            tags.add('mixed')
                        continue
                    w=canonical(list(W[:3])); zero.add(w)
                    if '/'.join(W[:3])!=w: continue
                    if w=='03/13/04':
                        assert t>a and z==a-2*t and x==-2*t and y==a+t
                    elif w in {'03/04/034','03/04/34'}:
                        assert x==0 and y==a and z==a-2*t and t<=0
                    elif w=='0134/04/03':
                        assert x==2*a and y==t==0 and z==a
                    if w not in {'0134/04/03','03/13/04','03/04/034','03/04/34','03/03/04','03/04/04','03/14/04'}:
                        raise AssertionError(w)
            active.update(tags)
    assert zero=={'0134/04/03','03/03/04','03/04/034','03/04/04','03/04/34','03/13/04','03/14/04'},zero
    assert active=={'single':140,'mixed':40,'UU+':10,'UU-':4},active
    print('hat g=4 zero masks',sorted(zero),'and active counts',active)

if __name__=='__main__': run()
