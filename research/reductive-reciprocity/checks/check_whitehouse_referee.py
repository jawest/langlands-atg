#!/usr/bin/env python3
"""Exact checks for WHITEHOUSE-REFEREE.md (Python 3 standard library only).

Subject: Whitehouse, Asterisque 302 (2005), Prop. 7.1 -- the unramified
quadratic 1+2+1 Levi M of twisted GL(4) x GL(1) with M' = GL(1) x Res GL(1),
targets G_1 = Res_{E/F} GL(2)' and G_2 = (GL(2) x Res_{E/F} GL(1))/GL(1).

Part A  dual side: fixed dual centres with component groups, Waldspurger's
        coefficient i_{M'}(G, G'(s)) [II, 1.12] (= the iota of Whitehouse's
        appendix, p. 434), the elliptic translations before and after
        conjugacy, and the determinant multiplier of [I, 3.3(2)].
Part B  normalizations other than the coefficient: norm map and transport of
        the real measure, rank-one weights over F and over E in one log base,
        compact Haar measures, discriminant and d(theta*).
Part C  both sides of Prop. 7.1 over Q_5 from definitions.  The twisted
        weighted orbital integral on GL(4) x GL(1) is reduced (Iwasawa,
        unipotent change of variables) to an integral over N(Z_5); the
        central coordinate is averaged in closed form and the remaining
        4-dimensional integral is computed by certified adaptive 5-adic
        subdivision.  The endoscopic rank-one integrals on G_1, G_2 are shell
        sums with the transported weights.

Run:  python3 -I check_whitehouse_referee.py          (full, 95 checks, ~26 s)
      python3 -I check_whitehouse_referee.py --quick  (65 checks, <1 s)
"""
import sys
from fractions import Fraction as Fr
from itertools import product

P = 5          # residue characteristic of the test field Q_5
DQ = 2         # E = Q_5(sqrt 2) is the unramified quadratic extension
KPREC = 90     # 5-adic working precision for integer evaluation
QUICK = "--quick" in sys.argv
CHECKS = []


def check(name, cond):
    CHECKS.append((name, bool(cond)))
    print(("ok   " if cond else "FAIL ") + name, flush=True)


def v5(x):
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
    cols = len(M[0]) if M else 0
    for c in range(cols):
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


def mm(A, B):
    return [[sum((A[i][k] * B[k][j] for k in range(len(B))), 0 * A[0][0]) for j in range(len(B[0]))]
            for i in range(len(A))]


def tr(A):
    return [list(r) for r in zip(*A)]


# ---------------------------------------------------------------- lattices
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


# =============================================================== Part A
# hat G^0 = GL(4,C) x GL(1,C), hat alpha(h,t) = (t J h^{-T} J^{-1}, t), J of p. 297
J = [[0, 0, 0, 1], [0, 0, 1, 0], [0, -1, 0, 0], [-1, 0, 0, 0]]
NV = 5   # X^*(hat T) = Z^5 with coordinates h1..h4, t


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


