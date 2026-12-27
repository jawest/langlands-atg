#!/usr/bin/env python3
"""
Standalone exact verification script for paper/diagonal-gauge-m3.md:
Diagonal power-of-two gauges fixing X_4 on the full m = 3 equivariant space E_3
(and general all-odd binomial powers m = 2^j - 1).

Verifies symbolically and concretely:
  1. For m = 3 in the unrescaled normalizing frame Psi_3 = I otimes (B_3^{-1})^T
     otimes I otimes (B_3^{-1})^T (where Psi_3(D_3) = X_4):
       - All 16 fixed-support entries U_{i,i,k,k}(c) as exact linear forms,
         in particular U_{0,0,3-r,3-r} = (-1)^r c_r / binom(3, r) (r = 0..3).
       - All 28 nonzero off-support entries U_{i,j,k,l}(c) and their partition
         into 14 opposite pairs {(i,j,k,l), (j,i,l,k)} satisfying the exact
         symmetry identity U_{j,i,l,k} = (binom(3,j) binom(3,l)) /
         (binom(3,i) binom(3,k)) * U_{i,j,k,l}, hence identical 2-adic valuation.
  2. The same exact fixed-support formula U_{0,0,m-r,m-r} = (-1)^r c_r / binom(m,r)
     and opposite-pair symmetry U_{j,i,l,k} = (binom(m,j) binom(m,l)) /
     (binom(m,i) binom(m,k)) * U_{i,j,k,l} for all m in {1, 2, 3, 4, 5}, plus
     the swapped (2,3) frame at m = 3.
  3. Explicit audit of the old failing example T_- = x^3 + 2 x^2 y + x y^2 + y^3,
     showing its obstruction is already on the fixed support (at 4 entries
     including (0,0,2,2) -> -2/3 vs (0,0,3,3) -> 1) and also on opposite
     off-support pairs (e.g. (0,1,3,2) -> -5/9, (1,0,2,3) -> -5, both odd).
  4. Confirmation that on V_2^(3) (all c_r odd units), all 16 fixed-support
     entries are odd units and all 28 off-support entries are already even
     (so the trivial gauge lambda = mu = 0 already reaches X_4 mod 2).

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
    """Verify fixed-support and opposite-pair identities for m = 1, 2, 3, 4, 5."""
    for m in (1, 2, 3, 4, 5):
        d = m + 1
        B = make_B(m)
        Binv = B.inv()
        A1, A2, A3, A4 = sp.eye(d), Binv.T, sp.eye(d), Binv.T
        for r in range(d):
            Ur = apply_4legs(poly_to_4tensor(m, r), A1, A2, A3, A4)
            # 1. Fixed-support identity at i = j = 0, k = l
            for k in range(d):
                exp_val = sp.Rational((-1) ** r, math.comb(m, r)) if k == m - r else 0
                assert Ur[0][0][k][k] == exp_val
            # 2. Opposite-pair symmetry across all d^4 entries
            for i in range(d):
                for j in range(d):
                    for k in range(d):
                        for l in range(d):
                            ratio = sp.Rational(
                                math.comb(m, j) * math.comb(m, l),
                                math.comb(m, i) * math.comb(m, k),
                            )
                            assert sp.expand(Ur[j][i][l][k] - ratio * Ur[i][j][k][l]) == 0
    print("Verified fixed-support and opposite-pair identities identically for m = 1, 2, 3, 4, 5.")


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

    # Verify Psi_3(D_3) = X_4 exactly (D_3 has c = (1, -3, 3, -1))
    D3_subs = {c0: 1, c1: -3, c2: 3, c3: -1}
    for i in range(4):
        for j in range(4):
            for k in range(4):
                for l in range(4):
                    target = 1 if (i == j and k == l) else 0
                    assert U[i][j][k][l].subs(D3_subs) == target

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
                    assert v2_frac(ratio) == 0  # odd 2-adic unit!
                    pairs.append(((i, j, k, l), (j, i, l, k), U[i][j][k][l], ratio))
    assert len(pairs) == 14
    print(f"\n=== m = 3 off-support entries: {2 * len(pairs)} nonzero entries = {len(pairs)} opposite pairs ===")
    for t1, t2, expr, ratio in pairs:
        print(f"  {t1} <-> {t2} (ratio {str(ratio):>3s}): {expr}")

    # Check swapped (2,3) frame at m = 3
    Us_23 = [apply_4legs(poly_to_4tensor(3, r), sp.eye(4), B3inv.T, B3inv, sp.eye(4))
             for r in range(4)]
    U23 = [[[[sp.expand(sum(cs[r] * Us_23[r][i][j][k][l] for r in range(4)))
              for l in range(4)] for k in range(4)] for j in range(4)] for i in range(4)]
    assert U23[0][0][0][0] == c0
    assert U23[0][0][1][1] == -c1 / 3
    assert U23[0][0][2][2] == c2 / 3
    assert U23[0][0][3][3] == -c3
    print("\nVerified swapped (2,3) frame gives U23_{0,0,r,r} = (-1)^r c_r / binom(3,r).")

    # Audit old failing example T_- = x^3 + 2 x^2 y + x y^2 + y^3
    Tm_subs = {c0: 1, c1: 2, c2: 1, c3: 1}
    fixed_v2_Tm = {(i, k): (Fraction(U[i][i][k][k].subs(Tm_subs)),
                            v2_frac(U[i][i][k][k].subs(Tm_subs)))
                   for i in range(4) for k in range(4)}
    bad_fixed = [(loc, val, v) for loc, (val, v) in fixed_v2_Tm.items() if v != 0]
    assert len(bad_fixed) == 4
    assert fixed_v2_Tm[(0, 3)] == (Fraction(1, 1), 0)
    assert fixed_v2_Tm[(0, 2)] == (Fraction(-2, 3), 1)
    # Also check odd off-support opposite pairs on T_-
    odd_off_pairs = []
    for t1, t2, expr, _ in pairs:
        v1 = Fraction(expr.subs(Tm_subs))
        v2_val = Fraction(U[t2[0]][t2[1]][t2[2]][t2[3]].subs(Tm_subs))
        if v1 != 0 and v2_frac(v1) == 0:
            assert v2_frac(v2_val) == 0
            odd_off_pairs.append((t1, v1, t2, v2_val))
    assert len(odd_off_pairs) == 6
    print(f"\n=== Old failing example T_- = x^3 + 2 x^2 y + x y^2 + y^3 ===")
    print(f"  Fixed-support entries with v2 != 0 (out of 16): {len(bad_fixed)} -> {bad_fixed}")
    print(f"  Odd opposite off-support pairs (out of 14): {len(odd_off_pairs)}")
    for t1, v1, t2, v2_val in odd_off_pairs:
        print(f"    {t1} -> {v1},  {t2} -> {v2_val}")

    # Verify that on V_2^(3) (c_r = 2 a_r + 1), all 16 fixed entries are odd and all 28 off-support entries are even
    a0, a1, a2, a3 = sp.symbols("a0 a1 a2 a3")
    odd_subs = {c0: 2 * a0 + 1, c1: 2 * a1 + 1, c2: 2 * a2 + 1, c3: 2 * a3 + 1}
    for i in range(4):
        for j in range(4):
            for k in range(4):
                for l in range(4):
                    expr = sp.expand(U[i][j][k][l].subs(odd_subs))
                    poly = sp.Poly(expr, a0, a1, a2, a3)
                    # Check constant term and all linear coefficients mod 2
                    target = 1 if (i == j and k == l) else 0
                    const_term = Fraction(expr.subs({a0: 0, a1: 0, a2: 0, a3: 0}))
                    assert const_term.denominator % 2 == 1 and (const_term.numerator % 2) == target
                    for monom, coeff in poly.terms():
                        if sum(monom) > 0:
                            cf = Fraction(coeff)
                            assert cf.denominator % 2 == 1 and (cf.numerator % 2) == 0
    print("\nConfirmed: on V_2^(3) (all c_r odd units), all 16 fixed entries are odd and all 28 off-support entries are even (lambda = mu = 0 already succeeds).")
    print("\nAll assertions passed.")


if __name__ == "__main__":
    verify_general_identities()
    verify_m3_full()
