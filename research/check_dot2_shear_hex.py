"""Parametric integer tropical test for six exceptional primitive slow rows."""
from itertools import product,combinations
from check_dot2_shear_tropical import A,D,choices
I=range(3); S=(0,1,-1); EQ=list(combinations(range(6),2))
def Z(x,y): return (-x-y,x,y)
def sub(x,y): return tuple(a-b for a,b in zip(x,y))
def dot(x,y): return sum(a*b for a,b in zip(x,y))
def cross(x,y): return tuple(x[(i+1)%3]*y[(i+2)%3]-x[(i+2)%3]*y[(i+1)%3] for i in I)
AX=[tuple(int(i==j) for j in I) for i in I]
INF=float('inf')

def cut(iv,a,b):
    if iv is None: return None
    l,h=iv
    if a>0: l=max(l,-(b//a))
    elif a<0: h=min(h,(-b)//a)
    elif b<0: return None
    return (l,h) if l<=h else None

def merge(v):
    out=[]
    for l,h in sorted(v):
        if out and l<=out[-1][1]+1: out[-1]=(out[-1][0],max(out[-1][1],h))
        else: out.append((l,h))
    return out

def twomin(L,V):
    R=[]
    for i,j in EQ:
        a,b=sub(V[j],V[i]); iv=cut(cut((0,INF),a,b),-a,-b)
        if iv is None: continue
        for k in range(6):
            iv=cut(iv,*sub(V[k],V[i]))
            if iv is None: break
        if iv is None: continue
        for l,h in L:
            x,y=max(l,iv[0]),min(h,iv[1])
            if x<=y: R.append((x,y))
    return merge(R)

def check(c,d,t,s):
    a,b=(t//d,0) if d else (0,-t//c)
    X,W=Z(a,b),Z(c,d); F=100
    dt=[(F,F+W[(-h-1)%3]-W[(-h+1)%3]) for h in I]
    G=[[(F*A[u][(k+h)%3]+s*W[k],F*A[u][(k+h)%3]+X[k]+W[(k+1-2*u)%3])
        for u,k in product(range(2),I)] for h in I]
    for h,u,k in product(I,range(2),I):
        if k!=(-h)%3:
            an,ac=sub(G[h][3*u+k],G[h][3*u+(-h)%3])
            assert an>=0 and ac>0
    out=[]
    for e,g in product((-1,1),repeat=2):
        for H in product(list(choices(A,1))[::3],choices(D,e),choices(D,g)):
            B=[[tuple(H[j][u][(k+r+S[j]*h)%3] for j in I) for u,k in product(range(2),I)]
               for h,r in product(I,repeat=2)]
            for K in product(I,repeat=3):
                E=[sub(B[3*h][k],B[3*h][k+3]) for h,k in enumerate(K)]
                piv=next(((i,(i+1)%3,(i+2)%3) for i in I
                          if any(cross(E[i],E[(i+1)%3]))),None)
                iv=(0,INF)
                if piv is None:
                    for i,j in combinations(I,2):
                        for col in I:
                            an,ac=(E[i][col]*dt[j][z]-E[j][col]*dt[i][z] for z in range(2))
                            iv=cut(cut(iv,an,ac),-an,-ac)
                    assert iv is None
                    continue
                i,j,k=piv; n=cross(E[i],E[j])
                if dot(n,E[k]):
                    extra=[(E[k],dt[k])]
                else:
                    cols=list(zip(*E))
                    m=next(v for p in I if any(v:=cross(cols[p],cols[(p+1)%3])))
                    an,ac=(dot(m,v) for v in zip(*dt))
                    iv=cut(cut(iv,an,ac),-an,-ac)
                    if iv is None: continue
                    extra=[(u,(0,0)) for u in AX]+[
                        (sub(B[q][i0],B[q][j0]),sub(G[q//3][j0],G[q//3][i0]))
                        for q in range(9) for i0,j0 in EQ]
                seen=set()
                for v,zval in extra:
                    den=dot(n,v)
                    if not den: continue
                    p,rr=cross(E[j],v),cross(v,E[i])
                    sg=1 if den>0 else -1
                    den=abs(den)
                    w=[tuple(sg*(dt[i][z]*p[l]+dt[j][z]*rr[l]+zval[z]*n[l])
                             for l in I) for z in range(2)]
                    key=(den,*w)
                    if key in seen: continue
                    seen.add(key); iv2=iv
                    for f1,f0 in zip(*w): iv2=cut(iv2,f1,f0)
                    if iv2 is None: continue
                    L=[iv2]
                    for q in range(9):
                        V=[tuple(den*G[q//3][index][z]+dot(w[z],v1) for z in range(2))
                           for index,v1 in enumerate(B[q])]
                        L=twomin(L,V)
                        if not L: break
                    out.extend(L)
    return merge(out)

if __name__=='__main__':
    for (c,d),t,s in product(((0,1),(0,-1),(1,0),(-1,0),(1,-1),(-1,1)),(-1,1),(-1,1)):
        m=int((c==0 and t==-1) or (c!=0 and t==1))
        expected=[(m,m)] if m==0 or s==1 else []
        actual=check(c,d,t,s)
        print(c,d,t,s,actual,flush=True)
        assert actual==expected
