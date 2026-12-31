#!/usr/bin/env python3
"""Exact checks for WHITEHOUSE-SPLIT-MIDDLE-REFEREE.md (Python 3 standard library only).

Subject: Whitehouse, Asterisque 302 (2005), Sec. 6 (Prop. 6.3), the split datum
M' = GL(2) x GL(1) of the 1+2+1 Levi of twisted GL(4) x GL(1), against
Waldspurger II Sec. 4.2-4.4; plus a check of WHITEHOUSE-STRONG-REGULARITY.md.

Part 1  strong regularity: the two-plane determinant-one argument, the boundary
        families c = -d or a = 0, and the two new boundary examples.
Part 2  dual side of the split datum: fixed-centre coefficients
        i_{M'}(G~, GSp4) and i_M(GSp4, G''), G'' = (GL2 x GL2)/GL1, elliptic
        translations, and the absence of further stable subtraction.
Part 3  transported weights: norm maps, the Siegel radical for the printed J,
        the GSp4 and G'' rank-one weights from the transported measure.
Part 4  compact volumes of the twisted centralizer matched to the Siegel-Levi
        centralizer: split 1, unramified elliptic 1, ramified elliptic 2.
Part 5  both sides of Prop. 6.3 from definitions in three regimes (split,
        unramified elliptic, ramified elliptic), the ramified volume-two test,
        and on the unramified elliptic locus the cross-check of the individual
        rational-class integrals against the Sec. 7 signed difference.

Run:  python3 -I check_whitehouse_split_middle.py          (97 checks, ~70 s)
      python3 -I check_whitehouse_split_middle.py --quick  (80 checks, ~6 s)
"""
import sys
import random
from fractions import Fraction as Fr

QUICK = "--quick" in sys.argv
CHECKS = []
KPREC = 80

# field data: residue characteristic P, nonsquare unit DQ; set by use()
P, DQ, MOD = 5, 2, 5 ** KPREC


def use(p, D):
    global P, DQ, MOD
    P, DQ, MOD = p, D, p ** KPREC


def check(name, cond):
    CHECKS.append((name, bool(cond)))
    print(("ok   " if cond else "FAIL ") + name, flush=True)


def vp(x):
    x = Fr(x)
    if x == 0:
        return 10 ** 9
    n, d, v = x.numerator, x.denominator, 0
    while n % P == 0:
        n //= P; v += 1
    while d % P == 0:
        d //= P; v -= 1
    return v


# ---------------------------------------------------------------- linear algebra
def mm(A, B):
    return [[sum((A[i][k] * B[k][j] for k in range(len(B))), 0 * A[0][0]) for j in range(len(B[0]))]
            for i in range(len(A))]


def tr(A):
    return [list(r) for r in zip(*A)]


def rat_inv(M):
    n = len(M)
    A = [[Fr(x) for x in r] + [Fr(int(i == j)) for j in range(n)] for i, r in enumerate(M)]
    for c in range(n):
        p = next(r for r in range(c, n) if A[r][c] != 0)
        A[c], A[p] = A[p], A[c]
        pv = A[c][c]
        A[c] = [x / pv for x in A[c]]
        for r in range(n):
            if r != c and A[r][c] != 0:
                f = A[r][c]
                A[r] = [x - f * y for x, y in zip(A[r], A[c])]
    return [r[n:] for r in A]


def det(M):
    M = [[Fr(x) for x in r] for r in M]
    n, d = len(M), Fr(1)
    for c in range(n):
        p = next((r for r in range(c, n) if M[r][c] != 0), None)
        if p is None:
            return Fr(0)
        if p != c:
            M[c], M[p] = M[p], M[c]; d = -d
        d *= M[c][c]
        for r in range(c + 1, n):
            f = M[r][c] / M[c][c]
            M[r] = [x - f * y for x, y in zip(M[r], M[c])]
    return d


def rank(rows):
    M = [[Fr(x) for x in r] for r in rows]
    rk = 0
    for c in range(len(M[0]) if M else 0):
        p = next((r for r in range(rk, len(M)) if M[r][c] != 0), None)
        if p is None:
            continue
        M[rk], M[p] = M[p], M[rk]
        M[rk] = [x / M[rk][c] for x in M[rk]]
        for r in range(len(M)):
            if r != rk and M[r][c] != 0:
                f = M[r][c]
                M[r] = [x - f * y for x, y in zip(M[r], M[rk])]
        rk += 1
    return rk


J = [[0, 0, 0, 1], [0, 0, 1, 0], [0, -1, 0, 0], [-1, 0, 0, 0]]   # Whitehouse p. 297
K2 = [[0, 1], [-1, 0]]                                               # middle block of J


def alpha_gl4(g):
    """GL(4) part of alpha(g, e) = (J g^{-T} J^{-1}, e det g)."""
    Jf = [[Fr(x) for x in r] for r in J]
    Jinv = [[-x for x in r] for r in Jf]
    return mm(mm(Jf, tr(rat_inv(g))), Jinv)


def unip(x, y, Z):
    """n with blocks x (row, entries 12,13), y (column, entries 24,34), Z (entry 14)."""
    return [[Fr(1), Fr(x[0]), Fr(x[1]), Fr(Z)],
            [Fr(0), Fr(1), Fr(0), Fr(y[0])],
            [Fr(0), Fr(0), Fr(1), Fr(y[1])],
            [Fr(0), Fr(0), Fr(0), Fr(1)]]


def levi(C0, T):
    return [[Fr(C0), 0, 0, 0], [0, Fr(T[0][0]), Fr(T[0][1]), 0], [0, Fr(T[1][0]), Fr(T[1][1]), 0],
            [0, 0, 0, Fr(1)]]


def adj2(T):
    return [[T[1][1], -T[0][1]], [-T[1][0], T[0][0]]]


def rowvec(x):
    return [[Fr(x[0]), Fr(x[1])]]


