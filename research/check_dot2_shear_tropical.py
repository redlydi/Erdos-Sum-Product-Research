"""Exact integer tropical certificate for two G shears versus one H shear."""
from itertools import product

A = ((-2, 2, 0), (-1, 0, 1))
B = ((0, 2, -2), (0, -1, 1))
D = ((2, -1, -1), (0, 0, 0))
delta = (50, 53, 47)
phases = (0, 1, -1)


def choices(C, eps):
    for reflection, r in product(range(2), range(3)):
        yield tuple(tuple(eps * C[s ^ reflection][((-1 if reflection else 1) * k + r) % 3]
                          for k in range(3)) for s in range(2))


def det(M):
    a,b,c = M
    return (a[0]*(b[1]*c[2]-b[2]*c[1]) -
            a[1]*(b[0]*c[2]-b[2]*c[0]) +
            a[2]*(b[0]*c[1]-b[1]*c[0]))


def rank(M):
    from itertools import combinations
    for cols in combinations(range(len(M[0])), 3):
        if det([[r[i] for i in cols] for r in M]):
            return 3
    for i,j in combinations(range(3), 2):
        for a,b in combinations(range(len(M[0])), 2):
            if M[i][a]*M[j][b] != M[i][b]*M[j][a]:
                return 2
    return int(any(any(row) for row in M))


def test(eps1, eps2):
    counts = {(1,2):0, (2,3):0, "rank3":0, "nonnegative":0}
    for H in product(choices(A, 1), choices(D, eps1), choices(D, eps2)):
        for K in product(range(3), repeat=3):
            E = [[H[j][0][(K[h]+phases[j]*h)%3] -
                  H[j][1][(K[h]+phases[j]*h)%3] for j in range(3)]
                 for h in range(3)]
            d = det(E)
            if d == 0:
                x,y = rank(E),rank([row+[val] for row,val in zip(E,delta)])
                assert x < y, (H, K, E)
                counts[x,y] += 1
                continue
            counts["rank3"] += 1
            w = [(1 if d > 0 else -1)*det([[delta[h] if i == j else E[h][i]
                                           for i in range(3)] for h in range(3)])
                 for j in range(3)]
            if min(w) < 0:
                continue
            counts["nonnegative"] += 1
            possible = True
            for h,r in product(range(3), repeat=2):
                v = [abs(d)*(50*A[s][(k+h)%3]+B[s][k]) +
                     sum(w[j]*H[j][s][(k+r+phases[j]*h)%3] for j in range(3))
                     for s,k in product(range(2),range(3))]
                if v.count(min(v)) == 1:
                    possible = False
                    break
            assert not possible, (H, K, E, w)
    assert counts == {(1,2):144, (2,3):1656, "rank3":4032, "nonnegative":504}
    return counts


if __name__ == "__main__":
    for eps1,eps2 in product((-1,1), repeat=2):
        print(eps1, eps2, test(eps1, eps2), "no surviving type")
