#!/usr/bin/env python3
"""Finite replay for the compact SO(7) example, section 6 of ../inner-odd-orthogonal.md.

Python >= 3.8, standard library only.  Run from the repository root:
    python3 -I research/reductive-reciprocity/checks/compact_so7_level_one.py
About 30 s and 15 MB.  Do not run with assertions disabled.

G = SO(E7 (x) Q) is compact at infinity, split at every prime, and G(Z_p) = SO(E7 (x) Z_p) is
hyperspecial for every p.  The genus of E7 has one class, so level-one algebraic modular forms of
weight V_lambda are V_lambda^Gamma with Gamma = SO(E7)(Z) = W(E7)^+.  The script

  1. enumerates W(E7) once (each element exactly once, by canonical left descents),
  2. records the power sums tr(g^k), k = 1..7, of every element of determinant +1,
  3. evaluates irreducible SO(7) characters by the Koike-Terada determinant,
  4. compares dim V_lambda^Gamma with the count predicted by the real label rule of the note.

The predictions use the Chenevier-Lannes list of level-one cuspidal algebraic regular
representations of motivic weight <= 22 as an external cross-check, not as an input of the
theorem.  The replay checks finite group theory and this bookkeeping, not automorphy.
"""
from collections import Counter
from fractions import Fraction
from itertools import combinations
from math import comb, prod

if not __debug__:
    raise RuntimeError("Run without -O, with assertions enabled.")

# --- E7 root system in simple-root coordinates (Bourbaki labels 1..7 -> indices 0..6) ---------
EDGES = [(0, 2), (2, 3), (3, 1), (3, 4), (4, 5), (5, 6)]
N = 7
ADJ = [[] for _ in range(N)]
for a, b in EDGES:
    ADJ[a].append(b)
    ADJ[b].append(a)
CARTAN = [[2 if i == j else (-1 if j in ADJ[i] else 0) for j in range(N)] for i in range(N)]


def pairing(beta, i):
    """(beta, alpha_i) for the simply laced form with (alpha, alpha) = 2."""
    return sum(beta[k] * CARTAN[k][i] for k in range(N))


def positive_roots():
    simple = [tuple(1 if k == i else 0 for k in range(N)) for i in range(N)]
    found, frontier = set(simple), list(simple)
    while frontier:
        new = []
        for beta in frontier:
            for i in range(N):
                if pairing(beta, i) == -1:
                    gamma = tuple(beta[k] + (k == i) for k in range(N))
                    if gamma not in found:
                        found.add(gamma)
                        new.append(gamma)
        frontier = new
    return sorted(found)


POS = positive_roots()
assert len(POS) == 63
assert max(POS, key=sum) == (2, 2, 3, 4, 3, 2, 1)  # highest root of E7
ROOTS = POS + [tuple(-c for c in b) for b in POS]
INDEX = {b: r for r, b in enumerate(ROOTS)}
SIMPLE = [INDEX[tuple(1 if k == i else 0 for k in range(N))] for i in range(N)]


def reflect(beta, i):
    c = pairing(beta, i)
    return tuple(beta[k] - c * (k == i) for k in range(N))


SPERM = [[INDEX[reflect(b, i)] for b in ROOTS] for i in range(N)]

# --- enumerate W(E7), recording power sums of determinant-one elements ---------------------------


def enumerate_power_sums():
    """Counter of (p_1, ..., p_7) over g in W(E7)^+, and the total group order."""
    classes = Counter()
    total = 0
    stack = [(list(range(len(ROOTS))), (1,) * N, 0)]
    while stack:
        perm, x, length = stack.pop()
        total += 1
        if length % 2 == 0:
            p = [0] * 8
            for j in range(N):
                r = SIMPLE[j]
                for k in range(1, 8):
                    r = perm[r]
                    p[k] += ROOTS[r][j]
            classes[tuple(p[1:])] += 1
        # x = w(rho) in fundamental-weight coordinates; i is a left ascent iff x_i > 0.
        for i in range(N):
            xi = x[i]
            if xi <= 0:
                continue
            y = list(x)
            y[i] = -xi
            for k in ADJ[i]:
                y[k] += xi
            if min(k for k in range(N) if y[k] < 0) != i:
                continue  # generate s_i w only from w when i is the least left descent of s_i w
            sp = SPERM[i]
            stack.append(([sp[t] for t in perm], tuple(y), length + 1))
    return classes, total


# --- characters ---------------------------------------------------------------------------------


