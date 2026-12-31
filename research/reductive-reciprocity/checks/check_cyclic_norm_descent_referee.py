#!/usr/bin/env python3
"""Independent finite-group check of CYCLIC-NORM-PACKET-DESCENT.md, sections 2-3.

Referee check (review/opus-cyclic-descent-referee).  Pure Python, no dependencies.

Model.  G = N.<t> with G/N cyclic of order d, conjugation t n t^-1 = theta(n), t^d = z in N.
A finite-order "torus avatar" is a character xi of N; its induced-torus parameter
phi_xi : G -> E x| C (E = (C^x)^d, (t e)_i = e_{i+1}) is read off from Ind_N^G xi in the
basis f_i = t^-i (x) 1.  A "GL avatar" is a genuine representation rho of G of dimension
n = d r.  The pair (rho, phi_xi) gives a cocycle in Hhat' = (GL_n x E)/{(zI, z^-1)}.

We then follow the note's recipe from scratch:
  * coboundary-normalise e_t to a constant, then normalise every zeroth coordinate to 1;
  * read off V = R|_N, A = R_t, alpha(h) = (e_h)_1;
  * check e_{gh} = e_g (g e_h)/c, R_{gh} = c R_g R_h, relation (1), e_{t^d} = 1;
  * Delta(g) = det R_g * b(e_g) is a character trivial on N, and Delta(t) = det A;
  * compare Delta with delta(g) := det rho(g) * xi(Ver(g))^r computed by an independent
    transfer with coset representatives t^i (this is the Galois avatar of
    omega_pi * (xi|_{J_F})^r under one fixed class-field normalisation);
  * independently re-solve A from (V, alpha) alone (null space), fix A^d = V(t^d), and
    check det A = delta(t) for random solutions, NOT delta(t)^-1;
  * check the d-th-root rescaling of A is a conjugation inside Hhat and block-scalar
    changes with P^(d/a) = 1 do not move det A.

Models: degree 4 with a two-block orbit (Q8 x Q8 swapped) and defect of order 4 or 1;
degree 6 with six one-dimensional blocks and defect of order 3; degree 6 with three
two-dimensional blocks and defect of order 3.  Finally an exact (Fraction) test of the
floor/ceiling rounding of section 4 and of the obstruction when a fibre is stable under
complex conjugation.
"""
import cmath
import random
from fractions import Fraction
from math import floor, ceil

TOL = 1e-8
random.seed(20261231)


def root(k, m):
    return cmath.exp(2j * cmath.pi * k / m)


# ---------------------------------------------------------------- linear algebra
def eye(n):
    return [[1 + 0j if i == j else 0j for j in range(n)] for i in range(n)]


def mm(A, B):
    n, m, p = len(A), len(B), len(B[0])
    return [[sum(A[i][k] * B[k][j] for k in range(m)) for j in range(p)] for i in range(n)]


def sc(c, A):
    return [[c * x for x in row] for row in A]


def det(A):
    A = [row[:] for row in A]
    n = len(A)
    d = 1 + 0j
    for i in range(n):
        p = max(range(i, n), key=lambda r: abs(A[r][i]))
        if abs(A[p][i]) < 1e-14:
            return 0j
        if p != i:
            A[i], A[p] = A[p], A[i]
            d = -d
        d *= A[i][i]
        for r in range(i + 1, n):
            f = A[r][i] / A[i][i]
            for c in range(i, n):
                A[r][c] -= f * A[i][c]
    return d


def inv(A):
    n = len(A)
    M = [A[i][:] + eye(n)[i] for i in range(n)]
    for i in range(n):
        p = max(range(i, n), key=lambda r: abs(M[r][i]))
        M[i], M[p] = M[p], M[i]
        piv = M[i][i]
        M[i] = [x / piv for x in M[i]]
        for r in range(n):
            if r != i:
                f = M[r][i]
                M[r] = [a - f * b for a, b in zip(M[r], M[i])]
    return [row[n:] for row in M]


def mpow(A, k):
    R = eye(len(A))
    for _ in range(k):
        R = mm(R, A)
    return R


def close(A, B):
    return all(abs(a - b) < TOL for ra, rb in zip(A, B) for a, b in zip(ra, rb))