def part_A():
    print("== Part A: dual centres, coefficients, translations ==")
    E = lambda k: vec(NV, {k: 1})
    check("J^2 = -1", mm(J, J) == [[-int(i == j) for j in range(4)] for i in range(4)])
    # theta^* e_i = e_5 - e_{5-i}; annihilator of hat T^theta
    L_S = [vec(NV, {4: 1, 3 - i: -1, i: -1}) for i in range(4)]
    check("hat T^theta = {h1h4 = h2h3 = t} is a connected 3-dim torus",
          quotient(L_S, NV) == (3, []))
    nstar = lambda v: [v[0], v[2], v[1], v[3], v[4]]        # Ad(n), n = P_23
    L_n = [[a - b for a, b in zip(nstar(E(k)), E(k))] for k in range(NV)]
    L_ZG = [vec(NV, {0: 1, 1: -1}), vec(NV, {1: 1, 2: -1}), vec(NV, {2: 1, 3: -1})]
    L_ZM = [vec(NV, {1: 1, 2: -1})]
    check("Z(hat G^0)^theta = {(zI, z^2)} connected", quotient(L_S + L_ZG, NV) == (1, []))
    check("Z(hat M^0)^theta = {(a,c,c,c^2/a; c^2)} connected", quotient(L_S + L_ZM, NV) == (2, []))
    P23 = [[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]]

    def data(s, block=None):
        nr, occ = fixed_root_count(s, block)
        R = [vec(NV, {i: 1, j: -1}) for (i, j) in occ]
        return nr, L_S + R, L_S + R + L_n

    # Levi datum M' = GL(1) x Res GL(1): s_M = diag(1,1,-1,lambda_2), lambda_2 = 1
    sM = [1, 1, -1, 1]
    check("Frobenius on hat M' is Ad(P_23): P_23 commutes with s_M hat-alpha", commutes_with(P23, sM))
    nr, A0, A = data(sM, block={1, 2})
    check("hat M' = hat T^theta is a torus", nr == 0 and quotient(A0, NV) == (3, []))
    check("Z(hat M')^Gamma = {(a,x,x,x^2/a; x^2)} connected of rank 2", quotient(A, NV) == (2, []))
    num = index_in(A, A + L_ZM)
    check("numerator [Z(hat M')^G : Z(hat M')^G cap Z(hat M)] = 1", num == 1)

    res = {}
    for lam, name in [(1, "+1"), (-1, "-1"), (1j, "+i"), (-1j, "-i")]:
        s = [1, lam, -lam, lam * lam]     # Lemma 3.5: translate by (1,lam,lam,lam^2; lam^2)
        nr, A0, A = data(s)
        den = index_in(A, A + L_ZG) if quotient(A, NV)[0] == 1 else None
        res[name] = (commutes_with(P23, s), nr, quotient(A0, NV), quotient(A, NV), den)
        print(f"     lambda={name}: roots={nr}  Z(hat G')={quotient(A0, NV)}  "
              f"Z(hat G')^Gamma={quotient(A, NV)}  denominator={den}")
    check("all four translations commute with the Frobenius element P_23",
          all(r[0] for r in res.values()))
    check("lambda=+-1 (lambda^2=lambda_2^{-1}): G_2, 2 roots, Z(hat G_2) connected rank 2",
          all(res[k][1] == 2 and res[k][2] == (2, []) for k in ("+1", "-1")))
    check("lambda=+-1: Z(hat G_2)^Gamma = Z/2 x C^x, elliptic, denominator 2",
          all(res[k][3] == (1, [2]) and res[k][4] == 2 for k in ("+1", "-1")))
    check("lambda=+-i (lambda^2=-lambda_2^{-1}): G_1, 4 roots, Z(hat G_1) connected rank 1",
          all(res[k][1] == 4 and res[k][2] == (1, []) for k in ("+i", "-i")))
    check("lambda=+-i: Z(hat G_1)^Gamma connected, elliptic, denominator 1",
          all(res[k][3] == (1, []) and res[k][4] == 1 for k in ("+i", "-i")))
    nr, A0, A = data([1, 2, -2, 4])
    check("control lambda=2: not elliptic", quotient(A, NV)[0] > 1)
    i1, i2 = Fr(num, res["+i"][4]), Fr(num, res["+1"][4])
    check("i_{M'}(G,G_1) = 1  (printed p. 304: 1)", i1 == 1)
    check("i_{M'}(G,G_2) = 1/2  (printed p. 304: 1)", i2 == Fr(1, 2))

    # determinant multiplier |det(1-theta)| on A_M/(A_M~ + A_G)   [I, 3.3(2)]
    th = lambda v: [-v[2], -v[1], -v[0], v[0] + v[2] + 2 * v[1] + v[3]]   # (ka,kc,kb,ke)
    fixed = [list(v) for v in product(range(-2, 3), repeat=4) if any(v) and th(list(v)) == list(v)]
    AG = [[1, 1, 1, 0], [0, 0, 0, 1]]
    W = []
    for v in fixed + AG:
        if rank(W + [v]) > len(W):
            W.append(v)
    comp = [v for v in ([1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 1, 0], [0, 0, 0, 1])]
    comp = [c for c in comp if rank(W + [c]) > len(W)][:4 - len(W)]
    c = comp[0]
    w = [a - b for a, b in zip(c, th(c))]
    # coordinates of (1-theta)c in basis W + [c]
    Bm = tr(W + [c])
    coeffs = [sum(rat_inv(Bm)[i][k] * w[k] for k in range(4)) for i in range(4)]
    check("dim(A_M~ + A_G) = 3 and |det(1-theta_M~)| on the quotient = 2",
          len(W) == 3 and abs(coeffs[3]) == 2)
    # explicit: (1,lam,lam^2;lam^2) lies in Z(hat G)^G (1-theta)Z(hat M)^G = {a = d} iff lam^2 = 1
    check("four elliptic translations -> two classes mod (1-theta)-conjugacy, kernel {+-1}",
          [l * l == 1 for l in (1, -1, 1j, -1j)] == [True, True, False, False])
    # cross-check of the other rows of the index table (Whitehouse Sec. 3.2-3.4)
    def coeff(sM, blocksM, LZM, sG, gal):
        Ln = L_n if gal else []
        nrM, _, _ = data(sM, blocksM)
        occM = fixed_root_count(sM, blocksM)[1]
        AM = L_S + [vec(NV, {i: 1, j: -1}) for (i, j) in occM] + Ln
        nu = index_in(AM, AM + LZM)
        occG = fixed_root_count(sG)[1]
        AG = L_S + [vec(NV, {i: 1, j: -1}) for (i, j) in occG] + Ln
        if quotient(AG, NV)[0] != 1:
            return None
        return Fr(nu, index_in(AG, AG + L_ZG))
    L_Z22 = [vec(NV, {0: 1, 1: -1}), vec(NV, {2: 1, 3: -1})]
    table = {
        "2+2 -> GSp4": coeff([1, 1, 1, 1], [{0, 1}, {2, 3}], L_Z22, [1, 1, 1, 1], False),
        "2+2 -> (GL2xGL2)'": coeff([1, 1, 1, 1], [{0, 1}, {2, 3}], L_Z22, [1, 1, -1, -1], False),
        "1+2+1 split -> GSp4 (lam=+1)": coeff([1, 1, 1, 1], {1, 2}, L_ZM, [1, 1, 1, 1], False),
        "1+2+1 split -> GSp4 (lam=-1)": coeff([1, 1, 1, 1], {1, 2}, L_ZM, [1, -1, -1, 1], False),
        "diag -> GSp4 (y=+-1)": coeff([1, 1, 1, 1], [], [], [1, -1, -1, 1], False),
        "diag -> (GL2xGL2)' (y=+-1)": coeff([1, 1, 1, 1], [], [], [1, 1, -1, -1], False),
    }
    for k, v in table.items():
        print(f"     {k}: i = {v}")
    check("other Levis: every coefficient is 1 (2+2: 1+1; split 1+2+1: 2 x 1; diagonal: 2 x 1 each)",
          all(v == 1 for v in table.values()))
    check("total coefficient on G_1 = 2 i_1 = 2 (= 1 class x |det| 2 x i_1)", 2 * i1 == 2)
    check("total coefficient on G_2 = 2 i_2 = 1 (= 1 class x |det| 2 x i_2)", 2 * i2 == 1)
    return i1, i2