def elementary_from_power(p):
    """e_0..e_7 of the seven eigenvalues from power sums p_1..p_7 (Newton)."""
    e = [Fraction(1)]
    for k in range(1, 8):
        e.append(sum(Fraction((-1) ** (i - 1)) * e[k - i] * p[i - 1] for i in range(1, k + 1)) / k)
    assert all(v.denominator == 1 for v in e)
    return [int(v) for v in e]


def power_sums(e, upto):
    """p_1..p_upto from e_1..e_7 (Newton, seven variables)."""
    p = [None]
    for k in range(1, upto + 1):
        s = (-1) ** (k - 1) * k * (e[k] if k <= 7 else 0)
        for i in range(1, min(k, 8)):
            s += (-1) ** (i - 1) * e[i] * p[k - i]
        p.append(s)
    return p


def complete_from_power(p, upto):
    h = [Fraction(1)]
    for k in range(1, upto + 1):
        h.append(sum(p[i] * h[k - i] for i in range(1, k + 1)) / k)
    assert all(v.denominator == 1 for v in h)
    return [int(v) for v in h]


def det(m):
    n = len(m)
    if n == 0:
        return 1
    if n == 1:
        return m[0][0]
    return sum((-1) ** j * m[0][j] * det([row[:j] + row[j + 1:] for row in m[1:]]) for j in range(n))


def so7_character(lam, h):
    """Koike-Terada: o_lambda = det(h_{lam_i - i + j} - h_{lam_i - i - j}), lam a partition, len <= 3."""
    parts = [a for a in lam if a > 0]

    def H(k):
        return h[k] if k >= 0 else 0

    m = [[H(parts[i] - (i + 1) + (j + 1)) - H(parts[i] - (i + 1) - (j + 1)) for j in range(len(parts))]
         for i in range(len(parts))]
    return det(m)


RHO = (Fraction(5, 2), Fraction(3, 2), Fraction(1, 2))


def weyl_dimension(lam):
    l = [lam[i] + RHO[i] for i in range(3)]
    num = prod(l[i] ** 2 - l[j] ** 2 for i, j in combinations(range(3), 2)) * prod(l)
    den = prod(RHO[i] ** 2 - RHO[j] ** 2 for i, j in combinations(range(3), 2)) * prod(RHO)
    q = num / den
    assert q.denominator == 1
    return int(q)


# --- the label rule and the external list -------------------------------------------------------
# Level-one cuspidal algebraic regular representations of GL_m over Q of motivic weight <= 22
# (Chenevier-Lannes), with their doubled eigenvalues at infinity and sign (+1 orthogonal, -1 symplectic).
CL_LIST = {
    "1": ((0,), +1), "Sym2D11": ((22, 0, -22), +1),
    "D11": ((11, -11), -1), "D15": ((15, -15), -1), "D17": ((17, -17), -1),
    "D19": ((19, -19), -1), "D21": ((21, -21), -1),
    "D19,7": ((19, 7, -7, -19), -1), "D21,5": ((21, 5, -5, -21), -1),
    "D21,9": ((21, 9, -9, -21), -1), "D21,13": ((21, 13, -13, -21), -1),
}


def arthur_parameters(doubled_tau):
    """All psi = sum pi_i[d_i] for split SO(7) (dual Sp(6)) built from CL_LIST whose doubled
    infinitesimal character is {+-tau_j}.  Complete for |doubled weights| <= 21 given the list."""
    target = sorted([t for t in doubled_tau] + [-t for t in doubled_tau])
    blocks = []
    for name, (eig, sign) in CL_LIST.items():
        for d in range(1, 7):
            if len(eig) * d > 6 or sign * (-1) ** (d - 1) != -1:
                continue
            shifted = tuple(sorted(t + d - 1 - 2 * k for t in eig for k in range(d)))
            if all(x in target for x in shifted):
                blocks.append(((name, d), shifted))
    found = []
    for r in range(1, 4):
        for choice in combinations(blocks, r):
            names = [c[0][0] for c in choice]
            if len(set(names)) < r:
                continue  # distinct cuspidal blocks only (multiplicity-free, regular)
            if sorted(x for c in choice for x in c[1]) == target:
                found.append(tuple(c[0] for c in choice))
    return found


def compact_label_ok(blocks, doubled_tau):
    """Compact SO(2n+1)(R): label eps_j = (-1)^(n+1-j) on the j-th largest weight (Taibi 3.1.1).

    A generic parameter unramified everywhere occurs at level one iff every global block has
    product +1 of these signs.
    """
    n = len(doubled_tau)
    position = {t: j + 1 for j, t in enumerate(doubled_tau)}
    return all(sum(n + 1 - position[t] for t in block) % 2 == 0 for block in blocks)