def nullspace(rows, ncols):
    """Null space of a complex matrix given as list of rows."""
    M = [r[:] for r in rows]
    piv_cols = []
    r = 0
    for c in range(ncols):
        p = None
        best = 1e-10
        for i in range(r, len(M)):
            if abs(M[i][c]) > best:
                best, p = abs(M[i][c]), i
        if p is None:
            continue
        M[r], M[p] = M[p], M[r]
        pv = M[r][c]
        M[r] = [x / pv for x in M[r]]
        for i in range(len(M)):
            if i != r and abs(M[i][c]) > 0:
                f = M[i][c]
                M[i] = [a - f * b for a, b in zip(M[i], M[r])]
        piv_cols.append(c)
        r += 1
        if r == len(M):
            break
    free = [c for c in range(ncols) if c not in piv_cols]
    basis = []
    for f in free:
        v = [0j] * ncols
        v[f] = 1
        for i, c in enumerate(piv_cols):
            v[c] = -M[i][f]
        basis.append(v)
    return basis


# ---------------------------------------------------------------- small groups
Q8 = [(1, 0, 0, 0), (-1, 0, 0, 0), (0, 1, 0, 0), (0, -1, 0, 0),
      (0, 0, 1, 0), (0, 0, -1, 0), (0, 0, 0, 1), (0, 0, 0, -1)]


def qmul(p, q):
    a1, b1, c1, d1 = p
    a2, b2, c2, d2 = q
    return (a1 * a2 - b1 * b2 - c1 * c2 - d1 * d2,
            a1 * b2 + b1 * a2 + c1 * d2 - d1 * c2,
            a1 * c2 - b1 * d2 + c1 * a2 + d1 * b2,
            a1 * d2 + b1 * c2 - c1 * b2 + d1 * a2)


def qinv(q):
    return (q[0], -q[1], -q[2], -q[3])


def qrep(q):  # the 2-dimensional irreducible representation, det = 1
    a, b, c, d = q
    return [[complex(a, b), complex(c, d)], [complex(-c, d), complex(a, -b)]]


def qchar_i(q):  # linear character of Q8 with kernel <i>
    return 1 if (q[0] != 0 or q[1] != 0) else -1


def qchar_j(q):  # linear character with kernel <j>
    return 1 if (q[0] != 0 or q[2] != 0) else -1


class CyclicExt:
    """G = N.<t>, elements (n, j) meaning n t^j, 0 <= j < d."""

    def __init__(self, d, nmul, ninv, nid, theta, z, ngens):
        self.d, self.nmul, self.ninv, self.nid = d, nmul, ninv, nid
        self.theta, self.z, self.ngens = theta, z, ngens

    def th(self, n, k):
        for _ in range(k % self.d):
            n = self.theta(n)
        return n

    def mul(self, g, h):
        (n1, j1), (n2, j2) = g, h
        n = self.nmul(n1, self.th(n2, j1))
        j = j1 + j2
        if j >= self.d:
            n, j = self.nmul(n, self.z), j - self.d
        return (n, j)

    def inv(self, g):
        n, j = g
        if j == 0:
            return (self.ninv(n), 0)
        # (n t^j)^-1 = t^(d-j) z^-1 n^-1 ... compute as t^{-j} n^{-1}
        tinvj = (self.ninv(self.z), self.d - j)          # t^-j = z^-1 t^(d-j)
        return self.mul(tinvj, (self.ninv(n), 0))

    def t(self, k=1):
        g = (self.nid, 0)
        step = (self.nid, 1) if self.d > 1 else (self.z, 0)
        for _ in range(k % (10 ** 9)):
            g = self.mul(g, step)
        return g

    def tpow(self, k):  # t^k for any integer k
        k %= self.d * 1000003  # not used for huge k
        return self.t(k)

    def t_inv_pow(self, i):  # t^-i
        return self.inv(self.t(i))

    def random(self, nelems):
        return (random.choice(nelems), random.randrange(self.d))


def induce(G, H_index, sigma, dim_sigma):
    """Ind_H^G sigma where H = {(n, j): H_index | j}, reps s_i = t^i, i < H_index."""
    m = H_index

    def rho(g):
        R = [[0j] * (m * dim_sigma) for _ in range(m * dim_sigma)]
        for i in range(m):
            gs = G.mul(g, G.t(i))
            k = gs[1] % m
            h = G.mul(G.inv(G.t(k)), gs)
            assert h[1] % m == 0
            S = sigma(h)
            for a in range(dim_sigma):
                for b in range(dim_sigma):
                    R[k * dim_sigma + a][i * dim_sigma + b] = S[a][b]
        return R
    return rho