class Poly:
    def __init__(self, nv, terms=None):
        self.nv = nv
        self.t = {k: Fr(v) for k, v in (terms or {}).items() if v != 0}

    def C(self, c):
        return Poly(self.nv, {(0,) * self.nv: c})

    @staticmethod
    def var(nv, i):
        e = [0] * nv; e[i] = 1
        return Poly(nv, {tuple(e): 1})

    def __add__(self, o):
        o = o if isinstance(o, Poly) else self.C(o)
        r = dict(self.t)
        for k, v in o.t.items():
            r[k] = r.get(k, 0) + v
        return Poly(self.nv, r)
    __radd__ = __add__

    def __neg__(self):
        return Poly(self.nv, {k: -v for k, v in self.t.items()})

    def __sub__(self, o):
        return self + (-(o if isinstance(o, Poly) else self.C(o)))

    def __rsub__(self, o):
        return self.C(o) - self

    def __mul__(self, o):
        if not isinstance(o, Poly):
            return Poly(self.nv, {k: v * Fr(o) for k, v in self.t.items()})
        r = {}
        for k1, v1 in self.t.items():
            for k2, v2 in o.t.items():
                k = tuple(a + b for a, b in zip(k1, k2))
                r[k] = r.get(k, 0) + v1 * v2
        return Poly(self.nv, r)
    __rmul__ = __mul__

    def deg(self):
        return max((sum(k) for k in self.t), default=0)

    def ev(self, y):
        s = Fr(0)
        for k, v in self.t.items():
            m = v
            for yi, e in zip(y, k):
                if e:
                    m *= Fr(yi) ** e
            s += m
        return s

    def diff(self, i):
        r = {}
        for k, v in self.t.items():
            if k[i]:
                e = list(k); e[i] -= 1
                r[tuple(e)] = r.get(tuple(e), 0) + v * k[i]
        return Poly(self.nv, r)

    def subst(self, polys):
        out = Poly(polys[0].nv)
        for k, v in self.t.items():
            m = polys[0].C(v)
            for idx, e in enumerate(k):
                for _ in range(e):
                    m = m * polys[idx]
            out = out + m
        return out

    def is_zero(self):
        return not self.t


class Compiled:
    """p = P^{-s} sum c_e y^e with c_e P-adic integers stored mod P^KPREC."""

    def __init__(self, p):
        self.s = max([0] + [-vp(v) for v in p.t.values()])
        self.terms = []
        for k, v in p.t.items():
            w = v * Fr(P) ** self.s
            assert w.denominator % P != 0
            self.terms.append((w.numerator * pow(w.denominator, -1, MOD) % MOD, k))

    def val(self, y):
        S = 0
        for c, k in self.terms:
            m = c
            for yi, e in zip(y, k):
                if e:
                    m *= yi ** e
            S += m
        S %= MOD
        if S == 0:
            return KPREC - self.s
        v = 0
        while S % P == 0:
            S //= P; v += 1
        return v - self.s


def theta_gamma_data(gam):
    X = [Poly.var(5, i) for i in range(5)]
    x1, x2, x3, x4, x5 = X
    one, zero = X[0].C(1), Poly(5)
    n = [[one, x1, x2, x3], [zero, one, zero, x4], [zero, zero, one, x5], [zero, zero, zero, one]]
    ninv = [[one, -x1, -x2, x1 * x4 + x2 * x5 - x3], [zero, one, zero, -x4],
            [zero, zero, one, -x5], [zero, zero, zero, one]]
    Jp = [[one * x for x in r] for r in J]
    Jinv = [[one * (-x) for x in r] for r in J]
    alpha_n = mm(mm(Jp, tr(ninv)), Jinv)
    g = [[one * x for x in r] for r in gam]
    gi = [[one * x for x in r] for r in rat_inv(gam)]
    phi = mm(ninv, mm(mm(g, alpha_n), gi))
    for i in range(4):
        assert (phi[i][i] - 1).is_zero()
        for j in range(i):
            assert phi[i][j].is_zero()
    assert phi[1][2].is_zero()
    ab = [phi[0][1], phi[0][2], phi[1][3], phi[2][3]]
    T1 = [[ab[r].diff(vi).ev([0] * 5) for vi in (0, 1, 3, 4)] for r in range(4)]
    cen = phi[0][3]
    th2m1 = cen.diff(2).ev([0] * 5)
    Q = cen - X[2] * th2m1
    assert Q.diff(2).is_zero()
    return T1, th2m1, Q


def ball_avg(l, r):
    """E[max(l, log_q|y|)] for y uniform in |y| <= q^r (l >= 0)."""
    if r <= l:
        return Fr(l)
    s = Fr(0)
    for i in range(r - l):
        s += Fr(P - 1, P) * Fr(1, P ** i) * (r - i)
    return s + Fr(1, P ** (r - l)) * l


def adaptive(polys, dim, leaf, kmax=60):
    """Certified adaptive integration over Z_P^dim.  `leaf(vals)` returns the
    integrand on a box where every polynomial has constant |.| or |.| <= 1
    (encoded as valuation 0)."""
    comp = [Compiled(p) for p in polys]
    grads = [[Compiled(p.diff(i)) for i in range(dim)] for p in polys]
    quad = []
    for p in polys:
        assert p.deg() <= 2
        quad.append([(vp(v), [i for i, e in enumerate(k) for _ in range(e)])
                     for k, v in p.t.items() if sum(k) == 2])
    total, boxes = Fr(0), 0
    stack = [((0,) * dim, (0,) * dim)]
    while stack:
        y0, ks = stack.pop()
        boxes += 1
        vals, split = [], None
        for idx in range(len(polys)):
            v0 = comp[idx].val(y0)
            gv = [grads[idx][i].val(y0) + ks[i] for i in range(dim)]
            dev = min(gv)
            for vq, ij in quad[idx]:
                dev = min(dev, vq + ks[ij[0]] + ks[ij[1]])
            if v0 < dev:
                vals.append(v0)
            elif v0 >= 0 and dev >= 0:
                vals.append(0)
            else:
                i_bad = min(range(dim), key=lambda i: (gv[i], ks[i]))
                if quad[idx]:
                    vq, ij = min(quad[idx], key=lambda t: t[0] + ks[t[1][0]] + ks[t[1][1]])
                    if vq + ks[ij[0]] + ks[ij[1]] < gv[i_bad]:
                        i_bad = min(ij, key=lambda i: ks[i])
                split = i_bad
                break
        if split is None:
            total += leaf(vals) * Fr(1, P ** sum(ks))
            continue
        assert ks[split] < kmax, "no convergence"
        for t in range(P):
            yc = list(y0); yc[split] += t * P ** ks[split]
            kc = list(ks); kc[split] += 1
            stack.append((tuple(yc), tuple(kc)))
    return total, boxes