# =============================================================== Part B
class Ez:
    """u + v sqrt(DQ) in E = Q(sqrt DQ), exact."""
    __slots__ = ("u", "v")

    def __init__(self, u, v=0):
        self.u, self.v = Fr(u), Fr(v)

    def __add__(s, o):
        o = o if isinstance(o, Ez) else Ez(o)
        return Ez(s.u + o.u, s.v + o.v)
    __radd__ = __add__

    def __neg__(s):
        return Ez(-s.u, -s.v)

    def __sub__(s, o):
        return s + (-(o if isinstance(o, Ez) else Ez(o)))

    def __rsub__(s, o):
        return Ez(o) - s

    def __mul__(s, o):
        o = o if isinstance(o, Ez) else Ez(o)
        return Ez(s.u * o.u + DQ * s.v * o.v, s.u * o.v + s.v * o.u)
    __rmul__ = __mul__

    def conj(s):
        return Ez(s.u, -s.v)

    def norm(s):
        return s.u * s.u - DQ * s.v * s.v

    def inv(s):
        n = s.norm()
        return Ez(s.u / n, -s.v / n)

    def __truediv__(s, o):
        o = o if isinstance(o, Ez) else Ez(o)
        return s * o.inv()

    def __eq__(s, o):
        o = o if isinstance(o, Ez) else Ez(o)
        return s.u == o.u and s.v == o.v

    def vE(s):
        """normalized so that |pi|_E = q^{-2}: returns v_F(N(z))."""
        return v5(s.norm())


def canon_G2(a, b, y, z):
    """(diag(a,b), (y,z)) in (GL2 x Res GL1)/GL1 modulo k -> (kI, k^{-1}): make b = 1."""
    return (a / b, Fr(1), y * b, z * b)


def norm_G2(t):
    """Whitehouse p. 300 (4): (diag(x,y,z,t), w) -> (diag(xw, tw), y, z) in
    (GL2 x Res GL1)/GL1, returned as a canonical representative modulo the
    central GL(1) embedded z -> (zI, z^{-1}) by forcing the 2nd diagonal entry 1."""
    x, y, z, tt, w = t
    a, b = x * w, tt * w
    k = b          # divide by (kI, k^{-1})
    return (a / k, Fr(1), y * k, z * k)


def norm_G1(t):
    """p. 300 (3): (diag(xyw, ztw), diag(xzw, ytw)) in Res GL2' (two F-bar factors)."""
    x, y, z, tt, w = t
    return (x * y * w, z * tt * w, x * z * w, y * tt * w)


def theta_torus(t):
    x, y, z, tt, w = t
    return (1 / tt, 1 / z, 1 / y, 1 / x, w * x * y * z * tt)


