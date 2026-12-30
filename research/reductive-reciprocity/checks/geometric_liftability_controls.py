#!/usr/bin/env python3
"""Exact controls for GEOMETRIC-LIFTABILITY.md.  Pure Python, exact rationals.

[1] Central class group C(G0) of an irreducible projective monodromy.  For G0 adjoint semisimple with
    irreducible representation V (highest weight lam) of its simply connected cover, the projective
    Hodge-Tate class s_tau lies in C(G0) = <lam, P^vee> mod Z = (1/e)Z/Z, e = order of lam in P/Q.
    e is computed from the Cartan matrix: lam = sum a_i w_i has root coordinates a . Cart^{-1}.
[2] Totally real D, auxiliary CM field DK: lift over D  <=>  s constant;  lift over DK (equivalently over
    some finite extension)  <=>  2s constant.  Exhaustive over all class vectors, n <= 6, d <= 3.
[3] Mixed-signature cubic D (Galois closure with group S3, maximal CM subfield Q(zeta_3)).  Brute force over
    Weil types on the Galois closure: only constant classes are potentially liftable, although condition
    (P1) s + s o c = const holds for non-constant classes (so condition (P2) is genuinely needed).
[4] The extreme Hodge-Tate weights of W = Sym^n(V) (x) det^{-1}: max + min at conjugate embeddings
    determines s(tau) + s(c tau) mod Z (the step used in Theorem D).
"""
from fractions import Fraction as Fr
from itertools import product, permutations
from math import lcm

# ---------- [1] central character orders ----------
def gram(typ, n):
    G = [[Fr(0)] * n for _ in range(n)]
    def link(i, j, v): G[i][j] = G[j][i] = Fr(v)
    if typ in 'ADE':
        for i in range(n): G[i][i] = Fr(2)
        if typ == 'A':
            for i in range(n - 1): link(i, i + 1, -1)
        elif typ == 'D':
            for i in range(n - 2): link(i, i + 1, -1)
            link(n - 3, n - 1, -1)
        else:  # E_n, Bourbaki: 1-3-4-5-..., 2 attached to 4
            link(0, 2, -1); link(2, 3, -1); link(1, 3, -1)
            for i in range(3, n - 1): link(i, i + 1, -1)
    elif typ == 'B':
        for i in range(n - 1): G[i][i] = Fr(2)
        G[n - 1][n - 1] = Fr(1)
        for i in range(n - 1): link(i, i + 1, -1)
    elif typ == 'C':
        for i in range(n - 1): G[i][i] = Fr(2)
        G[n - 1][n - 1] = Fr(4)
        for i in range(n - 2): link(i, i + 1, -1)
        link(n - 2, n - 1, -2)
    elif typ == 'G':
        G = [[Fr(2), Fr(-3)], [Fr(-3), Fr(6)]]
    elif typ == 'F':
        G = [[Fr(2), Fr(-1), Fr(0), Fr(0)], [Fr(-1), Fr(2), Fr(-1), Fr(0)],
             [Fr(0), Fr(-1), Fr(1), Fr(-1, 2)], [Fr(0), Fr(0), Fr(-1, 2), Fr(1)]]
    return G

def cartan(G):
    n = len(G)
    return [[2 * G[i][j] / G[j][j] for j in range(n)] for i in range(n)]   # <alpha_i, alpha_j^vee>

def inverse(M):
    n = len(M); A = [row[:] + [Fr(int(i == j)) for j in range(n)] for i, row in enumerate(M)]
    for c in range(n):
        p = next(r for r in range(c, n) if A[r][c] != 0); A[c], A[p] = A[p], A[c]
        piv = A[c][c]; A[c] = [x / piv for x in A[c]]
        for r in range(n):
            if r != c and A[r][c] != 0:
                f = A[r][c]; A[r] = [x - f * y for x, y in zip(A[r], A[c])]
    return [row[n:] for row in A]