def N_integral(gam, mode=4):
    """int_{N(Z_P)} v_M(phi^{-1}(n')) dn', v_M = Lemma 4.5 weight with vol = 1/ln q.
    mode 4: central coordinate averaged in closed form (ball average);
    mode 5: all five coordinates integrated adaptively (no closed form)."""
    T1, th2m1, Qx = theta_gamma_data(gam)
    assert det(T1) != 0 and th2m1 != 0, "not G-regular"
    Ti = rat_inv(T1)
    nv = 4 if mode == 4 else 5
    Y = [Poly.var(nv, i) for i in range(nv)]
    yb = [Y[0], Y[1], Y[2], Y[3]] if mode == 4 else [Y[0], Y[1], Y[3], Y[4]]
    xb = [sum((yb[c] * Ti[r][c] for c in range(4)), Poly(nv)) for r in range(4)]
    x1, x2, x4, x5 = xb
    Q = Qx.subst([x1, x2, Poly(nv), x4, x5])
    Pp = x1 * x4 + x2 * x5
    r = vp(th2m1)
    if mode == 4:
        Rr = Pp * th2m1 + Q

        def leaf(v):
            l1 = max(0, -v[0], -v[1]); l2 = max(0, -v[2], -v[3])
            e1 = Fr(max(l1, r - v[4])) if v[4] < 0 else ball_avg(l1, r)
            e2 = Fr(max(l2, r - v[5])) if v[5] < 0 else ball_avg(l2, r)
            return Fr(1, 2) * (e1 + e2)
        return adaptive([x1, x2, x4, x5, Q, Rr], 4, leaf)
    x3 = (Y[2] - Q) * (Fr(1) / th2m1)
    p6 = Pp - x3

    def leaf5(v):
        return Fr(1, 2) * (max(0, -v[0], -v[1], -v[2]) + max(0, -v[3], -v[4], -v[5]))
    return adaptive([x1, x2, x3, x4, x5, p6], 5, leaf5)


def gl4_part(c, a, b12, b21, d, lam=1):
    return [[Fr(c), 0, 0, 0], [0, lam * Fr(a), lam * Fr(b12), 0], [0, lam * Fr(b21), lam * Fr(a), 0],
            [0, 0, 0, Fr(d)]]


def fixed_vertices(a, b, j):
    if j == 0:
        return 1
    reps = [(1, t) for t in range(P ** j)] + [(P * s, 1) for s in range(P ** (j - 1))]
    cnt = 0
    for (v1, v2) in reps:
        Av = (a * v1 + b * DQ * v2, b * v1 + a * v2)
        if vp(v1 * Av[1] - v2 * Av[0]) >= j:
            cnt += 1
    return cnt


def twisted_centralizer_dim(gam):
    gi = rat_inv(gam)
    Jf = [[Fr(x) for x in r] for r in J]
    Jinv = [[-x for x in r] for r in Jf]
    G = [[Fr(x) for x in r] for r in gam]
    cols = []
    for bb in [(i, j) for i in range(4) for j in range(4)] + [None]:
        X = [[Fr(0)] * 4 for _ in range(4)]
        tau = Fr(0)
        if bb is None:
            tau = Fr(1)
        else:
            X[bb[0]][bb[1]] = Fr(1)
        Yv = mm(mm(G, [[-x for x in r] for r in mm(mm(Jf, tr(X)), Jinv)]), gi)
        cols.append([Yv[i][j] - X[i][j] for i in range(4) for j in range(4)]
                    + [sum(X[i][i] for i in range(4))])
    return 17 - rank(cols)


def strongly_regular(c, a, b, d):
    """twisted square eigenvalues c/d, d/c, beta/betabar, betabar/beta distinct
    <=> c != +-d and ab != 0 (all over F)."""
    return c != d and c != -d and a != 0 and b != 0


def lhs(c, a, b, d, lam=1, mode=4):
    """(-1)^h (r_M(gamma alpha) - r_M(gamma' alpha)), from the definition:
    per-lattice Levi mass 1, vertex j <-> (c, z_j^{-1} A z_j, d), sign (-1)^j."""
    h = vp(b)
    tot, boxes = Fr(0), []
    for j in range(h + 1):
        gam = gl4_part(c, a, b * DQ * Fr(P) ** j, b / Fr(P) ** j, d, lam)
        val, nb = N_integral(gam, mode)
        nj = fixed_vertices(a, b, j)
        tot += (-1) ** j * nj * val
        boxes.append(nb)
    return (-1) ** h * Fr(1, P ** h) * tot, boxes   # (-1)^h |D_M|^{1/2} sum_j (-1)^j n_j I_j


def snf_invariants(rows):
    """Nonzero invariant factors of the Z-span of integer vectors."""
    A = [list(r) for r in rows if any(r)]
    inv = []
    while A:
        i0, j0 = min(((i, j) for i, r in enumerate(A) for j, x in enumerate(r) if x),
                     key=lambda ij: abs(A[ij[0]][ij[1]]))
        A[0], A[i0] = A[i0], A[0]
        for r in A:
            r[0], r[j0] = r[j0], r[0]
        while True:
            p = A[0][0]
            changed = False
            for r in A[1:]:
                q = r[0] // p
                if q:
                    for k in range(len(r)):
                        r[k] -= q * A[0][k]
            for k in range(1, len(A[0])):
                q = A[0][k] // p
                if q:
                    for r in A:
                        r[k] -= q * r[0]
            rest = [(abs(r[0]), i, 0) for i, r in enumerate(A) if i and r[0]] + \
                   [(abs(A[0][k]), 0, k) for k in range(1, len(A[0])) if A[0][k]]
            if rest:
                _, i2, k2 = min(rest)
                A[0], A[i2] = A[i2], A[0]
                for r in A:
                    r[0], r[k2] = r[k2], r[0]
                continue
            bad = next((r for r in A[1:] if any(x % p for x in r[1:])), None)
            if bad is None:
                break
            for k in range(len(A[0])):
                A[0][k] += bad[k]
        inv.append(abs(A[0][0]))
        A = [r[1:] for r in A[1:]]
        A = [r for r in A if any(r)]
    return inv



def quotient(rows, n):
    """(rank, torsion invariants) of Z^n / span(rows)."""
    inv = snf_invariants(rows)
    return n - len(inv), [d for d in inv if d != 1]



def index_in(sub, sup):
    """[span(sup) : span(sub)] for span(sub) <= span(sup) of equal rank."""
    a, b = snf_invariants(sub), snf_invariants(sup)
    assert len(a) == len(b)
    pa = pb = 1
    for x in a:
        pa *= x
    for x in b:
        pb *= x
    assert pa % pb == 0
    return pa // pb



def vec(n, d):
    v = [0] * n
    for k, x in d.items():
        v[k] += x
    return v



def dtheta_on_Eij(i, j):
    """d hat-alpha(E_ij) = coef * E_kl on gl(4) (0-based indices)."""
    k, l = 3 - j, 3 - i
    return -(J[k][j] * (-J[i][l])), (k, l)



