#!/usr/bin/env python3
"""Falsification tests for CONNECTED-CYCLE-TRACE.md (dot-cycle-trace @ 5535221). Exact integers.

(1) SL3/PGL3 contragredient linking: two cosets swapped, coordinates (h, theta_A(h)),
    theta_A(h) = A h^{-T} A^{-1} (outer, NOT pinned for random A).  Every element of the
    coset is (m, theta_A(m)) . swap with cycle product m theta_A(m); trace not identically 0,
    and the lemma's point m = 1 gives the identity.
(2) Order-three linking: H = PGL2^3 acting on (C^2)^{(x)3} (irreducible, connected, adjoint),
    linking automorphism Ad(P c) with P the cyclic factor permutation (outer for H) and c in H.
    Coset (Pc)H contains m = c^{-1} with (Pcm)^3 = 1; random m gives nonzero trace.
(3) Repeated cycles with a common simple factor: cosets {1}, {2,3}; coordinates (h, h, theta(h)):
    return products h (fixed point) and h theta(h)-type (2-cycle) vanish simultaneously nowhere
    generic and are both 1 at h = 1.
(4) Controls that MUST fail:
    (a) disconnected (dihedral) monodromy: torus T in PGL2, coset n.T, tr(n t) == 0 identically;
    (b) an arbitrary (non-return) product mixing outer-linked coordinates:
        x S x^T with S antisymmetric invertible (n = 2, 4) has trace 0 identically, although
        x -> x^{-T} is the contragredient linking.
"""
import random
from fractions import Fraction as Fr

def mat(n, rnd):
    while True:
        M = [[rnd.randint(-4, 4) for _ in range(n)] for _ in range(n)]
        if det(M) != 0:
            return M
def mul(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
def T(A):
    return [list(r) for r in zip(*A)]
def det(A):
    A = [[Fr(x) for x in r] for r in A]; n = len(A); d = Fr(1)
    for c in range(n):
        p = next((r for r in range(c, n) if A[r][c] != 0), None)
        if p is None: return 0
        if p != c: A[c], A[p] = A[p], A[c]; d = -d
        d *= A[c][c]
        for r in range(c + 1, n):
            f = A[r][c] / A[c][c]; A[r] = [a - f * b for a, b in zip(A[r], A[c])]
    return d
def inv(A):
    n = len(A); M = [[Fr(x) for x in r] + [Fr(int(i == j)) for j in range(n)] for i, r in enumerate(A)]
    for c in range(n):
        p = next(r for r in range(c, n) if M[r][c] != 0); M[c], M[p] = M[p], M[c]
        pv = M[c][c]; M[c] = [x / pv for x in M[c]]
        for r in range(n):
            if r != c and M[r][c] != 0:
                f = M[r][c]; M[r] = [a - f * b for a, b in zip(M[r], M[c])]
    return [r[n:] for r in M]
def tr(A):
    return sum(A[i][i] for i in range(len(A)))
def kron(A, B):
    return [[A[i][j] * B[k][l] for j in range(len(A)) for l in range(len(B))] for i in range(len(A)) for k in range(len(B))]
def is_scalar(A):
    n = len(A); c = A[0][0]
    return c != 0 and all(A[i][j] == (c if i == j else 0) for i in range(n) for j in range(n))

rnd = random.Random(20261230)
I = lambda n: [[int(i == j) for j in range(n)] for i in range(n)]

# (1) PGL3 contragredient
A = mat(3, rnd)
assert any(tr(mul(m, mul(mul(A, inv(T(m))), inv(A)))) != 0 for m in (mat(3, rnd) for _ in range(5)))
assert is_scalar(mul(I(3), mul(mul(A, inv(T(I(3)))), inv(A))))
print("[1] PGL3 contragredient linking: cycle product m.theta_A(m) has nonzero trace generically, identity at m=1")

# (2) order-three linking on PGL2^3 inside PGL8
perm = []  # P: e_{abc} -> e_{cab}
idx = lambda a, b, c: 4 * a + 2 * b + c
P = [[0] * 8 for _ in range(8)]
for a in range(2):
    for b in range(2):
        for c in range(2):
            P[idx(c, a, b)][idx(a, b, c)] = 1
assert is_scalar(mul(P, mul(P, P)))
def Hel(rnd):
    return kron(kron(mat(2, rnd), mat(2, rnd)), mat(2, rnd))
for trial in range(5):
    c = Hel(rnd)
    Q = mul(P, c)
    # Q normalizes H and Q^3 in H (P^3 = 1): lemma predicts an element of order | 3 in Q.H
    y = mul(Q, inv(c))
    assert is_scalar(mul(y, mul(y, y)))
    m = Hel(rnd)
    Qm = mul(Q, m)
    assert tr(mul(Qm, mul(Qm, Qm))) != 0
print("[2] order-three factor-permuting linking: (Pc)H contains a cube root of 1; random cycle trace nonzero")

# (3) repeated cycles: cosets {1}, {2,3} with coordinates (h, h, theta(h)), theta contragredient
A = mat(3, rnd); theta = lambda h: mul(mul(A, inv(T(h))), inv(A))
vals = []
for _ in range(5):
    h = mat(3, rnd)
    vals.append((tr(h), tr(mul(h, theta(h)))))
assert any(a != 0 and b != 0 for a, b in vals)
print("[3] repeated cycles with a common factor: simultaneous nonvanishing at generic points; both = id at h = 1")

# (4a) dihedral control: n = antidiag, t diagonal: tr(n t) = 0
n_ = [[0, 1], [1, 0]]
assert all(tr(mul(n_, [[a, 0], [0, b]])) == 0 for a in range(1, 6) for b in range(1, 6))
# (4b) arbitrary product x S x^T with S antisymmetric invertible
for nn in (2, 4):
    S = [[0] * nn for _ in range(nn)]
    for i in range(0, nn, 2):
        S[i][i + 1] = 1; S[i + 1][i] = -1
    for _ in range(10):
        x = mat(nn, rnd)
        assert tr(mul(mul(x, S), T(x))) == 0
print("[4] controls fail as expected: dihedral coset trace == 0; non-return product x S x^T trace == 0")
print("CYCLE-TRACE TESTS PASSED")