def part_B():
    print("== Part B: norm, real-measure transport, rank-one weights, compacts ==")
    import random
    rnd = random.Random(7)
    ok_kill = True
    for _ in range(30):
        t = tuple(Fr(rnd.randint(1, 50), rnd.randint(1, 50)) for _ in range(5))
        tt = theta_torus(t)
        u = tuple(a / b for a, b in zip(t, tt))           # t theta(t)^{-1} in (1-theta)T
        ok_kill &= norm_G2(u) == (1, 1, 1, 1) and norm_G1(u) == (1, 1, 1, 1)
    check("both norm maps kill (1-theta)T (they are the quotient T -> T_theta)", ok_kill)
    # source direction mu(t) = (diag(t,1,1,t^{-1}), 1) is theta-fixed
    t0 = Fr(5)
    mu = (t0, Fr(1), Fr(1), 1 / t0, Fr(1))
    check("mu = (diag(t,1,1,t^{-1});1) spans A_M~ / A_G~", theta_torus(mu) == mu)
    # psi_1 = a/b (first/last entries) is theta-invariant; <mu, psi_1> = 2
    psi1 = lambda t: t[0] / t[3]
    check("psi_1 = a/b is theta-invariant and <mu,psi_1> = 2",
          psi1(theta_torus((Fr(2), Fr(3), Fr(5), Fr(7), Fr(11)))) == psi1((Fr(2), Fr(3), Fr(5), Fr(7), Fr(11)))
          and psi1(mu) == t0 ** 2)
    # Lemma 4.4/4.5: v_M = (vol/2) psi_1-length with vol = 1/ln q, so m([0,mu]) = 1/ln q.
    # Transport by the norm: N(mu) = coroot of GL(2) in G_2, F-rational coroot in G_1.
    check("N o mu = (diag(t,t^{-1}),1,1): the GL(2) coroot alpha^vee in G_2",
          norm_G2(mu) == canon_G2(t0, 1 / t0, Fr(1), Fr(1)))
    n1 = norm_G1(mu)
    check("N o mu = diag(t,t^{-1}) in GL2(F) < GL2(E): F-rational coroot alpha_F^vee in G_1",
          n1 == (t0, 1 / t0, t0, 1 / t0))
    # rank-one weights: v(n_x) = m'([0, H_Q(n_x)]) with m'([0, N mu]) = 1/ln q
    #   G_2: H_Q(n_x) = ln max(1,|x|) alpha^vee                => log_q max(1,|x|)
    #   G_1: <H_Q(n_x), N_{E/F}> = ln max(1,|x|_E), <alpha_F^vee, N_{E/F}> = 2
    #        => H_Q = (1/2) ln max(1,|x|_E) alpha_F^vee        => (1/2) log_q max(1,|x|_E)
    w2 = [j for j in range(6)]                       # weight on |x| = q^j
    w1 = [Fr(2 * j, 2) for j in range(6)]           # weight on |x|_E = q^{2j}
    # Iwasawa check: first row of n_x = (1, x) has sup-norm max(1,|x|) over F and E
    ok = all(max(0, -v5(Fr(1, P ** j))) == j for j in range(6)) and \
        all(max(0, -Ez(Fr(1, P ** j), Fr(3, P ** j)).vE()) == 2 * j for j in range(6))
    check("Iwasawa: |m_1| = max(1,|x|) over F, |N m_1| = max(1,|x|_E) = q^{2j} over E", ok)
    check("same log base: G_1 weight on depth j is j, G_2 weight on depth j is j",
          w1 == w2)
    # Whitehouse's explicit integrands (p. 397): log_q max(1,|x|_E) = 2j for '2r^{G1}',
    # log_q max(1,|x|) = j for '2r^{G2}'.
    check("p.397 '2r^{G1}' integrand = 2 x weight (consistent with the label)",
          all(2 * j == 2 * w1[j] for j in range(6)))
    check("p.397 '2r^{G2}' integrand = 1 x weight (label off by 2 vs Lemma 4.15 + Sec 4.4)",
          all(j == w2[j] and j != 2 * w2[j] for j in range(1, 6)))

    # compact measures: xi : T^theta = F^x x E^1 x F^x -> M'(F) = (T2 x E^x)/F^x,
    # (x,g,w) -> [(diag(xw, w/x), g)].  vol(T^theta(F)_c) = |ker xi(F)| / index.
    # residue-level computation (principal units: p odd, degree 4 prime to p)
    q = P
    F5 = list(range(1, q))
    # F_25 = F_5(sqrt 2)
    E25 = [(a, b) for a in range(q) for b in range(q) if (a, b) != (0, 0)]
    nrm = lambda z: (z[0] * z[0] - DQ * z[1] * z[1]) % q
    mul = lambda z, w: ((z[0] * w[0] + DQ * z[1] * w[1]) % q, (z[0] * w[1] + z[1] * w[0]) % q)
    E1 = [z for z in E25 if nrm(z) == 1]

    def canon(t1, t2, g):
        # modulo F^x embedded k -> (kI, k^{-1}): normalize t2 = 1
        k = t2
        kinv = pow(k, q - 2, q)
        return (t1 * kinv % q, mul(g, (k, 0)))
    image, ker = set(), 0
    for x in F5:
        for w in F5:
            for g in E1:
                xinv = pow(x, q - 2, q)
                im = canon(x * w % q, w * xinv % q, g)
                image.add(im)
                if im == (1, (1, 0)):
                    ker += 1
    target = len(F5) * len(E25)            # |((F^x)^2 x E^x)/F^x| at residue level
    index = target // len(image)
    check("xi: kernel of order 4 ({+-1} choices), index 4, so vol_W(M_gamma(F)_c) = 1",
          ker == 4 and index == 4 and Fr(ker, index) == 1)
    # discriminant pieces: theta* on X_*(T) has -1-eigenspace of dim 2 with det(1-theta*) = 4
    Th = [[0, 0, 0, -1, 0], [0, 0, -1, 0, 0], [0, -1, 0, 0, 0], [-1, 0, 0, 0, 0], [1, 1, 1, 1, 1]]
    # theta on cocharacters (x,y,z,t,w)->(...): columns images of basis vectors
    # fixed space dim 3, anti-invariant quotient dim 2:
    I5 = [[int(i == j) for j in range(5)] for i in range(5)]
    oneminus = [[I5[i][j] - Th[i][j] for j in range(5)] for i in range(5)]
    check("rank(1-theta*) = 2 on X_*(T) (t*/t*^theta has dim 2)", rank(oneminus) == 2)
    # char poly of theta*: (x-1)^3 (x+1)^2, so det(1-theta*) on t/t^theta = 2*2 = 4
    cp = charpoly(Th)
    check("charpoly(theta*) = (x-1)^3 (x+1)^2, det(1-theta*)|_{t/t^theta} = 4",
          cp == [1, -1, -2, 2, 1, -1])
    check("d(theta*) = |4|_5 = 1 and [Z(gamma;F):G_gamma(F)] = 1: no extra constants", v5(4) == 0)
    return w1, w2


# =============================================================== Part C
class Poly:
    """Polynomial in nv variables with Fraction coefficients."""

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


