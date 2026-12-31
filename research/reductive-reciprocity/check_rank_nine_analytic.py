#!/usr/bin/env python3
"""Finite checks for RANK-NINE-ANALYTIC-CRITERIA.md (Python 3, standard library).

Part 1 checks the local combinatorics: cancellation of inert blocks, the pattern
reduction, the twisted base-change dichotomy and the F_3 enumeration.  Part 2
checks the arithmetic of the examples over F = Q(sqrt(-3)) with
K = F(17^(1/3), 233^(1/3)), L = F(17^(1/3)), beta = 6 + 17^(1/3), N(beta) = 233.
These are controls on formulas and examples, not proofs of global inputs.
"""
from collections import Counter
from itertools import combinations_with_replacement, product

# ---------------------------------------------------------------- Part 1 --
# A "number" is (label, e): label is an independent generic class and
# e in Z/9 an exponent of zeta_9.  Multiplication by zeta_3 adds 3 to e.

def shift(block, k):
    return [(a, (e + k) % 9) for a, e in block]

def test7(blocks, b):
    """Test (7): twist block i by zeta_3^(-i b) and compare up to zeta_3^j."""
    Qb = Counter(x for i, B in enumerate(blocks) for x in shift(B, -3 * i * b))
    Q = [x for B in blocks for x in B]
    return any(Qb == Counter(shift(Q, 3 * j)) for j in range(3))

def inert(label, e):
    return [(label, e), (label, (e + 3) % 9), (label, (e + 6) % 9)]

# (1a) Inert blocks cancel: exhaustive over a small alphabet.  Positions
# marked inert carry a mu_3-stable block with an unrelated label.
alphabet = [(a, 3 * e) for a in range(2) for e in range(3)]
blocks3 = [list(m) for m in combinations_with_replacement(alphabet, 3)]
n1a = 0
for mask in product([0, 1], repeat=3):                # 1 = inert block
    if not any(mask):
        continue
    free = [i for i in range(3) if not mask[i]]
    for choice in product(blocks3, repeat=len(free)):
        split = {i: B for i, B in zip(free, choice)}
        new = [inert(5 + i, 3 * i) if mask[i] else split[i] for i in range(3)]
        reduced = [split.get(i, []) for i in range(3)]
        for b in range(3):
            assert test7(new, b) == test7(reduced, b)
            n1a += 1

# (1b) Twisted base change dichotomy (Lemma 4): P_i = R * s_i, s_i in mu_3.
elems = [(a, e) for a in range(3) for e in range(9)]
n1b = 0
for R in combinations_with_replacement(elems, 3):
    R = list(R)
    stable = Counter(R) == Counter(shift(R, 3))
    for x, y in product(range(3), repeat=2):
        S = [0, x, y]
        for b in (1, 2):
            blocks = [shift(R, 3 * S[i]) for i in range(3)]
            Sb = Counter((S[i] - i * b) % 3 for i in range(3))
            slevel = any(Sb == Counter((s + j) % 3 for s in S) for j in range(3))
            assert test7(blocks, b) == (slevel or stable)
            n1b += 1

# (1c) S-level when xi^theta = xi * eta^c: S = {0, X, 2X + c} in F_3.
def slevel(S, b):
    Sb = Counter((S[i] - i * b) % 3 for i in range(3))
    return any(Sb == Counter((s + j) % 3 for s in S) for j in range(3))

for c in range(3):
    for b in (1, 2):
        ok = all(slevel([0, X, (2 * X + c) % 3], b) for X in range(3))
        assert ok == (c != 0)
# independent xi, xi^theta: the value X = Y = 0 occurs and fails
assert not any(slevel([0, 0, 0], b) for b in (1, 2))

# (1d) Distinct connected classes: only identity patterns.  Split blocks get
# nine generic labels, inert blocks are mu_3-stable.
for split in product([0, 1], repeat=3):
    for b in range(3):
        blocks = [[(3 * i + k, 0) for k in range(3)] if split[i] else inert(20 + i, 0)
                  for i in range(3)]
        expect = b == 0 or sum(split) <= 1
        assert test7(blocks, b) == expect

# (1e) Kummer models of Gal(M/L) = F_3^2.  Heisenberg: E_i = L((c*233^i)^(1/3))
# is fixed by g = (g_c, g_233) iff g_c + i g_233 = 0.  Abelian: E_i = L(2^(1/3)).
for gc, g233 in product(range(3), repeat=2):
    if g233 == 0:
        continue                                     # g fixes K: not type U
    heis = sum((gc + i * g233) % 3 == 0 for i in range(3))
    abel = 3 if gc == 0 else 0
    assert heis == 1 and abel in (0, 3)

