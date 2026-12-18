"""Exact double-description checks for two triangular charts and lower H charts."""
from itertools import product
from math import gcd
from functools import reduce
from collections import Counter

I=range(3); J=range(6)
def val(x,y): return sum(a*b for a,b in zip(x,y))
def diff(x,y): return tuple(a-b for a,b in zip(x,y))
def primitive(x):
    g=reduce(gcd,x)
    return tuple(a//g for a in x)
def key(R): return tuple(sorted(r for r,m in R))
start=tuple((tuple(int(j==i) for j in J),63^(1<<i)) for i in J)

def viable(R): return any(r[0]>0 for r,m in R)
def clip(R,L,bit):
    W=[val(L,r) for r,m in R]
    P=[i for i,x in enumerate(W) if x>0]
    M=[i for i,x in enumerate(W) if x<0]
    if not M: return R
    T=[(r,m|bit) if w==0 else (r,m) for (r,m),w in zip(R,W) if w>=0]
    for i,j in product(P,M):
        r,m=R[i];t,n=R[j];com=m&n
        if any(k not in (i,j) and (z&com)==com for k,(u,z) in enumerate(R)): continue
        T.append((primitive(tuple(W[i]*b-W[j]*a for a,b in zip(r,t))),com|bit))
    return T

def tri(e,s,k):
    A=((-2,2,0),(-1,0,1)) if e==1 else ((-2,0,2),(-1,1,0))
    B=(-1,0,1) if e==1 else (-1,1,0)
    return A[s][k%3], B[k%3]
def low(e,s,k,sigma):
    A=((e-1,1+sigma,-e-sigma),(sigma-1,1-e-sigma,e))
    B=((e,0,-e),(0,-e,e))
    return A[s][k%3], B[s][k%3]
def signed(s,k,epsilon,flip,rot):
    if s!=flip:return 0
    return epsilon*(2 if ((-k if flip else k)+rot)%3==0 else -1)

def chart(gsign,hsign,f,L,R,lower=None):
    live={key(start):start};bit=6
    for h,r in product(I,repeat=2):
        V=[]
        for s,k in product(range(2),I):
            z=(-1 if f else 1)*(k+r)
            H=tri(hsign,s^f,z) if lower is None else low(hsign,s^f,z,lower)
            V.append((*tri(gsign,s,k+h),*H,signed(s,k+r+h,*L),signed(s,k+r-h,*R)))
        new={}
        for C in live.values():
            for i in J:
                T=C
                for j in J:
                    if i==j: continue
                    T=clip(T,diff(V[j],V[i]),1<<(bit+j))
                    if not viable(T): break
                if not viable(T): continue
                for j in range(i+1,6):
                    U=diff(V[j],V[i]);F=[(t,m) for t,m in T if val(U,t)==0]
                    if viable(F): new[key(F)]=F
        live=new
        if not live: break
        bit+=6
    return list(live)

def triangular():
    menu=list(product((-1,1),range(2),I))
    diag=tuple(sorted(((1,0,1,0,0,0),(0,1,0,1,0,0))))
    counts=Counter()
    for e,f,L,R in product((-1,1),range(2),menu,menu):
        for C in chart(1,e,f,L,R):
            if C==diag:
                assert (e,f)==(1,1)
                counts['physical']+=1
            else:
                assert all(t[2]==0 and t[3]>=t[0] for t in C)
                counts['impossible_b_zero']+=1
    print('triangular',counts,flush=True)
    assert counts=={'physical':144,'impossible_b_zero':24}

def triangular_vs_lower():
    menu=list(product((-1,1),range(2),I))
    X=(0,1,1,0,0,0);Y=(1,0,2,1,0,0);Z=(1,0,2,1,1,1)
    counts=Counter()
    for sigma,gs,es,f,L,R in product((-1,1),(-1,1),(-1,1),range(2),menu,menu):
        for C in chart(gs,es,f,L,R,lower=sigma):
            assert (sigma,gs,es)==(-1,-1,-1)
            assert all(t[2]==2*t[0]+t[1] and t[3]==t[0] for t in C)
            assert set(C) in ({X,Y},{X,Z},{X,Y,Z}),C
            counts[tuple(sorted(C))]+=1
    print('lower',counts,flush=True)
    assert counts=={tuple(sorted([X,Y])):138,tuple(sorted([X,Z])):6,tuple(sorted([X,Y,Z])):6}

def nonhexagonal():
    G=((-3,2,1),(-2,0,2))
    H=((4,-1,-3),(0,4,-4))
    H1=((2,-1,-1),(-1,2,-1))
    menu=list(product((-1,1),range(2),I)); counts=Counter()
    expect=tuple(sorted(((1,0,1,0,0,0),(0,1,0,0,0,0),(0,0,0,1,0,0))))
    for f,L,R in product(range(2),menu,menu):
        live={key(start):start};bit=6
        for h,r in product(I,repeat=2):
            V=[]
            for s,k in product(range(2),I):
                z=((-1 if f else 1)*(k+r))%3
                V.append((G[s][(k+h)%3],0,H[s^f][z],H1[s^f][z],
                          signed(s,k+r+h,*L),signed(s,k+r-h,*R)))
            new={}
            for C in live.values():
                for i in J:
                    T=C
                    for j in J:
                        if i==j: continue
                        T=clip(T,diff(V[j],V[i]),1<<(bit+j))
                        if not viable(T): break
                    if not viable(T): continue
                    for j in range(i+1,6):
                        U=diff(V[j],V[i]); F=[(t,m) for t,m in T if val(U,t)==0]
                        if viable(F): new[key(F)]=F
            live=new
            if not live: break
            bit+=6
        for C in live:
            assert f==0 and C==expect,(f,L,R,C)
            counts['unreflected']+=1
    print('nonhexagonal',counts,flush=True)
    assert counts=={'unreflected':144}

def first_norm3():
    menu=list(product((-1,1),range(2),I)); counts=Counter()
    for delta,gs,ts,f,L,R in product((-1,1),(-1,1),(-1,1),range(2),menu,menu):
        X=tuple(delta*j for j in (1,1,-2)); Z0=(0,-1,1); Z1=tuple(ts*j for j in (1,1,-2))
        live={key(start):start};bit=6
        for h,r in product(I,repeat=2):
            V=[]
            for s,k in product(range(2),I):
                z=((-1 if f else 1)*(k+r))%3
                osh=(z+1-2*(s^f))%3
                V.append((*tri(gs,s,k+h),X[z]+Z0[osh],Z1[osh],
                          signed(s,k+r+h,*L),signed(s,k+r-h,*R)))
            new={}
            for C in live.values():
                for i in J:
                    T=C
                    for j in J:
                        if i==j: continue
                        T=clip(T,diff(V[j],V[i]),1<<(bit+j))
                        if not viable(T): break
                    if not viable(T): continue
                    for j in range(i+1,6):
                        U=diff(V[j],V[i]); F=[(t,m) for t,m in T if val(U,t)==0]
                        if viable(F): new[key(F)]=F
            live=new
            if not live: break
            bit+=6
        for C in live:
            counts[delta,gs,ts]+=1
            if delta<0:
                assert all(t[2]>0 and 2*t[3]>=t[2] and 3*t[3]<=2*t[2] for t in C),(delta,gs,ts,C)
            else:
                assert all(t[2]==t[0] and t[4:]==(0,0) for t in C),(delta,gs,ts,C)
                if gs>0:
                    assert ts>0 and all(t[1]==0 and t[3]==t[2] for t in C)
                else:
                    assert all(t[1]==t[0] and (ts<0 or t[3]==0) for t in C)
    expected={(1,1,1):144,(1,-1,1):144,(1,-1,-1):288,(-1,1,1):438,(-1,-1,1):144}
    print('norm3',counts,flush=True)
    assert counts==expected

if __name__=='__main__':
    triangular()
    triangular_vs_lower()
    nonhexagonal()
    first_norm3()
