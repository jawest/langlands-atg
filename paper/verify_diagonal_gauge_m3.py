#!/usr/bin/env python3
"""
Standalone exact verification script for paper/diagonal-gauge-m3.md:
  Part A (Passes 6-7): Arbitrary rational diagonal leg changes + overall scalar
      + GL_d(F_2)^4-orbit test in the unrescaled normalizing frames Psi_m and
      swapped Psi_hat_m for m = 3 and general all-odd binomial powers m = 2^j - 1.
  Part B (Pass 8):
    1. Independent exact verification of the non-diagonal symplectic
       sum-and-difference frame P_sd at m = 3:
         - Exact Z_(2)-lattice Lambda_3^sd = <H3, J3, D3, 2 x^2 y>_{Z_(2)}
           via full 256-row Z-HNF and the 4x4 unit-minor witness on
           (0,0,0,0), (0,0,1,1), (0,0,2,2), (0,1,0,1) (det = 1),
         - Exhaustive 15-class 12|34 F_2-rank histogram {1:1, 3:1, 4:1, 6:2,
           7:2, 16:8}, unique orbit hit D_3, and strict containment
           P_3^sd subsetneq V_2^(3) (missing T_+ = (1,1,1,1)).
    2. Frame-independent Clebsch-Gordan eigenvalue necessary test for arbitrary
       rational paired changes (P, P^{-T}, Q, Q^{-T}) aiming directly at X_4:
         - Exact symbolic minimal polynomials and multiplicities (7, 5, 3, 1)
           for both Flat_{13|24}(Psi_3(T(c))) and Flat_{14|23}(Psi_3(T(c))),
         - Verification on survivors (J_3 on 13|24 alone; H_3+J_3, T_-=(1,2,1,1),
           H_3+J_3+2D_3 on both flattenings), non-survivor 2x^3+x^2y+xy^2+2y^3,
           and leg-1 contraction determinants separating T_- from H_3+J_3.
  Part C (Pass 9):
    1. Partial-trace no-enlargement theorem for arbitrary rational paired
       changes reaching X_4 directly at m = 3:
         - Symbolic verification ptrace1(F^r) = ptrace2(F^r) = (tr(F^r)/4) I_4
           (r = 1, 2) and tr(F)/4 = c_0 - c_3 + (c_2 - c_1)/3,
         - Exact checks on T_- = (1,2,1,1) and H_3+J_3+2D_3 = (3,-6,6,-1) for
           both odd scalar classes gamma = 4t + 1 and gamma = 4t + 3 (and
           concrete gamma = +1, -1),
         - Symbolic proof that tr(A^2) == 2 (mod 4) and tr(F^2) == 8 (mod 16)
           for all odd c_0, c_3 and even c_1, c_2.
    2. Partial-trace & mod-2 rank constraints for nonidentity orbit target M x N:
         - Solvability of U*X + X*U = I_4 over F_2 across all 5 nilpotent
           Jordan types (only (2,2) and (4) survive),
         - Exact F_2-ranks of M x N + I_16 for {(2,2), (4)}^2 (8 for (2,2)x(2,2),
           12 whenever a (4)-block appears), eliminating type (4) on all of E_3
           and eliminating the entire pairing plane Pi_3 \ U_2^(3).

Dependencies: Python 3 standard library + SymPy.
"""

import math
from collections import Counter
from fractions import Fraction
import sympy as sp
from sympy.matrices.normalforms import hermite_normal_form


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


def gf2_rank(rows) -> int:
    R = [row[:] for row in rows]
    nrows, ncols = len(R), len(R[0])
    rank = 0
    for col in range(ncols):
        piv = next((r for r in range(rank, nrows) if R[r][col] == 1), None)
        if piv is None:
            continue
        R[rank], R[piv] = R[piv], R[rank]
        for r in range(nrows):
            if r != rank and R[r][col] == 1:
                R[r] = [a ^ b for a, b in zip(R[r], R[rank])]
        rank += 1
    return rank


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
            for k in range(d):
                exp_val = sp.Rational((-1) ** r, math.comb(m, r)) if k == m - r else 0
                assert Ur[0][0][k][k] == exp_val
            for i in range(d):
                if r < m:
                    assert Tr[i][m - i][i][m - i] % 2 == 0
                else:
                    assert Ur[i][i][i][i] == (-1) ** m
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
    print("[Part A] Verified support law, fixed-support, opposite-pair (m=1..5), and diagonal parity (m=1..5, 7).")


