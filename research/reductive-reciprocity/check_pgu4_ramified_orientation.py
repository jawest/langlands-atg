#!/usr/bin/env python3
"""Exact checks for the PGU4 ramified-orientation note.

Standard library only.  Run with `python3 -I check_pgu4_ramified_orientation.py`.

Part 1  algebraic identities over Q(i): the toral and Siegel Pfaffian dictionaries,
        the exterior-square outer trace, the reflection T, the outer torus element.
Part 2  the dyadic collision of even-projective-unitary-multiplicity.md section 3,
        moved to antidiagonal toral form: orientation invariant, joint tests,
        an explicit Case I conjugator, SO(6)-conjugacy of the two companions,
        and the Case II test.
Part 3  exhaustive and sampled search over finite toral sections: the collision
        classification (Theorem C) and its explicit toral form (Corollary C.3).
Part 4  irreducible nonzero monodromy chi x S_4: the outer Lambda^2 character is
        not identically zero, so no collision.
"""
from fractions import Fraction as Fr
from itertools import permutations, product, combinations
import random
import sys

random.seed(20261230)


# ---------------------------------------------------------------- Q(i) arithmetic
class G:
    """Element re + im*i of Q(i), exact."""
    __slots__ = ("re", "im")

    def __init__(self, re=0, im=0):
        self.re, self.im = Fr(re), Fr(im)

    def __add__(s, o):
        o = o if isinstance(o, G) else G(o)
        return G(s.re + o.re, s.im + o.im)

    __radd__ = __add__

    def __neg__(s):
        return G(-s.re, -s.im)

    def __sub__(s, o):
        return s + (-(o if isinstance(o, G) else G(o)))

    def __rsub__(s, o):
        return G(o) - s

    def __mul__(s, o):
        o = o if isinstance(o, G) else G(o)
        return G(s.re * o.re - s.im * o.im, s.re * o.im + s.im * o.re)

    __rmul__ = __mul__

    def inv(s):
        n = s.re * s.re + s.im * s.im
        return G(s.re / n, -s.im / n)

    def __truediv__(s, o):
        o = o if isinstance(o, G) else G(o)
        return s * o.inv()

    def __eq__(s, o):
        o = o if isinstance(o, G) else G(o)
        return s.re == o.re and s.im == o.im

    def __hash__(s):
        return hash((s.re, s.im))

    def __repr__(s):
        return f"({s.re}+{s.im}i)"


I = G(0, 1)
ZERO, ONE = G(0), G(1)


def mat(rows):
    return [[x if isinstance(x, G) else G(x) for x in r] for r in rows]


def mul(A, B):
    n, k, m = len(A), len(B), len(B[0])
    return [[sum((A[i][t] * B[t][j] for t in range(k)), ZERO) for j in range(m)] for i in range(n)]


def tp(A):
    return [list(r) for r in zip(*A)]


def eye(n):
    return [[ONE if i == j else ZERO for j in range(n)] for i in range(n)]


def scal(c, A):
    return [[c * x for x in r] for r in A]


def add(A, B):
    return [[a + b for a, b in zip(r, s)] for r, s in zip(A, B)]


def sub(A, B):
    return [[a - b for a, b in zip(r, s)] for r, s in zip(A, B)]


def det(A):
    A = [row[:] for row in A]
    n, d = len(A), ONE
    for c in range(n):
        p = next((r for r in range(c, n) if not A[r][c] == ZERO), None)
        if p is None:
            return ZERO
        if p != c:
            A[c], A[p] = A[p], A[c]
            d = -d
        d = d * A[c][c]
        for r in range(c + 1, n):
            f = A[r][c] / A[c][c]
            A[r] = [x - f * y for x, y in zip(A[r], A[c])]
    return d


