#!/usr/bin/env python3
"""Controls for referee §13 (exact arithmetic).

A. Sharper cycle-trace theorem (disconnected monodromy, identity component irreducible):
   A1 outer adjoint SL3: H = <Ad PGL3, theta> in PGL(sl3), theta(X) = -J X^T J^{-1} (pinned outer).
      With lambda = 2 rho^vee = diag(z^2, 1, z^-2): tr(theta Ad(lambda(z))^{f})^e is a nonzero Laurent
      polynomial whose leading coefficient is the theta-scalar on the highest-root line.
   A2 O4-type: H^0 = PGL2 x PGL2 on C^2 (x) C^2, outer swap: leading coefficient 1.
   A3 dihedral negative control: H^0 = torus (reducible), coset n.T has trace identically 0.
B. Two non-cyclic decomposition places for a C3^2 field: L = L7 * L31 (cubic subfields).
C. Ramified self-twist mapping to an unramified-type nonzero central class (G = C3^2, D_7 = G):
   psi(sigma) = chi_2, psi(tau) = 1 is a sigma-coboundary (so res to inertia is 0) but not a global
   coboundary; and g0 = diag(1, z3, z3^2) realizes chi_1 as a self-twist of Ind_{K1} theta.
"""
from fractions import Fraction as Fr
from itertools import product
import random

def mm(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(len(B))) for j in range(len(B[0]))] for i in range(len(A))]
def tr(A):
    return sum(A[i][i] for i in range(len(A)))
def inv(A):
    n = len(A); M = [[Fr(x) for x in r] + [Fr(int(i == j)) for j in range(n)] for i, r in enumerate(A)]
    for c in range(n):
        p = next(r for r in range(c, n) if M[r][c] != 0); M[c], M[p] = M[p], M[c]
        pv = M[c][c]; M[c] = [x / pv for x in M[c]]
        for r in range(n):
            if r != c and M[r][c] != 0:
                f = M[r][c]; M[r] = [a - f * b for a, b in zip(M[r], M[c])]
    return [r[n:] for r in M]

# ---------- A1: sl3 basis and adjoint action ----------
def E(i, j):
    M = [[0] * 3 for _ in range(3)]; M[i][j] = 1; return M
basis = [E(i, j) for i in range(3) for j in range(3) if i != j]
basis += [[[1, 0, 0], [0, -1, 0], [0, 0, 0]], [[0, 0, 0], [0, 1, 0], [0, 0, -1]]]
def coords(X):
    # off-diagonal entries then (h1, h2) with X_diag = a h1 + b h2: a = X00, b = -X22
    v = [X[i][j] for i in range(3) for j in range(3) if i != j]
    return v + [X[0][0], -X[2][2]]
def op_matrix(f):
    cols = [coords(f(B)) for B in basis]
    return [list(r) for r in zip(*cols)]
def Ad(g):
    gi = inv(g)
    return op_matrix(lambda X: mm(mm(g, X), gi))
J = [[0, 0, 1], [0, -1, 0], [1, 0, 0]]
Ji = inv(J)
theta = op_matrix(lambda X: [[-x for x in r] for r in mm(mm(J, [list(c) for c in zip(*X)]), Ji)])
# theta normalizes Ad(PGL3): theta Ad(g) theta^-1 = Ad(J g^{-T} J^-1)
rnd = random.Random(1230)
def rmat():
    while True:
        g = [[rnd.randint(-3, 3) for _ in range(3)] for _ in range(3)]
        try:
            inv(g); return g
        except StopIteration:
            pass
for _ in range(3):
    g = rmat()
    lhs = mm(mm(theta, Ad(g)), inv(theta))
    gT = [list(c) for c in zip(*inv(g))]
    rhs = Ad(mm(mm(J, gT), Ji))
    assert all(Fr(a) == Fr(b) for ra, rb in zip(lhs, rhs) for a, b in zip(ra, rb))
assert mm(theta, theta) == [[int(i == j) for j in range(8)] for i in range(8)]

def lam(z):
    return [[Fr(z) ** 2, 0, 0], [0, 1, 0], [0, 0, Fr(z) ** -2]]
def laurent_trace(f, e, zs=range(2, 13)):
    """Return tr((theta Ad(lambda(z))^f)^e) at several z and recover the Laurent coefficients."""
    vals = {}
    for z in zs:
        Y = mm(theta, Ad([[x ** f if i == j else 0 for j, x in enumerate(row)] for i, row in enumerate(lam(z))]))
        P = [[int(i == j) for j in range(8)] for i in range(8)]
        for _ in range(e):
            P = mm(P, Y)
        vals[z] = tr(P)
    return vals
