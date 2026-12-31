#!/usr/bin/env python3
"""Reproducible finite checks for FIXED-CENTRE-DEPTH-TABLE-REFEREE.md.

Standard library only, exact arithmetic (integers, Fractions, exponents in Q/Z).
Run:  python3 -I research/reductive-reciprocity/checks/check_depth_table_referee.py

Parts
  A  family arithmetic: residues, local cyclicity, all Hilbert symbols, Q8 obstructions
  B  subspace enumeration and the whole rank-16 table, regenerated
  C  depth witnesses (p = 17, 89, 3889) and invariance of truncated depth
  D  explicit Witt quaternion field over Q(sqrt37, sqrt157); Q8^u twist calculus
  E  explicit rank-three seed at depth 3: eta on Q(sqrt173), determinant, twist witnesses
  F  rank four is impossible at depth 3 (local computation at 17)
  G  necessity of the two local hypotheses of the local lemma (dihedral symbols)
  H  general-d tables and consistency with the companion results

Parts A-H check arithmetic and finite combinatorics only.  They do not replace the
automorphic arguments (base change, automorphic induction, strong multiplicity one).
"""
from fractions import Fraction as Fr
from itertools import combinations, product
from math import comb, isqrt, gcd
import sys

FAIL = []


def check(cond, msg):
    if not cond:
        FAIL.append(msg)
        print("  FAIL:", msg)
    return cond


def isprime(n):
    if n < 2:
        return False
    if n % 2 == 0:
        return n == 2
    i = 3
    while i * i <= n:
        if n % i == 0:
            return False
        i += 2
    return True