def inv(A):
    n = len(A)
    M = [A[i][:] + eye(n)[i] for i in range(n)]
    for c in range(n):
        p = next(r for r in range(c, n) if not M[r][c] == ZERO)
        M[c], M[p] = M[p], M[c]
        pv = M[c][c]
        M[c] = [x / pv for x in M[c]]
        for r in range(n):
            if r != c and not M[r][c] == ZERO:
                f = M[r][c]
                M[r] = [x - f * y for x, y in zip(M[r], M[c])]
    return [r[n:] for r in M]


def pf4(X):
    return X[0][1] * X[2][3] - X[0][2] * X[1][3] + X[0][3] * X[1][2]


def diag(v):
    n = len(v)
    return [[(v[i] if isinstance(v[i], G) else G(v[i])) if i == j else ZERO for j in range(n)] for i in range(n)]


def rnd():
    return G(Fr(random.randint(-9, 9), random.randint(1, 5)), Fr(random.randint(-9, 9), random.randint(1, 5)))


def rnd_nonzero():
    while True:
        x = rnd()
        if not x == ZERO:
            return x


# The skew pinned antidiagonal matrix with alternating signs: J14=1, J23=-1, J32=1, J41=-1.
J = mat([[0, 0, 0, 1], [0, 0, -1, 0], [0, 1, 0, 0], [-1, 0, 0, 0]])
Jinv = inv(J)


def theta(g):
    return mul(mul(J, tp(inv(g))), Jinv)


checks = 0


def ok(cond, msg):
    global checks
    if not cond:
        raise AssertionError(msg)
    checks += 1


ok(mul(J, J) == scal(G(-1), eye(4)) and tp(J) == scal(G(-1), J) and det(J) == ONE, "J pinned")

# ---------------------------------------------------------------- Part 1: identities
PAIRS = list(combinations(range(4), 2))


def perm_sign(p):
    s = 1
    for i in range(len(p)):
        for j in range(i + 1, len(p)):
            if p[i] > p[j]:
                s = -s
    return s


def wedge2(g):
    """Matrix of Lambda^2 g in the basis e_i ^ e_j, i<j."""
    W = [[ZERO] * 6 for _ in range(6)]
    for c, (a, b) in enumerate(PAIRS):
        for r, (i, j) in enumerate(PAIRS):
            W[r][c] = g[i][a] * g[j][b] - g[j][a] * g[i][b]
    return W


Cmat = [[ZERO] * 6 for _ in range(6)]
for c, P in enumerate(PAIRS):
    Q = tuple(x for x in range(4) if x not in P)
    Cmat[PAIRS.index(Q)][c] = G(perm_sign(list(P) + list(Q)))
T = mul(wedge2(J), Cmat)
ok(mul(T, T) == eye(6), "T^2 = 1")
detT = det(T)
ok(detT == G(-1), "det T = -1: T is already the determinant -1 normalization")
# T has a 5-dimensional +1 eigenspace and a 1-dimensional -1 eigenspace (trace 4).
ok(sum((T[k][k] for k in range(6)), ZERO) == G(4), "trace T = 4, eigenspaces 5 and 1")

for _ in range(60):
    # (1a) toral dictionary: Pf(AM - (AM)^t) = -(a1 b1 + a4 b4)(a2 b2 + a3 b3), M = BJ.
    b = [rnd_nonzero() for _ in range(4)]
    a = [rnd() for _ in range(4)]
    M = mul(diag(b), J)
    AM = mul(diag(a), M)
    ok(pf4(sub(AM, tp(AM))) == -(a[0] * b[0] + a[3] * b[3]) * (a[1] * b[1] + a[2] * b[2]), "toral Pfaffian formula")
    # theta on the diagonal torus reverses and inverts.
    ok(theta(diag(b)) == diag([b[3].inv(), b[2].inv(), b[1].inv(), b[0].inv()]), "theta on the torus")
    # (1b) Siegel dictionary: Pf(A_1 M - (A_1 M)^t) = -det B_1 for M = diag(B1, B2) J.
    B1 = [[rnd(), rnd()], [rnd(), rnd()]]
    B2 = [[rnd(), rnd()], [rnd(), rnd()]]
    Bfull = [B1[0] + [ZERO, ZERO], B1[1] + [ZERO, ZERO], [ZERO, ZERO] + B2[0], [ZERO, ZERO] + B2[1]]
    M = mul(Bfull, J)
    A1M = mul(diag([1, 1, 0, 0]), M)
    ok(pf4(sub(A1M, tp(A1M))) == -det(B1), "Siegel Pfaffian formula")
    # (1c) outer exterior-square trace: tr(Lambda^2(M) C) = -Pf(M - M^t) (m = 2).
    Mg = [[rnd() for _ in range(4)] for _ in range(4)]
    tr = sum((mul(wedge2(Mg), Cmat)[k][k] for k in range(6)), ZERO)
    ok(tr == -pf4(sub(Mg, tp(Mg))), "outer Lambda^2 trace is -Pf")