def fixed_root_count(s, block=None):
    """Root spaces in the fixed Lie algebra of Ad(s) o d hat-alpha, as
    (number of roots, list of E_ij occurring).  s = diagonal entries;
    block = list of index blocks of the Levi (None: all of gl4)."""
    idx = [(i, j) for i in range(4) for j in range(4) if i != j]
    if block is not None:
        if isinstance(block, set):
            block = [block]
        idx = [(i, j) for (i, j) in idx if any(i in b and j in b for b in block)]
    seen, occ, nroots = set(), [], 0
    for (i, j) in idx:
        if (i, j) in seen:
            continue
        c1, (k, l) = dtheta_on_Eij(i, j)
        c1 = c1 * s[k] / s[l]
        if (k, l) == (i, j):
            seen.add((i, j))
            if c1 == 1:
                occ.append((i, j)); nroots += 1
            continue
        c2, back = dtheta_on_Eij(k, l)
        assert back == (i, j)
        c2 = c2 * s[i] / s[j]
        seen |= {(i, j), (k, l)}
        if c1 * c2 == 1:          # Ad(s)dtheta has eigenvalue 1 on the pair
            occ += [(i, j), (k, l)]; nroots += 1
    return nroots, occ



def theta_hat_matrix(h, t):
    """hat alpha(h,t) for a 4x4 matrix h with Gaussian-integer entries."""
    n = 4
    M = [list(map(complex, row)) + [complex(int(i == j)) for j in range(n)] for i, row in enumerate(h)]
    for c in range(n):
        p = next(r for r in range(c, n) if M[r][c] != 0)
        M[c], M[p] = M[p], M[c]
        pv = M[c][c]
        M[c] = [x / pv for x in M[c]]
        for r in range(n):
            if r != c and M[r][c] != 0:
                f = M[r][c]
                M[r] = [x - f * y for x, y in zip(M[r], M[c])]
    inv = [row[n:] for row in M]
    Jc = [[complex(x) for x in r] for r in J]
    Jinv = [[-x for x in r] for r in Jc]
    return [[t * x for x in r] for r in mm(mm(Jc, tr(inv)), Jinv)]



def commutes_with(nm, s):
    th = theta_hat_matrix(nm, 1)
    out = [[s[i] * th[i][j] / s[j] for j in range(4)] for i in range(4)]
    return all(out[i][j] == nm[i][j] for i in range(4) for j in range(4))




NV = 5


def nullspace(M):
    """Rational nullspace basis of a matrix given as list of rows."""
    M = [[Fr(x) for x in r] for r in M]
    rows, cols = len(M), len(M[0])
    piv, rk = [], 0
    for c in range(cols):
        p = next((r for r in range(rk, rows) if M[r][c] != 0), None)
        if p is None:
            continue
        M[rk], M[p] = M[p], M[rk]
        M[rk] = [x / M[rk][c] for x in M[rk]]
        for r in range(rows):
            if r != rk and M[r][c] != 0:
                f = M[r][c]
                M[r] = [x - f * y for x, y in zip(M[r], M[rk])]
        piv.append(c); rk += 1
    free = [c for c in range(cols) if c not in piv]
    basis = []
    for f in free:
        v = [Fr(0)] * cols
        v[f] = Fr(1)
        for r, c in enumerate(piv):
            v[c] = -M[r][f]
        basis.append(v)
    return basis


def twisted_lie(gam):
    """Basis of Lie Z_{G^0}(gamma alpha) in gl4 + gl1 (exact), as (X, tau)."""
    gi = rat_inv(gam)
    Jf = [[Fr(x) for x in r] for r in J]
    Jinv = [[-x for x in r] for r in Jf]
    G = [[Fr(x) for x in r] for r in gam]
    cols = []
    for bb in [(i, j) for i in range(4) for j in range(4)] + [None]:
        X = [[Fr(0)] * 4 for _ in range(4)]
        tau = Fr(0)
        if bb is None:
            tau = Fr(1)
        else:
            X[bb[0]][bb[1]] = Fr(1)
        Yv = mm(mm(G, [[-x for x in r] for r in mm(mm(Jf, tr(X)), Jinv)]), gi)
        cols.append([Yv[i][j] - X[i][j] for i in range(4) for j in range(4)]
                    + [sum(X[i][i] for i in range(4))])
    Mrows = tr(cols)                     # 17 x 17
    out = []
    for v in nullspace(Mrows):
        X = [[v[4 * i + j] for j in range(4)] for i in range(4)]
        out.append((X, v[16]))
    return out


def lie_abelian(basis):
    for (X, _) in basis:
        for (Y, _) in basis:
            if mm(X, Y) != mm(Y, X):
                return False
    return True