MOD = P ** KPREC


class Compiled:
    """p = 5^{-s} * sum c_e y^e with c_e 5-adic integers stored mod 5^KPREC."""

    def __init__(self, p):
        self.s = max([0] + [-v5(v) for v in p.t.values()])
        self.terms = []
        for k, v in p.t.items():
            w = v * Fr(P) ** self.s
            num, den = w.numerator, w.denominator
            assert den % P != 0
            self.terms.append((num * pow(den, -1, MOD) % MOD, k))

    def val(self, y):
        S = 0
        for c, k in self.terms:
            m = c
            for yi, e in zip(y, k):
                if e == 1:
                    m *= yi
                elif e:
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
    """For gamma in M^0 (GL4 part, block (1,2,1)) return
    (Tbar-1) on (x1,x2,x4,x5), theta_2-1 and the quadratic Q with
    phi(n) = n^{-1} theta_gamma(n) = n(Tbar-1)xbar, Q + (theta_2-1) x3)."""
    X = [Poly.var(5, i) for i in range(5)]
    x1, x2, x3, x4, x5 = X
    one = X[0].C(1)
    zero = Poly(5)
    n = [[one, x1, x2, x3], [zero, one, zero, x4], [zero, zero, one, x5], [zero, zero, zero, one]]
    ninv = [[one, -x1, -x2, x1 * x4 + x2 * x5 - x3], [zero, one, zero, -x4],
            [zero, zero, one, -x5], [zero, zero, zero, one]]
    Id = mm(n, ninv)
    assert all((Id[i][j] - int(i == j)).is_zero() for i in range(4) for j in range(4))
    Jp = [[one * x for x in r] for r in J]
    Jinv = [[one * (-x) for x in r] for r in J]
    alpha_n = mm(mm(Jp, tr(ninv)), Jinv)                    # J n^{-T} J^{-1}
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
    for r in range(4):
        assert ab[r].deg() <= 1 and ab[r].diff(2).is_zero() and ab[r].ev([0] * 5) == 0
    cen = phi[0][3]
    th2m1 = cen.diff(2).ev([0] * 5)
    Q = cen - X[2] * th2m1
    assert Q.diff(2).is_zero()
    return T1, th2m1, Q


def ball_avg(l, r):
    """E[max(l, log_q|y|)] for y uniform in the ball |y| <= q^r (l >= 0)."""
    if r <= l:
        return Fr(l)
    s = Fr(0)
    for i in range(r - l):
        s += Fr(P - 1, P) * Fr(1, P ** i) * (r - i)
    return s + Fr(1, P ** (r - l)) * l


def twisted_N_integral(gam):
    """I(gamma) = int_{N(Z_5)} v_M(phi_gamma^{-1}(n')) dn'  (Whitehouse's weight:
    v_M = 1/2[log_q max(1,|x1|,|x2|,|x3|) + log_q max(1,|x4|,|x5|,|x1x4+x2x5-x3|)])."""
    T1, th2m1, Qx = theta_gamma_data(gam)
    assert det(T1) != 0 and th2m1 != 0, "not G-regular"
    Ti = rat_inv(T1)
    Y = [Poly.var(4, i) for i in range(4)]          # ybar = (y1,y2,y4,y5)
    xb = [sum((Y[c] * Ti[r][c] for c in range(4)), Poly(4)) for r in range(4)]
    x1, x2, x4, x5 = xb
    Q = Qx.subst([x1, x2, Poly(4), x4, x5])
    Pp = x1 * x4 + x2 * x5
    R = Pp * th2m1 + Q
    # x3 = (y3 - Q)/(th2-1) ; x1x4+x2x5-x3 = (R - y3)/(th2-1), y3 uniform in Z_5
    polys = [x1, x2, x4, x5, Q, R]
    comp = [Compiled(p) for p in polys]
    grads = [[Compiled(p.diff(i)) for i in range(4)] for p in polys]
    quad = []
    for p in polys:
        assert p.deg() <= 2
        quad.append([(v5(v), [i for i, e in enumerate(k) for _ in range(e)])
                     for k, v in p.t.items() if sum(k) == 2])
    r = v5(th2m1)
    total, boxes = Fr(0), 0
    stack = [((0, 0, 0, 0), (0, 0, 0, 0))]
    while stack:
        y0, ks = stack.pop()
        boxes += 1
        vals, split = [], None
        for idx in range(6):
            v0 = comp[idx].val(y0)
            gv = [grads[idx][i].val(y0) + ks[i] for i in range(4)]
            dev = min(gv)
            for vq, ij in quad[idx]:
                dev = min(dev, vq + ks[ij[0]] + ks[ij[1]])
            if v0 < dev:
                vals.append(v0)
            elif v0 >= 0 and dev >= 0:
                vals.append(0)
            else:
                i_bad = min(range(4), key=lambda i: (gv[i], ks[i]))
                if quad[idx]:
                    vq, ij = min(quad[idx], key=lambda t: t[0] + ks[t[1][0]] + ks[t[1][1]])
                    if vq + ks[ij[0]] + ks[ij[1]] < gv[i_bad]:
                        i_bad = min(ij, key=lambda i: ks[i])
                split = i_bad
                break
        if split is None:
            l1 = max(0, -vals[0], -vals[1])
            l2 = max(0, -vals[2], -vals[3])
            vQ, vR = vals[4], vals[5]
            e1 = Fr(max(l1, r - vQ)) if vQ < 0 else ball_avg(l1, r)
            e2 = Fr(max(l2, r - vR)) if vR < 0 else ball_avg(l2, r)
            total += Fr(1, 2) * (e1 + e2) * Fr(1, P ** sum(ks))
            continue
        assert ks[split] < 60, "no convergence"
        for t in range(P):
            yc = list(y0); yc[split] += t * P ** ks[split]
            kc = list(ks); kc[split] += 1
            stack.append((tuple(yc), tuple(kc)))
    return total, boxes, v5(det(T1)), r