print("Part 1: inert-cancellation cases", n1a, "; dichotomy cases", n1b)

# ---------------------------------------------------------------- Part 2 --
# Exact arithmetic in L = Q(w)[a]/(a^3 - 17), w^2 = -1 - w.
def fmul(x, y):
    a, b = x; c, d = y
    return (a * c - b * d, a * d + b * c - b * d)
def fadd(x, y):
    return (x[0] + y[0], x[1] + y[1])
W = (0, 1)
def lmul(u, v):
    out = [(0, 0)] * 5
    for i in range(3):
        for j in range(3):
            out[i + j] = fadd(out[i + j], fmul(u[i], v[j]))
    s17 = lambda z: (17 * z[0], 17 * z[1])
    return [fadd(out[0], s17(out[3])), fadd(out[1], s17(out[4])), out[2]]
def theta(u):                                         # a -> w a
    return [u[0], fmul(W, u[1]), fmul(fmul(W, W), u[2])]

beta = [(6, 0), (1, 0), (0, 0)]
assert 6 ** 3 + 17 == 233
c = lmul(lmul(beta, beta), theta(beta))
lhs = lmul(theta(c), lmul(lmul(beta, beta), beta))
assert lhs == [(233 * x[0], 233 * x[1]) for x in c]   # theta(c) beta^3 = 233 c
norm = lmul(lmul(beta, theta(beta)), theta(theta(beta)))
assert norm == [(233, 0), (0, 0), (0, 0)]

def isprime(n):
    return n > 1 and all(n % d for d in range(2, int(n ** .5) + 1))
for q in (2, 17, 233):
    assert isprime(q) and q % 3 == 2                  # inert in F