for f in (1, 2, 3):
    for e in (1, 2, 3):
        vals = laurent_trace(f, e)
        if e % 2 == 1:
            # expected eps * (z^{4fe} + z^{-4fe}) with eps = theta-scalar on the highest-root line
            eps = {z: v / (Fr(z) ** (4 * f * e) + Fr(z) ** (-4 * f * e)) for z, v in vals.items()}
            assert len(set(eps.values())) == 1 and list(eps.values())[0] in (1, -1)
        else:
            # theta^e = 1: tr Ad(lambda(z)^{fe}) = 2 + sum_alpha z^{<alpha, 2 rho^v> f e}
            for z, v in vals.items():
                exp = 2 + sum(Fr(z) ** (k * f * e) for k in (2, 2, 4, -2, -2, -4))
                assert v == exp
        assert all(v != 0 for v in vals.values())
# random points of the outer coset: nonzero
assert any(tr(mm(theta, Ad(rmat()))) != 0 for _ in range(5))
print("[A1] outer adjoint SL3: tr((theta.Ad lambda(z)^f)^e) = eps(z^{4fe}+z^{-4fe}) (e odd), "
      "nonzero leading coefficient for f,e in {1,2,3}")

# ---------- A2: O4-type ----------
def kron(A, B):
    return [[A[i][j] * B[k][l] for j in range(len(A)) for l in range(len(B))] for i in range(len(A)) for k in range(len(B))]
SW = [[0] * 4 for _ in range(4)]
for a in range(2):
    for b in range(2):
        SW[2 * b + a][2 * a + b] = 1
for f in (1, 2, 3):
    for z in range(2, 7):
        l = [[Fr(z) ** f, 0], [0, Fr(z) ** -f]]
        assert tr(mm(SW, kron(l, l))) == Fr(z) ** (2 * f) + Fr(z) ** (-2 * f)
print("[A2] PGL2^2 with outer swap: tr(swap.(lambda x lambda)(z)^f) = z^{2f} + z^{-2f}")

# ---------- A3: dihedral negative ----------
n_ = [[0, 1], [1, 0]]
assert all(tr(mm(n_, [[Fr(a), 0], [0, Fr(b)]])) == 0 for a in range(1, 6) for b in range(1, 6))
print("[A3] dihedral (identity component reducible): coset trace identically 0 -- hypothesis essential")

# ---------- B: two non-cyclic places ----------
def is_prime(n):
    return n > 1 and all(n % d for d in range(2, int(n ** 0.5) + 1))
def cube(p, q):   # p is a cube mod q (q = 1 mod 3)
    return pow(p, (q - 1) // 3, q) == 1
p, q = 7, 31
assert is_prime(p) and is_prime(q) and p % 3 == 1 and q % 3 == 1
assert not cube(q, p) and not cube(p, q)          # both D_7 and D_31 are C3^2
assert cube(13, 7)                                 # contrast: (7,13) has S_nc = {7}
print("[B] L7*L31: S_nc = {7, 31}, both decomposition groups C3^2 (global intersection matters)")

# ---------- C: ramified-to-unramified coupling ----------
G = [(a, d) for a in range(3) for d in range(3)]
def act(g, c):     # (g.c)(x) = c(x - g), c: G -> Z/3 (exponents of zeta_3), modulo constants
    return {x: c[((x[0] - g[0]) % 3, (x[1] - g[1]) % 3)] for x in G}
def eq_mod_const(u, v):
    k = (u[G[0]] - v[G[0]]) % 3
    return all((u[x] - v[x] - k) % 3 == 0 for x in G)
sigma, tau = (1, 0), (0, 1)
chi2 = {x: x[1] % 3 for x in G}                      # chi_2 as an element of C^G[3]
c0 = {x: (-x[0] * x[1]) % 3 for x in G}
diff = {x: (act(sigma, c0)[x] - c0[x]) % 3 for x in G}
assert eq_mod_const(diff, chi2)                       # psi|<sigma> is a coboundary: res to inertia = 0
zero = {x: 0 for x in G}
sols = 0
for vals in product(range(3), repeat=9):
    b = dict(zip(G, vals))
    if eq_mod_const({x: (act(sigma, b)[x] - b[x]) % 3 for x in G}, chi2) and \
       eq_mod_const({x: (act(tau, b)[x] - b[x]) % 3 for x in G}, zero):
        sols += 1
assert sols == 0                                      # not a global coboundary (mu_3-valued b; general b in text)
# self-twist realized by g0 = diag(1, z, z^2) on Ind from the ramified cubic: g0 P g0^-1 = z^{-1}-twist of P
# model: rho(sigma) = cyclic permutation P (times diagonal), rho(W_K) diagonal; exponents mod 3
P = [[0, 0, 1], [1, 0, 0], [0, 1, 0]]
# conjugation of P by diag(z^0, z^1, z^2): entry (i,j) multiplied by z^{i-j}; nonzero entries have i-j = 1 mod 3
assert all(((i - j) % 3 == 1) for i in range(3) for j in range(3) if P[i][j])
print("[C] psi = chi_2(chi_1(.)): res to inertia trivial, global class nonzero; chi_1 is a ramified self-twist "
      "of Ind_{K1} theta (g0 = diag(1,z,z^2)) -> unramified-type central class realized by a RAMIFIED self-twist")
print("SHARPER CYCLE-TRACE / LOCAL CONTROLS PASSED")
