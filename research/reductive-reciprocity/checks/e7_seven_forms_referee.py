#!/usr/bin/env python3
"""Independent referee re-check of the E7 lattice / transfer data in
split-e7-seven-forms.md (Astra, 9312695). Pure integers/Fractions.

Coordinates: (x1..x6 ; y) stands for the R^8 vector (x1..x6, y, -y).
Inner product: sum x_i x_i' + 2 y y'.  Roots: D6 roots +-e_i+-e_j, +-beta (beta=(0;1)),
and (+-1..+-1 ; +-1)/2 with an odd number of minus signs among the six.
Weyl elements carrying a line to beta are found by BFS over SIMPLE reflections
(not by the reflection path used in Astra's script).
"""
from fractions import Fraction as Fr
from itertools import combinations, product
from collections import deque

def ip(u, v):
    return sum(a * b for a, b in zip(u[:6], v[:6])) + 2 * u[6] * v[6]

def refl(x, a):
    c = Fr(2) * ip(x, a) / ip(a, a)
    return tuple(xi - c * ai for xi, ai in zip(x, a))

h = Fr(1, 2)
roots = []
for i, j in combinations(range(6), 2):
    for si, sj in product((1, -1), repeat=2):
        v = [Fr(0)] * 7; v[i] = Fr(si); v[j] = Fr(sj); roots.append(tuple(v))
beta = tuple([Fr(0)] * 6 + [Fr(1)])
roots += [beta, tuple(-c for c in beta)]
for s in product((1, -1), repeat=6):
    if s.count(-1) % 2 == 1:
        for t in (1, -1):
            roots.append(tuple([h * c for c in s] + [h * t]))
roots = sorted(set(roots))
assert len(roots) == 126 and all(ip(a, a) == 2 for a in roots)
assert all(refl(b, a) in set(roots) for a in roots for b in roots)
pos = [a for a in roots if (a[6] > 0) or (a[6] == 0 and next(c for c in a[:6] if c != 0) > 0)]
assert len(pos) == 63
pset = set(pos)
simple = [a for a in pos if not any(tuple(x - y for x, y in zip(a, b)) in pset for b in pos)]
assert len(simple) == 7

# Gram determinants: Q = Z-span of simple roots (E7 root lattice), det 2; R = D6 + Z beta, det 8
def det(M):
    M = [row[:] for row in M]; n = len(M); d = Fr(1)
    for c in range(n):
        p = next(r for r in range(c, n) if M[r][c] != 0)
        if p != c: M[c], M[p] = M[p], M[c]; d = -d
        d *= M[c][c]
        for r in range(c + 1, n):
            f = M[r][c] / M[c][c]
            M[r] = [x - f * y for x, y in zip(M[r], M[c])]
    return d
assert det([[ip(a, b) for b in simple] for a in simple]) == 2
Rbasis = [tuple([Fr(int(k == i)) - Fr(int(k == i + 1)) for k in range(6)] + [Fr(0)]) for i in range(5)]
Rbasis += [tuple([Fr(0)] * 4 + [Fr(1), Fr(1), Fr(0)]), beta]
assert det([[ip(a, b) for b in Rbasis] for a in Rbasis]) == 8          # [Q:R] = 2

# membership tests via coordinates
def in_R(x):   # D6 (even-sum integers) + Z beta
    return all(c.denominator == 1 for c in x) and sum(x[:6]) % 2 == 0
alpha = tuple([-h] * 5 + [h, h])
assert alpha in pset and alpha in simple
def in_Q(x):
    return in_R(x) or in_R(tuple(a - b for a, b in zip(x, alpha)))
def in_P(x):   # P = Q^*: integral pairing with all roots
    return all(ip(x, a).denominator == 1 for a in roots)

# center of the dual: z = 2*(1,0,0,0,0,0;1/2); 2P/2Q has order 2, q(z) = z^2/2 = 1 mod 2
w1 = tuple([Fr(1)] + [Fr(0)] * 5 + [h])
assert in_P(w1) and not in_Q(w1)
z = tuple(2 * c for c in w1)
assert in_Q(z) and (ip(z, z) / 2) % 2 == 1 and all(ip(z, x) % 2 == 0 for x in simple)

# endoscopic element s = beta(-1): centralizer roots = roots pairing evenly with beta -> D6 + A1 (62 roots)
cent = [a for a in roots if ip(a, beta) % 2 == 0]
assert len(cent) == 62 and all(in_R(a) for a in cent)