def verify_m3_diagonal():
    B3 = make_B(3)
    B3inv = B3.inv()
    c0, c1, c2, c3 = sp.symbols("c0 c1 c2 c3")
    cs = [c0, c1, c2, c3]

    Us = [apply_4legs(poly_to_4tensor(3, r), sp.eye(4), B3inv.T, sp.eye(4), B3inv.T)
          for r in range(4)]
    U = [[[[sp.expand(sum(cs[r] * Us[r][i][j][k][l] for r in range(4)))
            for l in range(4)] for k in range(4)] for j in range(4)] for i in range(4)]

    D3_subs = {c0: 1, c1: -3, c2: 3, c3: -1}
    for i in range(4):
        for j in range(4):
            for k in range(4):
                for l in range(4):
                    assert U[i][j][k][l].subs(D3_subs) == (1 if (i == j and k == l) else 0)

    for i in range(4):
        for k in range(4):
            assert sp.expand(U[3 - i][3 - i][3 - k][3 - k] - U[i][i][k][k]) == 0
            assert sp.expand(U[k][k][i][i] - U[i][i][k][k]) == 0

    assert U[0][0][3][3] == c0 and U[0][0][2][2] == -c1 / 3
    assert U[0][0][1][1] == c2 / 3 and U[0][0][0][0] == -c3

    # Swapped (2,3) frame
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
    assert (U23[0][0][0][0], U23[0][0][1][1], U23[0][0][2][2], U23[0][0][3][3]) == (c0, -c1 / 3, c2 / 3, -c3)

    # Negative control T_- = x^3 + 2 x^2 y + x y^2 + y^3
    Tm_subs = {c0: 1, c1: 2, c2: 1, c3: 1}
    V_Tm = [[v2_frac(U[i][i][k][k].subs(Tm_subs)) for k in range(4)] for i in range(4)]
    assert V_Tm == [[0, 0, 1, 0], [0, 0, 0, 1], [1, 0, 0, 0], [0, 1, 0, 0]]
    assert V_Tm[0][2] + V_Tm[1][3] - V_Tm[0][3] - V_Tm[1][2] == 2
    print("[Part A] Verified m=3 fixed/off-support tables, swapped frame, and T_- cross-difference = 2.")
    return Us