# (1d) Lambda^2 is multiplicative and T implements theta: T Lambda^2(g) T^{-1} = Lambda^2(theta g), det g = 1.
for _ in range(10):
    g = [[rnd() for _ in range(4)] for _ in range(4)]
    dg = det(g)
    if dg == ZERO:
        continue
    # rescale a row to make the determinant 1
    g[0] = [x / dg for x in g[0]]
    h = [[rnd() for _ in range(4)] for _ in range(4)]
    ok(wedge2(mul(g, h)) == mul(wedge2(g), wedge2(h)), "Lambda^2 multiplicative")
    ok(mul(mul(T, wedge2(g)), T) == wedge2(theta(g)), "T implements theta on Lambda^2")

# (1e) The outer torus element t_x = diag(x,x,1,1) of GU for the antidiagonal Hermitian form,
# and the general torus element diag(t1, t2, nu c(t2)^{-1}, nu c(t1)^{-1}).  E = Q(i), F = Q.
Phi = mat([[0, 0, 0, 1], [0, 0, 1, 0], [0, 1, 0, 0], [1, 0, 0, 0]])


def conj(z):
    return G(z.re, -z.im)


def star(g):
    return [[conj(g[j][i]) for j in range(4)] for i in range(4)]


for _ in range(20):
    x = G(Fr(random.randint(1, 30), random.randint(1, 7)))
    tx = diag([x, x, 1, 1])
    ok(mul(mul(star(tx), Phi), tx) == scal(x, Phi), "t_x is a similitude with multiplier x")
    t1, t2, nu = rnd_nonzero(), rnd_nonzero(), G(Fr(random.randint(1, 30), random.randint(1, 7)))
    tt = diag([t1, t2, nu * conj(t2).inv(), nu * conj(t1).inv()])
    ok(mul(mul(star(tt), Phi), tt) == scal(nu, Phi), "torus of GU(2,2)")

# (1f) Cocharacter bookkeeping.  c acts on X_*(T_GU) = Z^4 + Z by (a;b) -> (b-a4,b-a3,b-a2,b-a1;b).
def c_cochar(v):
    a1, a2, a3, a4, bb = v
    return (bb - a4, bb - a3, bb - a2, bb - a1, bb)


ok(c_cochar((1, 1, 0, 0, 1)) == (1, 1, 0, 0, 1), "t_x is an F-rational cocharacter")
for _ in range(50):
    v = tuple(random.randint(-5, 5) for _ in range(5))
    ok(c_cochar(c_cochar(v)) == v, "c is an involution on cocharacters")
# Its image in X_*(T_H) = Z^4/Z(1,1,1,1) is e1+e2, whose dual character t -> t1 t2 is theta-invariant on SL4-torus,
# and it sends the central element iI to -1, so twisting by the cocycle a flips lambda(t_x) at nonnorms.
for _ in range(20):
    t = [rnd_nonzero() for _ in range(3)]
    t.append((t[0] * t[1] * t[2]).inv())
    th = [t[3].inv(), t[2].inv(), t[1].inv(), t[0].inv()]
    ok(t[0] * t[1] == th[0] * th[1], "xi_12 is theta-invariant on the det-one torus")