# Q/2P has 64 classes; the 63 root lines give the 63 nonzero ones (pairing signature mod 2)
sig = lambda x: tuple(int(ip(x, a) % 2) for a in simple)
assert len({sig(a) for a in pos}) == 63 and (0,) * 7 not in {sig(a) for a in pos}
# |W(E7)| / (|W(D6)| |W(A1)|) = 2903040 / (23040 * 2) = 63
assert 2903040 // (23040 * 2) == 63

# half sums and the infinitesimal character (k = 1)
def half_sum(P_):
    return tuple(sum(a[i] for a in P_) / 2 for i in range(7))
r = half_sum(pos)
posH = [a for a in pos if a in set(cent)]
rH = half_sum(posH)
assert r == (5, 4, 3, 2, 1, 0, Fr(17, 2)) and rH == (5, 4, 3, 2, 1, 0, h)
assert ip(r, alpha) == 1 and tuple(a - b for a, b in zip(r, rH)) == tuple(8 * c for c in beta)
Lam = (44, 34, 24, 9, 5, 3, Fr(161, 2))
Lam = tuple(Fr(c) for c in Lam)
assert min(ip(Lam, a) for a in pos) >= 2
assert in_R(tuple(a - b for a, b in zip(Lam, rH)))
assert in_P(Lam) and not in_Q(Lam)                    # central sign survives in E7_sc

# transfer: lines with (alpha, a) odd
odd = [a for a in pos if ip(alpha, a) % 2 == 1]
assert len(odd) == 32 and beta in odd and sum(1 for a in roots if ip(alpha, a) % 2 == 0) == 62

# BFS over simple reflections: Weyl word carrying each line to +-beta
def lineset(a):
    return a if a in pset else tuple(-c for c in a)
start = beta
words = {beta: []}
dq = deque([beta])
while dq:
    a = dq.popleft()
    for i, s_ in enumerate(simple):
        b = lineset(refl(a, s_))
        if b not in words:
            words[b] = words[a] + [i]; dq.append(b)
assert len(words) == 63
def apply_inverse_word(x, word):
    # word w with w(beta) = a  (as lines); we need w^{-1}: apply reflections in order
    for i in word:
        x = refl(x, simple[i])
    return x
compat, incompat, rows = 0, 0, []
for a in odd:
    word = words[a]                   # beta --s_{i1}..--> a, so s_{ik}...s_{i1}(beta) = +-a
    nu = apply_inverse_word(Lam, list(reversed(word)))   # carries Lam's a-line to beta-line
    # check: the image of a is +-beta
    assert lineset(apply_inverse_word(a, list(reversed(word)))) == beta
    d = tuple(nu[i] - rH[i] for i in range(7))
    assert in_Q(d)
    if in_R(d):
        assert ip(Lam, a) % 2 == 1
        compat += 1
        xs = sorted((abs(c) for c in nu[:6]), reverse=True)
        assert all(c.denominator == 1 for c in xs) and xs[-1] >= 1
        assert all(p - q >= 2 for p, q in zip(xs, xs[1:]))
        b2 = abs(2 * nu[6]); assert b2.denominator == 1 and b2 % 2 == 1
        sgn = 1
        for c in nu[:6]: sgn *= (1 if c > 0 else -1)
        rows.append(tuple(xs[:-1]) + (sgn * xs[-1], b2 / 2))
    else:
        assert ip(Lam, a) % 2 == 0
        incompat += 1
assert (compat, incompat) == (20, 12)
assert len(set(rows)) == 20
assert (44, 34, 24, 9, 5, 3, Fr(161, 2)) in rows

# central sign in the Galois construction: (-1,...,-1) in SL2^7 maps to sigma(-1),
# sigma = sum of the 7 coroots = 2(e1+e3+e5) + beta; sigma/2 in P \ Q  => z (nontrivial, central)
sig2 = tuple([Fr(1), 0, Fr(1), 0, Fr(1), 0, h])
assert in_P(sig2) and not in_Q(sig2)
assert in_Q(tuple(a - b for a, b in zip(Lam, sig2)))     # same class as Lambda in P/Q
# H is not a quotient of SO12 x SL2: alpha has half-integral D6 coordinates
assert any(c.denominator == 2 for c in alpha[:6])
print("E7 referee check: |roots|=126, det Q=2, [Q:R]=2, z central with q(z)=1, D6+A1 = 62 roots,")
print("  63 lines <-> Q/2P, iota-data ok, 32 odd lines = 20 compatible + 12 incompatible,")
print("  all compatible: integral, gaps>=2, |d6|>=1, b odd; sign element = z in E7_sc, dies in E7_ad")
print("E7 CHECKS PASSED")