assert 17 % 9 == 8 and 233 % 9 == 8                   # cubes in Q_3: split at sqrt(-3)
for q in (17, 233):                                   # F_q^x lies in cubes of F_{q^2}
    assert ((q * q - 1) // 3) % (q - 1) == 0

# Residue field F_{233^2} = F_233[w]: places of L above 233 and E/L there.
P = 233
def m2(x, y):
    a, b = x; c_, d = y
    return ((a * c_ - b * d) % P, (a * d + b * c_ - b * d) % P)
def pw2(x, n):
    r = (1, 0)
    while n:
        if n & 1: r = m2(r, x)
        x = m2(x, x); n >>= 1
    return r
w2 = (0, 1)
roots = [m2((-6 % P, 0), pw2(w2, k)) for k in range(3)]
for s in roots:
    assert pw2(s, 3) == (17, 0)
def cval(s):
    t1 = ((6 + s[0]) % P, s[1])
    t2 = m2(w2, s); t2 = ((6 + t2[0]) % P, t2[1])
    return t1, t2
vals = []
for s in roots:
    t1, t2 = cval(s)
    vals.append((2 * (t1 == (0, 0)) + (t2 == (0, 0))))
assert sorted(vals) == [0, 1, 2]                       # v(c) = 2, 1, 0 above 233
def inv2(x):
    return pw2(x, P * P - 2)
def iscube2(x):
    return pw2(x, (P * P - 1) // 3) == (1, 0)
def lin(k0, s, wk):                                   # k0 + w^wk * s in F_{233^2}
    t = m2(pw2(w2, wk), s)
    return ((k0 + t[0]) % P, t[1])
local = {}
for s, v in zip(roots, vals):
    b0, b1, b2 = lin(6, s, 0), lin(6, s, 1), lin(6, s, 2)   # beta, theta beta, theta^2 beta
    if v == 0:      # c = beta^2 theta(beta) is a unit
        u = m2(m2(b0, b0), b1)
    elif v == 2:    # c / 233^2 = 1 / (theta(beta) theta^2(beta)^2)
        u = inv2(m2(b1, m2(b2, b2)))
    else:           # c / 233 = beta / theta^2(beta)
        u = m2(b0, inv2(b2))
    local[v] = iscube2(u)
assert local == {0: True, 1: True, 2: True}
print("Part 2: valuations of c above 233:", vals,
      "; unit part of c a local cube at all three places:", all(local.values()))
# Consequently E_u = K_w at the two ramified places and E/L splits at the third.

# Twisting characters for Example C and C': nu' = Kummer(theta(beta)^2) and
# nu' = Kummer(theta(gamma)/theta^2(gamma)), gamma = 2 + 17^(1/3), N(gamma) = 25.
gamma = [(2, 0), (1, 0), (0, 0)]
ng = lmul(lmul(gamma, theta(gamma)), theta(theta(gamma)))
assert ng == [(25, 0), (0, 0), (0, 0)] and 5 % 3 == 2

def cbrt_mod(a, p, w):
    """A cube root of a cube a mod p (p = 1 mod 3), by a Tonelli-type loop."""
    s, t = 0, p - 1
    while t % 3 == 0:
        s += 1; t //= 3
    u = pow(3, -1, t) if t > 1 else 0
    x = pow(a, u, p)
    err = pow(x, 3, p) * pow(a, -1, p) % p              # in the 3-Sylow subgroup
    z = 2
    while pow(z, (p - 1) // 3, p) == 1:
        z += 1
    g = pow(z, t, p)                                  # generates the 3-Sylow
    g3, y, k = pow(g, 3, p), 1, 0
    target = pow(err, -1, p)
    while y != target:
        y = y * g3 % p; k += 1
        assert k <= 3 ** s
    x = x * pow(g, k, p) % p
    assert pow(x, 3, p) == a % p
    return x

def sym(x, p, w):
    """Cubic residue symbol as an exponent of w."""
    v = pow(x % p, (p - 1) // 3, p)
    return [1, w, w * w % p].index(v)

LIMIT = 60000
stats = Counter()
for p in range(7, LIMIT, 6):                          # p = 1 mod 6
    if not isprime(p):
        continue
    w0 = next(x for x in range(2, p) if pow(x, 3, p) == 1)
    for w in (w0, w0 * w0 % p):                       # the two places of F above p
        e17, e233 = sym(17, p, w), sym(233, p, w)
        if e17 != 0 or e233 == 0:
            stats["not type U"] += 1
            continue
        stats["type U"] += 1
        r = cbrt_mod(17, p, w)
        winv = w * w % p
        S = [r, winv * r % p, winv * winv * r % p]    # w_0, theta w_0, theta^2 w_0
        cv = [pow(6 + s, 2, p) * (6 + w * s) % p for s in S]
        xi = [sym(x, p, w) for x in cv]
        # Example B: exactly one split block at every type-U place
        nB = sum(x == 0 for x in xi)
        assert nB == 1
        stats["B split index %d" % xi.index(0)] += 1
        # Example A: E = L(2^(1/3)); all or none of the blocks split
        stats["A all split" if sym(2, p, w) == 0 else "A all inert"] += 1
        # Example C: P_i = R * nu'(w_i), nu' = Kummer(theta(beta)^2).
        inv = 1 if e233 == 1 else 2
        nuC = [sym(pow(6 + w * s, 2, p), p, w) * inv % 3 for s in S]
        X, Y = (nuC[1] - nuC[0]) % 3, (nuC[2] - nuC[1]) % 3      # xi(w_0), xi(w_1)
        assert X == xi[0] * inv % 3 or X == (-xi[0] * inv) % 3
        stats["C xi(theta w)/xi(w) = eta^%d" % ((Y - X) % 3)] += 1
        assert (Y - X) % 3 != 0
        for b in (1, 2):
            assert slevel([(n - nuC[0]) % 3 for n in nuC], b)
        # Example C': nu' = Kummer(theta(gamma)/theta^2(gamma)); xi' = Kummer(25)
        nuD = [sym((2 + w * s) * pow(2 + w * w * s, p - 2, p), p, w) * inv % 3 for s in S]
        SD = [(n - nuD[0]) % 3 for n in nuD]
        X2 = (nuD[1] - nuD[0]) % 3
        assert (nuD[2] - nuD[1]) % 3 == X2                          # theta-invariant
        assert X2 in (sym(25, p, w) * inv % 3, -sym(25, p, w) * inv % 3)
        for b in (1, 2):
            fails = not slevel(SD, b)
            assert fails == (X2 in (0, b))
            stats["C' fails, b=%d" % b] += fails
for k in sorted(stats):
    print("  %-32s %d" % (k, stats[k]))
assert stats["C xi(theta w)/xi(w) = eta^1"] * stats["C xi(theta w)/xi(w) = eta^2"] == 0
assert stats["A all split"] > 0 and stats["C' fails, b=1"] > 0
print("All checks passed.")
