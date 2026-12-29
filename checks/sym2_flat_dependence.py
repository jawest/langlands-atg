#!/usr/bin/env python3
"""Exact standard-library replay for research/sym2-flat-dependence.md.

Run with assertions enabled (do not pass -O):
    python3 checks/sym2_flat_dependence.py
"""

import math
from fractions import Fraction

if not __debug__:
    raise RuntimeError("Run Python with assertions enabled (do not pass -O).")

W = 2.0 * math.sqrt(2.0)
K = 2.0 ** (math.sqrt(2.0) - 1.0)
KAPPA = math.log(K)
L3 = W * math.log(3.0)
M3 = 4.0 * math.log(3.0)
C_STAR = M3 - W * math.log(4.0)
EDGE_CEIL = 0.39452249282


def mat_rank_frac(M):
    A = [row[:] for row in M]
    r = 0
    nrows, ncols = len(A), len(A[0])
    for c in range(ncols):
        piv = None
        for i in range(r, nrows):
            if A[i][c] != 0:
                piv = i
                break
        if piv is None:
            continue
        A[r], A[piv] = A[piv], A[r]
        inv = Fraction(1, 1) / A[r][c]
        A[r] = [x * inv for x in A[r]]
        for i in range(nrows):
            if i != r and A[i][c] != 0:
                f = A[i][c]
                A[i] = [A[i][j] - f * A[r][j] for j in range(ncols)]
        r += 1
    return r


def check_section1_flat_obstructions():
    # Prop 1.1: Crofton cut-rank preflat fails (add) on EPR_2(1,3) oplus EPR_2(2,4) at y_sq
    m_v = math.sqrt(2.0) - 1.0   # single-vertex cut measure
    m_e = 2.0 - math.sqrt(2.0)   # edge cut measure (13|24 and 14|23)
    assert abs(4 * m_v + 2 * m_e - W) < 1e-14
    assert abs(2 * m_v + m_e - math.sqrt(2.0)) < 1e-14  # edge length
    assert abs(2 * m_v + 2 * m_e - 2.0) < 1e-14         # diagonal length

    F_S = (2 * m_v + m_e) * math.log(2.0)
    R_S = math.exp(F_S / W)
    assert abs(R_S - math.sqrt(2.0)) < 1e-14
    # S oplus T has cut ranks (3,3,3,3; 2, 4)
    F_ST = 4 * m_v * math.log(3.0) + m_e * (math.log(2.0) + math.log(4.0))
    R_ST = math.exp(F_ST / W)
    R_ST_closed = (3.0 ** (2.0 - math.sqrt(2.0))) * (2.0 ** (1.5 * (math.sqrt(2.0) - 1.0)))
    assert abs(R_ST - R_ST_closed) < 1e-14
    assert R_ST > 2.0 * R_S + 0.099
    print(f"[SEC 1 PASS] Crofton F_cut fails (add): R(S+T)={R_ST:.8f} > 2*sqrt(2)={2*R_S:.8f}")

    # Prop 1.2: 1-marginal star metric obstruction on y_sq
    assert (2.0 + 2.0) / W - (math.sqrt(2.0) + math.sqrt(2.0)) / W > 0.414
    print("[SEC 1 PASS] 1-marginal star metric fails (wire) on y_sq: sqrt(2) > 1")