# =============================================================== Part 1
def part1():
    print("== Part 1: WHITEHOUSE-STRONG-REGULARITY.md ==")
    use(5, 2)
    rnd = random.Random(1)
    ok = True
    for _ in range(40):
        H = [[Fr(rnd.randint(-9, 9)), Fr(rnd.randint(-9, 9))], [Fr(rnd.randint(-9, 9)), Fr(rnd.randint(-9, 9))]]
        if det(H) == 0:
            continue
        Mx = [[Fr(rnd.randint(-9, 9)), Fr(rnd.randint(-9, 9))], [Fr(rnd.randint(-9, 9)), Fr(rnd.randint(-9, 9))]]
        lhs_ = mm(mm(mm(H, Mx), K2), tr(H))
        rhs_ = [[det(H) * v for v in r] for r in mm(mm(mm(H, Mx), rat_inv(H)), K2)]
        ok &= lhs_ == rhs_
    check("H M K H^t = det(H) (H M H^{-1}) K for 2x2 H, M (the determinant-one identity)", ok)
    # the form gamma J splits into the planes (e1,e4) and (e2,e3)
    c, a, b, d = Fr(7), Fr(3), Fr(5), Fr(2)
    Phi = mm(gl4_part(c, a, b * DQ, b, d), [[Fr(x) for x in r] for r in J])
    cross = all(Phi[i][j] == 0 and Phi[j][i] == 0 for i in (0, 3) for j in (1, 2))
    check("gamma J is block diagonal on the planes (e1,e4), (e2,e3) with blocks "
          "[[0,c],[-d,0]] and A K", cross and Phi[0][3] == c and Phi[3][0] == -d)
    # centralizers on the boundary families (p = 3, 5), and the excluded point
    for p in (3, 5):
        use(p, 2)
        fam = [("generic", 1 + Fr(p), Fr(1)), ("c=-d, a!=0", Fr(-1), Fr(p)),
               ("a=0, c!=-d", Fr(p - 1), Fr(0)), ("c=-d, a=0 (excluded)", Fr(-1), Fr(0))]
        for (lab, cc, aa) in fam:
            g = gl4_part(cc, aa, Fr(DQ), Fr(1), Fr(1))
            bas = twisted_lie(g)
            dim, ab = len(bas), lie_abelian(bas)
            if "excluded" in lab:
                check(f"q={p} {lab}: centralizer dim 7, nonabelian (SO(4) x GL1)", dim == 7 and not ab)
            else:
                check(f"q={p} {lab}: centralizer Lie algebra of dim 3 and abelian", dim == 3 and ab)
    # the two new boundary examples: (c,a) = (-1,p) and (p-1,0), b=d=e=1, (h,m,t)=(0,0,1)
    for p in (3, 5):
        use(p, 2)
        for (cc, aa) in ((-1, p), (p - 1, 0)):
            cc, aa = Fr(cc), Fr(aa)
            L4, _ = lhs(cc, aa, Fr(1), Fr(1), 1, mode=4)
            L5, _ = lhs(cc, aa, Fr(1), Fr(1), 1, mode=5)
            check(f"q={p} boundary (c,a)=({cc},{aa}): 4-dim = 5-dim = 2(1-q^-2) = {2 * (1 - Fr(1, p * p))}",
                  L4 == L5 == 2 * (1 - Fr(1, p * p)))
    # my earlier 'beta = sqrt 2 is not strongly regular' was wrong
    use(5, 2)
    g = gl4_part(-1 + Fr(5), Fr(0), Fr(2), Fr(1), Fr(1))
    bas = twisted_lie(g)
    L, _ = lhs(-1 + Fr(5), Fr(0), Fr(1), Fr(1), 1)
    check("beta = sqrt2, c = -1+5, d = 1 (cebc492 sec. 4.2 aside): abelian dim-3 centralizer, "
          "LHS = 2R_25(1) = 48/25", len(bas) == 3 and lie_abelian(bas) and L == Fr(48, 25))


# =============================================================== Part 2
def part2():
    print("== Part 2: dual side of the split datum ==")
    E = lambda k: vec(NV, {k: 1})
    L_S = [vec(NV, {4: 1, 3 - i: -1, i: -1}) for i in range(4)]
    L_ZG = [vec(NV, {0: 1, 1: -1}), vec(NV, {1: 1, 2: -1}), vec(NV, {2: 1, 3: -1})]
    L_ZM = [vec(NV, {1: 1, 2: -1})]

    def ann(s, block=None):
        nr, occ = fixed_root_count(s, block)
        return nr, L_S + [vec(NV, {i: 1, j: -1}) for (i, j) in occ]
    # split Levi datum: s_M = diag(1,1,1,lambda_2), lambda_2 = 1; Galois trivial
    nr, AM = ann([1, 1, 1, 1], {1, 2})
    num = index_in(AM, AM + L_ZM)
    check("split datum: hat M' = GL2 x GL1 (2 roots), Z(hat M') = Z(hat M^0)^theta, numerator 1",
          nr == 2 and quotient(AM, NV) == (2, []) and num == 1)
    dens = {}
    for lam in (1, -1, 1j, -1j, 2):
        s = [1, lam, lam, lam * lam]           # Lemma 3.4: translate by (1,lam,lam,lam^2; lam^2)
        nr, AG = ann(s)
        rk, tor = quotient(AG, NV)
        dens[lam] = (nr, rk, tor, index_in(AG, AG + L_ZG) if rk == 1 else None)
    check("lambda = +-1: GSp4 (8 roots), connected centre, elliptic, denominator 1",
          all(dens[l][0] == 8 and dens[l][1] == 1 and dens[l][3] == 1 for l in (1, -1)))
    check("lambda = +-i, 2: not elliptic (Lemma 3.4: only lambda^2 = lambda_2^{-1})",
          all(dens[l][1] > 1 for l in (1j, -1j, 2)))
    check("total twisted coefficient on GSp4: 2 translations x i = 1 -> 2 (Prop. 6.3)",
          2 * Fr(num, dens[1][3]) == 2)
    # GSp4 dual: torus diag(t1, t2, z/t2, z/t1), X^* = Z^3 (t1, t2, z)
    roots = [(1, -1, 0), (1, 1, -1), (2, 0, -1), (0, 2, -1)]
    roots += [tuple(-x for x in r) for r in roots]
    L_ZGs = [[1, -1, 0], [2, 0, -1]]          # scalars
    L_ZMs = [[0, 2, -1]]                      # centre of the dual Siegel Levi = Klingen: diag(x,y,y,y^2/x)

    def val(r, s):
        t1, t2, z = s
        return t1 ** r[0] * t2 ** r[1] * z ** r[2]
    res = {}
    for mu in (1, -1, 1j, -1j, 2):
        s = (1, mu, mu * mu)                  # diag(1, mu, mu, mu^2) in Z(hat M)/Z(hat G)
        R = [list(r) for r in roots if val(r, s) == 1]
        rk, tor = quotient(R, 3)
        res[mu] = (len(R), rk, tor, index_in(R, R + L_ZGs) if rk == 1 else None)
    check("GSp4 / Siegel: mu = -1 gives (GL2 x GL2)/GL1 dual (4 roots), centre Z/2 x C^x, "
          "i_M(GSp4, G'') = 1/2 (Lemma 3.8, p. 305)",
          res[-1][0] == 4 and res[-1][2] == [2] and res[-1][3] == 2)
    check("GSp4 / Siegel: mu = +-i, 2 not elliptic; so exactly one proper term in s^{GSp4}",
          all(res[m][1] > 1 for m in (1j, -1j, 2)) and res[1][0] == 8)
    # G'': hat roots +-(2e1-ez), +-(2e2-ez); hat M' has +-(2e2-ez).  A Frobenius-fixed s in
    # Z(hat M') with (2e1-ez)(s) != 1 has centralizer hat M' (centre rank 2): not elliptic
    Rm = [[0, 2, -1], [0, -2, 1]]
    check("G'' has no proper elliptic datum containing M': s^{G''}_{M'} = r^{G''}_{M'}",
          quotient(Rm, 3)[0] == 2)
    return Fr(num, dens[1][3]), Fr(1, res[-1][3])


# =============================================================== Part 3
def siegel_delta(h, lam):
    """diag(h, lam w h^{-T} w) in GSp4 for the printed J."""
    w = [[0, 1], [1, 0]]
    hiT = tr(rat_inv(h))
    low = [[lam * v for v in r] for r in mm(mm(w, hiT), w)]
    return [[Fr(h[0][0]), Fr(h[0][1]), 0, 0], [Fr(h[1][0]), Fr(h[1][1]), 0, 0],
            [0, 0, low[0][0], low[0][1]], [0, 0, low[1][0], low[1][1]]]