ok(I * I == G(-1), "xi_12(iI) = -1")

print(f"Part 1: {checks} exact identity checks passed.")
part1 = checks

# ---------------------------------------------------------------- Part 2: the dyadic example
# Block form of even-projective-unitary-multiplicity.md section 3.
Ra = diag([-1, 1, -1, 1])
Rb = diag([1, -1, 1, -1])
Rd = diag([1, 1, -1, -1])
Mblk = mat([[0, I, 0, 0], [-I, 0, 0, 0], [0, 0, 0, 1], [0, 0, 1, 0]])
# Antidiagonal arrangement: new basis (f1,f2,f3,f4) = (e1,e3,e4,e2); an even permutation.
order = [0, 2, 3, 1]
Pchg = [[ONE if order[j] == i else ZERO for j in range(4)] for i in range(4)]  # columns = new basis
ok(det(Pchg) == ONE, "change of basis has determinant one")


def to_new(X):
    return mul(mul(inv(Pchg), X), Pchg)


Mnew = mul(mul(tp(Pchg), Mblk), Pchg)  # bilinear form in the new basis
Bnew = mul(Mnew, Jinv)
bvec = [Bnew[k][k] for k in range(4)]
ok(Bnew == diag(bvec), "B is diagonal in the antidiagonal arrangement")
ok(bvec == [I, G(-1), ONE, I], "b = (i, -1, 1, i)")
ok(det(Bnew) == ONE, "det B = 1")
ok(bvec[0] * bvec[1] == -I, "orientation invariant b1 b2 = -i")
Ra_n, Rb_n, Rd_n = to_new(Ra), to_new(Rb), to_new(Rd)
chars = [(Ra_n[k][k], Rb_n[k][k], Rd_n[k][k]) for k in range(4)]
ok(chars == [(G(-1), ONE, ONE), (G(-1), ONE, G(-1)), (ONE, G(-1), G(-1)), (ONE, G(-1), ONE)], "four characters")


class Sec:
    """Section of SL4 x| <c> on the group generated by a,b,d (inner) and s (outer)."""

    def __init__(self, Ra, Rb, Rd, B):
        self.Ra, self.Rb, self.Rd, self.B = Ra, Rb, Rd, B


def prod_el(x, y):
    gx, cx = x
    gy, cy = y
    return (mul(gx, theta(gy) if cx else gy), cx ^ cy)


def elements(S):
    E = (eye(4), 0)
    A_, B_, D_, s_ = (S.Ra, 0), (S.Rb, 0), (S.Rd, 0), (S.B, 1)
    out = []
    for u, v, w, e in product(range(2), range(2), range(2), range(2)):
        x = E
        for gen, n in ((A_, u), (B_, v), (D_, w), (s_, e)):
            for _ in range(n):
                x = prod_el(x, gen)
        out.append(((u, v, w, e), x))
    return out


phi = Sec(Ra_n, Rb_n, Rd_n, Bnew)
els = elements(phi)
ok(len({(tuple(map(tuple, x[0])), x[1]) for _, x in els}) == 16, "16 distinct elements")
s_el = (Bnew, 1)
ok(prod_el(s_el, s_el) == (Rd_n, 0), "s^2 = d")
s_inv = (theta(inv(Bnew)), 1)
ok(prod_el(s_el, s_inv) == (eye(4), 0), "inverse of the outer element")
ok(prod_el(prod_el(s_el, (Ra_n, 0)), s_inv)[0] == mul(mul(Bnew, theta(Ra_n)), inv(Bnew)), "conjugation formula")
ok(mul(mul(Bnew, theta(Ra_n)), inv(Bnew)) == Rb_n, "s a s^-1 = b")
ok(mul(mul(Bnew, theta(Rb_n)), inv(Bnew)) == Ra_n, "s b s^-1 = a")

