#!/usr/bin/env python3
"""Exact checks for WHITEHOUSE-SHELLS-REFEREE.md (Python 3 standard library only).

Subject: research/reductive-reciprocity/WHITEHOUSE-QUADRATIC-SHELLS.md at 7553ba5,
the 'signed depth tail' evaluation of Whitehouse's twisted weighted integral for
the unramified quadratic datum of the 1+2+1 Levi (Asterisque 302, Sec. 7):

    (-1)^h ( r_M^G(gamma alpha) - r_M^G(gamma' alpha) ) = R_q(m) + 2 R_{q^2}(t),
    R_Q(n) = n - sum_{r=1}^n Q^{-r},  h = v(b), m = v(c-d), t = v_E(c beta - d betabar).

Part 1  algebra of the radical with the printed J (p. 297): the blocks r, s, H of
        n^{-1} theta(n), B, u = xB, Q(xB) = det(B) Q(x), the two minors, the
        absolute Jacobian, v(det B) = 2t, and the depth law of Q -- the last by
        direct enumeration of Z/q^N, not by the closed formula.
Part 2  the signed tails F(k) and the final depth sum, computed from the
        definition F = sum_j p_j F_j for q = 3,5,7,9,11,25 (the general proof is
        in the note; this is a finite cross-check, independent of the
        WHITEHOUSE-QUADRATIC-SHELLS python block).
Part 3  the twisted weighted integral itself by certified adaptive p-adic
        integration from the definition (Iwasawa, Lemma 4.5 weight, unipotent
        change of variables), for new classes with h >= 2, for q = 3 and q = 7,
        for h = m = 0 < t, for m on either side of h, and with a unit rescaling
        of the middle block.  A 5-dimensional mode with no closed-form step at
        all cross-checks the 4-dimensional mode on small cases.
Part 4  the per-lattice Levi mass (kernel/index of xi) for q = 3..13, and the
        reduction of arbitrary relevant classes to integral representatives:
        invariants, explicit representative and its parity, the transported
        transfer sign (-1)^v(b), simultaneous vanishing off support.

Run:  python3 -I check_whitehouse_shells_referee.py          (65 checks, ~4 min)
      python3 -I check_whitehouse_shells_referee.py --quick  (48 checks, ~16 s)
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


# =============================================================== Part 1
def part1():
    print("== Part 1: radical algebra with the printed J ==")
    use(5, 2)
    rnd = random.Random(20261231)
    ok_blocks = ok_B = ok_Q = ok_minors = ok_jac = True
    for trial in range(60):
        C0 = Fr(rnd.randint(-40, 40) or 3, rnd.randint(1, 30))
        if C0 == 1:
            C0 = Fr(7, 3)
        a, b = Fr(rnd.randint(-9, 9) or 1, rnd.randint(1, 9)), Fr(rnd.randint(-9, 9) or 2, rnd.randint(1, 9))
        lam = Fr(rnd.randint(1, 9), rnd.randint(1, 9))
        j = rnd.randint(0, 3)
        T = [[lam * a, lam * DQ * b * Fr(P) ** j], [lam * b / Fr(P) ** j, lam * a]]
        x = [Fr(rnd.randint(-50, 50), rnd.randint(1, 50)) for _ in range(2)]
        y = [Fr(rnd.randint(-50, 50), rnd.randint(1, 50)) for _ in range(2)]
        Z = Fr(rnd.randint(-50, 50), rnd.randint(1, 50))
        n = unip(x, y, Z)
        g = levi(C0, T)
        theta_n = mm(mm(g, alpha_gl4(n)), rat_inv(g))
        phi = mm(rat_inv(n), theta_n)
        r_ = [phi[0][1], phi[0][2]]
        s_ = [phi[1][3], phi[2][3]]
        H_ = phi[0][3]
        xm, ym = rowvec(x), tr(rowvec(y))
        Ti = rat_inv(T)
        r_f = [a_ - b_ for a_, b_ in zip(mm(mm(tr(ym), K2), Ti)[0], x)]
        r_f = [C0 * v for v in mm(mm(tr(ym), K2), Ti)[0]]
        r_f = [r_f[i] - x[i] for i in range(2)]
        s_f = [mm(mm(T, K2), tr(xm))[i][0] - y[i] for i in range(2)]
        xy = x[0] * y[0] + x[1] * y[1]
        xs = x[0] * s_f[0] + x[1] * s_f[1]
        H_f = (C0 - 1) * Z - C0 * xy - xs
        ok_blocks &= (r_ == r_f and s_ == s_f and H_ == H_f
                      and phi[1][2] == 0 and all(phi[i][i] == 1 for i in range(4)))
        B = [[C0 * adj2(T)[i][k] - T[i][k] for k in range(2)] for i in range(2)]
        u = mm(xm, B)[0]
        u2 = [mm([r_f], T)[0][i] + C0 * mm([s_f], K2)[0][i] for i in range(2)]
        ok_B &= u == u2 and mm(B, T) == mm(T, B)
        Q = lambda v: mm(mm([v], T), tr(rowvec(v)))[0][0] if False else mm(mm([v], mm(T, K2)), tr([v]))[0][0]
        ok_Q &= Q(u) == det(B) * Q(x)
        ok_minors &= (Z == (H_f + C0 * Q(x)) / (C0 - 1) - xs) and (xy - Z == -(H_f + Q(x)) / (C0 - 1))
        # absolute Jacobian: linear part of phi on (x1,x2,y1,y2) has |det| = |det B|
        lin = []
        for e in range(4):
            vx = [Fr(int(e == 0)), Fr(int(e == 1))]
            vy = [Fr(int(e == 2)), Fr(int(e == 3))]
            nn = unip(vx, vy, 0)
            ph = mm(rat_inv(nn), mm(mm(g, alpha_gl4(nn)), rat_inv(g)))
            lin.append([ph[0][1], ph[0][2], ph[1][3], ph[2][3]])
        ok_jac &= abs(det(lin)) == abs(det(B) / det(T))
    check("blocks of n^{-1}theta(n): r = C0 y^t K T^{-1} - x, s = T K x^t - y, "
          "H = (C0-1)Z - C0 xy - xs (60 random rational cases, unit-rescaled T)", ok_blocks)
    check("u = xB = rT + C0 s^t K with B = C0 adj(T) - T commuting with T", ok_B)
    check("Q(xB) = det(B) Q(x) for Q(x) = x T K x^t", ok_Q)
    check("minors: Z = (H + C0 Q)/(C0-1) - xs and xy - Z = -(H + Q)/(C0-1)", ok_minors)
    check("Jacobian: |det d(r,s)/d(x,y)| = |det B / det T| exactly; T is a unit, so "
          "|det(1-theta)|_n| = |det B| |C0-1| as the note claims", ok_jac)

    # v(det B) = 2t, depth law of Q: direct enumeration modulo q^N
    for (p, D) in [(3, 2), (5, 2), (7, 3)]:
        use(p, D)
        okdet, oklaw = True, True
        for h in range(0, 3):
            for j in range(0, h + 1):
                a, b = Fr(1), Fr(P) ** h
                if h == 0:
                    a = Fr(P)       # h = 0: a may be a nonunit
                T = [[a, DQ * b * Fr(P) ** j], [b / Fr(P) ** j, a]]
                for C0 in [1 + Fr(P), 1 + Fr(P) ** 2, -1 + Fr(P), Fr(2)]:
                    if C0 == 1 or C0 == -1:
                        continue
                    beta = (a, b)
                    # c beta - d betabar with c/d = C0: (C0-1)a + (C0+1) b sqrt D
                    tt = min(vp((C0 - 1) * a), vp((C0 + 1) * b))
                    B = [[C0 * adj2(T)[i][k] - T[i][k] for k in range(2)] for i in range(2)]
                    okdet &= vp(det(B)) == 2 * tt
                # depth law: enumerate y mod q^N with integer arithmetic
                if P == 7 and h > 1:
                    continue
                N = h + 2
                Mq = P ** N
                c11 = -DQ * P ** (h + j) if h > 0 else -DQ     # coefficient of y1^2
                c22 = P ** (h - j) if h > 0 else 1              # coefficient of y2^2
                cnt = {}
                for y1 in range(Mq):
                    t1 = c11 * y1 * y1
                    for y2 in range(Mq):
                        Qv = t1 + c22 * y2 * y2
                        k = 0
                        if Qv == 0:
                            k = 10 ** 6
                        else:
                            while Qv % P == 0:
                                Qv //= P; k += 1
                        cnt[k] = cnt.get(k, 0) + 1
                i = h - j
                for k in range(0, N + i + 1):      # {vQ >= k} is a union of classes mod q^N
                    emp = Fr(sum(v for kk, v in cnt.items() if kk >= k), Mq * Mq)
                    s_ = -((-(k - i)) // 2)
                    pred = Fr(1, P ** (max(0, s_) + max(0, s_ - j)))
                    if emp != pred:
                        oklaw = False
        check(f"q={P}: v(det B) = 2t on test grid", okdet)
        check(f"q={P}: Pr(vQ_j >= k) by enumeration mod q^N equals z^([s]_+ + [s-j]_+), "
              f"s = ceil((k-h+j)/2)", oklaw)


# =============================================================== Part 2
def F_def(q, h, k):
    """F(k) = sum_j p_j F_j(k) from the definition of the signed masses."""
    if k <= 0:
        return Fr(1)
    z = Fr(1, q)
    tot = Fr(0)
    for j in range(h + 1):
        nj = 1 if j == 0 else (q + 1) * q ** (j - 1)
        pj = Fr((-1) ** (h + j) * nj, q ** h)
        i = h - j
        s = -((-(k - i)) // 2)
        tot += pj * z ** (max(0, s) + max(0, s - j))
    return tot


def depth_sum(q, h, m, t):
    """sum_{l>=0} (1 - P(l)) with P(l) from the definition (Sec. 3 of the note)."""
    z = Fr(1, q)
    tot = Fr(0)
    for l in range(0, m):
        tot += 1 - z ** (m + 2 * t - 3 * l) * F_def(q, h, 2 * l)
    for k in range(1, 2 * t + 1):            # l >= m  <->  k = 2t + m - l <= 2t
        tot += 1 - F_def(q, h, k)
    return tot


def R(Q, n):
    return n - sum((Fr(1, Q ** r) for r in range(1, n + 1)), Fr(0))


def part2():
    print("== Part 2: signed tails and the depth sum from the definition ==")
    qs = [3, 5, 7] if QUICK else [3, 5, 7, 9, 11, 25]
    H = 10 if QUICK else 18
    for q in qs:
        z = Fr(1, q)
        A = lambda r: (1 + z) * q ** r - z
        ok_odd = ok_even = True
        for h in range(H + 1):
            for r in range(1, 2 * H + 3):
                ok_odd &= F_def(q, h, 2 * r - 1) == z ** (2 * r)
                ok_even &= F_def(q, h, 2 * r) == z ** (2 * r) * A(min(r, h))
        check(f"q={q}: F(2r-1) = z^(2r) for h<={H}, r<={2*H+2}", ok_odd)
        check(f"q={q}: F(2r) = z^(2r) A_min(r,h) for h<={H}, r<={2*H+2}", ok_even)
        ok_sum = ok_ex = True
        for h in range(H + 1):
            for m in range(H + 3):
                if h == 0 and m == 0:
                    continue
                t = min(h, m) if h > 0 else 0
                if h > 0 and m == 0:
                    t = 0
                ok_sum &= depth_sum(q, h, m, t) == R(q, m) + 2 * R(q * q, t)
        for t in range(0, 2 * H):                 # exceptional regime h = m = 0 < t
            ok_ex &= depth_sum(q, 0, 0, t) == 2 * R(q * q, t)
        check(f"q={q}: depth sum = R_q(m) + 2R_q2(t), t = min(h,m), all h<={H}, m<={H+2}", ok_sum)
        check(f"q={q}: h = m = 0 < t: depth sum = 2R_q2(t) for t < {2*H}", ok_ex)


# =============================================================== Part 3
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


def invariants(c, a, b, d):
    h = vp(b)
    m = vp(c - d)
    t = min(vp((c - d) * a), vp((c + d) * b))
    return h, m, t


def part3():
    print("== Part 3: the twisted integral from the definition, new classes ==")
    cases = []
    # (p, D, c, a, b, d, lam, label)
    cases.append((3, 2, 1 + Fr(3), 1, 9, 1, 1, "q=3 h=2 m=1<h"))
    cases.append((3, 2, 1 + Fr(27), 1, 9, 1, 1, "q=3 h=2 m=3>h"))
    cases.append((3, 2, 1 + Fr(9), 1, 9, 1, 1, "q=3 h=2 m=h=2"))
    cases.append((3, 2, -1 + Fr(27), 9, 1, 1, 1, "q=3 h=m=0<t=2"))
    cases.append((3, 2, 1 + Fr(3), 1, 1, 1, 1, "q=3 h=0 m=1"))
    cases.append((3, 2, 1 + Fr(3), 1, 3, 1, 1, "q=3 h=1 m=1"))
    cases.append((5, 2, 1 + Fr(5), 1, 25, 1, 1, "q=5 h=2 m=1<h"))
    cases.append((5, 2, 1 + Fr(125), 1, 25, 1, 1, "q=5 h=2 m=3>h"))
    cases.append((5, 2, 1 + Fr(5), 1, 25, 1, 2, "q=5 h=2 m=1, middle block x2 (unit rescaling)"))
    cases.append((5, 2, Fr(2) * (1 + Fr(5)), 3, 25, 2, 1, "q=5 h=2 m=1, c,d non-1 units, a=3"))
    cases.append((5, 2, -1 + Fr(5), 1, 5, 1, 1, "q=5 h=1 m=0 (c = -d mod p)"))
    cases.append((3, 2, Fr(2), 1, 9, 1, 1, "q=3 h=2 m=0 (c = -d mod p)"))
    cases.append((7, 3, 1 + Fr(7), 1, 49, 1, 1, "q=7 h=2 m=1<h"))
    cases.append((7, 3, -1 + Fr(49), 7, 1, 1, 1, "q=7 h=m=0<t=1"))
    if not QUICK:
        cases.append((3, 2, 1 + Fr(3), 1, 27, 1, 1, "q=3 h=3 m=1<h"))
        cases.append((3, 2, 1 + Fr(81), 1, 27, 1, 1, "q=3 h=3 m=4>h"))
        cases.append((3, 2, -1 + Fr(3) ** 4, 27, 1, 1, 1, "q=3 h=m=0<t=3"))
        cases.append((5, 2, 1 + Fr(25), 1, 25, 1, 1, "q=5 h=2 m=h=2"))
    for (p, D, c, a, b, d, lam, label) in cases:
        use(p, D)
        c, a, b, d = Fr(c), Fr(a), Fr(b), Fr(d)
        assert vp(a * a - D * b * b) == 0
        h, m, t = invariants(c, a, b, d)
        gam = gl4_part(c, a, b * D, b, d, lam)
        reg = strongly_regular(c, a, b, d) and twisted_centralizer_dim(gam) == 3
        counts = [fixed_vertices(a, b, j) for j in range(h + 2)]
        exp = [1] + [(P + 1) * P ** (j - 1) if j <= h else 0 for j in range(1, h + 2)]
        L, boxes = lhs(c, a, b, d, lam)
        target = R(P, m) + 2 * R(P * P, t)
        print(f"     {label}: (h,m,t)=({h},{m},{t})  LHS={L}  R_q(m)+2R_q2(t)={target}  boxes={boxes}")
        check(f"{label}: strongly regular, vertex counts {counts}, LHS = R_q(m) + 2R_q2(t)",
              reg and counts == exp and L == target)
    # 5-dimensional cross-check (no closed-form step) on small cases
    small = [(3, 2, 1 + Fr(3), 1, 9, 1, "q=3 h=2 m=1 (5-dim)"),
             (5, 2, -1 + Fr(5), 5, 1, 1, "q=5 h=m=0<t=1 (5-dim)")]
    if not QUICK:
        small.append((3, 2, 1 + Fr(9), 1, 3, 1, "q=3 h=1 m=2 (5-dim)"))
    for (p, D, c, a, b, d, label) in small:
        use(p, D)
        c, a, b, d = Fr(c), Fr(a), Fr(b), Fr(d)
        h, m, t = invariants(c, a, b, d)
        L5, boxes = lhs(c, a, b, d, 1, mode=5)
        L4, _ = lhs(c, a, b, d, 1, mode=4)
        print(f"     {label}: LHS(5-dim)={L5}  LHS(4-dim)={L4}  boxes={boxes}")
        check(f"{label}: 5-dim adaptive integral = 4-dim = R_q(m) + 2R_q2(t)",
              L5 == L4 == R(P, m) + 2 * R(P * P, t))


# =============================================================== Part 4
class Ez:
    __slots__ = ("u", "v")

    def __init__(self, u, v=0):
        self.u, self.v = Fr(u), Fr(v)

    def __mul__(s, o):
        o = o if isinstance(o, Ez) else Ez(o)
        return Ez(s.u * o.u + DQ * s.v * o.v, s.u * o.v + s.v * o.u)
    __rmul__ = __mul__

    def norm(s):
        return s.u * s.u - DQ * s.v * s.v


def twisted_conj(gam_tuple, m_tuple):
    """m^{-1} gamma alpha(m) on M^0 = GL1 x GL2 x GL1 x GL1 (Whitehouse p. 396):
    alpha(a,A,b,e) = (b^{-1}, det(A)^{-1} A, a^{-1}, a b e det A)."""
    c, A, d, e = gam_tuple
    x, g, y, w = m_tuple
    dg = det(g)
    gi = rat_inv(g)
    return (c / (x * y), [[v / dg for v in r] for r in mm(mm(gi, A), g)], d / (x * y), e * x * y * dg)


def integral_rep(c, a, b, d, e):
    """For gamma = (c, [[a,bD],[b,a]], d; e) on support (|c| = |d| and
    v(c)+v(d)+2v(e)+2v_E(beta) = 0) return (m, parity): m^{-1} gamma alpha(m) is
    (c', A'', d'; e') (parity 0) or (c', P^{-1} A'' P, d'; e') (parity 1) with c', d', e'
    units and A'' the p.396 matrix of the unit beta'' = beta / pi^{v_E(beta)}."""
    k = vp(c)
    vb = min(vp(a), vp(b))             # v_E(beta)
    x, y, w = Fr(P) ** k, Fr(1), Fr(1)
    if vb % 2 == 0:
        g = [[Fr(P) ** (vb // 2), 0], [0, Fr(P) ** (vb // 2)]]
        par = 0
    else:
        g = [[Fr(P) ** ((vb + 1) // 2), 0], [0, Fr(P) ** ((vb - 1) // 2)]]
        par = 1
    return (x, g, y, w), par


def levi_mass(q, D):
    """vol of M_gamma(F)_c in the measure matched to M'(F) (canonical, vol 1) by
    xi(x,g,w) = [(diag(xw, w/x), g)] into (T2 x E^x)/F^x: |ker| / index, at the
    residue level (principal units: q odd, deg xi = 4 prime to p)."""
    F1 = list(range(1, q))
    E2 = [(a, b) for a in range(q) for b in range(q) if (a, b) != (0, 0)]
    nrm = lambda z: (z[0] * z[0] - D * z[1] * z[1]) % q
    mul = lambda z, w: ((z[0] * w[0] + D * z[1] * w[1]) % q, (z[0] * w[1] + z[1] * w[0]) % q)
    E1 = [z for z in E2 if nrm(z) == 1]
    image, ker = set(), 0
    for x in F1:
        for w in F1:
            for g in E1:
                t1, t2 = x * w % q, w * pow(x, q - 2, q) % q
                k = pow(t2, q - 2, q)
                im = (t1 * k % q, mul(g, (t2, 0)))
                image.add(im)
                ker += im == (1, (1, 0))
    index = (len(F1) * len(E2)) // len(image)
    return ker, index


def part4():
    print("== Part 4: Levi mass, and reduction to integral representatives ==")
    for (q, D) in [(3, 2), (5, 2), (7, 3), (11, 2), (13, 2)]:
        ker, index = levi_mass(q, D)
        check(f"q={q}: per-lattice Levi mass 1/vol(M_gamma(F)_c) = index/|ker| = {index}/{ker} = 1",
              ker == 4 and index == 4)
    use(5, 2)
    rnd = random.Random(7)
    ok_inv = ok_rep = ok_par = ok_van = True
    for _ in range(200):
        # random relevant class
        u = lambda: Fr(rnd.choice([1, 2, 3, 4, 6, 7, 8, 9, 11, 12]), rnd.choice([1, 2, 3, 4, 7]))
        kc = rnd.randint(-3, 3)
        kd = kc if rnd.random() < 0.8 else kc + rnd.choice([-1, 1])
        vb = rnd.randint(-3, 3)
        a, b = u() * Fr(P) ** vb, u() * Fr(P) ** (vb + rnd.randint(0, 3))
        if rnd.random() < 0.3:
            a, b = u() * Fr(P) ** (vb + rnd.randint(1, 3)), u() * Fr(P) ** vb
        c, d = u() * Fr(P) ** kc, u() * Fr(P) ** kd
        if c == d or c == -d:
            continue
        vbE = min(vp(a), vp(b))
        ke = (-(kc + kd) - 2 * vbE)
        if ke % 2:
            ke += 1        # then off support
        e = u() * Fr(P) ** (ke // 2)
        A = [[a, DQ * b], [b, a]]
        on_support = (kc == kd) and (vp(c) + vp(d) + 2 * vp(e) + 2 * vbE == 0)
        # invariants of the twisted class: |c/d| and |c d e^2 N(beta)| (characters of M')
        for _ in range(3):
            mx = (u() * Fr(P) ** rnd.randint(-2, 2), [[u(), u() * Fr(P)], [u(), u() * Fr(P) ** rnd.randint(-1, 2)]],
                  u() * Fr(P) ** rnd.randint(-2, 2), u())
            if det(mx[1]) == 0:
                continue
            c2, A2, d2, e2 = twisted_conj((c, A, d, e), mx)
            ok_inv &= vp(c2 / d2) == vp(c / d) and vp(c2 * d2 * e2 * e2 * det(A2)) == vp(c * d * e * e * det(A))
        if on_support:
            mrep, par = integral_rep(c, a, b, d, e)
            c2, A2, d2, e2 = twisted_conj((c, A, d, e), mrep)
            a2, b2 = a / Fr(P) ** vbE, b / Fr(P) ** vbE
            A0 = [[a2, DQ * b2], [b2, a2]]
            Pm = [[Fr(P), 0], [0, Fr(1)]]
            target = A0 if par == 0 else mm(mm(rat_inv(Pm), A0), Pm)
            units = all(vp(v) == 0 for v in (c2, d2, e2)) and vp(Ez(a2, b2).norm()) == 0
            ok_rep &= units and A2 == target
            h0 = vp(b2)
            # parity = v_E(beta) mod 2, so (-1)^{v(b)} = (-1)^{h0} (-1)^{parity}:
            # Whitehouse's sign (-1)^{v(b)} (p. 397) is the integral sign transported
            ok_par &= par == vbE % 2 and (-1) ** vp(b) == (-1) ** h0 * (-1) ** par \
                and vp(c2 - d2) == vp(c - d) - kc \
                and min(vp((c2 - d2) * a2), vp((c2 + d2) * b2)) == \
                min(vp((c - d) * a), vp((c + d) * b)) - kc - vbE
        else:
            # off support: every element of the twisted class has a non-unit
            # character value, so no element is integral; the norms are not
            # in M'(F)_c, so both rank-one integrals vanish as well
            ok_van &= (vp(c / d) != 0) or (vp(c * d * e * e * Ez(a, b).norm()) != 0)
    check("|c/d| and |c d e^2 N(beta)| are invariants of twisted M(F)-conjugacy", ok_inv)
    check("on support: explicit m in M(F) moves gamma to the integral p.396 representative "
          "(v_E(beta) even) or to its primed partner (v_E(beta) odd)", ok_rep)
    check("on support: parity = v_E(beta) mod 2, (-1)^v(b) = (-1)^h0 (-1)^parity, "
          "m and t shift by v(c), v(c)+v_E(beta)", ok_par)
    check("off support: a character of M' takes a non-unit value (no integral element, "
          "N(gamma alpha) not in M'(F)_c)", ok_van)


def main():
    part1()
    part2()
    part3()
    part4()
    nf = sum(1 for _, ok in CHECKS if not ok)
    print(f"== {len(CHECKS) - nf}/{len(CHECKS)} checks passed ==")
    sys.exit(1 if nf else 0)


if __name__ == "__main__":
    main()