def nX(x, y, z):
    return [[1, 0, Fr(x), Fr(y)], [0, 1, Fr(z), Fr(x)], [0, 0, 1, 0], [0, 0, 0, 1]]


def in_gsp4(g):
    Jf = [[Fr(x) for x in r] for r in J]
    Jinv = [[-x for x in r] for r in Jf]
    out = mm(mm(Jf, tr(rat_inv(g))), Jinv)
    ratio = None
    for i in range(4):
        for j in range(4):
            if g[i][j] != 0:
                ratio = out[i][j] / g[i][j]
                break
        if ratio is not None:
            break
    return all(out[i][j] == ratio * g[i][j] for i in range(4) for j in range(4))


def norm_gsp4(t):
    """Whitehouse p. 300 (1): (diag(x,y,z,t), w) -> diag(xyw, xzw, tyw, ztw)."""
    x, y, z, tt, w = t
    return (x * y * w, x * z * w, tt * y * w, z * tt * w)


def part3():
    print("== Part 3: norms, the Siegel radical, transported weights ==")
    use(5, 2)
    rnd = random.Random(3)
    ok = True
    for _ in range(20):
        t = tuple(Fr(rnd.randint(1, 30), rnd.randint(1, 30)) for _ in range(5))
        x, y, z, tt, w = t
        th = (1 / tt, 1 / z, 1 / y, 1 / x, w * x * y * z * tt)
        u = tuple(p_ / q_ for p_, q_ in zip(t, th))
        ok &= norm_gsp4(u) == (1, 1, 1, 1)
    check("GSp4 norm (p. 300 (1)) kills (1-theta)T", ok)
    mu = (Fr(5), Fr(1), Fr(1), Fr(1, 5), Fr(1))
    check("N o mu = diag(t,t,t^-1,t^-1): det-coordinate 2, similitude 0 on the Siegel Levi",
          norm_gsp4(mu) == (Fr(5), Fr(5), Fr(1, 5), Fr(1, 5)))
    # agreement with Prop. 6.3's delta = diag(eag, eb det g w g^-T w)
    a_, b_, e_ = Fr(3), Fr(7), Fr(2)
    g1, g2 = Fr(11), Fr(13)
    dlt = siegel_delta([[e_ * a_ * g1, 0], [0, e_ * a_ * g2]], e_ * e_ * a_ * b_ * g1 * g2)
    nt = norm_gsp4((a_, g1, g2, b_, e_))
    check("norm of (a, diag(g1,g2), b; e) = diag(eag, eb det g w g^-T w) = diag(h, lam w h^-T w), h = eag, lam = e^2 ab det g",
          [dlt[i][i] for i in range(4)] == list(nt))
    check("Siegel Levi diag(h, lam w h^-T w) lies in GSp4 for the printed J",
          in_gsp4(siegel_delta([[Fr(2), Fr(3)], [Fr(5), Fr(7)]], Fr(11))))
    check("Siegel radical for the printed J: X = [[x, y],[z, x]] (persymmetric), 3-dim",
          in_gsp4(nX(2, 3, 5)) and not in_gsp4([[1, 0, 1, 0], [0, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1]]))
    # transported weights: m([0,mu]) = 1/ln q; H_Q(n_X) = (L/2) N(mu) since <N mu, det h> = 2
    #   v^{GSp4}(n_X) = (1/2) log_q max(1,|x|,|y|,|z|,|x^2-yz|)   (Lemma 4.10 with vol = 1/(2 ln q))
    # G'': p. 325 map diag(a1,a1,a1^-1 a2, a1^-1 a2) -> (diag(1, a1^-2 a2), diag(a1,a1)) modulo
    #   a -> (a, a^-1): N(N mu) = (diag(1,t^-2), tI) ~ (diag(t,t^-1), I) = GL2 coroot
    t0 = Fr(5)
    first, second = [Fr(1), t0 ** -2], [t0, t0]
    zc = t0                                 # multiply by (zI, z^-1 I)
    check("G'' transport: N(N(mu)) = GL2 coroot in the first factor, so v'' = log_q max(1,|x|)",
          [v * zc for v in first] == [t0, 1 / t0] and [v / zc for v in second] == [1, 1])


# =============================================================== Part 4
def compact_volume(q, kind, Dnr):
    """vol of the twisted centralizer F^x x E^1 x F^x in the measure matched by
    xi(a,g,e) = (eag, e^2) to the canonical measure on E^x x F^x (Siegel-Levi
    centralizer of delta), computed at the residue level (q odd: principal units
    are squares and deg xi = 4 is prime to p, so xi is onto on them)."""
    k = list(range(1, q))
    if kind == "split":
        units = [(x, y) for x in k for y in k]
        mul = lambda u, v: (u[0] * v[0] % q, u[1] * v[1] % q)
        norm = lambda u: u[0] * u[1] % q
        emb = lambda s: (s, s)
    elif kind == "unram":
        units = [(x, y) for x in range(q) for y in range(q) if (x, y) != (0, 0)]
        mul = lambda u, v: ((u[0] * v[0] + Dnr * u[1] * v[1]) % q, (u[0] * v[1] + u[1] * v[0]) % q)
        norm = lambda u: (u[0] * u[0] - Dnr * u[1] * u[1]) % q
        emb = lambda s: (s, 0)
    else:   # ramified: O_E / pi O_E = k[eps], eps^2 = 0; norm x + y eps -> x^2
        units = [(x, y) for x in k for y in range(q)]
        mul = lambda u, v: (u[0] * v[0] % q, (u[0] * v[1] + u[1] * v[0]) % q)
        norm = lambda u: u[0] * u[0] % q
        emb = lambda s: (s, 0)
    E1 = [u for u in units if norm(u) == 1]
    image, ker = set(), 0
    for a in k:
        for e in k:
            for g in E1:
                x = mul(emb(e * a % q), g)
                im = (x, e * e % q)
                image.add(im)
                ker += im == (emb(1), 1)
    index = len(units) * len(k) // len(image)
    return Fr(ker, index), ker, index