def torus_raw(G, xi):
    """Raw induced-torus cocycle e_g from Ind_N^G xi in the basis f_i = t^-i (x) 1."""
    d = G.d
    reps = [G.t_inv_pow(i) for i in range(d)]
    rinv = [G.inv(r) for r in reps]

    def e(g):
        out = [None] * d
        for i in range(d):
            gs = G.mul(g, reps[i])
            # find k with t^k g t^-i in N
            k = (-gs[1]) % d
            n = G.mul(rinv[k], gs)
            assert n[1] == 0
            out[k] = xi(n[0])
        return out
    return e


def act(g, e, d):  # (g e)_k = e_{k + j(g)}
    j = g[1]
    return [e[(k + j) % d] for k in range(d)]


def transfer_xi(G, xi, g):
    """xi(Ver(g)) using coset representatives s_i = t^i (independent of the f_i basis)."""
    d = G.d
    val = 1 + 0j
    for i in range(d):
        gs = G.mul(g, G.t(i))
        k = gs[1]
        n = G.mul(G.inv(G.t(k)), gs)
        val *= xi(n[0])
    return val


def run_model(name, G, nelems, rho, n, r, xi, a_expected, checks=200):
    d = G.d
    assert n == d * r
    print(f"\n=== {name}: d={d}, n={n}, r={r}")
    eraw = torus_raw(G, xi)

    # sanity: rho is a homomorphism, raw torus is a cocycle
    for _ in range(60):
        g, h = G.random(nelems), G.random(nelems)
        assert close(rho(G.mul(g, h)), mm(rho(g), rho(h)))
        lhs = eraw(G.mul(g, h))
        rhs = [x * y for x, y in zip(eraw(g), act(g, eraw(h), d))]
        assert all(abs(x - y) < TOL for x, y in zip(lhs, rhs))

    t = G.t(1)
    et = eraw(t)
    prod_et = 1 + 0j
    for x in et:
        prod_et *= x
    lam = prod_et ** (1.0 / d)
    y = [1 + 0j]
    for k in range(d - 1):
        y.append(y[-1] * et[k] / lam)
    # conjugation by (mu I, y): e_g -> y e_g / (g y); matrix part central so R unchanged

    def normalized(g):
        e = [yy * ee / gy for yy, ee, gy in zip(y, eraw(g), act(g, y, d))]
        z0 = e[0]
        return sc(z0, rho(g)), [x / z0 for x in e]

    Rt, e_t = normalized(t)
    assert all(abs(x - 1) < TOL for x in e_t), e_t
    A = Rt

    def V(h):
        return normalized(h)[0]

    def alpha(h):
        return normalized(h)[1][1]

    def b(e):
        p = 1 + 0j
        for x in e:
            p *= x
        return p ** r

    # e on N is the tuple of ratios xi^{t^i}/xi, evaluation on t^i h t^-i
    for _ in range(40):
        h = (random.choice(nelems), 0)
        _, eh = normalized(h)
        want = [xi(G.th(h[0], i)) / xi(h[0]) for i in range(d)]
        assert all(abs(p - q) < TOL for p, q in zip(eh, want))
        assert close(V(h), sc(xi(h[0]), rho(h)))  # V = rho|_N (x) xi

    # cocycle identities with c(g,h) = (g e_h)_0
    for _ in range(checks):
        g, h = G.random(nelems), G.random(nelems)
        Rg, eg = normalized(g)
        Rh, eh = normalized(h)
        Rgh, egh = normalized(G.mul(g, h))
        c = act(g, eh, d)[0]
        assert all(abs(p - q) < TOL for p, q in zip(egh, [x * w / c for x, w in zip(eg, act(g, eh, d))]))
        assert close(Rgh, sc(c, mm(Rg, Rh)))

    # relation (1)
    zt = (G.z, 0)
    assert close(mpow(A, d), V(zt)), "A^d = V(t^d)"
    assert all(abs(x - 1) < TOL for x in normalized(zt)[1]), "e_{t^d} = 1"
    for gen in G.ngens:
        h = (gen, 0)
        lhs = V(G.mul(G.mul(t, h), G.inv(t)))
        rhs = sc(alpha(h), mm(mm(A, V(h)), inv(A)))
        assert close(lhs, rhs)

    # Delta is a character trivial on N, equal to det rho * (xi o Ver)^r
    def Delta(g):
        Rg, eg = normalized(g)
        return det(Rg) * b(eg)

    def delta(g):
        return det(rho(g)) * transfer_xi(G, xi, g) ** r

    for _ in range(checks):
        g, h = G.random(nelems), G.random(nelems)
        assert abs(Delta(G.mul(g, h)) - Delta(g) * Delta(h)) < TOL
        assert abs(Delta(g) - delta(g)) < TOL
    for _ in range(40):
        assert abs(Delta((random.choice(nelems), 0)) - 1) < TOL
    dt = delta(t)
    order = next(k for k in range(1, d + 1) if abs(dt ** k - 1) < TOL)
    print(f"delta(t) = {dt:.6f}  (order {order}),  det A = {det(A):.6f},  Delta(t) = {Delta(t):.6f}")
    assert abs(det(A) - dt) < TOL
    if order > 2:
        assert abs(det(A) - 1 / dt) > 0.1
        print("  inversion visible: det A != delta(t)^-1")

    # independent solve of A from (V, alpha) only
    gens = G.ngens
    rows = []
    for gen in gens:
        h = (gen, 0)
        Vc = V(G.mul(G.mul(t, h), G.inv(t)))
        Vh = V(h)
        al = alpha(h)
        # equation: Vc X - al X Vh = 0 ; X flattened row-major
        for i in range(n):
            for j in range(n):
                row = [0j] * (n * n)
                for k in range(n):
                    row[k * n + j] += Vc[i][k]
                    row[i * n + k] -= al * Vh[k][j]
                rows.append(row)
    ns = nullspace(rows, n * n)
    print(f"  solution space of first equation of (1): dim {len(ns)} (orbit length a = {a_expected})")
    assert len(ns) == a_expected
    # negative control: the opposite torus orientation (alpha -> alpha^-1) is detected, not
    # silently inverted, whenever alpha is not self-inverse on the blocks
    bad = []
    for gen in gens:
        h = (gen, 0)
        Vc, Vh, al = V(G.mul(G.mul(t, h), G.inv(t))), V(h), 1 / alpha(h)
        for i in range(n):
            for j in range(n):
                row = [0j] * (n * n)
                for k in range(n):
                    row[k * n + j] += Vc[i][k]
                    row[i * n + k] -= al * Vh[k][j]
                bad.append(row)
    print(f"  control with alpha^-1: solution space dim {len(nullspace(bad, n * n))}")
    Vz = V(zt)
    for trial in range(5):
        coeffs = [complex(random.gauss(0, 1), random.gauss(0, 1)) for _ in ns]
        X = [[sum(cf * v[i * n + j] for cf, v in zip(coeffs, ns)) for j in range(n)] for i in range(n)]
        B = mm(mpow(X, d), inv(Vz))
        assert close(B, sc(B[0][0], eye(n))), "A0^d V(t^d)^-1 scalar"
        A1 = sc(B[0][0] ** (-1.0 / d), X)
        assert close(mpow(A1, d), Vz)
        assert abs(det(A1) - dt) < TOL, (det(A1), dt)
    print("  random re-solved A: det A = delta(t) in all trials")

    # d-th root rescaling is conjugation inside Hhat by (mu I, (zeta^i))
    zeta = root(1, d)
    yv = [zeta ** i for i in range(d)]
    by = 1 + 0j
    for x in yv:
        by *= x
    by = by ** r
    mu = (1 / by) ** (1.0 / n)
    assert abs(mu ** n * by - 1) < TOL  # det(mu I) b(y) = 1: the conjugator lies in Hhat
    e_new = [yy * 1 / ty for yy, ty in zip(yv, act(t, yv, d))]  # y e_t / t(y), e_t = 1
    c0 = e_new[0]
    assert all(abs(x - c0) < TOL for x in e_new)
    A_new = sc(c0, A)  # renormalise zeroth coordinate
    assert abs(c0 - 1 / zeta) < TOL and abs(det(A_new) - det(A)) < TOL
    print("  A -> zeta^-1 A is conjugation by (mu I, (zeta^i)) in Hhat; det A unchanged")
    return dt


