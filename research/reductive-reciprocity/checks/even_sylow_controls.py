#!/usr/bin/env python3
"""Controls for referee §14 (EVEN-SYLOW-REVERSE-DESCENT.md @ 58011cc / 77f22e0). Exact arithmetic.

Lattice translation. C = X (x) k^x / with X = X_*(C) = Z^r, theta acting by an integer matrix A
(theta(e(x)) = e(Ax), e(x) = exp(2 pi i x), x in X_Q / X).  For a 2-power torsion z = e(x):
  z in C^P              <=>  (A - 1) x in X                       ("Y")
  z in (1+theta)C        <=>  x in (1+A) X_Q + X                   ("N1", also the full theta-test,
                                                                   since (1-A^2)X_Q c (1+A)X_Q)
  z in (1+theta^2)C      <=>  x in (1+A^2) X_Q + X                 ("N2", = theta^2-test = real-place test)
  z in C^2               always (C divisible)                      (theta = 1 test)
  z in (C^P)^2           <=>  (A - 1) x in 2X + (A - 1)X           (z = w^2, w in C^P)
Obstruction group O(X) = (Y cap N1 cap N2) / ((C^P)^2), represented on the grid (1/4)X/X.

1. Dot's rank-four C4 torus (draft §6): z = e(1/2,1/2,0,0) in Y cap N1 cap N2, not a square in C^P.
2. Exhaustive search: all A in GL_r(Z), r <= 3, entries in {-1,0,1}, A^4 = 1 != A^2: O = 0.
3. Finite modules for G = C2 (component groups): (Z/2)^2 with swap = pi_0(C) of Res_{E/F}PGL_2:
   the bare norm test fails but the theta = 1 square test kills it.  Dot's (Z/4)^2, theta(a,b) = (a+2b,b):
   passes norm AND square tests, not in 2A^theta; it is a quotient of the permutation module
   Z/4 (+) Z/4[C2], hence occurs as the dual of mu_H for a semisimple Res-type A group.
4. Transfer identity w^2 = z^[G:P] for P-fixed v with v^2 = z (G = C3 x C2 permuting a torus).
5. Central-character constraint (CC) on Dot's torus for every theta-stable mu_2-coupling: silent.
"""
from fractions import Fraction as Fr
from itertools import product

def smith(A):
    m = len(A); n = len(A[0])
    A = [row[:] for row in A]
    U = [[int(i == j) for j in range(m)] for i in range(m)]
    V = [[int(i == j) for j in range(n)] for i in range(n)]
    t = 0
    while t < min(m, n):
        piv = None
        for i in range(t, m):
            for j in range(t, n):
                if A[i][j] != 0 and (piv is None or abs(A[i][j]) < abs(A[piv[0]][piv[1]])):
                    piv = (i, j)
        if piv is None: break
        i, j = piv
        A[t], A[i] = A[i], A[t]; U[t], U[i] = U[i], U[t]
        for r in A: r[t], r[j] = r[j], r[t]
        for r in V: r[t], r[j] = r[j], r[t]
        done = False
        while not done:
            done = True
            for i in range(t + 1, m):
                q = A[i][t] // A[t][t]
                if q:
                    A[i] = [a - q * b for a, b in zip(A[i], A[t])]; U[i] = [a - q * b for a, b in zip(U[i], U[t])]
                if A[i][t]:
                    A[t], A[i] = A[i], A[t]; U[t], U[i] = U[i], U[t]; done = False
            for j in range(t + 1, n):
                q = A[t][j] // A[t][t]
                if q:
                    for r in A: r[j] -= q * r[t]
                    for r in V: r[j] -= q * r[t]
                if A[t][j]:
                    for r in A: r[t], r[j] = r[j], r[t]
                    for r in V: r[t], r[j] = r[j], r[t]
                    done = False
        t += 1
    return A, U, V

def mat_mul(A, B):
    return [[sum(a * b for a, b in zip(r, c)) for c in zip(*B)] for r in A]
def mv(A, x):
    return [sum(a * b for a, b in zip(r, x)) for r in A]