def verify_m3_Psd():
    """Exact verification of the symplectic sum-and-difference frame P_sd at m = 3."""
    B3 = make_B(3)
    B3inv = B3.inv()
    P_sd = sp.Matrix([
        [1, 0, 0,  1],
        [1, 0, 0, -1],
        [0, 1, 1,  0],
        [0, 1, -1, 0],
    ])
    Omega = (P_sd * B3 * P_sd.T) / 2
    assert int(Omega.det()) == 9 and int(P_sd.det()) == 4

    A1 = P_sd
    A2 = P_sd.inv().T * B3inv.T
    A3 = P_sd
    A4 = P_sd.inv().T * B3inv.T
    mon_sd = [apply_4legs(poly_to_4tensor(3, r), A1, A2, A3, A4) for r in range(4)]
    tuples = [(i, j, k, l) for i in range(4) for j in range(4) for k in range(4) for l in range(4)]
    t2idx = {t: idx for idx, t in enumerate(tuples)}

    # Basis {H3, J3, D3, 2 x^2 y}
    basis_coeffs = [
        [1, 0, 0, 0],      # H3
        [0, 0, 0, 1],      # J3
        [1, -3, 3, -1],    # D3
        [0, 2, 0, 0],      # 2 x^2 y
    ]
    basis_flat = [
        [sum(bc[r] * mon_sd[r][i][j][k][l] for r in range(4)) for (i, j, k, l) in tuples]
        for bc in basis_coeffs
    ]
    for vec in basis_flat:
        assert min(v2_frac(Fraction(x)) for x in vec if x != 0) == 0

    # Unit-minor witness on (0,0,0,0), (0,0,1,1), (0,0,2,2), (0,1,0,1)
    wit_rows = [(0, 0, 0, 0), (0, 0, 1, 1), (0, 0, 2, 2), (0, 1, 0, 1)]
    M_wit = sp.Matrix(4, 4, lambda r, c: basis_flat[c][t2idx[wit_rows[r]]])
    expected_9M = sp.Matrix([
        [0, -9, 9, -9],
        [9,  0, 9,  9],
        [0,  0, 9, -3],
        [0,  0, 0,  9],
    ])
    assert 9 * M_wit == expected_9M
    assert M_wit.det() == 1

    # Full 256-row exact Z-HNF cross-check in {H3, J3, D3, x^2 y}
    Q_hjd = sp.Matrix([
        [1, 0,  1, 0],
        [0, 0, -3, 1],
        [0, 0,  3, 0],
        [0, 1, -1, 0],
    ])
    M_mon = sp.Matrix(256, 4, lambda r, c: mon_sd[c][tuples[r][0]][tuples[r][1]][tuples[r][2]][tuples[r][3]])
    M_hjd = M_mon * Q_hjd
    N0 = 1
    for r in range(256):
        for c in range(4):
            N0 = math.lcm(N0, Fraction(M_hjd[r, c]).denominator)
    M_int = sp.Matrix(256, 4, lambda r, c: int(N0 * Fraction(M_hjd[r, c])))
    L_hnf = (sp.Rational(1, N0) * hermite_normal_form(M_int.T).T).inv()
    D_exp = sp.diag(1, 1, 1, 2)
    U1, U2 = D_exp.inv() * L_hnf, L_hnf.inv() * D_exp
    assert all(Fraction(U1[r, c]).denominator % 2 == 1 for r in range(4) for c in range(4))
    assert all(Fraction(U2[r, c]).denominator % 2 == 1 for r in range(4) for c in range(4))

    # Exhaustive 15-class 12|34 F_2-rank histogram
    basis_mod2 = [[Fraction(x).numerator % 2 for x in vec] for vec in basis_flat]
    hist = Counter()
    rank1_classes = []
    for mask in range(1, 16):
        bits = [(mask >> b) & 1 for b in range(4)]
        vec = [0] * 256
        for b, bit in enumerate(bits):
            if bit:
                for idx in range(256):
                    vec[idx] ^= basis_mod2[b][idx]
        mat = [vec[r * 16:(r + 1) * 16] for r in range(16)]
        rk = gf2_rank(mat)
        hist[rk] += 1
        if rk == 1:
            rank1_classes.append(bits)
    assert dict(hist) == {1: 1, 3: 1, 4: 1, 6: 2, 7: 2, 16: 8}
    assert rank1_classes == [[0, 0, 1, 0]]  # only D_3!

    # Confirm T_+ = (1,1,1,1) in V_2^(3) fails P_sd (in fact lies in Lambda_3^sd but fails mod 2!)
    Tplus_sd = [sum(mon_sd[r][i][j][k][l] for r in range(4)) for (i, j, k, l) in tuples]
    assert min(v2_frac(Fraction(x)) for x in Tplus_sd if x != 0) == 0  # integral (c1 = c2 = 1)
    assert Fraction(Tplus_sd[t2idx[(0, 1, 0, 1)]]) == Fraction(1, 1)  # odd off-support entry -> fails X_4 mod 2!
    print("[Part B.1] Verified P_sd: Lambda_3^sd = <H3,J3,D3,2x^2y>_{Z_(2)}, det(M_wit)=1, histogram={1:1,3:1,4:1,6:2,7:2,16:8}, unique hit D_3.")