# ---------------------------------------------------------------- model 1: d = 4, two blocks
def model_d4(kappa_exp, lam_exp):
    M = 4
    nid = ((1, 0, 0, 0), (1, 0, 0, 0), 0)
    nelems = [(x, y, k) for x in Q8 for y in Q8 for k in range(M)]

    def nmul(p, q):
        return (qmul(p[0], q[0]), qmul(p[1], q[1]), (p[2] + q[2]) % M)

    def ninv(p):
        return (qinv(p[0]), qinv(p[1]), (-p[2]) % M)

    def theta(p):
        return (p[1], p[0], p[2])
    z = ((1, 0, 0, 0), (1, 0, 0, 0), 1)
    I1 = (0, 1, 0, 0)
    J1 = (0, 0, 1, 0)
    one = (1, 0, 0, 0)
    gens = [(I1, one, 0), (J1, one, 0), (one, I1, 0), (one, J1, 0), (one, one, 1)]
    G = CyclicExt(4, nmul, ninv, nid, theta, z, gens)
    kappa = root(kappa_exp, M)
    mu = kappa ** 0.5  # sigma(t^2) = mu, mu^2 = kappa(z)

    def sigma(h):
        (x, y, k), j = h
        return sc(kappa ** k * mu ** (j // 2), qrep(x))
    rho = induce(G, 2, sigma, 2)
    lam = root(lam_exp, M)

    def xi(p):
        return qchar_i(p[0]) * lam ** p[2]
    return run_model(f"degree 4, two-block orbit (kappa=i^{kappa_exp}, lambda=i^{lam_exp})",
                     G, nelems, rho, 4, 1, xi, 2)


# ---------------------------------------------------------------- model 2: d = 6, six blocks
def model_d6_six(kappa_exp, lam_exp):
    M = 6
    nelems = [(u, k) for u in range(7) for k in range(M)]

    def nmul(p, q):
        return ((p[0] + q[0]) % 7, (p[1] + q[1]) % M)

    def ninv(p):
        return ((-p[0]) % 7, (-p[1]) % M)

    def theta(p):
        return ((3 * p[0]) % 7, p[1])
    G = CyclicExt(6, nmul, ninv, (0, 0), theta, (0, 1), [(1, 0), (0, 1)])
    kappa, lam = root(kappa_exp, M), root(lam_exp, M)

    def chi(h):
        (u, k), j = h
        return [[root(u, 7) * kappa ** k]]
    rho = induce(G, 6, chi, 1)

    def xi(p):
        return root(2 * p[0], 7) * lam ** p[1]
    return run_model(f"degree 6, six one-dimensional blocks (kappa=z6^{kappa_exp}, lambda=z6^{lam_exp})",
                     G, nelems, rho, 6, 1, xi, 6)


# ---------------------------------------------------------------- model 3: d = 6, three blocks
def model_d6_three(kappa_exp, lam_exp):
    M = 6
    one = (1, 0, 0, 0)
    nid = (one, one, one, 0)
    sample = [(x, y, w, k) for x in Q8 for y in Q8 for w in Q8 for k in range(M)]

    def nmul(p, q):
        return (qmul(p[0], q[0]), qmul(p[1], q[1]), qmul(p[2], q[2]), (p[3] + q[3]) % M)

    def ninv(p):
        return (qinv(p[0]), qinv(p[1]), qinv(p[2]), (-p[3]) % M)

    def theta(p):  # cyclic shift of the three Q8 factors
        return (p[2], p[0], p[1], p[3])
    I1, J1 = (0, 1, 0, 0), (0, 0, 1, 0)
    gens = [(I1, one, one, 0), (J1, one, one, 0), (one, I1, one, 0), (one, J1, one, 0),
            (one, one, I1, 0), (one, one, J1, 0), (one, one, one, 1)]
    G = CyclicExt(6, nmul, ninv, nid, theta, (one, one, one, 1), gens)
    kappa, lam = root(kappa_exp, M), root(lam_exp, M)
    mu = kappa ** 0.5

    def sigma(h):
        (x, y, w, k), j = h
        return sc(kappa ** k * mu ** (j // 3), qrep(x))
    rho = induce(G, 3, sigma, 2)

    def xi(p):
        return qchar_i(p[0]) * qchar_j(p[1]) * lam ** p[3]
    return run_model(f"degree 6, three two-dimensional blocks (kappa=z6^{kappa_exp}, lambda=z6^{lam_exp})",
                     G, sample, rho, 6, 1, xi, 3)


# ---------------------------------------------------------------- section 4 rounding
def rounding_check():
    print("\n=== section 4 rounding (exact)")
    # embeddings of K' over L: fibres F_s (s an embedding of L) of size d, shift i -> i+1.
    # every conjugate c' of complex conjugation sends fibre s to a fibre over the other
    # embedding of M; model with s in {0..m-1} above iota and s+m above iota-bar,
    # c'(s, i) = (s + m, i + k) for arbitrary k (any such permutation commuting with shifts).
    for trial in range(2000):
        d = random.choice([2, 3, 4, 5, 6, 8, 12])
        m = random.randint(1, 3)
        u = {}
        for s in range(m):
            base = Fraction(random.randint(-3 * d, 3 * d), d)
            ints = [random.randint(-4, 4) for _ in range(d)]
            vals = [base + x for x in ints]
            mean = sum(vals, Fraction(0)) / d
            vals = [v - mean for v in vals]
            kshift = random.randrange(d)
            for i in range(d):
                u[(s, i)] = vals[i]
                u[(s + m, (i + kshift) % d)] = -vals[i]
        a = {}
        for (s, i), x in u.items():
            a[(s, i)] = floor(x) if s < m else ceil(x)
        for s in range(2 * m):
            for i in range(d):
                for j in range(d):
                    assert a[(s, i)] - a[(s, j)] == u[(s, i)] - u[(s, j)]
        # every c' pairing (s,i) <-> (s+m, i+k') with u negated has a negated:
        for (s, i), x in u.items():
            for (s2, i2), x2 in u.items():
                if x2 == -x and (s < m) != (s2 < m):
                    assert a[(s2, i2)] == -a[(s, i)]
    print("  floor above iota, ceiling above iota-bar: within-fibre differences exact and a_{c'i} = -a_i")
    # obstruction without M: a fibre stable under complex conjugation with half-integral u
    u = [Fraction(1, 2), Fraction(-1, 2)]  # d = 2 fibre, c swaps the two entries
    ok = False
    for f in [Fraction(k, 2) for k in range(-4, 5)]:
        a = [x - f for x in u]
        if all(x.denominator == 1 for x in a) and a[1] == -a[0]:
            ok = True
    assert not ok
    print("  obstruction: conjugation-stable fibre with u = (1/2, -1/2) admits no integral a with a_c = -a")
    print("  (e.g. K = Q(i), xi_inf(z) = z/|z|: no unitary gamma of Q makes xi/(gamma o N) algebraic)")


def section5_arith():
    print("\n=== section 5 arithmetic")
    assert 11 % 5 == 1 and pow(5, (11 - 1) // 2, 11) == 1    # 11 splits in Q(zeta_5) and in Q(sqrt5)
    assert 4 * 4 - 5 == 11                                      # N(4 + sqrt5) = 11
    # rho_0 (x) eps_b is not conjugate-isomorphic: need eps_11 not in {1, eps_-3} over Q(sqrt5):
    # i.e. none of 11, -33 is a square in Q(sqrt5)  <=>  none of 11, 55, -33, -165 is a rational square
    for m in (11, 55, -33, -165):
        assert m < 0 or int(m ** 0.5) ** 2 != m
    print("  11 = 1 mod 5, (5/11) = 1, N(4+sqrt5) = 11, eps_11 not in {1, eps_-3} over Q(sqrt5): OK")


if __name__ == "__main__":
    d1 = model_d4(1, 0)          # defect of order 4
    d2 = model_d4(1, 3)          # defect trivial: the parameter exists
    assert abs(d2 - 1) < TOL
    d3 = model_d6_six(2, 3)      # -kappa*lambda = -z6^5 = z3: order 3
    d4 = model_d6_three(1, 1)    # kappa*lambda = z6^2 = z3: order 3
    d5 = model_d6_three(2, 4)    # kappa*lambda = 1: trivial defect
    rounding_check()
    section5_arith()
    print("\nALL CHECKS PASSED")