def predicted_dimension(lam):
    """Return (prediction, parameters).  Only generic parameters are allowed in the test set."""
    doubled = tuple(2 * lam[i] + int(2 * RHO[i]) for i in range(3))
    assert doubled[0] > doubled[1] > doubled[2] > 0
    params = arthur_parameters(doubled)
    assert all(d == 1 for psi in params for (_, d) in psi), ("nongeneric parameter present", lam, params)
    count = 0
    for psi in params:
        blocks = [[t for t in CL_LIST[name][0] if t > 0] for (name, _) in psi]
        count += compact_label_ok(blocks, doubled)
    return count, params


def main():
    classes, total = enumerate_power_sums()
    assert total == 2903040, total
    assert sum(classes.values()) == 1451520
    order = 1451520
    data = []
    for p, count in classes.items():
        e = elementary_from_power(p)
        pk = power_sums(e, 14)
        assert pk[1:8] == list(p)
        data.append((count, complete_from_power(pk, 14)))
    print(f"W(E7) order {total}; determinant-one characteristic polynomials: {len(classes)}")

    def invariant_dim(character):
        s = sum(count * character(h) for count, h in data)
        assert s % order == 0
        return s // order

    # Sanity: Molien counts for Sym^k (degrees 2,6,8,10,12,14,18; no odd invariants below 63).
    molien = {k: invariant_dim(lambda h, k=k: h[k]) for k in range(1, 13)}
    expected = {1: 0, 2: 1, 3: 0, 4: 1, 5: 0, 6: 2, 7: 0, 8: 3, 9: 0, 10: 4, 11: 0, 12: 6}
    assert molien == expected, molien
    print("Molien counts Sym^k, k<=12:", molien)

    for lam in [(0, 0, 0), (1, 0, 0), (1, 1, 0), (2, 1, 0), (1, 1, 1), (7, 4, 3), (8, 8, 3)]:
        h_id = [comb(k + 6, 6) for k in range(15)]
        assert so7_character(lam, h_id) == weyl_dimension(lam)
    assert invariant_dim(lambda h: so7_character((0, 0, 0), h)) == 1
    assert invariant_dim(lambda h: so7_character((1, 0, 0), h)) == 0

    tests = [
        # (lambda, description); prediction from the label rule over the external list
        ((7, 4, 3), "D19,7 + D11      blocks {1,3},{2}"),
        ((7, 6, 3), "D19,7 + D15      blocks {1,3},{2}"),
        ((8, 7, 2), "D21,5 + D17      blocks {1,3},{2}"),
        ((8, 6, 2), "D21,5 + D15      blocks {1,3},{2}"),
        ((8, 4, 2), "D21,5 + D11      blocks {1,3},{2}"),
        ((8, 6, 4), "D21,9 + D15      blocks {1,3},{2}"),
        ((8, 7, 4), "D21,9 + D17      blocks {1,3},{2}"),
        ((8, 7, 6), "D21,13 + D17     blocks {1,3},{2}"),
        ((7, 6, 5), "D19 + D15 + D11  blocks {1},{2},{3}"),
        ((8, 7, 5), "D21 + D17 + D11  blocks {1},{2},{3}"),
        ((8, 6, 5), "D21 + D15 + D11  blocks {1},{2},{3}"),
        ((8, 8, 3), "D19,7 + D21      blocks {2,3},{1}"),
        ((8, 5, 5), "D21,13 + D11     blocks {1,2},{3}"),
        ((7, 7, 3), "D19,7 + D17      blocks {1,3},{2}"),
        ((8, 8, 2), "D21,5 + D19      blocks {1,3},{2}"),
        ((8, 4, 4), "D21,9 + D11      blocks {1,3},{2}"),
        ((8, 8, 4), "D21,9 + D19      blocks {1,3},{2}"),
        ((8, 6, 6), "D21,13 + D15     blocks {1,3},{2}"),
        ((8, 8, 6), "D21,13 + D19     blocks {1,3},{2}"),
        ((6, 6, 5), "D17 + D15 + D11  blocks {1},{2},{3}"),
        ((8, 8, 7), "D21 + D19 + D15  blocks {1},{2},{3}"),
        ((8, 4, 3), "no candidate"),
        ((5, 4, 3), "no candidate"),
    ]
    print("lambda      dim V^Gamma  predicted  parameter")
    for lam, text in tests:
        got = invariant_dim(lambda h, lam=lam: so7_character(lam, h))
        want, params = predicted_dimension(lam)
        print(f"{str(lam):11} {got:11d}  {want:9d}  {text}")
        assert got == want, (lam, got, want)
    print("All compact SO(7) level-one checks passed.")


if __name__ == "__main__":
    main()