def check_section2_unequal_counterexample_and_hessian():
    S1 = [(0, 0, 0, 0, 1), (1, 1, 1, 1, 0), (1, 0, 1, 0, 0), (0, 1, 0, 1, 0), (1, 0, 0, 1, 0), (0, 1, 1, 0, 0)]
    S2 = [(a1 * 2 + a2, b1 * 2 + b2, c1 * 2 + c2, d1 * 2 + d2, k1 + k2)
          for a1, b1, c1, d1, k1 in S1 for a2, b2, c2, d2, k2 in S1]
    assert len(S2) == 36

    # Check parity conservation on S2 and exact class counts (6, 4, 4, 4)
    classes = {}
    for s in S2:
        par = tuple(bin(s[i]).count("1") % 2 for i in range(4))
        assert sum(par) % 2 == 0
        classes.setdefault(par, []).append(s)
    assert len(classes[(0, 0, 0, 0)]) == 6
    assert len(classes[(1, 0, 0, 1)]) == 4
    assert len(classes[(0, 1, 0, 1)]) == 4
    assert len(classes[(0, 0, 1, 1)]) == 4
    assert (0, 0, 0, 1) not in classes  # Eq (4) parity indicator product is identically 0

    # Verify exact closed-form Q^* at e=1/4, c=0
    S2_18 = classes[(0, 0, 0, 0)] + classes[(1, 0, 0, 1)] + classes[(0, 1, 0, 1)] + classes[(0, 0, 1, 1)]
    assert len(S2_18) == 18
    Q_exact = []
    for s in S2_18:
        par = tuple(bin(s[i]).count("1") % 2 for i in range(4))
        Q_exact.append(Fraction(1, 24) if par == (0, 0, 0, 0) else Fraction(1, 16))
    assert sum(Q_exact) == 1
    mu_e = [Fraction(3, 8), Fraction(1, 8), Fraction(1, 8), Fraction(3, 8)]
    mu_o = [Fraction(1, 8), Fraction(3, 8), Fraction(3, 8), Fraction(1, 8)]
    target_mus = [mu_e, mu_e, mu_e, mu_o]
    for leg in range(4):
        for v in range(4):
            marg = sum(q for q, s in zip(Q_exact, S2_18) if s[leg] == v)
            assert marg == target_mus[leg][v]

    A0_exact = 3.75 * math.log(2.0) + 0.25 * math.log(3.0)
    H_Q = -sum(float(q) * math.log(float(q)) for q in Q_exact)
    assert abs(H_Q - A0_exact) < 1e-14
    rhs_0 = 6.0 * math.log(2.0) - math.log(3.0)
    viol_0 = A0_exact - rhs_0
    assert abs(viol_0 - (1.25 * math.log(3.0) - 2.25 * math.log(2.0))) < 1e-14
    assert viol_0 < -0.1863
    print(f"[SEC 2 PASS] Exact e=1/4 c=0 counterexample: A_0={A0_exact:.8f}, RHS={rhs_0:.8f}, deficit={viol_0:.8f}")

    def sinkhorn(tuples, mus_f, c_val, iters=1200):
        Q = [math.exp(c_val * s[4]) for s in tuples]
        for _ in range(iters):
            for leg in range(4):
                m = [0.0] * 4
                for idx, s in enumerate(tuples):
                    m[s[leg]] += Q[idx]
                ratios = [mus_f[leg][v] / m[v] if m[v] > 1e-30 else 0.0 for v in range(4)]
                for idx, s in enumerate(tuples):
                    Q[idx] *= ratios[s[leg]]
        tot = sum(Q)
        Q = [q / tot for q in Q]
        err = max(abs(sum(Q[idx] for idx, s in enumerate(tuples) if s[leg] == v) - mus_f[leg][v])
                  for leg in range(4) for v in range(4))
        val = -sum(q * math.log(q) for q in Q if q > 1e-30) + c_val * sum(q * s[4] for q, s in zip(Q, tuples))
        return val, err

    # Check c=kappa, 4*kappa at e=1/4 and strictly interior e=0.26
    mus_14_f = [[float(x) for x in m] for m in target_mus]
    D_sum_14 = 3.0 * math.log(3.0) - 4.0 * math.log(2.0)
    for cname, cval in [("kappa", KAPPA), ("4*kappa", 4.0 * KAPPA)]:
        Aj, err = sinkhorn(S2_18, mus_14_f, cval, 2000)
        assert err < 1e-13
        Asl = 2.0 * math.log(4.0 + 2.0 * math.exp(cval / 2.0))
        viol = Aj - (Asl - D_sum_14)
        assert viol < -0.188
        print(f"[SEC 2 PASS] Exact e=1/4 c={cname:7s}: deficit={viol:.8f} (err={err:.1e})")

    e_int = 0.26
    mu_ei = [(1 - e_int) / 2, e_int / 2, e_int / 2, (1 - e_int) / 2]
    mu_oi = [e_int / 2, (1 - e_int) / 2, (1 - e_int) / 2, e_int / 2]
    Aj_int, err_int = sinkhorn(S2, [mu_ei, mu_ei, mu_ei, mu_oi], KAPPA, 1000)
    assert err_int < 1e-13
    h_int = -e_int * math.log(e_int) - (1 - e_int) * math.log(1 - e_int)
    viol_int = Aj_int - (2.0 * math.log(4.0 + 2.0 * math.exp(KAPPA / 2.0)) - 4.0 * (math.log(2.0) - h_int))
    assert viol_int < -0.13
    print(f"[SEC 2 PASS] Strictly interior e=0.26 c=kappa: deficit={viol_int:.8f} (err={err_int:.1e})")

    # Prop 2.2: 10-mode feasible Hessian around t_* at p=1, 2, 3
    ones = [0, 1, 1, 2]
    t0 = 0.2372964334118
    mu_eq = [(1 - t0) ** 2, t0 * (1 - t0), t0 * (1 - t0), t0 ** 2]

    def eval_score(mus_f, p_div):
        t_avg = sum(mus_f[leg][v] * ones[v] for leg in range(4) for v in range(4)) / 8.0
        H_avg = sum(-sum(x * math.log(x) for x in m if x > 1e-30) for m in mus_f) / 4.0
        A1, _ = sinkhorn(S2, mus_f, KAPPA, 500)
        Ap1, _ = sinkhorn(S2, mus_f, (p_div + 1.0) * KAPPA, 500)
        return (W / 2.0) * (H_avg + 2.0 * ((1.0 - t_avg) * math.log(2.0) - math.log(3.0)) + (Ap1 - A1) / p_div)

    corr_v = [1.0, -1.0, -1.0, 1.0]
    ds1 = [-(1 - t0), -t0, (1 - t0), t0]
    ds2 = [-(1 - t0), (1 - t0), -t0, t0]
    basis = [
        ("corr_triv", [[s * x for x in corr_v] for s in [1, 1, 1, 1]]),
        ("corr_diag", [[s * x for x in corr_v] for s in [1, 1, -1, -1]]),
        ("corr_edge1", [[s * x for x in corr_v] for s in [1, -1, 1, -1]]),
        ("corr_edge2", [[s * x for x in corr_v] for s in [1, -1, -1, 1]]),
        ("slot1_triv", [[s * x for x in ds1] for s in [1, 1, 1, 1]]),
        ("slot1_edge1", [[s * x for x in ds1] for s in [1, -1, 1, -1]]),
        ("slot1_edge2", [[s * x for x in ds1] for s in [1, -1, -1, 1]]),
        ("slot2_triv", [[s * x for x in ds2] for s in [1, 1, 1, 1]]),
        ("slot2_edge1", [[s * x for x in ds2] for s in [1, -1, 1, -1]]),
        ("slot2_edge2", [[s * x for x in ds2] for s in [1, -1, -1, 1]]),
    ]
    eps = 1e-4
    for p_div in (1.0, 2.0, 3.0):
        f0 = eval_score([mu_eq] * 4, p_div)
        max_h = -1e9
        for name, dmus in basis:
            fp = eval_score([[mu_eq[v] + eps * dmus[i][v] for v in range(4)] for i in range(4)], p_div)
            fm = eval_score([[mu_eq[v] - eps * dmus[i][v] for v in range(4)] for i in range(4)], p_div)
            h2 = (fp - 2.0 * f0 + fm) / (eps * eps)
            assert h2 < -7.0, f"Unexpected non-negative curvature {h2} in {name} at p={p_div}"
            if h2 > max_h:
                max_h = h2
        if p_div == 3.0:
            assert abs(f0 - 0.39452249281) < 1e-8
        print(f"[SEC 2 PASS] All 10 unequal tangent modes strictly concave at p={p_div:.0f} (max d2S/de2 = {max_h:.4f})")


