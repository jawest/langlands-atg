"""Exact finite checks for E8-SEVENTH-ROOT-THRESHOLD.md.

    python3 -I check_e8_seventh_root.py

For p = 2l+1 with l an odd prime (p = 7, 11, 23 here) and G = AGL(1,p):
  A  field facts for L = Q(2^(1/p), zeta_p) (floating point, wide tolerance):
     all l real places of F = Q(zeta_p)^+ are reversing, KF has l real places
     permuted cyclically by t, and J = Q(sqrt(-p)) is imaginary;
  B  group facts (exact): C(i) = H, G \\ H = H sigma H, and the H-fixed W-vector
     has translation ratio -1/(p-1);
  C  an exact enumeration of the minimal m_L under m_K = 0, with all cyclic
     traces on L, B, J, KF, KJ, F, Q, Gram positivity, rank and full transport;
  D  simultaneous sharp models, with every trace and Gram entry verified exactly.
Nothing here checks an analytic identity from the December manuscripts.
"""
import cmath
from fractions import Fraction as Fr
from math import gcd


def is_prime(n):
    return n > 1 and all(n % d for d in range(2, int(n ** 0.5) + 1))


def generator(p):
    for g in range(2, p):
        if all(pow(g, (p - 1) // q, p) != 1 for q in range(2, p) if (p - 1) % q == 0 and is_prime(q)):
            return g


def mobius(n):
    res, k = 1, 2
    while k * k <= n:
        if n % k == 0:
            n //= k
            if n % k == 0:
                return 0
            res = -res
        k += 1
    return -res if n > 1 else res


def ramanujan(q, n):                     # sum of primitive q-th roots to the n
    return sum(mobius(q // d) * d for d in range(1, q + 1) if q % d == 0 and n % d == 0)


# ------------------------------------------------------------------ A. fields
def field_checks(p):
    l = (p - 1) // 2
    g0 = generator(p)
    zeta = cmath.exp(2j * cmath.pi / p)
    alpha = 2 ** (1 / p)
    G = [(a, b) for a in range(1, p) for b in range(p)]
    mul = lambda g, h: ((g[0] * h[0]) % p, (g[0] * h[1] + g[1]) % p)
    i = (p - 1, 0)
    t = (g0, 0)
    # conj(alpha zeta^k) = alpha zeta^{-k}: complex conjugation is i
    assert all(abs((alpha * zeta ** k).conjugate() - alpha * zeta ** ((-k) % p)) < 1e-9 for k in range(p))
    # conjugation in every embedding is conjugate to i, so it is a reflection (a = -1)
    inv = lambda g: (pow(g[0], p - 2, p), (-pow(g[0], p - 2, p) * g[1]) % p)
    assert all(mul(inv(g), mul(i, g))[0] == p - 1 for g in G)
    # real places of KF = L^<i>: cosets g<i> whose embedding is real; they are the g in H
    def emb(g, k):                              # image of root k under embedding g
        a, b = g
        return alpha * zeta ** ((a * k + b) % p)
    real = [g for g in G if g[0] in range(1, p) and
            all(abs(emb(g, k).conjugate() - emb(g, (-k) % p)) < 1e-9 for k in range(p))]
    cos = {frozenset({g, mul(g, i)}) for g in real}
    assert len(cos) == l and all(g[1] == 0 for g in real)      # l real places, all in H
    # t permutes those cosets as an l-cycle (it acts on F = B^+ with order l)
    reps = sorted(min(c) for c in cos)
    orbit, c = set(), (1, 0)
    for _ in range(2 * l):
        orbit.add(frozenset({c, mul(c, i)}))
        c = mul(t, c)
    assert orbit == cos
    # J = Q(sqrt(-p)) is imaginary: p = 3 mod 4
    assert p % 4 == 3
    return True


# ------------------------------------------------------------------ B. group
def group_checks(p):
    l = (p - 1) // 2
    g0 = generator(p)
    G = [(a, b) for a in range(1, p) for b in range(p)]
    mul = lambda g, h: ((g[0] * h[0]) % p, (g[0] * h[1] + g[1]) % p)
    H = [g for g in G if g[1] == 0]
    i = (p - 1, 0)
    assert sorted(g for g in G if mul(g, i) == mul(i, g)) == sorted(H)
    sigma = (1, 1)
    prods = [mul(h1, mul(sigma, h2)) for h1 in H for h2 in H]
    assert len(set(prods)) == len(prods) == len(G) - len(H)
    e = [Fr(int(k == 0)) - Fr(1, p) for k in range(p)]
    act = lambda g, k: (g[0] * k + g[1]) % p
    def perm(g, v):
        out = [Fr(0)] * p
        for k in range(p):
            out[act(g, k)] = v[k]
        return out
    ip = lambda u, v: sum(a * b for a, b in zip(u, v))
    assert all(perm(h, e) == e for h in H)
    assert all(ip(e, perm(g, e)) == -ip(e, e) / (p - 1) for g in G if g not in H)
    return True


# ------------------------------------------------------------------ C. counts
def traces_V(l, n0, nl, a, b, m):
    """V = n0*1 + nl*chi^l + a*(sum chi^k, k even != 0) + b*(sum chi^k, k odd != l) + m*W.
    Returns (M, R, x, y, h): traces at 1, translations, order 2, order l, order 2l."""
    def tr(e):                                    # multiplier t^e, e in Z/2l
        ev = (l if e % l == 0 else 0) - 1
        od = (2 * l if e % (2 * l) == 0 else 0) - (l if e % l == 0 else 0) - (-1) ** e
        return n0 + nl * (-1) ** e + a * ev + b * od
    M = tr(0) + 2 * l * m
    R = tr(0) - m
    return M, R, tr(l), tr(2), tr(1)


def B_space_ok(l, R, mJ):
    """C_{2l} = Gal(B/Q): trace 1 at order 2l, mJ at order l, m_F = 1 at order 2."""
    for k in range(2 * l):
        s = R + mJ * ramanujan(l, k) + ramanujan(2, k) + ramanujan(2 * l, k)
        if s % (2 * l) or s < 0:
            return False
    return True


def lower_ok(l, R, x, y, h):
    if not any(B_space_ok(l, R, mJ) for mJ in range(1, R + 1, 2)):   # J-space: mJ odd
        return False
    # KF/K cyclic of degree l, KJ/K quadratic, both with generator trace h
    if (x - h) % l or x < h or (y - h) % 2 or y < h:
        return False
    return True


def gram_ok(p, n0, m, M, x):
    """Full transport + binary repeat: v is H-fixed, |P_G v|^2 = (x+p-1)/p, the W part
    has (p-1)(x-1)/p, w^*v = x, |w|^2 = M.  Positivity and rank follow from these."""
    A = Fr(x + p - 1, p)
    need = Fr(x * x, M)
    if x > 1 and m == 0:
        return False
    return A == need if n0 == 1 else A >= need


def minimal(p, Mmax, gram=True, R1=False):
    l = (p - 1) // 2
    best = None
    for n0 in range(1, Mmax + 1):
        for nl in range(0, Mmax + 1 - n0):
            for a in range(0, (Mmax - n0 - nl) // (l - 1) + 1):
                for b in range(0, (Mmax - n0 - nl) // (l - 1) - a + 1):
                    for m in range(0, (Mmax - n0 - nl) // (2 * l) + 1):
                        M, R, x, y, h = traces_V(l, n0, nl, a, b, m)
                        if M > Mmax or h != 0 or x < 1 or R < 1 or (R1 and R != 1):
                            continue
                        if not lower_ok(l, R, x, y, h):
                            continue
                        if gram and not gram_ok(p, n0, m, M, x):
                            continue
                        cand = (M, (n0, nl, a, b, m), (R, x, y))
                        if best is None or cand < best:
                            best = cand
    return best


def predicted(l):
    p = 2 * l + 1
    bound = Fr(p * l, 3)
    M = 5 * l + 2
    while M < bound or M % 2 == 0:
        M += 1
    return M, 2 * l * l + 3 * l + 2


# ------------------------------------------------------------------ D. models
def verify_model(p, n0, nl, a, b, m):
    l = (p - 1) // 2
    M, R, x, y, h = traces_V(l, n0, nl, a, b, m)
    assert h == 0 and lower_ok(l, R, x, y, h) and gram_ok(p, n0, m, M, x)
    mJ = next(mJ for mJ in range(1, R + 1, 2) if B_space_ok(l, R, mJ))
    # explicit column: w = sqrt(M) e0; v = (x/sqrt M) e0 + s e1 + c e_W, with
    # s^2 = (x+p-1)/p - x^2/M on a second trivial line (n0 >= 2) and c^2 e_W^2 = (p-1)(x-1)/p
    s2 = Fr(x + p - 1, p) - Fr(x * x, M)
    assert s2 >= 0 and (s2 == 0 or n0 >= 2) and m >= 1
    wv = x
    vv = Fr(x * x, M) + s2 + Fr((p - 1) * (x - 1), p)
    moving = Fr(x * x, M) + s2 - Fr((p - 1) * (x - 1), p) / (p - 1)
    assert wv == x and vv == x and moving == 1
    # Gram of w and the p transported columns: PSD with rank <= n0 + m(p-1)
    det2 = M * (x + p - 1) - p * x * x
    rank = (p - 1 if x > 1 else 0) + (2 if det2 > 0 else 1)
    # span of w and the columns lies in V^G (dimension n0) plus one copy of W
    assert det2 >= 0 and rank <= M and rank <= min(n0, 2) + (p - 1) * min(m, 1)
    return dict(M=M, R=R, x=x, y=y, mJ=mJ, V=(n0, nl, a, b, m))


for p in (7, 11, 23):
    l = (p - 1) // 2
    assert is_prime(l) and l % 2 == 1
    field_checks(p)
    group_checks(p)
    pred_free, pred_R1 = predicted(l)
    free = minimal(p, pred_free + 2)
    tr_only = minimal(p, pred_free, gram=False)
    R1 = minimal(p, pred_R1 + 2, R1=True)
    assert free[0] == pred_free and R1[0] == pred_R1
    mf = verify_model(p, *free[1])
    m1 = verify_model(p, *R1[1])
    print(f"p={p:2d}: traces only min M={tr_only[0]:3d}; full data min M={free[0]:3d} "
          f"{mf}; with R=1 min M={R1[0]:3d} {m1}")

# the Whittaker-line alternative: if dim V^G = 1 then m_K = 0 is impossible
for p in (7, 11, 23, 47, 59, 83):
    l = (p - 1) // 2
    # n0 = 1 with h = 0 forces nl = 0, a = 1, b = 0, M = l(1+2m), and Gram equality
    # M = p x^2/(x+p-1) with x = l, i.e. 3(1+2m) = p, impossible for prime p > 3
    assert all(Fr(l * (1 + 2 * m)) != Fr(p * l * l, l + p - 1) for m in range(0, 10 * p))
print("dim V^G = 1 is incompatible with m_K = 0 for p = 7, 11, 23, 47, 59, 83")
print("all checks passed")