def I(r): return [[int(i == j) for j in range(r)] for i in range(r)]
def add(A, B, s=1): return [[a + s * b for a, b in zip(ra, rb)] for ra, rb in zip(A, B)]

def left_kernel_int(M):
    """Integer rows k with k M = 0 spanning the rational left kernel."""
    T = [list(c) for c in zip(*M)]            # M^T ; want ker(M^T)
    D, U, V = smith(T)
    r = sum(1 for i in range(min(len(D), len(D[0]))) if D[i][i] != 0)
    n = len(T[0])
    return [[V[i][c] for i in range(n)] for c in range(r, n)]

def in_V_plus_X(M, x):
    """x in M X_Q + X ?  (M integer r x r)."""
    K = left_kernel_int(M)
    if not K:
        return True
    Kx = mv(K, x)
    D, U, V = smith(K)                        # U K V = D ; solve K n = Kx
    b = mv(U, Kx)
    for i in range(len(D)):
        d = D[i][i] if i < len(D[0]) else 0
        if d == 0:
            if b[i] != 0: return False
        elif Fr(b[i]) / d != int(Fr(b[i]) / d) or (Fr(b[i]) / d).denominator != 1:
            return False
    return True

def rank_mod2(rows):
    rows = [[v % 2 for v in r] for r in rows]
    rk = 0; ncol = len(rows[0]) if rows else 0
    for c in range(ncol):
        p = next((i for i in range(rk, len(rows)) if rows[i][c]), None)
        if p is None: continue
        rows[rk], rows[p] = rows[p], rows[rk]
        for i in range(len(rows)):
            if i != rk and rows[i][c]:
                rows[i] = [(a + b) % 2 for a, b in zip(rows[i], rows[rk])]
        rk += 1
    return rk

def analyse(A, grid=4):
    r = len(A)
    Am1 = add(A, I(r), -1)
    N1 = add(I(r), A)
    A2 = mat_mul(A, A)
    N2 = add(I(r), A2)
    imgcols = [list(c) for c in zip(*Am1)]
    base = rank_mod2(imgcols)
    bad = []
    for num in product(range(grid), repeat=r):
        x = [Fr(k, grid) for k in num]
        y = mv(Am1, x)
        if any(v.denominator != 1 for v in y):
            continue                           # not in C^P
        if not (in_V_plus_X(N1, x) and in_V_plus_X(N2, x)):
            continue
        yint = [int(v) for v in y]
        if rank_mod2(imgcols + [yint]) > base:  # (A-1)x not in 2X + (A-1)X
            bad.append(num)
    return bad

# 1. Dot's torus: theta(t,s,a,b) = (t a, s^-1 a, b, a^-1)  -> exponent matrix
A_dot = [[1, 0, 1, 0], [0, -1, 1, 0], [0, 0, 0, 1], [0, 0, -1, 0]]
A4 = mat_mul(mat_mul(A_dot, A_dot), mat_mul(A_dot, A_dot))
assert A4 == I(4) and mat_mul(A_dot, A_dot) != I(4)
bad = analyse(A_dot)
assert (2, 2, 0, 0) in bad
print(f"[1] Dot rank-4 C4 torus: z = e(1/2,1/2,0,0) passes all local tests, not in (C^P)^2; "
      f"{len(bad)} bad grid points")

# 2. exhaustive small-rank search
found = {}
for r in (1, 2, 3):
    cnt = 0
    for ent in product((-1, 0, 1), repeat=r * r):
        A = [list(ent[i * r:(i + 1) * r]) for i in range(r)]
        A2 = mat_mul(A, A)
        if A2 == I(r): continue
        if mat_mul(A2, A2) != I(r): continue
        cnt += 1
        if analyse(A, grid=4):
            found.setdefault(r, []).append(A)
    print(f"[2] rank {r}: {cnt} order-4 matrices with entries in {{-1,0,1}}; obstruction found: {r in found}")