def check_section3_merged_blocks():
    # Verify exact rational flattening ranks of B_{1111} and B_{1010} in {4,4,1}
    st0 = [(0, 0), (0, 1), (1, 0), (1, 1)]
    st1 = [(0, 2), (1, 2), (2, 0), (2, 1)]

    def T_val(a, b, c, d, lam):
        v = Fraction(0)
        if a == c and b == d:
            v += 1
        if a == d and b == c:
            v += lam
        return v

    def block_ranks(s1, s2, s3, s4, lam):
        B = {}
        for p1, (a1, a2) in enumerate(s1):
            for p2, (b1, b2) in enumerate(s2):
                for p3, (c1, c2) in enumerate(s3):
                    for p4, (d1, d2) in enumerate(s4):
                        v = T_val(a1, b1, c1, d1, lam) * T_val(a2, b2, c2, d2, lam)
                        if v != 0:
                            B[(p1, p2, p3, p4)] = v
        M13 = [[B.get((i, j, k, l), Fraction(0)) for j in range(4) for l in range(4)] for i in range(4) for k in range(4)]
        M14 = [[B.get((i, j, k, l), Fraction(0)) for j in range(4) for k in range(4)] for i in range(4) for l in range(4)]
        M12 = [[B.get((i, j, k, l), Fraction(0)) for k in range(4) for l in range(4)] for i in range(4) for j in range(4)]
        return mat_rank_frac(M13), mat_rank_frac(M14), mat_rank_frac(M12)

    assert block_ranks(st1, st1, st1, st1, Fraction(-1)) == (10, 10, 4)
    assert block_ranks(st1, st1, st1, st1, Fraction(1)) == (16, 16, 10)
    assert block_ranks(st1, st1, st1, st1, Fraction(2)) == (16, 16, 16)
    assert block_ranks(st1, st0, st1, st0, Fraction(-1)) == (7, 16, 4)
    assert block_ranks(st1, st0, st1, st0, Fraction(1)) == (7, 16, 12)
    assert block_ranks(st1, st0, st1, st0, Fraction(2)) == (7, 16, 16)
    print("[SEC 3 PASS] Exact rational ranks of B_{1111} and B_{1010} verified")

    # Verify {4,4,1} score and exact threshold frontier
    G4 = math.log((2.0 + K ** 4) / (2.0 + K)) / 3.0
    R11_proved = 4.0 * math.exp(G4)
    assert abs(R11_proved - 4.62552942) < 1e-6

    mults = [1, 4, 4, 4, 1, 4, 1]
    c1 = [0.0, 0.5, 0.0, 0.5, 1.0, 0.5, 0.0]
    c2 = [0.0, 0.0, 0.5, 0.25, 0.0, 0.5, 1.0]

    def pressure_441(p, r, c):
        p0, p1, p2 = p
        u1, u2 = 0.0, 0.0
        for _ in range(80):
            ws = [(i, mults[i], c * r[i] + 4.0 * c1[i] * u1 + 4.0 * c2[i] * u2) for i in range(7)]
            mx = max(a for _, _, a in ws)
            Z = sum(m * math.exp(a - mx) for _, m, a in ws)
            qs = [(i, m * math.exp(a - mx) / Z) for i, m, a in ws]
            m1 = sum(q * 4.0 * c1[i] for i, q in qs)
            m2 = sum(q * 4.0 * c2[i] for i, q in qs)
            g1, g2 = m1 - 4.0 * p1, m2 - 4.0 * p2
            if abs(g1) < 1e-13 and abs(g2) < 1e-13:
                break
            h11 = sum(q * (4.0 * c1[i] - m1) ** 2 for i, q in qs)
            h22 = sum(q * (4.0 * c2[i] - m2) ** 2 for i, q in qs)
            h12 = sum(q * (4.0 * c1[i] - m1) * (4.0 * c2[i] - m2) for i, q in qs)
            det = h11 * h22 - h12 * h12
            if det < 1e-18:
                break
            du1 = -(h22 * g1 - h12 * g2) / det
            du2 = -(-h12 * g1 + h11 * g2) / det
            sc = min(1.0, 2.0 / max(1e-12, abs(du1), abs(du2)))
            u1 += sc * du1
            u2 += sc * du2
        return mx + math.log(Z) - 4.0 * (p1 * u1 + p2 * u2)

    def max_score_441(R1, R11):
        r = [math.log(x) for x in [4.0 * K * K, R1, 2.0, 2.0, R11, 2.0, 1.0]]
        best, bp = -1e9, None
        N = 36
        for i0 in range(1, N):
            for i1 in range(1, N - i0):
                p = (i0 / N, i1 / N, (N - i0 - i1) / N)
                Hp = -sum(x * math.log(x) for x in p)
                v = (W / 2.0) * (Hp + (pressure_441(p, r, 4.0) - pressure_441(p, r, 1.0)) / 3.0 - 2.0 * math.log(3.0))
                if v > best:
                    best, bp = v, p
        p0, p1, p2 = bp
        step = 0.02
        for _ in range(30):
            improved = False
            for d0, d1 in [(step, 0), (-step, 0), (0, step), (0, -step), (step, -step), (-step, step)]:
                q0, q1 = p0 + d0, p1 + d1
                q2 = 1.0 - q0 - q1
                if q0 > 1e-4 and q1 > 1e-4 and q2 > 1e-4:
                    p = (q0, q1, q2)
                    Hp = -sum(x * math.log(x) for x in p)
                    v = (W / 2.0) * (Hp + (pressure_441(p, r, 4.0) - pressure_441(p, r, 1.0)) / 3.0 - 2.0 * math.log(3.0))
                    if v > best + 1e-12:
                        best, p0, p1, p2 = v, q0, q1, q2
                        improved = True
            if not improved:
                step *= 0.5
        return best

    sc_proved = max_score_441(4.0, R11_proved)
    assert abs(sc_proved - 0.242583) < 5e-4
    sc_r1_4_max = max_score_441(4.0, 4.0 * K * K)
    assert EDGE_CEIL < sc_r1_4_max < C_STAR
    sc_r1_4K_max = max_score_441(4.0 * K, 4.0 * K * K)
    assert sc_r1_4K_max > C_STAR
    assert max_score_441(4.0 * K, 5.203) > EDGE_CEIL > max_score_441(4.0 * K, 5.202)
    assert max_score_441(4.0 * K, 6.859) > C_STAR > max_score_441(4.0 * K, 6.857)
    print(f"[SEC 3 PASS] {{4,4,1}} proved score={sc_proved:.6f}; R1=4 max={sc_r1_4_max:.6f}; R1=4K max={sc_r1_4K_max:.6f}")

    # Verify {5,2,2} merged block B_{1111} and outer score
    R_522_U3 = 4.0 * K * K + K ** (-2)
    assert abs(R_522_U3 - 7.66613617) < 1e-6

    def A_j_1111(t, j, k_val):
        ejk = math.exp(j * k_val)
        a, b, c = 1.0 - t, 2.0 - 4.0 * t, -t * ejk
        y = (-b + math.sqrt(b * b - 4.0 * a * c)) / (2.0 * a)
        return math.log(ejk + 4.0 * y + y * y) - 2.0 * t * math.log(y)

    best_522_B = max(
        (-t * math.log(t) - (1 - t) * math.log(1 - t) + (1 - t) * math.log(4.0)
         + (A_j_1111(t, 4, 2.0 * KAPPA) - A_j_1111(t, 1, 2.0 * KAPPA)) / 3.0)
        for t in (i / 1000.0 for i in range(1, 1000))
    )
    R_522_I3 = math.exp(best_522_B)
    assert abs(R_522_I3 - 7.695324) < 1e-4

    def max_score_522(R_vals, active):
        r = [math.log(x) for x in R_vals]
        best = -1e9
        for k_i in range(1, 400):
            q = k_i / 800.0
            p1 = 1.0 - 2.0 * q
            Hp = -2.0 * q * math.log(q) - p1 * math.log(p1)

            def p522(c_val):
                u = 0.0
                for _ in range(60):
                    args = [(i, mults[i], c_val * r[i] + 4.0 * c1[i] * u) for i in active]
                    mx = max(a for _, _, a in args)
                    Z = sum(m * math.exp(a - mx) for _, m, a in args)
                    qs = [(i, m * math.exp(a - mx) / Z) for i, m, a in args]
                    m1 = sum(qv * 4.0 * c1[i] for i, qv in qs)
                    g = m1 - 4.0 * p1
                    if abs(g) < 1e-13:
                        break
                    h = sum(qv * (4.0 * c1[i] - m1) ** 2 for i, qv in qs)
                    if h < 1e-18:
                        break
                    u -= max(-2.0, min(2.0, g / h))
                return mx + math.log(Z) - 4.0 * p1 * u

            v = (W / 2.0) * (Hp + (p522(4.0) - p522(1.0)) / 3.0 - 2.0 * math.log(3.0))
            if v > best:
                best = v
        return best

    sc_522_U3 = max_score_522([1.0, 2 * math.sqrt(2) * K, 2.0, 2.0, R_522_U3, 2 * math.sqrt(2) * K, 1.0], [1, 2, 3, 4, 5])
    sc_522_I3 = max_score_522([2 * K, 2 * math.sqrt(2) * K, 2.0, 2.0, R_522_I3, 2 * math.sqrt(2) * K, 2 * K], [0, 1, 2, 3, 4, 5, 6])
    assert abs(sc_522_U3 - 0.284440) < 1e-4 and abs(sc_522_I3 - 0.309921) < 1e-4
    print(f"[SEC 3 PASS] {{5,2,2}} scores: U_3^2={sc_522_U3:.6f}, I_3+lam*s_3={sc_522_I3:.6f}")

    # Prop 3.3: Off-edge rank floor on E_2 \ l_0 (check eigenvalues from Prop 13(a) of paper)
    for a in range(-4, 5):
        for b in range(-4, 5):
            for c in (-2, -1, 1, 2):
                rk13 = (1 if 3 * a + b + c != 0 else 0) + (3 if c - b != 0 else 0) + (5 if c + b != 0 else 0)
                rk14 = (1 if 3 * b + a + c != 0 else 0) + (3 if c - a != 0 else 0) + (5 if c + a != 0 else 0)
                assert max(rk13, rk14) >= 4
                if max(rk13, rk14) == 4:
                    assert a == -c and b == -c  # unique point [Q] = [-1:-1:1]
    print("[SEC 3 PASS] Universal off-edge rank floor max(rk_13|24, rk_14|23) >= 4 verified")


def main():
    check_section1_flat_obstructions()
    check_section2_unequal_counterexample_and_hessian()
    check_section3_merged_blocks()
    print("\nALL CHECKS PASSED")


if __name__ == "__main__":
    main()