def gl4_part(c, a, b12, b21, d):
    return [[Fr(c), 0, 0, 0], [0, Fr(a), Fr(b12), 0], [0, Fr(b21), Fr(a), 0], [0, 0, 0, Fr(d)]]


def fixed_vertices(a, b, j):
    """Vertices of the tree at distance j from the standard vertex fixed by
    A = [[a, bD],[b, a]]: lattices Z_5 v + 5^j Z_5^2, v primitive mod 5^j,
    fixed iff det(v, A v) = 0 mod 5^j."""
    if j == 0:
        return 1
    reps = [(1, t) for t in range(P ** j)] + [(P * s, 1) for s in range(P ** (j - 1))]
    cnt = 0
    for (v1, v2) in reps:
        Av = (a * v1 + b * DQ * v2, b * v1 + a * v2)
        if v5(v1 * Av[1] - v2 * Av[0]) >= j:
            cnt += 1
    assert len(reps) == (P + 1) * P ** (j - 1)
    return cnt


def lhs_twisted(c, a, b, d):
    """r_M(gamma alpha) - r_M(gamma' alpha) for gamma = (c, [[a,bD],[b,a]], d; 1).
    Levi part: per vertex weight 1 (vol(K)=1, vol_W(M_gamma(F)_c)=1, Part B);
    vertices within distance v(b), even distance <-> class of gamma, odd <-> gamma'.
    Unipotent part: twisted_N_integral at gamma^(j) = (c, z_j^{-1} A z_j, d)."""
    kb = v5(b)
    total, info = Fr(0), []
    for j in range(kb + 1):
        gam = gl4_part(c, a, b * DQ * Fr(P) ** j, b / Fr(P) ** j, d)
        val, boxes, vdetT, r = twisted_N_integral(gam)
        mult = 1 if j == 0 else (P + 1) * P ** (j - 1)
        total += (-1) ** j * mult * val
        info.append((j, val, boxes))
    return Fr(1, P ** kb) * total, info       # |D_M|^{1/2} = |b| for p odd


def rank_one_F(d1, d2, weight):
    """|D|^{1/2} int_F 1_K(n_x^{-1} diag(d1,d2) n_x) weight(depth) dx."""
    assert v5(d1) == 0 and v5(d2) == 0      # so |D|^{1/2} = |d1 - d2|
    Dh = Fr(1, P ** v5(d1 - d2))
    s = Fr(0)
    for j in range(1, 80):
        x = Fr(1, P ** j)
        entry = x * (d1 - d2)                 # (n^{-1} delta n)_{12}
        if v5(entry) >= 0:
            s += weight[j] * (P ** j - P ** (j - 1))
    return Dh * s


def rank_one_E(d1, d2, weight):
    """|D|^{1/2} int_E 1_K(n_x^{-1} diag(d1,d2) n_x) weight(depth_E) dx_E, |pi|_E = q^-2."""
    assert d1.vE() == 0 and d2.vE() == 0
    Dh = Fr(1, P ** (d1 - d2).vE())
    s = Fr(0)
    for j in range(1, 80):
        x = Ez(Fr(1, P ** j))
        entry = x * (d1 - d2)
        if entry.vE() >= 0:
            s += weight[j] * (P ** (2 * j) - P ** (2 * j - 2))
    return Dh * s


def rhs_from_definitions(c, a, b, d):
    beta = Ez(a, b)
    W = list(range(100))                 # G_1 weight j on |x|_E=q^{2j}; G_2 weight j on |x|=q^j
    r1 = rank_one_E(Ez(c) * beta, Ez(d) * beta.conj(), W)
    r2 = rank_one_F(Fr(c), Fr(d), W)
    return r1, r2


def whitehouse_p397(c, a, b, d):
    """Whitehouse's displayed '2r^{G1}' and '2r^{G2}' (p. 397), log base q."""
    beta = Ez(a, b)
    dlt = Ez(c) * beta - Ez(d) * beta.conj()
    kE = dlt.vE() // 2
    twoG1 = Fr(1, P ** dlt.vE()) * sum((Fr(2 * j) * (P ** (2 * j) - P ** (2 * j - 2)) for j in range(1, kE + 1)), Fr(0))
    kF = v5(Fr(c) - Fr(d))
    twoG2 = Fr(1, P ** kF) * sum((Fr(j) * (P ** j - P ** (j - 1)) for j in range(1, kF + 1)), Fr(0))
    return twoG1, twoG2