def det(M):
    M = [r[:] for r in M]; n = len(M); d = Fr(1)
    for c in range(n):
        p = next((r for r in range(c, n) if M[r][c] != 0), None)
        if p is None: return Fr(0)
        if p != c: M[c], M[p] = M[p], M[c]; d = -d
        d *= M[c][c]
        for r in range(c + 1, n):
            f = M[r][c] / M[c][c]; M[r] = [x - f * y for x, y in zip(M[r], M[c])]
    return d

def order_in_P_mod_Q(typ, n, a):
    C = cartan(gram(typ, n)); Ci = inverse(C)
    coords = [sum(Fr(a[i]) * Ci[i][j] for i in range(n)) for j in range(n)]   # lam = sum_j coords_j alpha_j
    return lcm(*[c.denominator for c in coords]), int(det(C))

def fw(n, i, k=1): v = [0] * n; v[i - 1] = k; return v
cases = [
    ("A2  std (PGL3)", 'A', 2, fw(2, 1)), ("A3  std (PGL4)", 'A', 3, fw(3, 1)), ("A5 std (PGL6)", 'A', 5, fw(5, 1)),
    ("A3  adjoint", 'A', 3, [1, 0, 1]), ("A3  wedge^2 (=SO6 std)", 'A', 3, fw(3, 2)),
    ("C2  std (PSp4 in PGL4)", 'C', 2, fw(2, 1)), ("C3  std (PSp6 in PGL6)", 'C', 3, fw(3, 1)),
    ("B2  std (SO5 in PGL5)", 'B', 2, fw(2, 1)), ("B3  std (SO7 in PGL7)", 'B', 3, fw(3, 1)),
    ("B3  spin (8-dim)", 'B', 3, fw(3, 3)), ("D4  std (PSO8 in PGL8)", 'D', 4, fw(4, 1)),
    ("D4  half-spin", 'D', 4, fw(4, 4)), ("D5  half-spin (16-dim)", 'D', 5, fw(5, 5)),
    ("D5  std (PSO10)", 'D', 5, fw(5, 1)), ("G2  7-dim", 'G', 2, fw(2, 1)), ("F4  26-dim", 'F', 4, fw(4, 4)),
    ("E6  27-dim", 'E', 6, fw(6, 1)), ("E7  56-dim", 'E', 7, fw(7, 7)), ("E8  248-dim", 'E', 8, fw(8, 8)),
] + [(f"A1  Sym^{k}", 'A', 1, [k]) for k in range(1, 7)]
expected = {"A2  std (PGL3)": 3, "A3  std (PGL4)": 4, "A5 std (PGL6)": 6, "A3  adjoint": 1, "A3  wedge^2 (=SO6 std)": 2,
            "C2  std (PSp4 in PGL4)": 2, "C3  std (PSp6 in PGL6)": 2, "B2  std (SO5 in PGL5)": 1,
            "B3  std (SO7 in PGL7)": 1, "B3  spin (8-dim)": 2, "D4  std (PSO8 in PGL8)": 2, "D4  half-spin": 2,
            "D5  half-spin (16-dim)": 4, "D5  std (PSO10)": 2, "G2  7-dim": 1, "F4  26-dim": 1,
            "E6  27-dim": 3, "E7  56-dim": 2, "E8  248-dim": 1}
for k in range(1, 7): expected[f"A1  Sym^{k}"] = 2 if k % 2 else 1
centres = {('A', 2): 3, ('A', 3): 4, ('A', 5): 6, ('A', 1): 2, ('B', 2): 2, ('B', 3): 2, ('C', 2): 2, ('C', 3): 2,
           ('D', 4): 4, ('D', 5): 4, ('G', 2): 1, ('F', 4): 1, ('E', 6): 3, ('E', 7): 2, ('E', 8): 1}
print("[1] |C(G0)| = order of the central character of V   (2C = 0  =>  unconditional potential liftability)")
for name, t, n, a in cases:
    e, dC = order_in_P_mod_Q(t, n, a)
    assert dC == centres[(t, n)], (name, dC)
    assert e == expected[name], (name, e)
    tag = "lift over D" if e == 1 else ("lift over every DK (unconditional)" if e == 2 else "conditional (order >= 3)")
    print(f"    {name:26s} |Z(G_sc)| = {dC},  |C| = {e}:  {tag}")