# Joint tests: A = P12 (projector onto chi_1, chi_2 lines) is (1 - R(a))/2 restricted... it is diag(1,1,0,0).
P12 = scal(G(Fr(1, 2)), sub(eye(4), Ra_n))
ok(P12 == diag([1, 1, 0, 0]), "P12 = (1 - R(a))/2 is a legitimate joint test")
pf_s = pf4(sub(mul(P12, Mnew), tp(mul(P12, Mnew))))
ok(pf_s == I, "Pf(s; P12) = -b1 b2 = i")
Amult = add(eye(4), Ra_n)  # the test I + R(a) of the joint Pfaffian note
ok(pf4(sub(mul(Amult, Mnew), tp(mul(Amult, Mnew)))) == G(0, -4), "Pf(s; I+R(a)) = -4i as in the joint Pfaffian note")
Mtw = scal(I, Mnew)
ok(pf4(sub(mul(P12, Mtw), tp(mul(P12, Mtw)))) == -I, "orientation twist flips the joint test")

# Collision: every single outer Pfaffian vanishes.
for key, (g, cc) in els:
    if cc:
        Mx = mul(g, J)
        ok(pf4(sub(Mx, tp(Mx))) == ZERO, "single outer Pfaffian vanishes")


def twist(S, kap_a, kap_b, kap_d, s_factor):
    """Twist a section by a Z(SL4)-valued cocycle: scalars on a,b,d and on s."""
    return Sec(scal(G(kap_a), S.Ra), scal(G(kap_b), S.Rb), scal(G(kap_d), S.Rd), scal(s_factor, S.B))


def is_conj(g, S1, S2):
    """g S1 g^{-1} == S2 on generators."""
    gi = inv(g)
    if mul(mul(g, S1.Ra), gi) != S2.Ra or mul(mul(g, S1.Rb), gi) != S2.Rb or mul(mul(g, S1.Rd), gi) != S2.Rd:
        return False
    return mul(mul(g, S1.B), inv(theta(g))) == S2.B


# Case I: kappa(a) = kappa(b) = -1, kappa(d) = 1, kappa(s) = eps.  phi (x) a kappa is SL4-conjugate to phi.
w0 = [[ONE if i + j == 3 else ZERO for j in range(4)] for i in range(4)]  # reversal permutation (14)(23)
ok(det(w0) == ONE, "reversal is even")
for eps in (1, -1):
    tw = twist(phi, -1, -1, 1, I * G(eps))
    # d1 d4 = -i eps mu1(s^2), d2 d3 = -i eps / mu2(s^2), here mu1(s^2) = 1, mu2(s^2) = -1.
    Dm = diag([-I * G(eps), I * G(eps), ONE, ONE])
    g = mul(w0, Dm)
    ok(det(g) == ONE, "Case I conjugator has determinant one")
    ok(is_conj(g, phi, tw), f"phi (x) a kappa = g phi g^-1 for kappa(s) = {eps}")
    # Hence phi (x) a ~ phi (x) kappa (kappa has order two); and W(g) = Lambda^2 g (det 1) conjugates
    # W o phi to (W o phi) (x) delta elementwise.
    Wg = wedge2(g)
    ok(det(Wg) == ONE, "Lambda^2 g lies in SO(6)")
    Wgi = inv(Wg)
    for key, (h, cc) in els:
        Wx = mul(wedge2(h), T) if cc else wedge2(h)
        lhs = mul(mul(Wg, Wx), Wgi)
        ok(lhs == (scal(G(-1), Wx) if cc else Wx), "SO(6)-conjugacy of W o phi and its delta twist")