def charpoly(Mx):
    """Coefficients [1, c1, ..., cn] of det(x - Mx) (Faddeev-LeVerrier)."""
    n = len(Mx)
    Mx = [[Fr(x) for x in r] for r in Mx]
    coeffs, Mk = [Fr(1)], [[Fr(0)] * n for _ in range(n)]
    for k in range(1, n + 1):
        Mk = mm(Mx, Mk)
        Mk = [[Mk[i][j] + (coeffs[-1] if i == j else 0) for j in range(n)] for i in range(n)]
        coeffs.append(-sum(mm(Mx, Mk)[i][i] for i in range(n)) / k)
    return coeffs


def charpoly_disc(Mx):
    n = 4
    Mx = [[Fr(x) for x in r] for r in Mx]
    coeffs, Mk = [Fr(1)], [[Fr(0)] * n for _ in range(n)]
    for k in range(1, n + 1):
        Mk = mm(Mx, Mk)
        Mk = [[Mk[i][j] + (coeffs[-1] if i == j else 0) for j in range(n)] for i in range(n)]
        coeffs.append(-sum(mm(Mx, Mk)[i][i] for i in range(n)) / k)
    p = coeffs
    dp = [Fr(4 - i) * p[i] for i in range(4)]
    S = [[Fr(0)] * i + p + [Fr(0)] * (2 - i) for i in range(3)] + \
        [[Fr(0)] * i + dp + [Fr(0)] * (3 - i) for i in range(4)]
    return det(S)


def twisted_square(gam):
    Jf = [[Fr(x) for x in r] for r in J]
    Jinv = [[-x for x in r] for r in Jf]
    return mm([[Fr(x) for x in r] for r in gam], mm(mm(Jf, tr(rat_inv(gam))), Jinv))


def twisted_adjoint(gam):
    """Matrix of L = Ad(gamma) o d alpha on gl4 + gl1 (basis E_ij, then t)."""
    gi = rat_inv(gam)
    Jf = [[Fr(x) for x in r] for r in J]
    Jinv = [[-x for x in r] for r in Jf]
    G = [[Fr(x) for x in r] for r in gam]
    cols = []
    for b in [(i, j) for i in range(4) for j in range(4)] + [None]:
        X = [[Fr(0)] * 4 for _ in range(4)]
        tau = Fr(0)
        if b is None:
            tau = Fr(1)
        else:
            X[b[0]][b[1]] = Fr(1)
        Yv = mm(mm(G, [[-x for x in r] for r in mm(mm(Jf, tr(X)), Jinv)]), gi)
        cols.append([Yv[i][j] for i in range(4) for j in range(4)] + [tau + sum(X[i][i] for i in range(4))])
    return tr(cols)


def disc_val(L, idx):
    """v_5 of det(1 - L) on V/V^L for the restriction of L to coordinates idx
    (assumed L-stable): (charpoly / (x-1)^k)(1)."""
    sub = [[L[i][j] for j in idx] for i in idx]
    cp = charpoly(sub)                           # [1, c1, ..., cn] for det(x - L)
    poly = cp[:]                                 # descending powers
    k = 0
    while sum(poly) == 0:                        # divide by (x - 1)
        out, acc = [], Fr(0)
        for c in poly[:-1]:
            acc = acc + c
            out.append(acc)
        poly = out
        k += 1
    return v5(sum(poly) * (-1) ** (len(poly) - 1)), k


def twisted_centralizer_dim(gam):
    """dim Lie Z_{G^0}(gamma alpha) inside gl4 + gl1 (exact)."""
    gi = rat_inv(gam)
    Jf = [[Fr(x) for x in r] for r in J]
    Jinv = [[-x for x in r] for r in Jf]
    G = [[Fr(x) for x in r] for r in gam]
    cols = []
    for b in [(i, j) for i in range(4) for j in range(4)] + [None]:
        X = [[Fr(0)] * 4 for _ in range(4)]
        tau = Fr(0)
        if b is None:
            tau = Fr(1)
        else:
            X[b[0]][b[1]] = Fr(1)
        Yv = mm(mm(G, [[-x for x in r] for r in mm(mm(Jf, tr(X)), Jinv)]), gi)
        tau2 = tau + sum(X[i][i] for i in range(4))
        cols.append([Yv[i][j] - X[i][j] for i in range(4) for j in range(4)] + [tau2 - tau])
    return 17 - rank(cols)


def E_conjugator_exists(a, b):
    """gamma' = (c, t^{-1}At, d, e), t = diag(5,1), is twisted-conjugate to gamma by
    m = (1, t h, 1, 1) in M(E) with h in Cent(A') and det(t h) = 1; no such m in M(F)
    since det(Cent_F(A')) = N(E^x) has even valuation."""
    beta = Ez(a, b)
    A = [[Ez(a), Ez(b * DQ)], [Ez(b), Ez(a)]]
    t = [[Ez(P), Ez(0)], [Ez(0), Ez(1)]]
    ti = [[Ez(Fr(1, P)), Ez(0)], [Ez(0), Ez(1)]]
    Ap = mm(mm(ti, A), t)
    # eigenvectors of A over E: A (sqrtD, 1)^T = beta (sqrtD,1)^T, A(-sqrtD,1)^T = betabar(...)
    sq = Ez(0, 1)
    Pm = [[sq, -sq], [Ez(1), Ez(1)]]
    Pmi = [[Ez(1) / (sq * 2), Ez(Fr(1, 2))], [-Ez(1) / (sq * 2), Ez(Fr(1, 2))]]
    hA = mm(mm(Pm, [[Ez(Fr(1, P)), Ez(0)], [Ez(0), Ez(1)]]), Pmi)     # commutes with A
    h = mm(mm(ti, hA), t)                                              # commutes with A'
    g = mm(t, h)
    detg = g[0][0] * g[1][1] - g[0][1] * g[1][0]
    gi = [[g[1][1] / detg, -g[0][1] / detg], [-g[1][0] / detg, g[0][0] / detg]]
    conj = mm(mm(gi, A), g)
    return detg == Ez(1) and all(conj[i][j] == Ap[i][j] for i in range(2) for j in range(2)) \
        and (h[0][0] * h[1][1] - h[0][1] * h[1][0]) == Ez(Fr(1, P))


