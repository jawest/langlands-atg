#!/usr/bin/env python3
"""
Standalone exact verification script for Appendix C of
"Addition of Equivariant Maps in Arithmetic Tensor Geometry":
  1. Self-test of the GL_d(F_2)^4-orbit criterion for X_d and its lift to GL_d(Z)^4.
  2. Complete fixed-lattice residue enumeration (mod 2) for:
       - m = 3 (Lambda_3, unrescaled frame Psi_3, 15 nonzero classes),
       - m = 4 (Lambda_4^sym, symmetric frame Phi_sym, 31 nonzero classes).
  3. Complete symbolic all-u analysis of the one-parameter m = 4 frame family
     P^(u) with e_1, e_3 scaled by 2^(-u), 2^(u-2) (u in Z):
       - Gram invariance G = 2 diag(1, -1, -1, 1, 3),
       - Exact reflection symmetry u <-> 2 - u via J_rev,
       - Symbolic Laurent structure in q = 2^(u-1) and 5x5 block-upper-triangular
         witness matrix proving Lambda_4^(u) for ALL u in Z,
       - Exact invariance of Phi^(u)(Lambda_4^(u)) mod 2 for ALL u in Z \ {1},
         31-class F_2-rank histogram, and uniqueness of the X_5 orbit class,
       - Cross-check via exact Z-HNF for u in {-3, ..., 5} and separating
         projective witnesses proving strict optimality of u = 1.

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
    """Exact 4-leg tensor of x^(m-k) y^k in the polynomial monomial basis."""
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


def apply_4legs_flat(T, A1, A2, A3, A4, scale=sp.Integer(1), expand=False):
    """Apply scale * (A1 otimes A2 otimes A3 otimes A4) to a 4-tensor T."""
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
    out = []
    for i in range(d):
        for j in range(d):
            for k in range(d):
                for r in range(d):
                    val = sp.Integer(0)
                    for l in range(d):
                        if A4[r, l] != 0 and T3[i][j][k][l] != 0:
                            val += A4[r, l] * T3[i][j][k][l]
                    val = scale * val
                    out.append(sp.expand(val) if expand else val)
    return out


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


def gf2_inv_and_glz_lift(M_f2):
    """
    Invert M_f2 in GL_d(F_2) by Gaussian elimination over F_2, simultaneously
    recording the elementary row-swap and row-addition operations as a
    unimodular lift in GL_d(Z) (det = +/-1) whose reduction mod 2 is M_f2^(-1).
    Returns None if M_f2 is singular over F_2.
    """
    d = len(M_f2)
    A = [row[:] for row in M_f2]
    L_z = sp.eye(d)
    for col in range(d):
        piv = next((r for r in range(col, d) if A[r][col] == 1), None)
        if piv is None:
            return None
        if piv != col:
            A[col], A[piv] = A[piv], A[col]
            L_z.row_swap(col, piv)
        for r in range(d):
            if r != col and A[r][col] == 1:
                A[r] = [a ^ b for a, b in zip(A[r], A[col])]
                L_z.row_op(r, lambda val, j: val + L_z[col, j])
    assert abs(int(L_z.det())) == 1
    return L_z


def test_orbit_criterion(u_f2, d: int):
    """
    Test whether u_f2 in F_2^(d^4) lies in GL_d(F_2)^4 . X_d.
    Returns (rk_12_34, in_orbit, M12, M34, lift_4tuple_or_None).
    """
    mat = [u_f2[r * d * d:(r + 1) * d * d] for r in range(d * d)]
    rk = gf2_rank(mat)
    if rk != 1:
        return rk, False, None, None, None
    row_idx = next(r for r in range(d * d) if any(mat[r]))
    v34 = mat[row_idx]
    col_idx = next(c for c in range(d * d) if v34[c] == 1)
    v12 = [mat[r][col_idx] for r in range(d * d)]
    M12 = [v12[i * d:(i + 1) * d] for i in range(d)]
    M34 = [v34[i * d:(i + 1) * d] for i in range(d)]
    L12 = gf2_inv_and_glz_lift(M12)
    L34 = gf2_inv_and_glz_lift(M34)
    if L12 is None or L34 is None:
        return rk, False, M12, M34, None
    return rk, True, M12, M34, (L12, sp.eye(d), L34, sp.eye(d))


def mod2_vec(vec):
    out = []
    for x in vec:
        f = Fraction(x)
        assert f.denominator % 2 == 1, f"Non-2-adic-integral entry {f}"
        out.append(f.numerator % 2)
    return out


def enumerate_residue_space(label: str, d: int, basis_names, basis_mod2):
    k = len(basis_mod2)
    rank_hist = Counter()
    orbit_hits = []
    for mask in range(1, 1 << k):
        bits = [(mask >> b) & 1 for b in range(k)]
        vec = [0] * (d ** 4)
        for b, bit in enumerate(bits):
            if bit:
                bv = basis_mod2[b]
                for idx in range(d ** 4):
                    vec[idx] ^= bv[idx]
        rk, in_orb, M12, M34, lift = test_orbit_criterion(vec, d)
        rank_hist[rk] += 1
        if in_orb:
            name = " + ".join(basis_names[b] for b, bit in enumerate(bits) if bit)
            orbit_hits.append((bits, name, M12, M34, lift))
    print(f"\n=== {label} (d={d}, {2**k - 1} nonzero classes) ===")
    print("  12|34 F_2-rank histogram:", {r: rank_hist[r] for r in sorted(rank_hist)})
    print(f"  GL_{d}(F_2)^4-orbit hits: {len(orbit_hits)}")
    for bits, name, M12, M34, _ in orbit_hits:
        print(f"    class {bits} ({name}): M12==I? {M12 == [[int(i==j) for j in range(d)] for i in range(d)]}, "
              f"M34==I? {M34 == [[int(i==j) for j in range(d)] for i in range(d)]}")
    return rank_hist, orbit_hits


def run_orbit_detector_selftest():
    """Verify the orbit detector and GL_d(Z) lifter on a scrambled X_d tensor."""
    for d in (4, 5):
        X = [[[[1 if (i == j and k == l) else 0 for l in range(d)]
               for k in range(d)] for j in range(d)] for i in range(d)]
        # Non-trivial unimodular leg changes in GL_d(Z)
        A1 = sp.eye(d)
        A1[0, 1] = 1
        A1[d - 1, 0] = 1
        A2 = sp.Matrix([[1 if j == (i + 1) % d else 0 for j in range(d)] for i in range(d)])
        A3 = sp.eye(d)
        A3[1, 2] = 1
        A4 = sp.eye(d)
        A4[2, 0] = 1
        A4.row_swap(0, d - 1)
        scrambled = apply_4legs_flat(X, A1, A2, A3, A4)
        u_f2 = mod2_vec(scrambled)
        rk, in_orb, _, _, lift = test_orbit_criterion(u_f2, d)
        assert rk == 1 and in_orb and lift is not None
        # Apply lifted GL_d(Z)^4 inverse to the integral scrambled tensor
        S_tens = [[[[scrambled[((i * d + j) * d + k) * d + l]
                     for l in range(d)] for k in range(d)]
                   for j in range(d)] for i in range(d)]
        recovered = apply_4legs_flat(S_tens, *lift)
        X_flat = [1 if (i == j and k == l) else 0
                  for i in range(d) for j in range(d) for k in range(d) for l in range(d)]
        assert mod2_vec(recovered) == X_flat
    print("Self-test passed: orbit test and GL_d(Z)^4 lifter recover X_d (d=4, 5).")


def run_m3_enumeration():
    B3 = make_B(3)
    B3inv = B3.inv()
    A1, A2, A3, A4 = sp.eye(4), B3inv.T, sp.eye(4), B3inv.T
    basis_mod2 = [
        mod2_vec(apply_4legs_flat(poly_to_4tensor(3, k), A1, A2, A3, A4))
        for k in range(4)
    ]
    hist, hits = enumerate_residue_space(
        "m = 3 (Lambda_3, unrescaled frame Psi_3)",
        4, ["x^3", "x^2 y", "x y^2", "y^3"], basis_mod2
    )
    assert dict(hist) == {1: 1, 4: 4, 6: 2, 16: 8}
    assert len(hits) == 1 and hits[0][0] == [1, 1, 1, 1]


def make_P_u(q_val):
    """P^(u) parameterized by q = 2^(u-1), so 2^(-u) = 1/(2q) and 2^(u-2) = q/2."""
    return sp.Matrix([
        [1, 0, 0, 0, 1],
        [1, 0, 0, 0, -1],
        [0, sp.Rational(1, 2) / q_val, 0, sp.Rational(1, 2) * q_val, 0],
        [0, sp.Rational(1, 2) / q_val, 0, -sp.Rational(1, 2) * q_val, 0],
        [0, 0, 1, 0, 0],
    ])


def run_m4_symmetric_and_family():
    B4 = make_B(4)
    sc4 = sp.Rational(1, 4)

    # 1. Symmetric frame u = 1 (q = 1) enumeration
    P_sym = make_P_u(sp.Integer(1))
    G4 = P_sym * B4 * P_sym.T
    assert G4 == 2 * sp.diag(1, -1, -1, 1, 3)
    A1, A2, A3, A4 = P_sym, P_sym, 2 * G4.inv() * P_sym, 2 * G4.inv() * P_sym
    mon_sym = [apply_4legs_flat(poly_to_4tensor(4, k), A1, A2, A3, A4, sc4) for k in range(5)]

    def comb(cols, coeffs):
        return [sum(coeffs[k] * cols[k][i] for k in range(5)) for i in range(625)]

    lat_sym_coeffs = [
        [1, 0, 0, 0, 0],      # H4
        [0, 0, 0, 0, 1],      # J4
        [1, -4, 6, -4, 1],    # D4
        [0, 8, 0, 0, 0],      # 8 x^3 y
        [0, 0, 4, 0, 0],      # 4 x^2 y^2
    ]
    basis_sym_mod2 = [mod2_vec(comb(mon_sym, c)) for c in lat_sym_coeffs]
    hist_sym, hits_sym = enumerate_residue_space(
        "m = 4, u = 1 (Lambda_4^sym, symmetric frame Phi_sym)",
        5, ["H4", "J4", "D4", "8 x^3 y", "4 x^2 y^2"], basis_sym_mod2
    )
    assert dict(hist_sym) == {
        1: 1, 3: 1, 4: 1, 7: 1, 8: 3, 9: 2, 10: 1, 11: 1,
        15: 2, 16: 4, 17: 2, 19: 2, 20: 2, 24: 4, 25: 4,
    }
    assert len(hits_sym) == 1 and hits_sym[0][0] == [0, 0, 1, 0, 0]

    # 2. Symbolic all-u proof in q = 2^(u-1)
    q = sp.Symbol("q", positive=True)
    P_q = make_P_u(q)
    G_q = sp.simplify(P_q * B4 * P_q.T)
    assert G_q == 2 * sp.diag(1, -1, -1, 1, 3)

    # Verify reflection symmetry P^(2-u) = S_sign * P^(u) * J_rev and J_rev^{\otimes 4} = id on E_4
    S_sign = sp.diag(1, -1, 1, -1, 1)
    J_rev = sp.Matrix([[1 if i + j == 4 else 0 for j in range(5)] for i in range(5)])
    assert sp.simplify(P_q.subs(q, 1 / q) - S_sign * P_q * J_rev) == sp.zeros(5, 5)
    for k in range(5):
        T = poly_to_4tensor(4, k)
        flat_orig = [T[i][j][kk][l] for i in range(5) for j in range(5)
                     for kk in range(5) for l in range(5)]
        flat_rev = apply_4legs_flat(T, J_rev, J_rev, J_rev, J_rev)
        assert flat_orig == flat_rev

    A1q, A2q, A3q, A4q = P_q, P_q, 2 * G_q.inv() * P_q, 2 * G_q.inv() * P_q
    mon_q = [apply_4legs_flat(poly_to_4tensor(4, k), A1q, A2q, A3q, A4q, sc4, expand=True)
             for k in range(5)]

    def comb_q(coeffs):
        return [sp.expand(sum(coeffs[k] * mon_q[k][i] for k in range(5))) for i in range(625)]

    Phi_H = comb_q([1, 0, 0, 0, 0])
    Phi_J = comb_q([0, 0, 0, 0, 1])
    Phi_D = comb_q([1, -4, 6, -4, 1])
    Phi_x3y = comb_q([0, 1, 0, 0, 0])
    Phi_x2y2 = comb_q([0, 0, 1, 0, 0])
    assert not any(x.has(q) for x in Phi_H + Phi_J + Phi_D)

    # Check exact Laurent exponents and valuation floors on all 625 entries
    def check_laurent_floors(vec, expected_floors):
        min_v2 = {}
        c_m2_list = []
        for expr in vec:
            if expr == 0:
                c_m2_list.append(Fraction(0))
                continue
            poly = sp.Poly(sp.expand(expr * q ** 4), q)
            c_m2 = Fraction(0)
            for (deg,), coeff in poly.terms():
                p = deg - 4
                assert p in (-2, 0, 2), f"Unexpected power q^{p}"
                cf = Fraction(coeff)
                vc = v2_frac(cf)
                min_v2[p] = min(min_v2.get(p, math.inf), vc)
                if p == -2:
                    c_m2 = cf
            c_m2_list.append(c_m2)
        assert min_v2 == expected_floors, f"Got {min_v2}, expected {expected_floors}"
        return c_m2_list

    cm2_x3y = check_laurent_floors(Phi_x3y, {-2: -4, 0: -3, 2: -4})
    cm2_x2y2 = check_laurent_floors(Phi_x2y2, {-2: -3, 0: -2, 2: -3})

    # Verify 5x5 witness matrix M_{R'}^{HJD}(q) * diag(1, 1, 1, 16 q^2, 8 q^2)
    tuples = [(i, j, k, l) for i in range(5) for j in range(5)
              for k in range(5) for l in range(5)]
    t2idx = {t: idx for idx, t in enumerate(tuples)}
    R_prime = [(0, 1, 0, 1), (0, 1, 1, 0), (0, 0, 1, 1), (0, 2, 2, 4), (0, 4, 2, 2)]
    basis_q = [Phi_H, Phi_J, Phi_D, Phi_x3y, Phi_x2y2]
    M_Rp = sp.Matrix(5, 5, lambda r, c: basis_q[c][t2idx[R_prime[r]]])
    M_scaled = sp.expand(M_Rp * sp.diag(1, 1, 1, 16 * q ** 2, 8 * q ** 2))
    assert sp.factor(M_scaled.det()) == -(q ** 4 + 1) ** 2

    # Limiting mod-2 basis valid for ALL u in Z \ {1}
    basis_ne1_mod2 = [
        mod2_vec(Phi_H),
        mod2_vec(Phi_J),
        mod2_vec(Phi_D),
        [int((16 * c).numerator) % 2 for c in cm2_x3y],
        [int((8 * c).numerator) % 2 for c in cm2_x2y2],
    ]
    assert all((16 * c).denominator % 2 == 1 for c in cm2_x3y)
    assert all((8 * c).denominator % 2 == 1 for c in cm2_x2y2)

    hist_ne1, hits_ne1 = enumerate_residue_space(
        "m = 4, ALL u in Z \\ {1} (Lambda_4^(u), limiting mod-2 image)",
        5, ["H4", "J4", "D4", "2^(2|u-1|+4) x^3 y", "2^(2|u-1|+3) x^2 y^2"], basis_ne1_mod2
    )
    assert dict(hist_ne1) == {1: 1, 2: 1, 3: 1, 6: 2, 7: 2, 10: 4, 11: 4, 24: 8, 25: 8}
    assert len(hits_ne1) == 1 and hits_ne1[0][0] == [0, 0, 1, 0, 0]

    # 3. Concrete HNF + mod-2 cross-check for u in {-3, ..., 5}
    print("\n=== Concrete Z-HNF cross-check for u in {-3, ..., 5} ===")
    for u in range(-3, 6):
        k = abs(u - 1)
        alpha_u = 3 if u == 1 else 2 * k + 4
        beta_u = 2 if u == 1 else 2 * k + 3
        qv = sp.Rational(2) ** (u - 1)
        # Direct evaluation of Phi^(u) on {H4, J4, D4, x^3 y, x^2 y^2}
        MQ = sp.Matrix(625, 5, lambda r, c: basis_q[c][r].subs(q, qv))
        denoms = {Fraction(MQ[r, c]).denominator for r in range(625) for c in range(5)}
        N0 = 1
        for dn in denoms:
            N0 = math.lcm(N0, dn)
        MQ_int = sp.Matrix(625, 5, lambda r, c: int(N0 * Fraction(MQ[r, c])))
        T_u = sp.Rational(1, N0) * hermite_normal_form(MQ_int.T).T
        L_u = T_u.inv()
        # Check L_u generates the exact diagonal lattice diag(1, 1, 1, 2^alpha_u, 2^beta_u) over Z_(2)
        D_exp = sp.diag(1, 1, 1, 2 ** alpha_u, 2 ** beta_u)
        U1 = D_exp.inv() * L_u
        U2 = L_u.inv() * D_exp
        assert all(Fraction(U1[r, c]).denominator % 2 == 1 for r in range(5) for c in range(5))
        assert all(Fraction(U2[r, c]).denominator % 2 == 1 for r in range(5) for c in range(5))
        # Check mod-2 image matches exact theorem
        if u != 1:
            concrete_mod2 = [
                mod2_vec([MQ[r, 0] for r in range(625)]),
                mod2_vec([MQ[r, 1] for r in range(625)]),
                mod2_vec([MQ[r, 2] for r in range(625)]),
                mod2_vec([2 ** alpha_u * MQ[r, 3] for r in range(625)]),
                mod2_vec([2 ** beta_u * MQ[r, 4] for r in range(625)]),
            ]
            assert concrete_mod2 == basis_ne1_mod2
        print(f"  u = {u:+d} (|u-1|={k}): Lambda_4^(u) = <H4, J4, D4, 2^{alpha_u} x^3y, 2^{beta_u} x^2y^2>_{{Z_(2)}}  [OK]")

    # 4. Separating projective witnesses for P^(1) \supsetneq P^(0) = P^(2)
    X5_flat = [1 if (i == j and k == l) else 0
               for i in range(5) for j in range(5) for k in range(5) for l in range(5)]
    for w_name, hjd_coeffs in [("D4 + 8 x^2 y^2", [0, 0, 1, 0, 8]),
                               ("D4 + 16 x^3 y", [0, 0, 1, 16, 0])]:
        vec_u1 = [sum(hjd_coeffs[c] * basis_q[c][r].subs(q, sp.Integer(1)) for c in range(5))
                  for r in range(625)]
        assert mod2_vec(vec_u1) == X5_flat
        for u_bad in (0, 2):
            qv = sp.Rational(2) ** (u_bad - 1)
            val_0224 = Fraction(sum(hjd_coeffs[c] * basis_q[c][t2idx[(0, 2, 2, 4)]].subs(q, qv)
                                    for c in range(5)))
            assert v2_frac(val_0224) < 0, f"Expected non-integral at u={u_bad} for {w_name}"
        print(f"  Witness {w_name}: certifies at u=1, fails integrality at u=0,2 (at (0,2,2,4)) [OK]")

    print("\nAll assertions passed.")


if __name__ == "__main__":
    run_orbit_detector_selftest()
    run_m3_enumeration()
    run_m4_symmetric_and_family()