def part4():
    print("== Part 4: matched compact volumes of the twisted centralizer ==")
    for (q, Dn) in ((3, 2), (5, 2), (7, 3), (11, 2)):
        vs = {kind: compact_volume(q, kind, Dn) for kind in ("split", "unram", "ram")}
        check(f"q={q}: vol(M_gamma(F)_c) = split {vs['split'][0]} (4/{vs['split'][2]}), "
              f"unramified {vs['unram'][0]} (4/{vs['unram'][2]}), ramified {vs['ram'][0]} (4/{vs['ram'][2]})",
              vs["split"][0] == 1 and vs["unram"][0] == 1 and vs["ram"][0] == 2
              and all(v[1] == 4 for v in vs.values()))


# =============================================================== Part 5
def integral_matrix(M):
    return all(vp(v) >= 0 for r in M for v in r)


def stable_lattices(A, r, H):
    """Lattices L = A1 O^2, A1 = [[pi^i, x],[0, pi^(r-i)]] (HNF) with v(det A1) = r,
    A L subset L, inside pi^-H O^2.  Returns the basis matrices A1."""
    out = []
    for i in range(-H, H + r + 1):
        j = r - i
        if j < -H:
            continue
        for k in range(P ** (H + i)):
            x = Fr(k, P ** H)
            A1 = [[Fr(P) ** i, x], [Fr(0), Fr(P) ** j]]
            if integral_matrix(mm(mm(rat_inv(A1), A), A1)):
                out.append(A1)
    return out


def split_lattices(A, nmax):
    """For A = diag(al1, al2): representatives n_x O^2 (x in F/O) of A-stable lattices
    modulo the free part of the centralizer; A-stable iff |x| <= |al1-al2|^-1."""
    out = []
    for k in range(P ** nmax):
        x = Fr(k, P ** nmax)
        A1 = [[Fr(1), x], [Fr(0), Fr(1)]]
        if integral_matrix(mm(mm(rat_inv(A1), A), A1)):
            out.append(A1)
    return out


def gsp4_J(h, lam):
    """J(delta) = int_{V(O)} v(psi^{-1}(Y)) dY, psi = 1 - Ad(delta^{-1}) on the Siegel radical,
    v = (1/2) log_q max(1,|x|,|y|,|z|,|x^2-yz|) (transported weight)."""
    dl = siegel_delta(h, lam)
    di = rat_inv(dl)
    Lm = []
    for (x, y, z) in ((1, 0, 0), (0, 1, 0), (0, 0, 1)):
        Xm = mm(mm(di, nX(x, y, z)), dl)
        ad = (Xm[0][2], Xm[0][3], Xm[1][2])
        assert Xm[1][3] == Xm[0][2] and Xm[0][0] == 1
        Lm.append([Fr(v) - Fr(w) for v, w in zip((x, y, z), ad)])
    Lm = tr(Lm)                                   # columns: images of basis vectors
    assert det(Lm) != 0, "delta not regular on the Siegel radical"
    Li = rat_inv(Lm)
    Y = [Poly.var(3, i) for i in range(3)]
    X = [sum((Y[c] * Li[r_][c] for c in range(3)), Poly(3)) for r_ in range(3)]
    dX = X[0] * X[0] - X[1] * X[2]

    def leaf(v):
        return Fr(1, 2) * max(0, -v[0], -v[1], -v[2], -v[3])
    val, boxes = adaptive([X[0], X[1], X[2], dX], 3, leaf)
    return val, boxes


def twisted_block(A1, Bc):
    """middle block A1^{-1} Bc A1 / det A1 of the twisted conjugate by (1, A1, 1, 1)."""
    dA = det(A1)
    return [[v / dA for v in r] for r in mm(mm(rat_inv(A1), Bc), A1)]


def prop63_sides(a, A, b, kind, H, vol, classes):
    """Return (LHS', RHS', detail) with the common factor |D(A)|^{1/2} removed.
    classes: list of (B_class, r_class, label) for the rational twisted classes:
    gamma_c = (a, B_class, b, e_c) with v(e_c) = -r_class."""
    lhs_tot, per_class = Fr(0), {}
    for (Bc, rc, lab) in classes:
        Ls = split_lattices(A, H) if kind == "split" else stable_lattices(A, rc, H)
        s = Fr(0)
        for A1 in Ls:
            blk = twisted_block(A1, Bc)
            gam = [[a, 0, 0, 0], [0, blk[0][0], blk[0][1], 0], [0, blk[1][0], blk[1][1], 0], [0, 0, 0, b]]
            val, _ = N_integral(gam, 4)
            s += val
        per_class[lab] = (len(Ls), s / vol)
        lhs_tot += s / vol
    # GSp4 side: lattice classes of h = e a A modulo Cent(h) / Cent(h)_c
    if kind == "split":
        Lg = split_lattices(A, H)
    elif kind == "unram":
        Lg = stable_lattices(A, 0, H) + stable_lattices(A, 1, H)
    else:
        Lg = stable_lattices(A, 0, H)
    lam = a * b * det(A)                            # e = 1
    Jsum = Fr(0)
    for A1 in Lg:
        hL = [[a * v for v in r] for r in mm(mm(rat_inv(A1), A), A1)]
        val, _ = gsp4_J(hL, lam)
        Jsum += val
    m = vp(a - b)
    Rm = m - sum((Fr(1, P ** r) for r in range(1, m + 1)), Fr(0))
    Nlat = len(Lg)
    rhs = 2 * Jsum - Rm * Nlat                      # 2 r^{GSp4} - r^{G''}, common |D|^1/2 removed
    return lhs_tot, rhs, dict(per_class=per_class, Jsum=Jsum, Nlat=Nlat, Rm=Rm)


