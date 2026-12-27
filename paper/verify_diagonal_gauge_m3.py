#!/usr/bin/env python3
"""
Standalone exact verification script for paper/diagonal-gauge-m3.md:
Arbitrary rational diagonal leg changes + overall scalar + GL_d(F_2)^4-orbit
test in the unrescaled normalizing frame Psi_m (and swapped frame Psi_hat_m)
for m = 3 and general all-odd binomial powers m = 2^j - 1.

Verifies symbolically and concretely:
  1. Torus-weight support zero law:
       - U_{i,j,k,l} = 0 whenever i + k != j + l in Psi_m (m = 1..5),
       - U_{i,j,k,l} = 0 whenever i + l != j + k in swapped Psi_hat_3 (m = 3).
  2. Exact fixed-support and opposite-pair identities for m = 1..5:
       - U_{0,0,m-r,m-r} = (-1)^r c_r / binom(m, r),
       - U_{j,i,l,k} = (binom(m,j) binom(m,l) / (binom(m,i) binom(m,k))) U_{i,j,k,l}.
  3. Diagonal-support parity identity for m = 1, 3, 7 (and m = 2, 4, 5):
       - (x^{m-r} y^r)_{i, m-i, i, m-i} == 0 (mod 2) for all 0 <= r <= m - 1,
       - (Psi_m(y^m))_{i,i,i,i} = (-1)^m (odd).
  4. Full m = 3 audit:
       - Symmetries U_{3-i,3-i,3-k,3-k} = U_{i,i,k,k} and U_{k,k,i,i} = U_{i,i,k,k},
       - All 16 fixed-support entries (6 distinct linear forms) and 28 off-support
         entries (14 opposite pairs), plus swapped (2,3) frame,
       - Negative control T_- = x^3 + 2 x^2 y + x y^2 + y^3: gauge-invariant 2x2
         cross-difference v2(U_{0,0,2,2}) + v2(U_{1,1,3,3}) - v2(U_{0,0,3,3})
         - v2(U_{1,1,2,2}) = 1 + 1 - 0 - 0 = 2 != 0 (ruling out ALL arbitrary
         rational diagonal factors + scalar), plus 6 odd opposite off-support pairs,
       - Confirmation that on V_2^(3), the trivial gauge reaches X_4 mod 2.
  5. Algebraic sanity check for the proposed non-diagonal symplectic sum-difference
     frame P_sd on W_3: P_sd B_3 P_sd^T = 2 Omega with det(Omega) = 9 (2-adic unit).

Dependencies: Python 3 standard library + SymPy.
"""

import math
from fractions import Fraction
import sympy as sp


def v2_int(n: int) -> int:
    assert n != 0
    n = abs(int(n))
    k = 0
    while n % 2 == 0:
        n //= 2
        k += 1
    return k


def v2_frac(q) -> float:
    q = Fraction(q)
    if q == 0:
        return math.inf
    return v2_int(q.numerator) - v2_int(q.denominator)


def make_B(m: int) -> sp.Matrix:
    d = m + 1
    B = sp.zeros(d, d)
    for i in range(d):
        B[i, m - i] = ((-1) ** i) * math.comb(m, i)
    return B


def poly_to_4tensor(m: int, k: int):
    d = m + 1
    a, b = m - k, k
    T = [[[[0] * d for _ in range(d)] for _ in range(d)] for _ in range(d)]
    for p13 in range(a + 1):
        c13 = ((-1) ** p13) * math.comb(a, p13)
        for p24 in range(a + 1):
            c24 = ((-1) ** p24) * math.comb(a, p24)
            for p14 in range(b + 1):
                c14 = ((-1) ** p14) * math.comb(b, p14)
                for p23 in range(b + 1):
                    c23 = ((-1) ** p23) * math.comb(b, p23)
                    i = p13 + p14
                    j = p24 + p23
                    kk = (a - p13) + (b - p23)
                    l = (a - p24) + (b - p14)
                    T[i][j][kk][l] += c13 * c24 * c14 * c23
    return T


