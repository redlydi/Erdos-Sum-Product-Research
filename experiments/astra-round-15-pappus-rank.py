from fractions import Fraction as Q

def cross(a, b):
    return tuple(a[(i+1)%3]*b[(i+2)%3]-a[(i+2)%3]*b[(i+1)%3] for i in range(3))

A = [(1,2,1), (4,2,1), (9,2,1)]
B = [(2,3,1), (8,3,1), (17,3,1)]
ij = [(i,j) for i in range(3) for j in range(3) if i != j]
crosslines = {(i,j): cross(A[i], B[j]) for i,j in ij}
pairs = [(0,1),(0,2),(1,2)]
C = [cross(crosslines[i,j],crosslines[j,i]) for i,j in pairs]
assert sum(x*y for x,y in zip(cross(C[0],C[1]),C[2])) == 0

def transform(p):
    M = [[2,1,5],[3,7,11],[1,2,31]]
    a,b,c = [sum(x*y for x,y in zip(row,p)) for row in M]
    x,y = Q(a,c),Q(b,c)
    return x+1,y+100*x+1000

points = [transform(p) for p in A+B+C]
L = [[0,1,2],[3,4,5]]
L += [[i,j+3,6+pairs.index(tuple(sorted((i,j))))] for i,j in ij]
L += [[6,7,8]]
data = []
for k,ends in enumerate(L):
    P,R = [points[i] for i in ends[:2]]
    slope = (P[1]-R[1])/(P[0]-R[0])
    offset = P[1]-slope*P[0]
    assert slope>0 and offset>0
    for i in ends:
        x,y = points[i]
        rawx,rawy = x*slope/offset, y/offset
        assert rawx>0 and rawy-rawx == 1
        data.append((i,k+9,rawx,rawy))
assert len(set(z for row in data for z in row[2:])) == 54

def rank(A):
    A = [r[:] for r in A]
    i = 0
    for j in range(len(A[0])):
        k = next((k for k in range(i,len(A)) if A[k][j]),None)
        if k is None: continue
        A[i],A[k] = A[k],A[i]
        for k in range(i+1,len(A)):
            if not A[k][j]: continue
            t = A[k][j]/A[i][j]
            for l in range(j,len(A[0])):
                A[k][l] -= t*A[i][l]
        i += 1
    return i

rows = [[Q((v==a)-(v==b)) for a,b,x,y in data] for v in range(18)]
stack = rows + [[u*r[2] for u,r in zip(row,data)] for row in rows]
assert rank(stack)==26
print(f'{len(data)} edges; 54 distinct positive endpoints; rank {rank(stack)}; stress dimension {len(data)-rank(stack)}')