def part5(i_twist, i_gsp):
    print("== Part 5: Prop. 6.3 from definitions in three regimes ==")
    check("coefficients used on the endoscopic side: 2 i = 2 on GSp4, 2 i i' = 1 on G''",
          2 * i_twist == 2 and 2 * i_twist * i_gsp == 1)
    cases = []
    # (p, D_unram, kind, a, A, b, H, label)
    cases.append((3, 2, "split", 1 + Fr(3), [[Fr(1), 0], [0, Fr(7)]], Fr(1), 2, "q=3 split n=1 m=1"))
    cases.append((3, 2, "split", Fr(2), [[Fr(1), 0], [0, Fr(4)]], Fr(1), 2, "q=3 split n=1 m=0"))
    cases.append((5, 2, "split", 1 + Fr(25), [[Fr(1), 0], [0, Fr(6)]], Fr(1), 2, "q=5 split n=1 m=2"))
    cases.append((3, 2, "unram", 1 + Fr(3), [[Fr(1), Fr(6)], [Fr(3), Fr(1)]], Fr(1), 2, "q=3 unram h=1 m=1"))
    cases.append((5, 2, "unram", 1 + Fr(5), [[Fr(1), Fr(2)], [Fr(1), Fr(1)]], Fr(1), 2, "q=5 unram h=0 m=1"))
    cases.append((3, 2, "ram", 1 + Fr(3), [[Fr(1), Fr(3)], [Fr(1), Fr(1)]], Fr(1), 2, "q=3 ram v(y)=0 m=1"))
    cases.append((3, 2, "ram", 1 + Fr(3), [[Fr(1), Fr(9)], [Fr(3), Fr(1)]], Fr(1), 3, "q=3 ram v(y)=1 m=1"))
    cases.append((5, 2, "ram", 1 + Fr(5), [[Fr(1), Fr(5)], [Fr(1), Fr(1)]], Fr(1), 2, "q=5 ram v(y)=0 m=1"))
    cases.append((3, 2, "unram", Fr(8), [[Fr(3), Fr(2)], [Fr(1), Fr(3)]], Fr(1), 2, "q=3 unram h=m=0<t=1"))
    cases.append((3, 2, "ram", Fr(8), [[Fr(1), Fr(3)], [Fr(1), Fr(1)]], Fr(1), 2, "q=3 ram m=0 (a = -b mod p)"))
    if not QUICK:
        cases.append((5, 2, "unram", -1 + Fr(25), [[Fr(5), Fr(2)], [Fr(1), Fr(5)]], Fr(1), 2, "q=5 unram h=m=0<t=1"))
        cases.append((3, 2, "unram", 1 + Fr(9), [[Fr(1), Fr(18)], [Fr(9), Fr(1)]], Fr(1), 3, "q=3 unram h=2 m=2"))
        cases.append((3, 2, "unram", Fr(2), [[Fr(1), Fr(6)], [Fr(3), Fr(1)]], Fr(1), 2, "q=3 unram h=1 m=0"))
        cases.append((3, 2, "split", 1 + Fr(3), [[Fr(1), 0], [0, Fr(10)]], Fr(1), 3, "q=3 split n=2 m=1"))
    for (p, Dn, kind, a, A, b, H, label) in cases:
        use(p, Dn)
        vol = {"split": Fr(1), "unram": Fr(1), "ram": Fr(2)}[kind]
        if kind == "split":
            classes = [(A, 0, "gamma")]
        elif kind == "unram":
            classes = [(A, 0, "gamma"), ([[Fr(P) * v for v in r] for r in A], 1, "gamma'")]
        else:
            cnon = Fr(2)          # nonsquare unit for q = 3, 5: not a norm from the ramified E
            classes = [(A, 0, "gamma"), ([[v / cnon for v in r] for r in A], 0, "gamma'")]
        gam0 = [[a, 0, 0, 0], [0, A[0][0], A[0][1], 0], [0, A[1][0], A[1][1], 0], [0, 0, 0, b]]
        bas = twisted_lie(gam0)
        check(f"{label}: strongly regular (abelian 3-dim twisted centralizer)", len(bas) == 3 and lie_abelian(bas))
        L, R, info = prop63_sides(a, A, b, kind, H, vol, classes)
        print(f"     {label}: LHS'={L}  RHS'={R}  N_lat={info['Nlat']}  sum J={info['Jsum']}  "
              f"R_q(m)={info['Rm']}  classes={info['per_class']}")
        check(f"{label}: sum over rational classes = 2 r^GSp4 - r^G'' (common |D|^1/2 removed)", L == R)
        # unweighted unit identity for (M, M') (explicit input, W I 6.4): with kappa trivial the
        # factor is one constant Delta_0 on the stable class, and Delta_0 * (twisted Levi mass)
        # = (Siegel-Levi orbital count); here this forces Delta_0 = 1 at this class
        tw_mass = sum(Fr(n_, 1) for (n_, _) in info["per_class"].values()) / vol
        check(f"{label}: unit identity: twisted Levi mass {tw_mass} = N_lat {info['Nlat']}, so Delta_0 = 1 here",
              tw_mass == info["Nlat"])
        if info["Jsum"] != 0 and info["Rm"] != 0:
            alt = {"i(GSp4,G'')=1": 2 * info["Jsum"] - 2 * info["Rm"] * info["Nlat"],
                   "GSp4 weight doubled": 4 * info["Jsum"] - info["Rm"] * info["Nlat"],
                   "twisted coefficient 1": info["Jsum"] - info["Rm"] * info["Nlat"] / 2}
            check(f"{label}: alternative normalizations fail: " +
                  ", ".join(f"{k} -> {v}" for k, v in alt.items()), all(v != L for v in alt.values()))
        if kind == "ram":
            pc = info["per_class"]
            check(f"{label}: the two rational classes have equal weighted integrals (Whitehouse p. 379)",
                  pc["gamma"] == pc["gamma'"])
            L1 = L * vol                    # the same computation with volume 1 instead of 2
            if L != 0:
              check(f"{label}: with compact volume normalized to 1 the identity fails (LHS' = {L1} != {R})",
                  L1 != R)
        if kind == "unram":
            # cross-check with Sec. 7: (-1)^h (r(gamma) - r(gamma')) = R_q(m) + 2 R_{q^2}(t)
            x0, y0 = A[0][0], A[1][0]
            h = vp(y0)
            m = vp(a - b)
            t = min(vp((a - b) * x0), vp((a + b) * y0))
            Rq = lambda Q, n: n - sum((Fr(1, Q ** r) for r in range(1, n + 1)), Fr(0))
            Dh = Fr(1, P ** h)
            rg = Dh * info["per_class"]["gamma"][1]
            rgp = Dh * info["per_class"]["gamma'"][1]
            Sdef = Dh * R                      # Sec. 6 endoscopic side (with |D|^1/2)
            Ddef = (-1) ** h * (Rq(P, m) + 2 * Rq(P * P, t))
            pred_g, pred_gp = (Sdef + Ddef) / 2, (Sdef - Ddef) / 2
            print(f"       r(gamma)={rg} pred={pred_g}   r(gamma')={rgp} pred={pred_gp}")
            check(f"{label}: individual classes r(gamma) = (S+Sm)/2, r(gamma') = (S-Sm)/2 (Sm = signed difference) from the "
                  f"Sec. 6 sum and the Sec. 7 signed difference", rg == pred_g and rgp == pred_gp)


def main():
    part1()
    i_twist, i_gsp = part2()
    part3()
    part4()
    part5(i_twist, i_gsp)
    nf = sum(1 for _, ok in CHECKS if not ok)
    print(f"== {len(CHECKS) - nf}/{len(CHECKS)} checks passed ==")
    sys.exit(1 if nf else 0)


if __name__ == "__main__":
    main()
