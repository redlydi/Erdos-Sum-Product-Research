"""Exact secondary geometry of the hat g=4 lone positive U-cusp.

Uses all affine breakpoints for a nonnegative signed-C rate, and every
one of the six possible raw B cusp orders: no height or rate cutoff.
"""
from itertools import product, permutations
from check_dot2_shear_cones import clip,key,val,diff
P=list(permutations(range(3))); R=((1,0),(0,1),(-1,-1)); Z=(0,)*4
S=[(tuple(int(j==i) for j in range(4)),15^(1<<i)) for i in range(4)]
def mul(k,a):return tuple(k*x for x in a)
def plus(a,b):return tuple(x+y for x,y in zip(a,b))
def step(C,z,w,sg,bit):
    out={}
    for p in P:
        cz=[sg*(-1,0,1)[i] for i in p];cw=[sg*(0,1,-1)[i] for i in p]
        rows=[[(Z,0),(z[t],-cz[t]),(mul(-1,w[(t+1)%3]),cw[t])] for t in range(3)]
        cuts={(Z,1)}
        for L in rows:
            for i,(a,u) in enumerate(L):
                for b,v in L[i+1:]:
                    if u!=v:
                        x,d=diff(a,b),v-u
                        cuts.add((x,d) if d>0 else (mul(-1,x),-d))
        for x,d in cuts:
            T=clip(C,x,1<<bit)
            if not T:continue
            live={key(T):T}
            for j,L in enumerate(rows):
                U=[plus(mul(d,a),mul(v,x)) for a,v in L]; new={}
                for K in live.values():
                    for i in range(3):
                        H=K
                        for k in range(3):
                            if i!=k and H:H=clip(H,diff(U[k],U[i]),1<<(bit+1+3*j+k))
                        if not H:continue
                        for k in range(i+1,3):
                            F=[(r,b) for r,b in H if val(diff(U[k],U[i]),r)==0]
                            if F:new[key(F)]=F
                live=new
            out.update(live)
    return out

def census(sg):
    ret=set()
    for o in product((-1,1),repeat=4):
        z=[(a*o[0],b*o[1],0,0) for a,b in R];w=[(0,0,a*o[2],b*o[3]) for a,b in R]
        C=clip(clip(S,diff(z[1],z[0]),16),diff(z[2],z[1]),32)
        live={key(C):C} if C else {}
        for i,p in enumerate(P):
            new={}
            for H in live.values():new.update(step(H,[z[t] for t in p],[w[t] for t in p],sg,6+10*i))
            seen=[];live={}
            for k in sorted(new,key=lambda k:-len(k)):
                f=frozenset(k)
                if not any(f<=s for s in seen):seen.append(f);live[k]=new[k]
        ret.update(tuple(sorted(tuple(a*b for a,b in zip(o,r)) for r,b in F)) for F in live.values())
    return ret

if __name__=='__main__':
    expected=[frozenset(((-2,1,2,-1),(-1,0,1,-1))),frozenset(((-1,-1,1,1),(-1,0,0,1)))]
    for s in (-1,1):
        cs=census(s)
        new=[c for c in cs if not all(r[:2]==r[2:] for r in c) and not all(r[:2]==(0,0) for r in c) and not all(r[2:]==(0,0) for r in c)]
        assert all(any(set(c)<=e for e in expected) for c in new),(s,cs)
        if s<0: assert not new,cs
        else: assert all(tuple(sorted(e)) in cs for e in expected),cs
        print('sign',s,'exact cone list',sorted(cs))