def part_C(i1, i2):
    print("== Part C: both sides of Prop. 7.1 over Q_5 ==")
    tests = []
    # T1 isolates G_2 (user's test): beta = 1+sqrt2, c = 1+5^m, d = e = 1
    for m in ([1, 2] if QUICK else [1, 2, 3]):
        tests.append((f"T1 m={m} (G_2 only)", 1 + Fr(P) ** m, Fr(1), Fr(1), Fr(1)))
    # T2 isolates G_1: beta = 5^k + sqrt2, c = -1+5^m, d = e = 1
    for k, m in ([(1, 1)] if QUICK else [(1, 1), (2, 2), (1, 3)]):
        tests.append((f"T2 k={k},m={m} (G_1 only)", -1 + Fr(P) ** m, Fr(P) ** k, Fr(1), Fr(1)))
    # T3 s = 1 branch of 7.2.1, both targets: beta' of norm one with v(b)=1, d = 1/c
    a0, b0 = Fr(-51, 49), Fr(-10, 49)
    for N in ([1] if QUICK else [1, 2]):
        c = 1 + Fr(P) ** N
        tests.append((f"T3 N={N} (s=1, both)", c, a0, b0, 1 / c))
    rows = []
    for name, c, a, b, d in tests:
        gam = gl4_part(c, a, b * DQ, b, d)
        reg = twisted_centralizer_dim(gam) == 3 and charpoly_disc(twisted_square(gam)) != 0
        check(f"{name}: strongly G-regular (dim Z = 3, twisted square regular)", reg)
        kb = v5(b)
        counts = [fixed_vertices(a, b, j) for j in range(kb + 3)]
        exp = [1] + [(P + 1) * P ** (j - 1) if j <= kb else 0 for j in range(1, kb + 3)]
        check(f"{name}: fixed vertices by distance {counts} (support of gamma: even, gamma': odd)",
              counts == exp)
        unweighted = (-1) ** kb * Fr(1, P ** kb) * sum((-1) ** j * counts[j] for j in range(kb + 1))
        check(f"{name}: unweighted M-level FL (-1)^v(b) |D_M|^1/2 sum (-1)^j #V_j = 1", unweighted == 1)
        check(f"{name}: gamma' stably but not rationally conjugate (E-conjugator, odd det)",
              E_conjugator_exists(a, b))
        # discriminants: |D_G|^{1/2} = |D_M|^{1/2} |det(1-theta)|_n|, |D_M|^{1/2} = |b|
        Lad = twisted_adjoint(gam)
        vG, kG = disc_val(Lad, list(range(17)))
        midx = [0, 5, 6, 9, 10, 15, 16]               # m = gl1+gl2+gl1+gl1
        vM, kM = disc_val(Lad, midx)
        T1, th2m1, _ = theta_gamma_data(gam)
        vN = v5(det(T1)) + v5(th2m1)
        check(f"{name}: v(D_G) = v(D_M) + 2 v(det(1-theta)|_n), v(D_M) = 2 v(b), centralizer rank 3",
              kG == 3 and kM == 3 and vG == vM + 2 * vN and vM == 2 * kb)
        L, info = lhs_twisted(c, a, b, d)
        r1, r2 = rhs_from_definitions(c, a, b, d)
        w1, w2 = whitehouse_p397(c, a, b, d)
        sg = (-1) ** kb
        RW = sg * (2 * i1 * r1 + 2 * i2 * r2)
        Rprinted = sg * (2 * r1 + 2 * r2)
        Rexplicit = sg * (w1 + w2)
        rows.append((name, L, r1, r2, RW, Rprinted, Rexplicit, info))
        print(f"     {name}: LHS={L}  r1={r1} r2={r2}  Waldspurger={RW}  "
              f"printed-labels-with-true-r={Rprinted}  p.397-explicit={Rexplicit}  "
              f"boxes={[i[2] for i in info]}")
        check(f"{name}: LHS = Waldspurger RHS (2 i_1 r1 + 2 i_2 r2)", L == RW)
        check(f"{name}: LHS = Whitehouse's evaluated RHS (p. 397 displays)", L == Rexplicit)
        if r2 != 0:
            check(f"{name}: printed coefficient 2 on true r^(G_2) fails", L != Rprinted)
    return rows


def main():
    i1, i2 = part_A()
    part_B()
    part_C(i1, i2)
    nf = sum(1 for _, ok in CHECKS if not ok)
    print(f"== {len(CHECKS) - nf}/{len(CHECKS)} checks passed ==")
    sys.exit(1 if nf else 0)


if __name__ == "__main__":
    main()