def legendre(a, p):
    a %= p
    if a == 0:
        return 0
    return 1 if pow(a, (p - 1) // 2, p) == 1 else -1


def sqrtmod(a, p):
    a %= p
    for x in range(p):
        if x * x % p == a:
            return x
    return None


def split_val(n, p):
    k = 0
    while n % p == 0:
        n //= p
        k += 1
    return k, n


def hilbert(a, b, v):
    """Hilbert symbol (a,b)_v for nonzero integers a,b; v = 'inf' or a prime."""
    if v == 'inf':
        return -1 if (a < 0 and b < 0) else 1
    p = v
    al, u = split_val(a, p)
    be, w = split_val(b, p)
    if p != 2:
        s = (-1) ** (al * be * ((p - 1) // 2) % 2)
        s *= legendre(u, p) ** (be % 2) if be % 2 else 1
        s *= legendre(w, p) ** (al % 2) if al % 2 else 1
        return s
    eps = lambda x: ((x - 1) // 2) % 2
    omg = lambda x: ((x * x - 1) // 8) % 2
    e = eps(u % 8) * eps(w % 8) + al * omg(w % 8) + be * omg(u % 8)
    return -1 if e % 2 else 1


def is_local_square(x, v):
    """x nonzero integer; square in Q_v?"""
    if v == 'inf':
        return x > 0
    k, u = split_val(x, v)
    if k % 2:
        return False
    if v == 2:
        return u % 8 == 1
    return legendre(u, v) == 1


RAD = [37, 157, 173, 197, 233]
D = len(RAD)


def classrep(bits):
    x = 1
    for i in range(D):
        if bits >> i & 1:
            x *= RAD[i]
    return x


# ---------------------------------------------------------------- Part A
def partA():
    print("Part A: family arithmetic")
    for p in RAD:
        check(isprime(p) and p % 4 == 1, f"{p} prime 1 mod 4")
    for p, q in combinations(RAD, 2):
        check(legendre(p, q) == 1 and legendre(q, p) == 1, f"{p},{q} mutual residues")
    # decomposition groups: image of radicand classes in Q_v^x / squares must have rank <= 1
    places = ['inf', 2] + RAD + [3, 5, 7, 11, 13, 17, 89, 773, 3889]
    for v in places:
        # rank over F2 of the map bits -> local square class, i.e. the dimension of the
        # image of A^vee -> Hom(Q_v^x, +-1)
        kernel = [b for b in range(1 << D) if is_local_square(classrep(b), v)]
        dim_ker = len(kernel).bit_length() - 1
        check(len(kernel) == 1 << dim_ker, f"kernel at {v} is a subgroup")
        check(D - dim_ker <= 1, f"local image at {v} has dim <= 1 (got {D - dim_ker})")
    print("  local images have dimension <= 1 at inf, 2, radicands and samples")
    # Hilbert symbols on the whole span, including -1 ; only places 2, inf, radicands matter
    bad = 0
    for x in range(1 << D):
        X = classrep(x)
        for v in ['inf', 2] + RAD:
            if hilbert(X, -1, v) != 1:
                bad += 1
            for y in range(1 << D):
                Y = classrep(y)
                if hilbert(X, Y, v) != 1:
                    bad += 1
    check(bad == 0, "all (x,y)_v and (x,-1)_v trivial on the radicand span")
    print("  (x,y)_v = (x,-1)_v = 1 for all 32x32 classes and all places: Q8 obstruction",
          "(a,-1)+(a,b)+(b,-1) vanishes for every pair; every twist is trivial on -1 everywhere")
    # sanity: hilbert symbol implementation against known values
    check(hilbert(-1, -1, 2) == -1 and hilbert(-1, -1, 'inf') == -1, "(-1,-1)")
    check(hilbert(2, 5, 5) == -1 and hilbert(3, 3, 3) == -1, "symbol sanity")
    # product formula on random pairs
    for a, b in [(6, -35), (10, 21), (-3, 7), (37, 23), (2, -1), (5, 29)]:
        pl = ['inf'] + [p for p in range(2, 200) if isprime(p) and (a * b * 2) % p == 0]
        pr = 1
        for v in pl:
            pr *= hilbert(a, b, v)
        check(pr == 1, f"product formula {a},{b}")


# ---------------------------------------------------------------- Part B
def rref_subspaces(d):
    """Yield every subspace of F_2^d exactly once, as a tuple of basis row bitmasks."""
    for k in range(d + 1):
        for piv in combinations(range(d), k):
            free = []
            for i, pc in enumerate(piv):
                for c in range(pc + 1, d):
                    if c not in piv:
                        free.append((i, c))
            for vals in product((0, 1), repeat=len(free)):
                rows = [1 << pc for pc in piv]
                for (i, c), b in zip(free, vals):
                    if b:
                        rows[i] |= 1 << c
                yield tuple(rows)


def rank2(vecs):
    basis = []
    for v in vecs:
        for b in basis:
            v = min(v, v ^ b)
        if v:
            basis.append(v)
    return len(basis)


def wedge_dim(rows, d):
    pairs = {pr: i for i, pr in enumerate(combinations(range(d), 2))}
    vecs = []
    for u, w in combinations(rows, 2):
        x = 0
        for (i, j), idx in pairs.items():
            if ((u >> i & 1) & (w >> j & 1)) ^ ((u >> j & 1) & (w >> i & 1)):
                x |= 1 << idx
        vecs.append(x)
    return rank2(vecs)


def mult_from_r(d, r):
    return 2 ** (comb(d, 2) - comb(d - r, 2))


def bound(d, a, t):
    s = d - 1 - t
    if t > a:
        return None
    return min(d, 2 * s, s + a - t)


def partB():
    print("Part B: the rank-16 table regenerated")
    d = 5
    subs = list(rref_subspaces(d))
    check(len(subs) == 374, "374 subspaces of F_2^5")
    # multiplicity by codimension, by brute force
    by_codim = {}
    for rows in subs:
        r = d - len(rows)
        m = 2 ** (comb(d, 2) - wedge_dim(rows, d))
        by_codim.setdefault(r, set()).add(m)
    for r in range(d + 1):
        check(by_codim[r] == {mult_from_r(d, r)}, f"codim {r} multiplicity uniform")
    print("  multiplicity by r = dim X:", {r: sorted(by_codim[r]) for r in by_codim})
    stated = {0: [1024, None, None, None, None],
              1: [1024, 512, None, None, None],
              2: [1024, 1024, 128, None, None],
              3: [1024, 1024, 512, 16, None],
              4: [1024, 1024, 1024, 128, 1]}
    print("  depth | cusp  len2  len4  len8  len16   (max; full list = initial segment)")
    for a in range(5):
        row = []
        for t in range(5):
            b = bound(d, a, t)
            if b is None:
                row.append(None)
                continue
            # independent route: all subspaces X of dim <= b, i.e. R of codim <= b
            lst = sorted({2 ** (comb(d, 2) - wedge_dim(rows, d))
                          for rows in subs if d - len(rows) <= b})
            check(lst == sorted({mult_from_r(d, r) for r in range(b + 1)}), "list via subspaces")
            check(lst == [m for m in [1, 16, 128, 512, 1024] if m <= lst[-1]], "initial segment")
            row.append(lst[-1])
        check(row == stated[a], f"table row a={a}")
        print("   ", a, " | ", "  ".join(f"{x if x else '-':>5}" for x in row))
    # the headline: d=5, t=2, a=3
    b = bound(5, 3, 2)
    lst = sorted({mult_from_r(5, r) for r in range(b + 1)})
    check(b == 3 and lst == [1, 16, 128, 512], "d=5, length 4, depth 3 -> {1,16,128,512}")
    print("  d=5, length 4, depth 3: r <= ", b, " list", lst)


# ---------------------------------------------------------------- Part C
def trunc_depth_cyclic(x, order, cap):
    """Depth of the element x of Z/order (dual of F_p^x) : max i<=cap with x in 2^i Z/order."""
    best = 0
    for i in range(cap + 1):
        g = gcd(2 ** i, order)
        if x % g == 0:
            best = i
    return best


def partC():
    print("Part C: depth witnesses")
    for p in [17, 97, 3889]:
        for a in range(5):
            # psi^{-1} = lambda^{2^a}, lambda faithful mod p; the 1+pZ_p part is pro-p, so
            # 2-power roots are tested on F_p^x alone (exponent 1 in Z/(p-1))
            dep = trunc_depth_cyclic(2 ** a, p - 1, 4)
            check(dep == a, f"depth of lambda^(2^a) mod {p} is a={a} (got {dep})")
    print("  faithful lambda mod 17, 97, 3889: psi^{-1}=lambda^(2^a) has truncated depth exactly a")
    # least prime that works: need v2(p-1) >= 4
    least = next(p for p in range(3, 100) if isprime(p) and all(
        trunc_depth_cyclic(2 ** a, p - 1, 4) == a for a in range(5)))
    check(least == 17, "17 is the least witness prime")
    print("  least prime realizing all five rows: 17 (any p = 1 mod 16 works)")
    # earlier examples: xi faithful mod p, psi^{-1} = xi^4
    for p in [89, 3889]:
        a = trunc_depth_cyclic(4, p - 1, 4)
        check(a == 2, f"FIXED-CENTRE example mod {p} has depth 2")
        b = bound(5, a, 2)
        check(sorted({mult_from_r(5, r) for r in range(b + 1)}) == [1, 16, 128],
              "consistent with {1,16,128}")
    print("  the 89 and 3889 examples of FIXED-CENTRE have depth 2 -> length-4 list {1,16,128}")
    # truncated depth invariant under multiplication by n-th powers (n=16) in cyclic models
    for M in [16, 48, 96, 3888, 64, 128]:
        for x in range(M):
            dx = trunc_depth_cyclic(x, M, 4)
            for y in range(M):
                if trunc_depth_cyclic((x + 16 * y) % M, M, 4) != dx:
                    check(False, f"depth invariance M={M}")
                    return
    print("  truncated depth unchanged by n-th power factors (n=16) in Z/M, M in 16..3888")


# ---------------------------------------------------------------- Part D
class Biquad:
    """Q(sqrt a, sqrt b): coordinates on 1, sa, sb, sa*sb."""

    def __init__(self, a, b):
        self.a, self.b = a, b

    def mul(self, x, y):
        c = [Fr(0)] * 4
        for p in range(4):
            if x[p] == 0:
                continue
            for q in range(4):
                if y[q] == 0:
                    continue
                i, j, k, l = p & 1, p >> 1, q & 1, q >> 1
                f = (self.a if i & k else 1) * (self.b if j & l else 1)
                c[(i ^ k) | ((j ^ l) << 1)] += x[p] * y[q] * f
        return tuple(c)

    @staticmethod
    def act(g, x):
        ea, eb = g
        return (x[0], x[1] * ea, x[2] * eb, x[3] * ea * eb)

    def norm(self, x):
        y = (Fr(1), Fr(0), Fr(0), Fr(0))
        for g in [(-1, 1), (1, -1), (-1, -1)]:
            y = self.mul(y, self.act(g, x))
        return y, self.mul(x, y)[0]

    def inv(self, x):
        y, n = self.norm(x)
        return tuple(c / n for c in y)


def rsqrt(q):
    q = Fr(q)
    if q < 0:
        return None
    rn, rd = isqrt(q.numerator), isqrt(q.denominator)
    return Fr(rn, rd) if rn * rn == q.numerator and rd * rd == q.denominator else None


def sqrt_quad(p, q, c):
    p, q = Fr(p), Fr(q)
    if q == 0:
        r = rsqrt(p)
        if r is not None:
            return (r, Fr(0))
        s = rsqrt(p / c)
        return (Fr(0), s) if s is not None else None
    n = rsqrt(p * p - c * q * q)
    if n is None:
        return None
    for t in (n, -n):
        r = rsqrt((p + t) / 2)
        if r:
            return (r, q / (2 * r))
    return None


def sqrt_in_M(F, x):
    """Square root of x in F, assuming x lies in Q or a quadratic subfield."""
    rad = {1: F.a, 2: F.b, 3: F.a * F.b}
    for idx in (1, 2, 3):
        if all(x[o] == 0 for o in (1, 2, 3) if o != idx):
            s = sqrt_quad(x[0], x[idx], rad[idx])
            if s:
                y = [Fr(0)] * 4
                y[0], y[idx] = s
                return tuple(y)
            for e_idx in (1, 2, 3):
                if e_idx == idx:
                    continue
                s = sqrt_quad(x[0] * rad[e_idx], x[idx] * rad[e_idx], rad[idx])
                if s:
                    z = [Fr(0)] * 4
                    z[0], z[idx] = s
                    se = [Fr(0)] * 4
                    se[e_idx] = Fr(1, rad[e_idx])
                    return F.mul(tuple(z), tuple(se))
            return None
    return None


def witt_theta(a, b, v1, v2):
    v3 = (v1[1] * v2[2] - v1[2] * v2[1], v1[2] * v2[0] - v1[0] * v2[2], v1[0] * v2[1] - v1[1] * v2[0])
    assert sum(t * t for t in v1) == a and sum(t * t for t in v2) == b
    assert sum(s * t for s, t in zip(v1, v2)) == 0 and sum(t * t for t in v3) == a * b
    return (Fr(1), Fr(v1[0], a), Fr(v2[1], b), Fr(v3[2], a * b)), v3


def is_Q8_kummer(F, theta):
    """M(sqrt theta)/Q Galois with group Q8: theta^g/theta squares and beta g(beta) = -1."""
    out = []
    for g in [(-1, 1), (1, -1), (-1, -1)]:
        tg = F.act(g, theta)
        gam = sqrt_in_M(F, F.mul(theta, tg))
        if gam is None:
            return False, None
        beta = F.mul(gam, F.inv(theta))
        if F.mul(beta, beta) != F.mul(tg, F.inv(theta)):
            return False, None
        out.append(F.mul(beta, F.act(g, beta)))
    return all(o == (Fr(-1), 0, 0, 0) for o in out), out


def q8_group():
    # elements as (sign, unit) with unit in {1,i,j,k}; use 2x2 complex matrices over Z[i]
    I = ((1, 0), (0, 1))
    def mm(x, y):
        return tuple(tuple(sum(x[r][k] * y[k][c] for k in range(2)) for c in range(2)) for r in range(2))
    i = ((1j, 0), (0, -1j))
    j = ((0, 1), (-1, 0))
    G = {I}
    frontier = [I]
    while frontier:
        new = []
        for x in frontier:
            for s in (i, j):
                y = mm(x, s)
                if y not in G:
                    G.add(y)
                    new.append(y)
        frontier = new
    return sorted(G, key=str), mm, i, j


def partD():
    print("Part D: explicit quaternion field over Q(sqrt37, sqrt157)")
    F = Biquad(37, 157)
    theta, v3 = witt_theta(37, 157, (1, 6, 0), (12, -2, 3))
    ok, _ = is_Q8_kummer(F, theta)
    check(ok, "Witt theta gives Q8")
    theta1 = tuple(int(5809 * c) for c in theta)   # = 5809 + 157 s37 - 74 s157 - 74 s(37*157)
    check(theta1 == (5809, 157, -74, -74), "theta' coordinates")
    ok1, _ = is_Q8_kummer(F, theta1)
    check(ok1, "rational rescaling 5809*theta also Q8")
    _, n = F.norm(theta1)
    check(n == 2 ** 4 * 3 ** 8 * 37 ** 2 * 157 ** 2, "N(theta') factorization")
    print("  v1=(1,6,0), v2=(12,-2,3), v3=v1xv2=", v3)
    print("  theta' = 5809 + 157*sqrt37 - 74*sqrt157 - 74*sqrt5809 ; each beta_g g(beta_g) = -1 -> Gal = Q8")
    print("  N_{M/Q}(theta') = 2^4 3^8 37^2 157^2")
    # octic polynomial prod_g (X^2 - theta'^g): coefficients
    polys = [[Fr(1)]]
    def pmul(P, Q):
        R = [Fr(0)] * (len(P) + len(Q) - 1)
        for i, x in enumerate(P):
            for j, y in enumerate(Q):
                R[i + j] += x * y
        return R
    # multiply in M[X]: do it with M-coefficients then check rational
    coeffs = [(Fr(1), Fr(0), Fr(0), Fr(0))]
    for g in [(1, 1), (-1, 1), (1, -1), (-1, -1)]:
        tg = F.act(g, theta1)
        lin = [tuple(-c for c in tg), (Fr(0),) * 4, (Fr(1), Fr(0), Fr(0), Fr(0))]  # X^2 - tg (in X^2 var)
        new = [(Fr(0),) * 4] * (len(coeffs) + 2)
        new = [list(x) for x in new]
        for i, x in enumerate(coeffs):
            for j, y in enumerate(lin):
                pr = F.mul(x, y)
                for t in range(4):
                    new[i + j][t] += pr[t]
        coeffs = [tuple(x) for x in new]
    check(all(c[1] == c[2] == c[3] == 0 for c in coeffs), "octic is rational")
    octic = [int(c[0]) for c in coeffs]
    print("  octic (ascending, in X):", octic)
    # Q8 representation: det 1, character, twists
    G, mm, i, j = q8_group()
    check(len(G) == 8, "Q8 order 8")
    det = lambda x: x[0][0] * x[1][1] - x[0][1] * x[1][0]
    check(all(det(g) == 1 for g in G), "W has determinant 1")
    tr = {g: g[0][0] + g[1][1] for g in G}
    # linear characters: via images of i,j in {+-1}
    def word_char(ei, ej):
        ch = {}
        I = ((1, 0), (0, 1))
        ch[I] = 1
        frontier = [I]
        while frontier:
            new = []
            for x in frontier:
                for s, e in ((i, ei), (j, ej)):
                    y = mm(x, s)
                    if y not in ch:
                        ch[y] = ch[x] * e
                        new.append(y)
            frontier = new
        return ch
    lin = [word_char(ei, ej) for ei in (1, -1) for ej in (1, -1)]
    for ch in lin:
        check(all(ch[g] * tr[g] == tr[g] for g in G), "every linear char is a self-twist of W")
    check(sum(abs(tr[g]) ** 2 for g in G) == 8, "W irreducible")
    # u = 2: tensor square of Q8 reps; self-twists exactly the 16 linear chars, irreducible
    G2 = [(g, h) for g in G for h in G]
    tr2 = {(g, h): tr[g] * tr[h] for g, h in G2}
    check(sum(abs(tr2[x]) ** 2 for x in G2) == 64, "W(x)W irreducible on Q8^2")
    cnt = sum(1 for c1 in lin for c2 in lin if all(c1[g] * c2[h] * tr2[(g, h)] == tr2[(g, h)] for g, h in G2))
    check(cnt == 16, "16 self-twists for u=2")
    print("  W: det 1, irreducible, self-twists = all 4 linear chars; u=2: irreducible, 16 twists")
    return F, theta1


# ---------------------------------------------------------------- Part E
def partE(F, theta1):
    print("Part E: explicit rank-three seed at depth 3 (psi^{-1} = (./17))")
    c = 173
    # class number one of Q(sqrt173): Minkowski bound sqrt(173)/2 < 7, primes 2,3,5 inert
    check(173 % 8 == 5, "2 inert in Q(sqrt173)")
    check(legendre(173, 3) == -1 and legendre(173, 5) == -1, "3,5 inert -> h=1")
    # fundamental unit: least y>0 with x^2-173y^2 = +-4
    sol = None
    for y in range(1, 10):
        for s in (-4, 4):
            x2 = 173 * y * y + s
            if x2 > 0 and isqrt(x2) ** 2 == x2:
                sol = (isqrt(x2), y, s)
                break
        if sol:
            break
    check(sol == (13, 1, -4), "fundamental unit (13+sqrt173)/2 of norm -1")
    # 173 not in <37,157> mod squares, so N and E are disjoint
    for b in range(4):
        x = (37 if b & 1 else 1) * (157 if b & 2 else 1)
        check(isqrt(173 * x) ** 2 != 173 * x, "E disjoint from M")
    # fresh prime ell
    bad = {2, 3, 17, 37, 157, 173, 197, 233}
    def theta_mod(p, sa, sb):
        t = theta1
        return (t[0] + t[1] * sa + t[2] * sb + t[3] * sa * sb) % p
    fresh = []
    for l in range(5, 20000):
        if not isprime(l) or l in bad:
            continue
        if all(legendre(r, l) == 1 for r in RAD):
            t = theta_mod(l, sqrtmod(37, l), sqrtmod(157, l))
            if t and legendre(t, l) == 1:
                fresh.append(l)
    check(fresh[0] == 773, "least fresh prime 773")
    # F_289 = F_17(sqrt 3) since 173 = 3 mod 17 and 3 is a nonresidue mod 17
    P = 17
    check(173 % P == 3 and legendre(3, P) == -1, "17 inert in E")
    def f289mul(x, y):
        return ((x[0] * y[0] + 3 * x[1] * y[1]) % P, (x[0] * y[1] + x[1] * y[0]) % P)
    def f289pow(x, e):
        r = (1, 0)
        for _ in range(e):
            r = f289mul(r, x)
        return r
    gen = None
    for a0 in range(P):
        for a1 in range(1, P):
            g = (a0, a1)
            x, order = g, 1
            while x != (1, 0):
                x = f289mul(x, g)
                order += 1
            if order == 288:
                gen = g
                break
        if gen:
            break
    dlog289 = {}
    x = (1, 0)
    for e in range(288):
        dlog289[x] = e
        x = f289mul(x, gen)
    dlog17 = {pow(3, e, P): e for e in range(16)}           # base 3, a primitive root mod 17
    lam0 = lambda u: Fr(dlog17[u % P], 16)                    # lambda_0(3) = 1/16 (exponent in Q/Z)
    j0 = dlog17[f289pow(gen, 18)[0]]
    check(f289pow(gen, 18)[1] == 0, "gen^18 in F_17")
    def eta_setup(L):
        qs = [q for q in range(2, L) if (L - 1) % q == 0 and isprime(q)]
        h = next(g for g in range(2, L) if all(pow(g, (L - 1) // q, L) != 1 for q in qs))
        dlogL = {}
        x = 1
        for e in range(L - 1):
            dlogL[x] = e
            x = x * h % L
        r173 = sqrtmod(173, L)                                    # fixes the place frak-l : sqrt173 -> r173
        inv2 = pow(2, -1, L)
        def red_l(xx, yy, sign):  # (xx + yy sqrt173)/2 mod l or mod lbar
            return (xx + sign * yy * r173) * inv2 % L
        def red_17(xx, yy):        # (xx + yy sqrt173)/2 in F_289 = F_17(sqrt3), sqrt173 -> sqrt3
            i2 = pow(2, -1, P)
            return (xx * i2 % P, yy * i2 % P)
        # eta = (chi17 exponent k/288 on gen, chi1 exponent m/(L-1) on h, chi2 = chi1^{-1}, signs e1,e2)
        def eta_S(k, m, e1, e2, xx, yy):
            """sum over S of eta_v((xx + yy sqrt173)/2), as exponent in Q/Z."""
            tot = Fr(k * dlog289[red_17(xx, yy)], 288)
            tot += Fr(m * dlogL[red_l(xx, yy, 1)], L - 1)
            tot -= Fr(m * dlogL[red_l(xx, yy, -1)], L - 1)
            v1 = xx + yy * 173 ** 0.5
            v2 = xx - yy * 173 ** 0.5
            if v1 < 0:
                tot += Fr(e1, 2)
            if v2 < 0:
                tot += Fr(e2, 2)
            return tot % 1
        found = None
        for m in range(1, L - 1):
            if (2 * m) % (L - 1) == 0:
                continue                       # chi1 must have order >= 3 (distinct labels)
            for k in range(j0 % 16, 288, 16):  # chi17 restricts to lambda_0 on F_17^x
                for e1, e2 in ((1, 0), (0, 1)):
                    if eta_S(k, m, e1, e2, -2, 0) == 0 and eta_S(k, m, e1, e2, 13, 1) == 0:
                        found = (k, m, e1, e2)
                        break
                if found:
                    break
            if found:
                break
        return found, h, dlogL, r173, inv2, red_l, red_17, eta_S
    # The unit eps0 = (13+sqrt173)/2 has eps0^18 = N(eps0) = -1 in F_289, so chi17(eps0) has 2-part of
    # order exactly 4 for every chi17 extending the faithful lambda_0.  At frak-l, frak-lbar the unit
    # contributes chi_l(-eps_l^2), whose 2-part has order < 2^{v2(l-1)}; for l = 5 mod 8 this is <= 2,
    # so no finite-order eta of conductor 17*l*lbar*inf exists.  (A unitary eta always exists.)
    e17 = None
    for l in fresh:
        found, h, dlogL, r173, inv2, red_l, red_17, eta_S = eta_setup(l)
        if l % 8 == 5:
            check(found is None, f"2-adic obstruction to finite-order eta at l={l}")
            if e17 is None:
                e17 = l
        if found:
            L = l
            break
    print(f"  fresh primes 773 (=5 mod 8): finite-order eta of conductor 17*l*lbar*inf obstructed (2-adic);",
          f"first fresh prime admitting one: {L} (= {L % 16} mod 16)")
    check(found is not None, "finite-order eta exists")
    k, m, e1, e2 = found
    order1 = (L - 1) // gcd(m, L - 1)
    print(f"  ell = {L}; chi17: gen{gen}->exp {k}/288 (restricts to lambda_0 on F_17^x);",
          f"chi_l: {h}->exp {m}/{L-1} (order {order1}), chi_lbar = chi_l^-1; signs (e1,e2)=({e1},{e2})")
    check(eta_S(k, m, e1, e2, -2, 0) == 0 and eta_S(k, m, e1, e2, 13, 1) == 0, "eta trivial on units")
    for u in range(1, 17):
        check(Fr(k * dlog289[(u, 0)], 288) % 1 == lam0(u), "eta_17 | Z_17^x = lambda_0")
    # generator of a split prime
    def gen_of(p):
        for yy in range(0, 200000):
            for s in (4, -4):
                x2 = 173 * yy * yy + s * p
                if x2 >= 0:
                    xx = isqrt(x2)
                    if xx * xx == x2 and (xx - yy) % 2 == 0:
                        return xx, yy
        return None
    def lam(p):   # lambda(p) = lambda_p(p) = lambda_17(p)^{-1}
        return (-lam0(p)) % 1
    for p in range(3, 2000):
        if isprime(p) and p != P:
            check((-1 if (8 * lam(p)) % 1 == Fr(1, 2) else 1) == legendre(p, P), "lambda^8 = (./17)")
    def eta_prime(xx, yy):   # eta(frak p) for frak p = (pi), pi = (xx+yy sqrt173)/2
        return (-eta_S(k, m, e1, e2, xx, yy)) % 1
    def frob_W(p):          # trace of W at Frob_p for p split completely in M; None if not split in M
        if legendre(37, p) != 1 or legendre(157, p) != 1:
            return 0
        t = theta_mod(p, sqrtmod(37, p), sqrtmod(157, p))
        assert t
        return 2 if legendre(t, p) == 1 else -2
    import cmath
    def cx(e):
        return cmath.exp(2j * cmath.pi * float(e))
    nsplit = ninert = 0
    tr_data = {}
    badp = bad | {L}
    for p in range(5, 4000):
        if not isprime(p) or p in badp:
            continue
        lp = lam(p)
        if legendre(173, p) == -1:
            # inert: eta(pO_E) = prod_S eta_v(p)^{-1}; det rho(Frob_p) = eta(pO)^2 * det W = lambda(p)^2
            ep = (-eta_S(k, m, e1, e2, 2 * p, 0)) % 1
            check(ep == lp, f"eta(pO_E) = lambda(p) at inert {p}")
            ninert += 1
            tr_data[p] = 0
        else:
            xx, yy = gen_of(p)
            a1 = eta_prime(xx, yy)
            a2 = eta_prime(xx, -yy)
            check((a1 + a2) % 1 == lp, f"eta(P)eta(Pbar) = lambda(p) at split {p}")
            nsplit += 1
            # det rho(Frob_p) = (eta(P) eta(Pbar))^2 det W^2 = lambda(p)^2
            tr_data[p] = (frob_W(p), a1, a2)
    print(f"  eta|C_Q = lambda verified at {nsplit} split and {ninert} inert primes < 4000;",
          "hence det rho(Frob_p) = lambda(p)^2 = xi(p) there (det W = 1)")
    # trace of rho and twist witnesses
    def trace(p):
        d = tr_data[p]
        if d == 0:
            return 0
        w, a1, a2 = d
        return w * (cx(a1) + cx(a2))
    X = [b for b in range(1 << D) if not (b >> 3 & 1) and not (b >> 4 & 1)]   # span of 37,157,173
    def chi(b, p):
        return legendre(classrep(b), p)
    # inclusion: for chi in X, chi(p) trace = trace
    for b in X:
        for p in tr_data:
            check(abs(chi(b, p) * trace(p) - trace(p)) < 1e-9, f"X twist fixes trace at {p}")
    # exclusion: witnesses for the three nontrivial cosets
    wit = {}
    for coset in (1 << 3, 1 << 4, (1 << 3) | (1 << 4)):
        for p in sorted(tr_data):
            d = tr_data[p]
            if d == 0 or d[0] == 0:
                continue
            if chi(coset, p) == -1 and (d[1] - d[2]) % 1 != Fr(1, 2):
                wit[coset] = p
                break
    check(len(wit) == 3, "three coset witnesses")
    for coset, p in wit.items():
        w, a1, a2 = tr_data[p]
        print(f"  coset of {classrep(coset)}: p={p}, W(Frob)={'+1' if w > 0 else '-1'}, eta(P),eta(Pbar) = exp 2pi i*({a1}, {a2}),",
              f"|tr rho(Frob_p)| = {abs(trace(p)):.6f}")
    excl = 0
    for b in range(1 << D):
        if b in X:
            continue
        p = next(p for cs, p in wit.items() if bin(b & 0b11000) == bin(cs))
        check(chi(b, p) == -1 and abs(trace(p)) > 1e-6, "witness excludes chi")
        excl += 1
    check(excl == 24, "24 characters excluded")
    print("  all 8 characters in X fix the trace at every tested prime; all 24 others are excluded")
    print("  labels at ell distinct: chi_l != chi_l^{-1} (order", order1, ")")
    check(order1 >= 3, "distinct labels")


# ---------------------------------------------------------------- Part F
def partF():
    print("Part F: rank four is impossible at depth 3 (local computation at 17)")
    # characters of F_17^x = Z/16. psi^{-1} = lambda^8 = (./17) is exponent 8.
    roots4 = [x for x in range(16) if 4 * x % 16 == 8]   # xi with xi^4 = lambda^8 on units at 17
    check(roots4 == [2, 6, 10, 14], "xi_17 exponents")
    check(all(x % 2 == 0 for x in roots4), "every xi_17 is a square on units")
    check(all(x % 4 != 0 for x in roots4), "no xi_17 is a fourth power on units")
    print("  every length-4 seed has xi_17|units of exponent 2 mod 4: a square, never a fourth power")
    print("  r=3 needs a square (allowed); r=4 needs a fourth power (excluded)")
    # Q8 x Q8 seed has det 1 -> only at 16th-power characters (depth 4)
    check(trunc_depth_cyclic(8, 16, 4) == 3, "depth of (./17) is 3")


# ---------------------------------------------------------------- Part G
def partG():
    print("Part G: the two local hypotheses of the lemma are needed (outside the family)")
    def obstruction(a, b, v):
        return hilbert(a, b, v) * hilbert(a, -1, v) * hilbert(b, -1, v)
    def img_dim(gens, v):
        ker = [s for s in product((0, 1), repeat=len(gens)) if is_local_square(
            eval('*'.join(str(g) if e else '1' for g, e in zip(gens, s))), v)]
        return len(gens) - (len(ker).bit_length() - 1)
    # (a) Q(sqrt2, sqrt5) at 5: image dim 2, twists even, obstruction nonzero
    check(img_dim([2, 5], 5) == 2, "image dim 2 at 5")
    check(all(hilbert(x, -1, 5) == 1 for x in (2, 5, 10)), "twists trivial on -1 at 5")
    check(obstruction(2, 5, 5) == -1, "o_5 != 0 for Q(sqrt2,sqrt5)")
    # (b) Q(i, sqrt2) at inf: image dim 1, chi_{-1} odd, obstruction nonzero
    check(img_dim([-1, 2], 'inf') == 1, "image dim 1 at inf")
    check(hilbert(-1, -1, 'inf') == -1, "chi_{-4} odd at inf")
    check(obstruction(-1, 2, 'inf') == -1, "o_inf != 0 for Q(i,sqrt2)")
    print("  (a) proj. image V4 cut by Q(sqrt2,sqrt5): at 5 image dim 2, o_5 = -1 -> det_5 not a square")
    print("  (b) proj. image V4 cut by Q(i,sqrt2) (D4, det chi_-4): at inf o = -1 -> det_inf = sgn not a square")


# ---------------------------------------------------------------- Part H
def partH():
    print("Part H: general d")
    for d in range(2, 7):
        subs = list(rref_subspaces(d))
        for rows in subs:
            check(wedge_dim(rows, d) == comb(len(rows), 2), "dim wedge^2 R")
        for a in range(d):
            for t in range(d):
                b = bound(d, a, t)
                s = d - 1 - t
                if b is None:
                    check(t > a, "empty iff t>a")
                    continue
                check(b == min(d, s + a - t), "2s never binding: a <= d-1")
                check(b >= min(d, s), "at least the fixed-centre range")
                if a == d - 1:   # companion (3) at trivial central character
                    check(b == min(2 * s, d), "a=d-1 gives companion (3)")
                if a == t:       # fixed-centre theorem range
                    check(b == min(s, d), "a=t gives codim <= s")
        print(f"  d={d}: {len(subs)} subspaces; bound formula consistent with (3) and with codim<=s")
    # companion table (ABELIAN-NORM-MULTIPLICITY-SPECTRUM.md section 5) at trivial character, a = d-1
    comp = {3: (8, 8, 8), 4: (32, 64, 64), 5: (128, 1024, 1024), 6: (512, 16384, 32768),
            7: (2048, 262144, 2097152), 8: (8192, 4194304, 268435456)}
    for d, (k2, k4, cusp) in comp.items():
        a = d - 1
        got = (mult_from_r(d, bound(d, a, d - 2)), mult_from_r(d, bound(d, a, d - 3)), mult_from_r(d, bound(d, a, 0)))
        check(got == (k2, k4, cusp), f"companion table row d={d}")
    print("  a = d-1 reproduces the companion table (k=2, k=4, cusp maxima) for d = 3..8")
    for d in range(2, 9):
        rows = []
        for a in range(d):
            rows.append([None if bound(d, a, t) is None else mult_from_r(d, bound(d, a, t)) for t in range(d)])
        if d <= 6:
            print(f"  d={d} maxima (rows a=0..{d-1}, columns t=0..{d-1}):")
            for a, row in enumerate(rows):
                print("    ", a, [x if x else '-' for x in row])


def main():
    partA()
    partB()
    partC()
    F, theta1 = partD()
    partE(F, theta1)
    partF()
    partG()
    partH()
    if FAIL:
        print(f"{len(FAIL)} FAILURES")
        sys.exit(1)
    print("all checks passed")


if __name__ == "__main__":
    main()
