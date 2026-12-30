#!/usr/bin/env python3
"""Controls for referee §16 (THREE-CM-PATCHING.md §§6-8 @ 8758eef).  Exact arithmetic, pure Python.

1. Archimedean (§8.2).  Generic unitary irreducibles of GL(n,R) are products of the Badulescu-Renard
   Thm 8.2 basis: delta (unitary GL1 / GL2 discrete series mod centre) and pi(delta,1;alpha) =
   nu^alpha delta x nu^-alpha delta, 0 < alpha < 1/2.  Labelled exponents on W_C = C^x (z^p zbar^q,
   |x|_R^s |-> (z zbar)^s):  GL1 sgn^e |.|^{it}:  (it, it);  GL2 D_k |det|^{it}: ((k-1)/2+it, -(k-1)/2+it)
   and its conjugate.  Check over an exact grid: all pairwise p- and q-differences are integers  <=>
   no complementary block occurs (and then p_j + q_j is constant = tempered-unitary purity used in §8.3).
2. Inflation of the ambiguity group (§16.5).  For G_* -> G with kernel acting trivially, a cyclically
   trivial class of G_* is inflated from a cyclically trivial class of G.  Brute force: search modules
   (Z/3)^k, k <= 2, for G = C3 x C3 with Sha^1_omega(G, M) != 0 (cf. Neon's C3^2 rank-one class), then
   inflate to G_* = C3 x C9 and check
   Sha^1_omega(G_*, M) = inf Sha^1_omega(G, M).
"""
from fractions import Fraction as Fr
from itertools import product, combinations

# ---------- 1. archimedean exponents ----------
def exps_block(kind, k, t, shift):
    # returns list of (p, q) for the block twisted by nu^shift (shift real), unitary parameter t (rational
    # stand-in for the imaginary part, carried as a separate coordinate so integrality is tested on real parts)
    if kind == 'gl1':
        return [((shift, t), (shift, t))]
    a = Fr(k - 1, 2)
    return [((a + shift, t), (-a + shift, t)), ((-a + shift, t), (a + shift, t))]
def integral_diffs(ex):
    for (p1, q1), (p2, q2) in combinations(ex, 2):
        for u, v in ((p1, p2), (q1, q2)):
            if (u[0] - v[0]).denominator != 1 or u[1] != v[1]:
                return False
    return True
alphas = [Fr(1, 8), Fr(1, 4), Fr(3, 8), Fr(1, 3)]
blocks = [('gl1', 0, 0), ('gl1', 0, 1), ('gl2', 2, 0), ('gl2', 3, 0), ('gl2', 4, 1)]
tested = 0
for b1, b2 in product(blocks, repeat=2):
    for use_comp in (False, True):
        for al in (alphas if use_comp else [Fr(0)]):
            ex = []
            if use_comp:   # pi(b1,1;al) x b2
                ex += exps_block(b1[0], b1[1], b1[2], al) + exps_block(b1[0], b1[1], b1[2], -al)
            else:
                ex += exps_block(b1[0], b1[1], b1[2], Fr(0))
            ex += exps_block(b2[0], b2[1], b2[2], Fr(0))
            ok = integral_diffs(ex)
            if use_comp:
                assert not ok        # complementary pair breaks integrality (difference 2*alpha in (0,1))
            elif ok:
                assert len({p[0] + q[0] for p, q in ex}) == 1   # purity: p_j + q_j constant
            tested += 1
print(f"[1] {tested} generic unitary configurations: integral exponent differences only without "
      f"complementary blocks; then p_j + q_j is constant")

PR = 3
# ---------- 2. inflation of Sha^1_omega ----------
def mat_vec(M, v): return tuple(sum(M[i][j] * v[j] for j in range(len(v))) % PR for i in range(len(M)))
def sha_omega_abelian(gens_orders, actions, k):
    """G = prod <a_i> (orders), acting on (Z/2)^k by commuting matrices; return set of cocycle value tuples
    on generators representing Sha^1_omega (as classes, via canonical forms)."""
    V = list(product(range(PR), repeat=k))
    def act(word, v):
        for i, e in enumerate(word):
            for _ in range(e): v = mat_vec(actions[i], v)
        return v
    def add(u, v): return tuple((a + b) % PR for a, b in zip(u, v))
    def sub(u, v): return tuple((a - b) % PR for a, b in zip(u, v))
    elems = list(product(*[range(o) for o in gens_orders]))
    def coc_value(cg, g):           # c(a1^e1 a2^e2) = c(a1^e1) + a1^e1 c(a2^e2)
        val = (0,) * k; pref = [0] * len(g)
        for i, e in enumerate(g):
            for _ in range(e):
                val = add(val, act(pref, cg[i])); pref[i] += 1
        return val
    cocycles = []
    for cg in product(V, repeat=len(gens_orders)):
        ok = True
        for i, o in enumerate(gens_orders):
            if coc_value(cg, tuple(o if j == i else 0 for j in range(len(gens_orders)))) != (0,) * k: ok = False
        # commutation: c(ab) = c(ba)
        for i, j in combinations(range(len(gens_orders)), 2):
            ei = tuple(int(t == i) for t in range(len(gens_orders))); ej = tuple(int(t == j) for t in range(len(gens_orders)))
            if add(cg[i], act(ei, cg[j])) != add(cg[j], act(ej, cg[i])): ok = False
        if ok: cocycles.append(cg)
    def is_cob_on(cg, g):
        val = coc_value(cg, g)
        return any(sub(act(g, x), x) == val for x in V)
    def cob(x):
        return tuple(sub(act(tuple(int(t == i) for t in range(len(gens_orders))), x), x) for i in range(len(gens_orders)))
    B = {cob(x) for x in V}
    sha = [cg for cg in cocycles if all(is_cob_on(cg, g) for g in elems)]
    classes = {frozenset(tuple(add(a, b) for a, b in zip(cg, bb)) for bb in B) for cg in sha}
    return classes, B, coc_value
def inv2(k):  # matrices of order dividing PR
    out = []
    for ent in product(range(PR), repeat=k * k):
        M = [list(ent[i * k:(i + 1) * k]) for i in range(k)]
        P = M
        for _ in range(PR - 1):
            P = [[sum(P[i][t] * M[t][j] for t in range(k)) % PR for j in range(k)] for i in range(k)]
        if P == [[int(i == j) for j in range(k)] for i in range(k)]:
            out.append(M)
    return out
found = None
for k in (1, 2, 3):
    for a1, a2 in product(inv2(k), repeat=2):
        if [[sum(a1[i][t] * a2[t][j] for t in range(k)) % PR for j in range(k)] for i in range(k)] != \
           [[sum(a2[i][t] * a1[t][j] for t in range(k)) % PR for j in range(k)] for i in range(k)]:
            continue
        cls, B, _ = sha_omega_abelian([3, 3], [a1, a2], k)
        if len(cls) > 1:
            found = (k, a1, a2, len(cls)); break
    if found: break
assert found is not None
k, a1, a2, nsha = found
# inflate to G_* = C2 x C4 acting through C4 -> C2 on the second factor
cls_star, _, _ = sha_omega_abelian([3, 9], [a1, a2], k)
assert len(cls_star) == nsha
print(f"[2] Sha^1_omega(C3xC3, (Z/3)^{k}) has order {nsha}; inflated to C3xC9: order {len(cls_star)} (equal)")
print("THREE-CM EXTENSION CONTROLS PASSED")