def apply_4legs(T, A1, A2, A3, A4):
    d = A1.rows
    T1 = [[[[sp.Integer(0)] * d for _ in range(d)] for _ in range(d)] for _ in range(d)]
    for r in range(d):
        for i in range(d):
            if A1[r, i] == 0:
                continue
            c = A1[r, i]
            for j in range(d):
                for k in range(d):
                    for l in range(d):
                        if T[i][j][k][l] != 0:
                            T1[r][j][k][l] += c * T[i][j][k][l]
    T2 = [[[[sp.Integer(0)] * d for _ in range(d)] for _ in range(d)] for _ in range(d)]
    for i in range(d):
        for r in range(d):
            for j in range(d):
                if A2[r, j] == 0:
                    continue
                c = A2[r, j]
                for k in range(d):
                    for l in range(d):
                        if T1[i][j][k][l] != 0:
                            T2[i][r][k][l] += c * T1[i][j][k][l]
    T3 = [[[[sp.Integer(0)] * d for _ in range(d)] for _ in range(d)] for _ in range(d)]
    for i in range(d):
        for j in range(d):
            for r in range(d):
                for k in range(d):
                    if A3[r, k] == 0:
                        continue
                    c = A3[r, k]
                    for l in range(d):
                        if T2[i][j][k][l] != 0:
                            T3[i][j][r][l] += c * T2[i][j][k][l]
    T4 = [[[[sp.Integer(0)] * d for _ in range(d)] for _ in range(d)] for _ in range(d)]
    for i in range(d):
        for j in range(d):
            for k in range(d):
                for r in range(d):
                    val = sp.Integer(0)
                    for l in range(d):
                        if A4[r, l] != 0 and T3[i][j][k][l] != 0:
                            val += A4[r, l] * T3[i][j][k][l]
                    T4[i][j][k][r] = sp.expand(val)
    return T4


def verify_general_identities():
    """Verify support law, fixed-support, opposite-pair, and diagonal parity identities."""
    for m in (1, 2, 3, 4, 5):
        d = m + 1
        B = make_B(m)
        Binv = B.inv()
        A1, A2, A3, A4 = sp.eye(d), Binv.T, sp.eye(d), Binv.T
        for r in range(d):
            Tr = poly_to_4tensor(m, r)
            Ur = apply_4legs(Tr, A1, A2, A3, A4)
            # 1. Fixed-support identity at i = j = 0, k = l
            for k in range(d):
                exp_val = sp.Rational((-1) ** r, math.comb(m, r)) if k == m - r else 0
                assert Ur[0][0][k][k] == exp_val
            # 2. Diagonal-support parity identity on (x^{m-r} y^r)_{i, m-i, i, m-i}
            for i in range(d):
                if r < m:
                    assert Tr[i][m - i][i][m - i] % 2 == 0
                else:
                    assert Ur[i][i][i][i] == (-1) ** m
            # 3. Torus-weight support law (i + k == j + l) and opposite-pair symmetry
            for i in range(d):
                for j in range(d):
                    for k in range(d):
                        for l in range(d):
                            if i + k != j + l:
                                assert Ur[i][j][k][l] == 0
                            ratio = sp.Rational(
                                math.comb(m, j) * math.comb(m, l),
                                math.comb(m, i) * math.comb(m, k),
                            )
                            assert sp.expand(Ur[j][i][l][k] - ratio * Ur[i][j][k][l]) == 0
    # Also verify diagonal-support parity directly for m = 7 (2^3 - 1)
    m = 7
    for r in range(m):
        a, b = m - r, r
        for i in range(m + 1):
            val = sum(
                math.comb(a, s) ** 2 * math.comb(b, i - s) * math.comb(b, m - i - s)
                for s in range(a + 1)
                if 0 <= i - s <= b and 0 <= m - i - s <= b
            )
            assert val % 2 == 0
    print("Verified support law, fixed-support, opposite-pair (m=1..5), and diagonal parity (m=1..5, 7).")