def verify_m3_eigenvalue_test(Us):
    """Exact verification of the 13|24 and 14|23 Clebsch-Gordan eigenvalue necessary tests."""
    c0, c1, c2, c3 = sp.symbols("c0 c1 c2 c3")
    cs = [c0, c1, c2, c3]

    F13_basis = [sp.Matrix(16, 16, lambda row, col: Us[r][row // 4][col // 4][row % 4][col % 4]) for r in range(4)]
    F14_basis = [sp.Matrix(16, 16, lambda row, col: Us[r][row // 4][col // 4][col % 4][row % 4]) for r in range(4)]
    F13 = sum((cs[r] * F13_basis[r] for r in range(4)), sp.zeros(16, 16))
    F14 = sum((cs[r] * F14_basis[r] for r in range(4)), sp.zeros(16, 16))

    D3_subs = {c0: 1, c1: -3, c2: 3, c3: -1}
    assert F13.subs(D3_subs) == sp.eye(16)
    assert F14.subs(D3_subs) == sp.eye(16)

    lams_13 = [
        (7, -c3),
        (5, c3 + sp.Rational(2, 3) * c2),
        (3, -c3 - sp.Rational(10, 9) * (c1 + c2)),
        (1, c3 + sp.Rational(4, 3) * c2 + 2 * c1 + 4 * c0),
    ]
    lams_14 = [
        (7, c0),
        (5, -c0 - sp.Rational(2, 3) * c1),
        (3, c0 + sp.Rational(10, 9) * (c1 + c2)),
        (1, -c0 - sp.Rational(4, 3) * c1 - 2 * c2 - 4 * c3),
    ]

    # Exact minimal polynomial + trace checks establish eigenvalues and multiplicities (7,5,3,1)
    P13 = sp.eye(16)
    for _, lam in lams_13:
        P13 = sp.expand(P13 * (F13 - lam * sp.eye(16)))
    assert P13 == sp.zeros(16, 16)

    P14 = sp.eye(16)
    for _, lam in lams_14:
        P14 = sp.expand(P14 * (F14 - lam * sp.eye(16)))
    assert P14 == sp.zeros(16, 16)

    for r in range(4):
        assert F13_basis[r].trace() == sum(m * lam.coeff(cs[r]) for m, lam in lams_13)
        assert F14_basis[r].trace() == sum(m * lam.coeff(cs[r]) for m, lam in lams_14)

    # Check explicit survivors and non-survivors
    def eval_eigs(vec):
        subs = dict(zip(cs, vec))
        e13 = [Fraction(lam.subs(subs)) for _, lam in lams_13]
        e14 = [Fraction(lam.subs(subs)) for _, lam in lams_14]
        return e13, e14

    def passes_single_gamma(eigs):
        vs = [v2_frac(x) for x in eigs]
        return all(v < math.inf for v in vs) and len(set(vs)) == 1

    # J_3 passes 13|24 alone, fails 14|23
    e13, e14 = eval_eigs([0, 0, 0, 1])
    assert e13 == [Fraction(-1), Fraction(1), Fraction(-1), Fraction(1)] and passes_single_gamma(e13)
    assert not passes_single_gamma(e14)

    # H_3 + J_3 passes BOTH (though barred by Proposition 11!)
    e13, e14 = eval_eigs([1, 0, 0, 1])
    assert e13 == [Fraction(-1), Fraction(1), Fraction(-1), Fraction(5)]
    assert e14 == [Fraction(1), Fraction(-1), Fraction(1), Fraction(-5)]
    assert passes_single_gamma(e13 + e14)

    # T_- = (1, 2, 1, 1) passes BOTH AND has nonzero leg-1 contraction determinants
    e13, e14 = eval_eigs([1, 2, 1, 1])
    assert e13 == [Fraction(-1), Fraction(5, 3), Fraction(-13, 3), Fraction(31, 3)]
    assert e14 == [Fraction(1), Fraction(-7, 3), Fraction(13, 3), Fraction(-29, 3)]
    assert passes_single_gamma(e13 + e14)

    # H_3 + J_3 + 2 D_3 = (3, -6, 6, -1) passes BOTH with pure odd integer eigenvalues
    e13, e14 = eval_eigs([3, -6, 6, -1])
    assert e13 == [Fraction(1), Fraction(3), Fraction(1), Fraction(7)]
    assert e14 == [Fraction(3), Fraction(1), Fraction(3), Fraction(-3)]
    assert passes_single_gamma(e13 + e14)

    # Non-survivor 2 x^3 + x^2 y + x y^2 + 2 y^3 fails BOTH 13|24 and 14|23!
    e13, e14 = eval_eigs([2, 1, 1, 2])
    assert not passes_single_gamma(e13) and not passes_single_gamma(e14)

    # Contraction determinant check distinguishing T_- from H_3 + J_3 (Proposition 11)
    y0, y1, y2, y3 = sp.symbols("y0 y1 y2 y3")
    ys = [y0, y1, y2, y3]
    for vec, expect_nonzero in [([1, 0, 0, 1], False), ([1, 2, 1, 1], True)]:
        U_val = [[[[sum(vec[r] * Us[r][i][j][k][l] for r in range(4))
                    for l in range(4)] for k in range(4)] for j in range(4)] for i in range(4)]
        for a in range(4):
            M_kl = sp.Matrix(4, 4, lambda k, l: sum(ys[j] * U_val[a][j][k][l] for j in range(4)))
            is_nz = (M_kl.det().subs({y0: 1, y1: 2, y2: 3, y3: 5}) != 0) if expect_nonzero else (sp.expand(M_kl.det()) != 0)
            assert is_nz == expect_nonzero

    print("[Part B.2] Verified 13|24 and 14|23 Clebsch-Gordan eigenvalues (7,5,3,1), survivors (J_3, H_3+J_3, T_-, H_3+J_3+2D_3), non-survivor (2,1,1,2), and contraction determinants.")


def verify_m3_partial_traces_and_orbit(Us):
    """Exact verification of Pass 9: partial-trace closure (X_4) and M x N orbit constraints."""
    c0, c1, c2, c3, t = sp.symbols("c0 c1 c2 c3 t")
    cs = [c0, c1, c2, c3]
    F13_basis = [sp.Matrix(16, 16, lambda row, col: Us[r][row // 4][col // 4][row % 4][col % 4]) for r in range(4)]
    F13 = sum((cs[r] * F13_basis[r] for r in range(4)), sp.zeros(16, 16))

    def ptrace2(M):
        return sp.Matrix(4, 4, lambda i, j: sp.expand(sum(M[4 * i + k, 4 * j + k] for k in range(4))))

    def ptrace1(M):
        return sp.Matrix(4, 4, lambda k, l: sp.expand(sum(M[4 * i + k, 4 * i + l] for i in range(4))))

    # 1. Verify ptrace1(F^r) == ptrace2(F^r) == (tr(F^r)/4) * I_4 for r = 1, 2
    for M in (F13, sp.expand(F13 * F13)):
        sc = sp.expand(M.trace() / 4)
        assert sp.expand(ptrace2(M) - sc * sp.eye(4)) == sp.zeros(4, 4)
        assert sp.expand(ptrace1(M) - sc * sp.eye(4)) == sp.zeros(4, 4)
    assert sp.expand(F13.trace() / 4 - (c0 - c3 + (c2 - c1) / 3)) == 0

    # 2. Exact checks on T_- = (1,2,1,1) and H_3+J_3+2D_3 = (3,-6,6,-1) for BOTH odd scalar classes mod 4
    lams_13 = [
        (7, -c3),
        (5, c3 + sp.Rational(2, 3) * c2),
        (3, -c3 - sp.Rational(10, 9) * (c1 + c2)),
        (1, c3 + sp.Rational(4, 3) * c2 + 2 * c1 + 4 * c0),
    ]
    # Concrete gamma = +1, -1
    for vec, exp_trA4, exp_trA2_4 in [
        ([1, 2, 1, 1], {1: Fraction(-13, 6), -1: Fraction(-11, 6)}, {1: Fraction(38, 3), -1: Fraction(37, 3)}),
        ([3, -6, 6, -1], {1: Fraction(2, 1), -1: Fraction(-6, 1)}, {1: Fraction(7, 2), -1: Fraction(23, 2)}),
    ]:
        subs = dict(zip(cs, vec))
        es = [(m, Fraction(lam.subs(subs))) for m, lam in lams_13]
        for gval in (1, -1):
            trA4 = sum(m * (gval * ev - 1) / 2 for m, ev in es) / 4
            trA2_4 = sum(m * ((gval * ev - 1) / 2) ** 2 for m, ev in es) / 4
            assert trA4 == exp_trA4[gval] and trA2_4 == exp_trA2_4[gval]
        # Symbolic check across ALL gamma = 4*t + 1 and gamma = 4*t + 3 (t in Z_(2))
        for res in (1, 3):
            g_sym = 4 * t + res
            trA4_s = sp.expand(sum(m * (g_sym * lam.subs(subs) - 1) / 2 for m, lam in lams_13) / 4)
            trA2_4_s = sp.expand(sum(m * ((g_sym * lam.subs(subs) - 1) / 2) ** 2 for m, lam in lams_13) / 4)
            if vec == [1, 2, 1, 1]:
                # 6 * trA4_s is always odd (v2(trA4) == -1 for every odd gamma)
                p = sp.Poly(sp.expand(6 * trA4_s), t)
                assert all((int(cf) % 2 == (1 if mon == (0,) else 0)) for mon, cf in p.terms())
            else:
                # 2 * trA2_4_s is always odd (v2(trA2_4) == -1 for every odd gamma)
                p = sp.Poly(sp.expand(2 * trA2_4_s), t)
                assert all((int(cf) % 2 == (1 if mon == (0,) else 0)) for mon, cf in p.terms())

    # 3. Symbolic proof that for ALL odd c_0, c_3 and even c_1, c_2:
    #    tr(A^2) == 2 (mod 4) and tr(F^2) == 8 (mod 16)
    a0, a1, a2, a3 = sp.symbols("a0 a1 a2 a3")
    even_subs = {c0: 2 * a0 + 1, c1: 2 * a1, c2: 2 * a2, c3: 2 * a3 + 1}
    trA2_even = sp.expand(81 * sum(m * ((lam.subs(even_subs) - 1) / 2) ** 2 for m, lam in lams_13))
    pA2 = sp.Poly(trA2_even, a0, a1, a2, a3)
    assert [(mon, int(cf) % 4) for mon, cf in pA2.terms() if int(cf) % 4 != 0] == [((0, 0, 0, 0), 2)]
    trF2_even = sp.expand(81 * sum(m * (lam.subs(even_subs) ** 2) for m, lam in lams_13))
    pF2 = sp.Poly(trF2_even, a0, a1, a2, a3)
    assert [(mon, int(cf) % 16) for mon, cf in pF2.terms() if int(cf) % 16 != 0] == [((0, 0, 0, 0), 8)]

    # 4. Commutator solvability U*X + X*U = I_4 over F_2 for all 5 nilpotent Jordan types
    def jordan_U(blocks):
        M = [[0] * 4 for _ in range(4)]
        pos = 0
        for b in blocks:
            for i in range(b - 1):
                M[pos + i][pos + i + 1] = 1
            pos += b
        return M

    def commutator_solvable(U):
        A = []
        for i in range(4):
            for j in range(4):
                row = [0] * 17
                for k in range(4):
                    if U[i][k]:
                        row[4 * k + j] ^= 1
                    if U[k][j]:
                        row[4 * i + k] ^= 1
                row[16] = 1 if i == j else 0
                A.append(row)
        r = 0
        for col in range(16):
            piv = next((i for i in range(r, 16) if A[i][col] == 1), None)
            if piv is None:
                continue
            A[r], A[piv] = A[piv], A[r]
            for i in range(16):
                if i != r and A[i][col] == 1:
                    A[i] = [x ^ y for x, y in zip(A[i], A[r])]
            r += 1
        return all(A[i][16] == 0 for i in range(r, 16))

    expected_solv = {
        (1, 1, 1, 1): False,
        (2, 1, 1): False,
        (3, 1): False,
        (2, 2): True,
        (4,): True,
    }
    for blocks, exp in expected_solv.items():
        assert commutator_solvable(jordan_U(blocks)) == exp

    # 5. Exact F_2-ranks of M x N + I_16 for surviving Jordan pairs {(2,2), (4)}^2
    def kron_plus_I_f2(b1, b2):
        U1, U2 = jordan_U(b1), jordan_U(b2)
        M1 = [[U1[i][j] ^ (1 if i == j else 0) for j in range(4)] for i in range(4)]
        M2 = [[U2[i][j] ^ (1 if i == j else 0) for j in range(4)] for i in range(4)]
        return [
            [(M1[r // 4][c // 4] & M2[r % 4][c % 4]) ^ (1 if r == c else 0) for c in range(16)]
            for r in range(16)
        ]

    assert gf2_rank(kron_plus_I_f2((2, 2), (2, 2))) == 8
    assert gf2_rank(kron_plus_I_f2((2, 2), (4,))) == 12
    assert gf2_rank(kron_plus_I_f2((4,), (2, 2))) == 12
    assert gf2_rank(kron_plus_I_f2((4,), (4,))) == 12
    print("[Part C] Verified Pass 9 partial-trace proof (tr(A)/4, tr(A^2)/4 on T_- and H_3+J_3+2D_3 for gamma=4t+1,4t+3), tr(F^2)==8 mod 16, commutator classification, and F_2-ranks (8 vs 12).")


if __name__ == "__main__":
    verify_general_identities()
    Us = verify_m3_diagonal()
    verify_m3_Psd()
    verify_m3_eigenvalue_test(Us)
    verify_m3_partial_traces_and_orbit(Us)
    print("\nAll assertions passed.")
