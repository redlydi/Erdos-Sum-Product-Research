"""Run with python3 astra_cube_checks.py and libz3 installed.
Finite regression tests plus a real-arithmetic check, not a proof of I, II
or of any entropy or asymptotic assertion.
"""
from collections import Counter
import ctypes
from ctypes.util import find_library
from itertools import product, combinations_with_replacement
from math import log2, prod
from fractions import Fraction


def margins():
    # Allow the real relaxations of both ceiling choices.
    query = """
(set-logic QF_NRA)
(declare-const d Real)
(declare-const s Real)
(declare-const k Real)
(define-fun l () Real (/ d 16))
(define-fun g () Real (/ (* d d) 100000000))
(define-fun sig () Real (/ (* g g) 1000000000))
(assert (and (< 0 d) (< d 1)
             (<= 1024 (* s g)) (<= (* s g) (+ 1024 g))
             (<= 2 (* k d)) (<= (* k d) 3)))
(assert (not (and
    (< (+ 4 (* 2 sig s) (* 5 s s sig)) (/ (* g s) 100))
    (< g l) (< (* 24 g) (/ l 16))
    (<= (* 12 k g) (/ l 10000)) (<= (* 6 g) (/ l 100000))
    (< (* 4 l) d) (<= (+ 1 (* k (- (* 8 l) (* 2 d)))) (- 2)))))
(check-sat)
"""
    z = ctypes.CDLL(find_library("z3") or "libz3.so.4")
    ptr = ctypes.c_void_p
    def function(name, result, *args):
        f = getattr(z, "Z3_" + name)
        f.argtypes, f.restype = args, result
        return f
    cfg = function("mk_config", ptr)()
    ctx = function("mk_context", ptr, ptr)(cfg)
    try:
        answer = function("eval_smtlib2_string", ctypes.c_char_p,
                          ptr, ctypes.c_char_p)(ctx, query.encode()).strip()
        assert answer == b"unsat", answer
        print("Z3 negated scalar margins:", answer.decode())
    finally:
        function("del_context", None, ptr)(ctx)
        function("del_config", None, ptr)(cfg)


def entropy(items):
    counts = Counter(items)
    n = sum(counts.values())
    return log2(n) - sum(v * log2(v) for v in counts.values()) / n


def conditional(a, b):
    return entropy(zip(a, b)) - entropy(b)


def cubes():
    # All symmetric relations on three vertices including loops, dimensions 1..3.
    A = (1, 2, 4)
    pairs = list(combinations_with_replacement(A, 2))
    tested = 0
    for mask in range(1, 1 << len(pairs)):
        edges = {p for j, p in enumerate(pairs) if mask >> j & 1}
        edges |= {(y, x) for x, y in edges}
        arrays = [(x,) for x in A]
        for dim in range(1, 4):
            m = 1 << (dim - 1)
            arrays = [a+b for a in arrays for b in arrays
                      if all(pair in edges for pair in zip(a, b))]
            assert len(arrays) * 9**(m*dim) >= 3**(2*m)*len(edges)**(m*dim)
            left = [a[:m] for a in arrays]
            for op in (sum, prod):
                h = entropy(map(op, left))
                hh = entropy(map(op, arrays))
                out = [tuple(op(p) for p in zip(a[:m], a[m:])) for a in arrays]
                b = conditional(list(map(op, left)), out)
                assert b <= 2*h-hh+2*entropy(left)-entropy(arrays)+1e-10
                prev = 0
                for j in range(m):
                    R = [o[:j] for o in out]
                    RS = [o[:j+1] for o in out]
                    RE = [(r, a[j], a[m+j]) for r, a in zip(R, arrays)]
                    W = [op(a[:j]) for a in arrays]
                    Y = [op(a[:j+1]) for a in arrays]
                    cur = conditional(Y, RS)
                    info = cur - conditional(Y, RE)
                    correction = conditional(W, R) - conditional(W, RE)
                    assert abs(info - cur + prev - correction) < 1e-10
                    prev = cur
                assert abs(prev-b) < 1e-10
            tested += 1
    print("Graph/dimension cases:", tested)


def lifts():
    # Include coincident images and negative coefficients.
    T = (1, 2, 3, 6)
    count = 0
    for multiplicative in (False, True):
        for c in ((1, -1), (0, 2), (1, 1)):
            def image(t):
                return prod(t) if multiplicative else sum(x*y for x,y in zip(c,t))
            def move(x, h):
                return h*x if multiplicative else h+x
            mult = Counter(map(image, product(T, repeat=2)))
            lifted = {x*100**j if multiplicative else x+100*j
                      for x, size in mult.items() for j in range(size)}
            assert len(lifted) == len(T)**2
            diffs = {Fraction(x, y) if multiplicative else x-y
                     for x,y in product(T, repeat=2)}
            for shifts in product(diffs, repeat=2):
                valid = prod(sum(move(x,h) in T for x in T) for h in shifts)
                overlap = sum(move(x,image(shifts)) in lifted for x in lifted)
                assert overlap >= valid
                count += 1
    print("Lift checks:", count)


if __name__ == "__main__":
    margins()
    cubes()
    lifts()