def verify_m3_full():
    B3 = make_B(3)
    B3inv = B3.inv()
    c0, c1, c2, c3 = sp.symbols("c0 c1 c2 c3")
    cs = [c0, c1, c2, c3]

    # Choice (2,4): Psi_3 = I x (B_3^{-1})^T x I x (B_3^{-1})^T
    Us = [apply_4legs(poly_to_4tensor(3, r), sp.eye(4), B3inv.T, sp.eye(4), B3inv.T)
          for r in range(4)]
    U = [[[[sp.expand(sum(cs[r] * Us[r][i][j][k][l] for r in range(4)))
            for l in range(4)] for k in range(4)] for j in range(4)] for i in range(4)]

    # Verify Psi_3(D_3) = X_4 exactly
    D3_subs = {c0: 1, c1: -3, c2: 3, c3: -1}
    for i in range(4):
        for j in range(4):
            for k in range(4):
                for l in range(4):
                    assert U[i][j][k][l].subs(D3_subs) == (1 if (i == j and k == l) else 0)

    # Verify fixed-support symmetries U_{3-i,3-i,3-k,3-k} == U_{i,i,k,k} == U_{k,k,i,i}
    for i in range(4):
        for k in range(4):
            assert sp.expand(U[3 - i][3 - i][3 - k][3 - k] - U[i][i][k][k]) == 0
            assert sp.expand(U[k][k][i][i] - U[i][i][k][k]) == 0

    # Fixed-support entries (16 total, 6 distinct linear forms)
    fixed_forms = {}
    for i in range(4):
        for k in range(4):
            fixed_forms.setdefault(U[i][i][k][k], []).append((i, k))
    assert U[0][0][3][3] == c0
    assert U[0][0][2][2] == -c1 / 3
    assert U[0][0][1][1] == c2 / 3
    assert U[0][0][0][0] == -c3
    assert len(fixed_forms) == 6
    print("\n=== m = 3 fixed-support entries U_{i,i,k,k} (6 distinct linear forms across 16 positions) ===")
    for expr, locs in fixed_forms.items():
        print(f"  {str(expr):28s} at {locs}")

    # Off-support entries (28 nonzero total = 14 opposite pairs)
    pairs = []
    seen = set()
    for i in range(4):
        for j in range(4):
            for k in range(4):
                for l in range(4):
                    if (i == j and k == l) or U[i][j][k][l] == 0:
                        continue
                    if (j, i, l, k) in seen:
                        continue
                    seen.add((i, j, k, l))
                    ratio = sp.Rational(
                        math.comb(3, j) * math.comb(3, l),
                        math.comb(3, i) * math.comb(3, k),
                    )
                    assert sp.expand(U[j][i][l][k] - ratio * U[i][j][k][l]) == 0
                    assert v2_frac(ratio) == 0
                    pairs.append(((i, j, k, l), (j, i, l, k), U[i][j][k][l], ratio))
    assert len(pairs) == 14
    print(f"\n=== m = 3 off-support entries: {2 * len(pairs)} nonzero = {len(pairs)} opposite pairs ===")

    # Check swapped (2,3) frame at m = 3: support law i + l == j + k and fixed-support formula
    Us_23 = [apply_4legs(poly_to_4tensor(3, r), sp.eye(4), B3inv.T, B3inv, sp.eye(4))
             for r in range(4)]
    U23 = [[[[sp.expand(sum(cs[r] * Us_23[r][i][j][k][l] for r in range(4)))
              for l in range(4)] for k in range(4)] for j in range(4)] for i in range(4)]
    for i in range(4):
        for j in range(4):
            for k in range(4):
                for l in range(4):
                    if i + l != j + k:
                        assert U23[i][j][k][l] == 0
    assert U23[0][0][0][0] == c0
    assert U23[0][0][1][1] == -c1 / 3
    assert U23[0][0][2][2] == c2 / 3
    assert U23[0][0][3][3] == -c3
    print("Verified swapped (2,3) frame: support law i + l == j + k and U23_{0,0,r,r} = (-1)^r c_r / binom(3,r).")

    # Negative control: T_- = x^3 + 2 x^2 y + x y^2 + y^3
    Tm_subs = {c0: 1, c1: 2, c2: 1, c3: 1}
    V_Tm = [[v2_frac(U[i][i][k][k].subs(Tm_subs)) for k in range(4)] for i in range(4)]
    assert V_Tm == [
        [0, 0, 1, 0],
        [0, 0, 0, 1],
        [1, 0, 0, 0],
        [0, 1, 0, 0],
    ]
    # Gauge-invariant 2x2 cross-difference (invariant under ALL rational diagonal factors + scalar)
    cross_diff = V_Tm[0][2] + V_Tm[1][3] - V_Tm[0][3] - V_Tm[1][2]
    assert cross_diff == 2
    odd_off_pairs = [
        (t1, Fraction(expr.subs(Tm_subs)), t2, Fraction(U[t2[0]][t2[1]][t2[2]][t2[3]].subs(Tm_subs)))
        for t1, t2, expr, _ in pairs
        if v2_frac(expr.subs(Tm_subs)) == 0
    ]
    assert len(odd_off_pairs) == 6
    print(f"\n=== Negative control T_- = x^3 + 2 x^2 y + x y^2 + y^3 ===")
    print(f"  Fixed-support v2 matrix V_{{i,k}} = {V_Tm}")
    print(f"  Gauge-invariant cross-difference V[0,2] + V[1,3] - V[0,3] - V[1,2] = {cross_diff} != 0")
    print(f"  Odd opposite off-support pairs: {len(odd_off_pairs)}")

    # Verify V_2^(3) already reaches X_4 mod 2 at trivial gauge
    a0, a1, a2, a3 = sp.symbols("a0 a1 a2 a3")
    odd_subs = {c0: 2 * a0 + 1, c1: 2 * a1 + 1, c2: 2 * a2 + 1, c3: 2 * a3 + 1}
    for i in range(4):
        for j in range(4):
            for k in range(4):
                for l in range(4):
                    expr = sp.expand(U[i][j][k][l].subs(odd_subs))
                    poly = sp.Poly(expr, a0, a1, a2, a3)
                    target = 1 if (i == j and k == l) else 0
                    const_term = Fraction(expr.subs({a0: 0, a1: 0, a2: 0, a3: 0}))
                    assert const_term.denominator % 2 == 1 and (const_term.numerator % 2) == target
                    for monom, coeff in poly.terms():
                        if sum(monom) > 0:
                            cf = Fraction(coeff)
                            assert cf.denominator % 2 == 1 and (cf.numerator % 2) == 0

    # Algebraic check of proposed non-diagonal symplectic sum-difference frame P_sd on W_3
    P_sd = sp.Matrix([
        [1, 0, 0,  1],
        [1, 0, 0, -1],
        [0, 1, 1,  0],
        [0, 1, -1, 0],
    ])
    G_sd = P_sd * B3 * P_sd.T
    Omega = G_sd / 2
    assert Omega == sp.Matrix([
        [0, -1, 0,  0],
        [1,  0, 0,  0],
        [0,  0, 0,  3],
        [0,  0, -3, 0],
    ])
    assert int(Omega.det()) == 9 and int(P_sd.det()) == 4
    print("\nVerified algebraic Gram identity for proposed P_sd: P_sd B_3 P_sd^T = 2 Omega, det(Omega) = 9, det(P_sd) = 4.")
    print("\nAll assertions passed.")


if __name__ == "__main__":
    verify_general_identities()
    verify_m3_full()