# The two orientations are not SL4-conjugate (centralizer criterion of the multiplicity note):
# any conjugator from phi to phi (x) a is diagonal with d1 d4 = d2 d3 = i, so has determinant -1.
tw_a = twist(phi, 1, 1, 1, I)
ok(is_conj(diag([I, I, ONE, ONE]), phi, tw_a), "phi (x) a is GL4-conjugate to phi by a determinant -1 diagonal")
ok(det(diag([I, I, ONE, ONE])) == G(-1), "determinant -1")

# Case II test: is phi (x) a conjugate to theta(phi) (x) kappa' for some quadratic kappa' of G_0?
# theta(phi) has inner part theta(R) and outer coordinate theta(B).  Search monomial conjugators.
thphi = Sec(theta(Ra_n), theta(Rb_n), theta(Rd_n), theta(Bnew))
caseII = []
for ka, ks in product((1, -1), (1, -1)):
    target = twist(thphi, ka, ka, 1, G(ks))
    found = False
    for p in permutations(range(4)):
        Pm = [[ONE if p[j] == i else ZERO for j in range(4)] for i in range(4)]
        # solve for a diagonal D with (P D) phi_a (P D)^{-1} = target on the inner part (automatic if characters match)
        if mul(mul(Pm, tw_a.Ra), inv(Pm)) != target.Ra or mul(mul(Pm, tw_a.Rb), inv(Pm)) != target.Rb \
                or mul(mul(Pm, tw_a.Rd), inv(Pm)) != target.Rd:
            continue
        for e in product(range(4), repeat=4):
            d = [[ONE, I, G(-1), -I][k] for k in e]
            g = mul(Pm, diag(d))
            if mul(mul(g, mul(tw_a.B, J)), tp(g)) == mul(target.B, J):
                found = True
                caseII.append((ka, ks, det(g)))
                break
        if found:
            break
caseII_sl = [c for c in caseII if c[2] == ONE]
print(f"Part 2: dyadic example checked ({checks - part1} checks); Case II monomial solutions: {caseII};"
      f" with determinant one: {caseII_sl}")
ok(len(caseII_sl) > 0, "Case II also holds for the dyadic example (with a determinant-one conjugator)")
part2 = checks

# ---------------------------------------------------------------- Part 3: toral search
# Finite model: K = (Z/m)^r, alpha an involutive automorphism, s^2 = k0 in K^alpha.
# Characters are vectors mu in (Z/m)^r with mu(k) = zeta_m^{mu.k}; mu o alpha = alpha^T mu.
# Roots of unity are stored as exponents mod N, N = lcm(2m, 4).


def lcm(a, b):
    from math import gcd
    return a * b // gcd(a, b)


def mat_mod_mul(A, B, m):
    r = len(A)
    return tuple(tuple(sum(A[i][t] * B[t][j] for t in range(r)) % m for j in range(r)) for i in range(r))


def involutions(m, r):
    out = []
    for entries in product(range(m), repeat=r * r):
        A = tuple(tuple(entries[i * r:(i + 1) * r]) for i in range(r))
        Id = tuple(tuple(1 if i == j else 0 for j in range(r)) for i in range(r))
        if mat_mod_mul(A, A, m) == Id:
            out.append(A)
    return out


def apply(A, v, m):
    return tuple(sum(A[i][j] * v[j] for j in range(len(v))) % m for i in range(len(v)))


def transpose_m(A):
    return tuple(zip(*A))


def dot(u, v, m):
    return sum(x * y for x, y in zip(u, v)) % m


def neg(v, m):
    return tuple((-x) % m for x in v)


def addv(u, v, m):
    return tuple((x + y) % m for x, y in zip(u, v))


Jsign = [0, 1, 0, 1]  # J_{i,3-i} = +1, -1, +1, -1 (0-indexed rows): exponent 0 or N/2


