"""Finite checks for E8-QUINTIC-MOVING-AVERAGE.md.

Run with:  python3 check_e8_quintic_average.py

Part A checks the field and Galois facts for L = Q(2^(1/5), zeta_5) with floating
point embeddings; every assertion has a wide tolerance.
Parts B-D are exact (fractions), covering:
  B  the affine group AGL(1,5), the double-coset reduction of the moving average
     and the averaging identity in the regular representation;
  C  the minimal upper counts under three levels of analytic input;
  D  explicit finite models (Gram data only, not automorphic examples).
None of this checks an analytic identity from the December manuscripts.
"""
import cmath
import itertools
import random
from fractions import Fraction as Fr

p = 5
F5 = range(p)

# ---------------------------------------------------------------- A. fields
zeta = cmath.exp(2j * cmath.pi / p)
alpha = 2 ** (1 / p)
roots = [alpha * zeta ** k for k in F5]          # root k = alpha * zeta^k


def leg(a):
    a %= p
    return 0 if a == 0 else (1 if pow(a, (p - 1) // 2, p) == 1 else -1)


# Galois element (a, b): zeta -> zeta^a, alpha -> alpha*zeta^b, root k -> root a*k+b.
G = [(a, b) for a in range(1, p) for b in F5]
assert len(G) == 20                                  # degree 20: 5 and 4 coprime


def act(g, k):
    a, b = g
    return (a * k + b) % p


def mul(g, h):                                       # (g*h)(k) = g(h(k))
    return ((g[0] * h[0]) % p, (g[0] * h[1] + g[1]) % p)


def inv(g):
    a, b = g
    ai = pow(a, p - 2, p)
    return (ai, (-ai * b) % p)


def emb(g, z_exp_poly):
    """Evaluate sum c_{j,k} alpha^j zeta^k under the embedding attached to g."""
    a, b = g
    return sum(c * (alpha * zeta ** b) ** j * zeta ** (a * k) for (j, k), c in z_exp_poly.items())


sqrt5 = {(0, k): leg(k) for k in range(1, p)}        # Gauss sum = sqrt(5)
assert abs(emb((1, 0), sqrt5) - 5 ** 0.5) < 1e-9
for g in G:
    assert abs(emb(g, sqrt5) - leg(g[0]) * 5 ** 0.5) < 1e-9
D10 = [g for g in G if g[0] in (1, p - 1)]           # Gal(L/F), F = Q(sqrt5)
H = [g for g in G if g[1] == 0]                      # stabilizer of the real root
t = (2, 0)
i = (p - 1, 0)
U = [g for g in G if g[0] == 1]
assert mul(t, t) == i and len(H) == 4
# complex conjugation in the standard embedding is i: conj(root k) = root -k
assert all(abs(roots[k].conjugate() - roots[(-k) % p]) < 1e-12 for k in F5)
# complex conjugation in every embedding is an involution lying in D10
for g in G:
    # conj(emb_g(x)) = emb_{g'}(x) with g' = (-a, -b): conjugation is (-1,0)*g
    c = mul(inv(g), mul(i, g))
    assert c in D10 and mul(c, c) == (1, 0) and c != (1, 0)
# signature of KF = Q(alpha, sqrt5) = L^<i>: embeddings indexed by cosets g<i>
cosets = {frozenset({g, mul(g, i)}) for g in G}
real_places = []
for cs in cosets:
    g = min(cs)
    vals = [emb(g, {(1, 0): 1}), emb(g, sqrt5)]
    if all(abs(v.imag) < 1e-9 for v in vals):
        real_places.append(g)
assert len(cosets) == 10 and len(real_places) == 2   # KF has signature (2,4)
# t fixes K = Q(alpha), acts on F by -1, hence swaps the two real places of KF
assert leg(t[0]) == -1 and all(act(h, 0) == 0 for h in H)
print("A: L has group AGL(1,5); conj is a reflection at each real place of F;"
      " KF has 2 real places; t swaps them")

# ---------------------------------------------------------------- B. groups
inv_elts = [g for g in G if g != (1, 0) and mul(g, g) == (1, 0)]
assert sorted(inv_elts) == sorted(g for g in D10 if g[0] == p - 1)    # 5 reflections
assert [g for g in G if mul(g, i) == mul(i, g)] == sorted(H) or \
       sorted(g for g in G if mul(g, i) == mul(i, g)) == sorted(H)    # C(i) = H
moving = [g for g in G if g not in H]
assert len(moving) == 16
assert sum(g in D10 for g in moving) == 8                           # 8 dihedral
assert all(leg(g[0]) == -1 for g in moving if g not in D10)         # 8 act on F by -1
for g in moving:
    j = mul(mul(g, i), inv(g))
    assert j != i and j in inv_elts
sigma = (1, 1)
pairs = {}
for h1 in H:
    for h2 in H:
        g = mul(h1, mul(sigma, h2))
        pairs[g] = pairs.get(g, 0) + 1
assert set(pairs) == set(moving) and set(pairs.values()) == {1}      # H sigma H = G \ H


def regular_rep(g, vec):                              # (g.v)(x) = v(g^-1 x)
    gi = inv(g)
    return {x: vec[mul(gi, x)] for x in G}


def ip(u, v):
    return sum(u[x] * v[x] for x in G)


def proj(S, v):
    out = {x: Fr(0) for x in G}
    for s in S:
        w = regular_rep(s, v)
        for x in G:
            out[x] += Fr(w[x], len(S))
    return out


random.seed(1)
for trial in range(20):
    v = {x: Fr(random.randint(-9, 9)) for x in G}
    lhs = sum(ip(v, regular_rep(g, v)) for g in moving)
    u = proj(H, v)
    assert lhs == 16 * ip(u, regular_rep(sigma, u))
    assert lhs == 20 * ip(proj(G, v), proj(G, v)) - 4 * ip(u, u)
print("B: moving average = <P_H v, sigma P_H v> = (5|P_G v|^2 - |P_H v|^2)/4 exactly")

# W = sum-zero permutation representation; e = delta_0 - 1/5 is H-fixed.
e = [Fr(int(k == 0)) - Fr(1, p) for k in F5]


def perm(g, vec):
    out = [Fr(0)] * p
    for k in F5:
        out[act(g, k)] = vec[k]
    return out


def ipl(u, v):
    return sum(a * b for a, b in zip(u, v))


assert all(perm(h, e) == e for h in H)
for g in moving:
    assert ipl(e, perm(g, e)) == -ipl(e, e) / (p - 1)               # ratio -1/4
assert all(ipl(e, perm(g, e)) == ipl(e, e) for g in H)


# ---------------------------------------------------------------- C. thresholds
# V = n0*1 + c*chi + n2*chi^2 + c*chi^3 + m*W  (n1 = n3 = c: integral traces)
def traces(n0, c, n2, m):
    M = n0 + 2 * c + n2 + 4 * m
    R = n0 + 2 * c + n2 - m        # translations
    x = n0 - 2 * c + n2            # involutions (W has trace 0 there)
    h = n0 - n2                    # order four
    return M, R, x, h


def candidates(Mmax=40):
    for n0 in range(1, Mmax):
        for n2 in range(0, Mmax):
            for c in range(0, Mmax):
                for m in range(0, Mmax):
                    M, R, x, h = traces(n0, c, n2, m)
                    if M > Mmax:
                        continue
                    if h == 0 and R >= 1 and R % 4 == 1 and x >= 1:
                        yield n0, c, n2, m, M, R, x


def level0(n0, c, n2, m, M, R, x):                   # traces only
    return True


def level1(n0, c, n2, m, M, R, x):
    """Dihedral data only: v i-fixed, <v, s v> = 1 for the 8 dihedral moving s,
    |v|^2 = x, w^* v = x.  Forced: |trivial_D10 part|^2 = (x+4)/5 and
    |W part|^2 = 4(x-1)/5 split equally over the two 2-dim D10 pieces."""
    A = Fr(x + 4, 5)
    need_w = Fr(x * x, M)
    if x > 1 and m == 0:
        return False
    if A < need_w:
        return False
    if n0 == 1 and A > need_w and n2 == 0:
        return False
    return True


def level2(n0, c, n2, m, M, R, x):
    """Full data: v H-fixed (binary repeat with t), <v, g v> = 1 for g outside H."""
    A = Fr(x + p - 1, p)                             # |P_G v|^2
    need_w = Fr(x * x, M)
    if x > 1 and m == 0:
        return False
    if n0 == 1:
        return A == need_w
    return A >= need_w


def note_level(n0, c, n2, m, M, R, x):
    """The quintic note's hypothesis: Re avg > 2/3 only (excludes a = n0 = 1)."""
    return n0 >= 2


for n0, c, n2, m, M, R, x in candidates():
    if n0 == 1:   # then Re avg <= |P_G v|^2 = x^2/M <= 2/3 (note, section 3)
        assert Fr(x * x, M) <= Fr(2, 3)
res = {}
for name, test in [("traces only", level0), ("dihedral data", level1),
                   ("Re avg > 2/3 (note)", note_level), ("full data", level2)]:
    ok = [cnd for cnd in candidates() if test(*cnd)]
    res[name] = (min(c[4] for c in ok), min(c[4] for c in ok if c[5] == 1))
    print(f"C: {name:22s} min M = {res[name][0]:2d};  with R = 1: {res[name][1]:2d}")
assert res["traces only"] == (6, 6)
assert res["dihedral data"] == (6, 6)
assert res["Re avg > 2/3 (note)"] == (10, 16)
assert res["full data"] == (10, 16)


# ---------------------------------------------------------------- D. models
def model_values(parts):
    """parts: list of (squared norm, scalar action g -> value) or ('W', sq) for
    a multiple of e in W.  Returns <v, g v> for all g."""
    out = {}
    for g in G:
        s = Fr(0)
        for kind, sq, fn in parts:
            if kind == "line":
                s += sq * fn(g)
            else:
                s += sq * ipl(e, perm(g, e)) / ipl(e, e)
        out[g] = s
    return out


chi2 = lambda g: 1 if leg(g[0]) == 1 else -1        # chi^2: a -> (a/5)
triv = lambda g: 1
# dihedral-only model at M = 6: V = 1 + chi^2 + W, x = 2, R = 1, h = 0
M, x = 6, 2
vals = model_values([("line", Fr(x * x, M), triv),
                     ("line", Fr(x + 4, 5) - Fr(x * x, M), chi2),
                     ("W", Fr(4 * (x - 1), 5), None)])
assert all(vals[g] == x for g in [(1, 0), i])
assert all(vals[g] == 1 for g in moving if g in D10)
bad = {g: vals[g] for g in moving if g not in D10}
assert set(bad.values()) == {Fr(-1, 15)} and vals[t] == Fr(14, 15) != x
print("D: M = 6 model passes all dihedral tests; fails at t (14/15 != 2) "
      "and at the 8 non-dihedral moving terms (-1/15 != 1)")
# the note's two rows at full data
for M, x in [(10, 2), (16, 4)]:
    vals = model_values([("line", Fr(x + p - 1, p), triv),
                         ("W", Fr((p - 1) * (x - 1), p), None)])
    assert all(vals[g] == x for g in H)
    assert all(vals[g] == 1 for g in moving)
    assert Fr(x + p - 1, p) >= Fr(x * x, M)
print("D: rows M = 10 and M = 16 satisfy every full-data equation (sharp)")
print("all checks passed")