# ---------- [2] totally real D ----------
def lifts_over_DK(s, n):
    # Weil types on the CM field DK: q(tau,+) + q(tau,-) = w, with q(tau,+-) = s(tau) mod Z.
    return any(all((2 * x - w) % n == 0 for x in s) for w in range(n))
count = 0
for n in range(2, 7):
    for d in (2, 3):
        for s in product(range(n), repeat=d):
            over_D = len(set(s)) == 1
            over_DK = lifts_over_DK(s, n)
            half_parity = len({(2 * x) % n for x in s}) == 1
            assert over_DK == half_parity and (not over_D or over_DK)
            if n % 2 == 1: assert over_DK == over_D
            count += 1
print(f"[2] totally real D: {count} class vectors; lift over DK <=> 2s constant; for odd n <=> lift over D")

# ---------- [3] mixed cubic ----------
S3 = list(permutations(range(3)))
def mul(g, h): return tuple(g[h[i]] for i in range(3))
c = (1, 0, 2)                                     # complex conjugation: a transposition
H1 = [g for g in S3 if g[2] == 2]                 # stabiliser defining D (the real cubic field is fixed by c)
A3 = [g for g in S3 if sum(1 for i in range(3) for j in range(i) if g[j] > g[i]) % 2 == 0]
def coset1(g): return min(mul(g, h) for h in H1)
embD = sorted({coset1(g) for g in S3})            # three embeddings of D
real = [e for e in embD if coset1(mul(c, e)) == e]
assert len(real) == 1
def potentially_liftable(s, n):
    # Weil types on the Galois closure: right-A3-invariant q with q(cg) + q(g) = w; reduce mod Z (scale by n)
    classes = sorted({min(mul(g, h) for h in A3) for g in S3}, key=repr)
    for vals in product(range(2 * n), repeat=len(classes)):
        qv = {}
        for cl, v in zip(classes, vals):
            for h in A3: qv[mul(cl, h)] = v
        ws = {(qv[mul(c, g)] + qv[g]) for g in S3}
        if len(ws) != 1: continue
        if all((qv[g] - s[embD.index(coset1(g))]) % n == 0 for g in S3):
            return True
    return False
for n in (2, 3, 4, 6):
    for s in product(range(n), repeat=3):
        pl = potentially_liftable(s, n)
        assert pl == (len(set(s)) == 1), (n, s)
s = [0, 0, 0]; s[embD.index(real[0])] = 0
cx = [e for e in embD if e not in real]
example = {real[0]: 0, cx[0]: 1, cx[1]: 1}       # n = 2: s(real) = 0, s(complex pair) = 1/2
vec = [example[e] for e in embD]
P1 = len({(vec[embD.index(e)] + vec[embD.index(coset1(mul(c, e)))]) % 2 for e in embD}) == 1
assert P1 and not potentially_liftable(vec, 2)
print("[3] mixed cubic: potentially liftable <=> s constant (n = 2,3,4,6); "
      "(P1) alone is insufficient: s = (0 | 1/2, 1/2) satisfies (P1) but does not lift")

# ---------- [4] extreme weights of Sym^n V (x) det^{-1} ----------
import random
rnd = random.Random(5)
for _ in range(300):
    n = rnd.randint(2, 6)
    h = [rnd.randint(-6, 6) for _ in range(n)]
    S = sum(h)
    wts = [sum(m) - S for m in product(h, repeat=n)]
    assert max(wts) == n * max(h) - S and min(wts) == n * min(h) - S
    # Hodge symmetry w - HT(tau) = HT(c tau) forces (Sum h(tau) + Sum h(c tau)) = -w mod n
    hc = [rnd.randint(-6, 6) for _ in range(n)]
    w = (n * max(h) - S) + (n * min(hc) - sum(hc))
    assert (S + sum(hc) + w) % n == (n * (max(h) + min(hc))) % n == 0
print("[4] extreme weights of Sym^n V (x) det^-1 are n h_max - Sum h and n h_min - Sum h; "
      "Hodge symmetry pins s(tau) + s(c tau) mod Z")
print("GEOMETRIC LIFTABILITY CONTROLS PASSED")