def conj_dets(L1, b1, L2, b2, N, m):
    """Set of determinant exponents of monomial g with g phi1 g^-1 = phi2 (toral antidiagonal sections)."""
    out = set()
    half = N // 2
    for p in permutations(range(4)):
        if any(L2[p[i]] != L1[i] for i in range(4)):
            continue
        if any(p[3 - i] != 3 - p[i] for i in range(4)):
            continue
        # entries M_{i,3-i} = b_i J_{i,3-i}
        r = [((b2[p[i]] + Jsign[p[i]] * half) - (b1[i] + Jsign[i] * half)) % N for i in range(4)]
        if r[0] != r[3] or r[1] != r[2]:
            continue
        sg = 0 if perm_sign(list(p)) == 1 else half
        out.add((r[0] + r[1] + sg) % N)
    return out


def section(mu1, mu2, A, k0, m, N, orient):
    At = transpose_m(A)
    mu3 = neg(apply(At, mu2, m), m)
    mu4 = neg(apply(At, mu1, m), m)
    L = [mu1, mu2, mu3, mu4]
    # SL4-valued restriction: det R = mu1 mu2 mu3 mu4 = 1, i.e. mu1 mu2 is s-invariant.
    if any(x % m for x in addv(addv(mu1, mu2, m), addv(mu3, mu4, m), m)):
        return None
    sc = N // m
    e1 = dot(mu1, k0, m) * sc  # exponent of mu1(k0)
    e2 = dot(mu2, k0, m) * sc
    # c^2 = mu1(k0) mu2(k0): c = zeta_N^{(e1+e2)/2} (+ N/2 for the other orientation)
    if (e1 + e2) % 2:
        return None
    c = ((e1 + e2) // 2 + orient * (N // 2)) % N
    b = [c, 0, (-e2) % N, (c - e1) % N]
    return L, b


def twist_sec(L, b, nu, es, m, N):
    return [addv(x, nu, m) for x in L], [(x + es) % N for x in b]


def theta_sec(L, b, m, N):
    return [neg(L[3 - i], m) for i in range(4)], [(-b[3 - i]) % N for i in range(4)]


def collision(L, b, K, m, N):
    sc = N // m
    half = N // 2
    for k in K:
        v = [dot(L[i], k, m) * sc for i in range(4)]
        z1 = ((v[3] + b[3]) - (v[0] + b[0])) % N == half
        z2 = ((v[2] + b[2]) - (v[1] + b[1])) % N == half
        if not (z1 or z2):
            return False
    return True


def two_orient_criterion(L, k0, m):
    # one orientation iff some self-paired character chi (mu_i = mu_{5-i}) has chi(s^2) = -1
    for i in range(4):
        if L[i] == L[3 - i] and (2 * dot(L[i], k0, m)) % m == 0 and dot(L[i], k0, m) != 0:
            return False
    return True


def toral_corollary(L, A, k0, m):
    At = transpose_m(A)
    chi1 = addv(L[0], apply(At, L[0], m), m)
    chi2 = addv(L[1], apply(At, L[1], m), m)
    if chi1 != chi2 or all(x == 0 for x in chi1) or any((2 * x) % m for x in chi1):
        return False
    e1, e2 = dot(L[0], k0, m), dot(L[1], k0, m)
    if (2 * e1) % m:
        return False  # mu1(s^2) must be +-1
    return (2 * (e1 + e2)) % (2 * m) == m  # mu1(s^2) mu2(s^2) = -1


def search(m, r, sample=None):
    N = lcm(2 * m, 4)
    K = list(product(range(m), repeat=r))
    invs = involutions(m, r)
    stats = dict(examples=0, two=0, coll=0, I_only=0, II_only=0, both=0, mismatch=0, undecided=0, regular=0)
    configs = []
    for A in invs:
        fixed = [k for k in K if apply(A, k, m) == k]
        for k0 in fixed:
            configs.append((A, k0))
    pairs = [(u, v) for u in K for v in K]
    jobs = [(A, k0, u, v, o) for (A, k0) in configs for (u, v) in pairs for o in (0, 1)]
    if sample and len(jobs) > sample:
        jobs = random.sample(jobs, sample)
    for (A, k0, mu1, mu2, o) in jobs:
        sec = section(mu1, mu2, A, k0, m, N, o)
        if sec is None:
            continue
        L, b = sec
        stats["examples"] += 1
        # two orientations: by the criterion and by monomial search (cross-check)
        La, ba = twist_sec(L, b, tuple([0] * r), N // 4, m, N)
        d_a = conj_dets(L, b, La, ba, N, m)
        crit = two_orient_criterion(L, k0, m)
        if not d_a:
            stats["undecided"] += 1
            continue
        two = 0 not in d_a
        if two != crit:
            stats["mismatch"] += 1
            continue
        if not two:
            continue
        stats["two"] += 1
        if len(set(L)) == 4:
            stats["regular"] += 1
        coll = collision(L, b, K, m, N)
        # quadratic characters of Gamma: nu with 2 nu = 0, alpha^T nu = nu, nu.k0 = 0; kappa(s) = +-1
        At = transpose_m(A)
        quads = [nu for nu in K if all((2 * x) % m == 0 for x in nu) and apply(At, nu, m) == nu
                 and dot(nu, k0, m) == 0]
        caseI = caseII = False
        thL, thb = theta_sec(L, b, m, N)
        for nu in quads:
            for es in (0, N // 2):
                Lk, bk = twist_sec(L, b, nu, es, m, N)
                if 0 in conj_dets(La, ba, Lk, bk, N, m):
                    caseI = True
                Lt, bt = twist_sec(thL, thb, nu, es, m, N)
                if 0 in conj_dets(La, ba, Lt, bt, N, m):
                    caseII = True
        if coll != (caseI or caseII):
            stats["mismatch"] += 1
        if coll != toral_corollary(L, A, k0, m):
            stats["mismatch"] += 1
        if coll:
            stats["coll"] += 1
            if caseI and caseII:
                stats["both"] += 1
            elif caseI:
                stats["I_only"] += 1
            elif caseII:
                stats["II_only"] += 1
    return stats


total = dict()
for (m, r, sample) in [(2, 1, None), (2, 2, None), (2, 3, None), (3, 1, None), (3, 2, None),
                       (4, 1, None), (4, 2, 60000), (6, 1, None), (8, 1, None), (6, 2, 40000)]:
    st = search(m, r, sample)
    print(f"  K=(Z/{m})^{r}: " + ", ".join(f"{k}={v}" for k, v in st.items()))
    ok(st["mismatch"] == 0, f"Theorem C / Corollary C.3 mismatch for m={m}, r={r}")
    ok(st["undecided"] == 0, f"undecided monomial search for m={m}, r={r}")
    for k, v in st.items():
        total[k] = total.get(k, 0) + v
print("Part 3 totals: " + ", ".join(f"{k}={v}" for k, v in total.items()))
ok(total["coll"] > 0 and total["II_only"] == 0, "toral collisions occur and none is Case II only")
ok(total["I_only"] + total["both"] == total["coll"], "every toral collision is Case I (Corollary C.3)")
part3 = checks

# ---------------------------------------------------------------- Part 4: chi x S_4
# phi(s) = (I, c), phi|SL2 = Sym^3 in the normalized basis (invariant form J), so M_{(s,h)} = J Sym^3(h)^{-t}.
for t in (G(2), G(3), G(Fr(1, 2)), G(Fr(5, 3))):
    h = diag([t * t * t, t, t.inv(), (t * t * t).inv()])
    Mx = mul(J, tp(inv(h)))
    val = pf4(sub(Mx, tp(Mx)))
    expect = -(t * t * t + (t * t * t).inv()) * (t + t.inv())
    ok(val == expect and not val == ZERO, "chi x S_4: outer Pfaffian -(t^3+t^-3)(t+t^-1) is nonzero")
print(f"Part 4: {checks - part3} monodromy checks passed.")
print(f"All {checks} checks passed.")