assert not found
# 3. finite modules (additive), G = C2
def finite_test(mods, theta):
    elems = list(product(*[range(m) for m in mods]))
    addm = lambda u, v: tuple((a + b) % m for a, b, m in zip(u, v, mods))
    inv_ = [e for e in elems if theta(e) == e]
    norms = {addm(e, theta(e)) for e in elems}
    sq = {addm(e, e) for e in elems}
    sq_inv = {addm(e, e) for e in inv_}
    norm_only = [z for z in inv_ if z in norms and z not in sq_inv]
    norm_sq = [z for z in inv_ if z in norms and z in sq and z not in sq_inv]
    return norm_only, norm_sq
no, ns = finite_test((2, 2), lambda e: (e[1], e[0]))
assert no and not ns
no2, ns2 = finite_test((4, 4), lambda e: ((e[0] + 2 * e[1]) % 4, e[1]))
assert (0, 2) in ns2
# quotient of permutation module Z/4 (+) Z/4[C2] -> (Z/4)^2 : e -> (1,0), f -> (0,1), theta f -> (2,1)
img = {((a + 2 * c) % 4, (b + c) % 4) for a in range(4) for b in range(4) for c in range(4)}
assert len(img) == 16
print("[3] (Z/2)^2 swap (Res PGL2): norm-only fails, square test kills it; "
      "Dot (Z/4)^2: passes norm+square, not in 2A^theta; is a quotient of Z/4 + Z/4[C2]")

# 4. transfer identity on a permutation torus for G = C3 x C2, P = C2 (multiplicative, exponents mod 8)
# C = (k^x)^6 permuted regularly; z = constant 2-power root of unity is G-fixed
G6 = [(a, b) for a in range(3) for b in range(2)]
gm = lambda g, h: ((g[0] + h[0]) % 3, (g[1] + h[1]) % 2)
z = {g: 4 for g in G6}                    # exponent of zeta_8: z = -1 constant
v = {g: 2 for g in G6}                    # v = i constant, P-fixed, v^2 = z
w = {g: sum(v[gm(c, g)] for c in [(0, 0), (1, 0), (2, 0)]) % 8 for g in G6}   # product over G/P reps
assert all((2 * w[g]) % 8 == (3 * z[g]) % 8 for g in G6)
print("[4] transfer: w^2 = z^[G:P] with [G:P] = 3")
print("EVEN-SYLOW CONTROLS PASSED")

# 5. Central-character constraint (CC) on Dot's torus.  f: C -> T_Z^ is the isogeny with
# X_*(T_Z^) = X' = X + Z y0 (y0 in (1/2)X, theta-stable, y0 = dual generator of the coupling mu_2).
# (CC) says f(z) must be a square in (T_Z^)^P.  Test for every admissible y0.
def in_lat(x, y0):
    if all(v.denominator == 1 for v in x): return True
    d = [a - b for a, b in zip(x, y0)]
    return all(v.denominator == 1 for v in d)
def cc_kills(A, x0, y0, grid=8):
    """True if f(e(x0)) is NOT a square in (T_Z^)^P (so (CC) excludes the defect)."""
    r = len(A); Am1 = add(A, I(r), -1)
    for num in product(range(grid), repeat=r):
        y = [Fr(k, grid) for k in num]
        if not in_lat(mv(Am1, y), y0):          # y must define a P-fixed point of T_Z^
            continue
        n = [a - 2 * b for a, b in zip(x0, y)]
        if in_lat(n, y0):
            return False                          # f(z) = (e(y))^2 with e(y) P-fixed
    return True
x0 = [Fr(1, 2), Fr(1, 2), 0, 0]
results = {}
for num in product(range(2), repeat=4):
    if not any(num): continue
    y0 = [Fr(k, 2) for k in num]
    if not all(v.denominator == 1 for v in mv(add(A_dot, I(4), -1), y0)):
        continue                                  # X + Z y0 not theta-stable
    results[num] = cc_kills(A_dot, x0, y0)
assert results[(1, 1, 0, 0)] is False             # coupling kernel generated by z itself: (CC) silent
print(f"[5] (CC) on Dot's torus, theta-stable couplings y0 in (1/2)X/X: "
      f"{ {k: ('excludes' if v else 'silent') for k, v in results.items()} }")
print("CC CONTROLS PASSED")
