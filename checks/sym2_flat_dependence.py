#!/usr/bin/env python3
"""Exact standard-library replay for research/sym2-flat-dependence.md.

Run with assertions enabled (do not pass -O):
    python3 checks/sym2_flat_dependence.py
"""

import math
from fractions import Fraction
from functools import reduce
from itertools import product
from math import gcd

if not __debug__:
    raise RuntimeError("Run Python with assertions enabled (do not pass -O).")

W = 2.0 * math.sqrt(2.0)
K = 2.0 ** (math.sqrt(2.0) - 1.0)
KAPPA = math.log(K)
L3 = W * math.log(3.0)
M3 = 4.0 * math.log(3.0)
C_STAR = M3 - W * math.log(4.0)
EDGE_CEIL = 0.39452249282
G4 = math.log((2.0 + K ** 4) / (2.0 + K)) / 3.0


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


def H_bin(x):
    if x <= 0.0 or x >= 1.0:
        return 0.0
    return -x * math.log(x) - (1.0 - x) * math.log(1.0 - x)


def H_dist(xs):
    return -sum(x * math.log(x) for x in xs if x > 1e-18)


def check_section1_flat_obstructions():
    # Prop 1.1: Crofton cut-rank preflat fails (add) on EPR_2(1,3) oplus EPR_2(2,4) at y_sq
    m_v = math.sqrt(2.0) - 1.0
    m_e = 2.0 - math.sqrt(2.0)
    assert abs(4 * m_v + 2 * m_e - W) < 1e-14
    assert abs(2 * m_v + m_e - math.sqrt(2.0)) < 1e-14
    assert abs(2 * m_v + 2 * m_e - 2.0) < 1e-14

    F_S = (2 * m_v + m_e) * math.log(2.0)
    R_S = math.exp(F_S / W)
    assert abs(R_S - math.sqrt(2.0)) < 1e-14
    F_ST = 4 * m_v * math.log(3.0) + m_e * (math.log(2.0) + math.log(4.0))
    R_ST = math.exp(F_ST / W)
    R_ST_closed = (3.0 ** (2.0 - math.sqrt(2.0))) * (2.0 ** (1.5 * (math.sqrt(2.0) - 1.0)))
    assert abs(R_ST - R_ST_closed) < 1e-14
    assert R_ST > 2.0 * R_S + 0.099
    print(f"[SEC 1 PASS] Crofton F_cut fails (add): R(S+T)={R_ST:.8f} > 2*sqrt(2)={2*R_S:.8f}")

    # Prop 1.2: 1-marginal star metric obstruction on y_sq
    assert (2.0 + 2.0) / W - (math.sqrt(2.0) + math.sqrt(2.0)) / W > 0.414
    print("[SEC 1 PASS] 1-marginal star metric fails (wire) on y_sq: sqrt(2) > 1")


def check_section2_unequal_counterexample():
    S1 = [(0, 0, 0, 0, 1), (1, 1, 1, 1, 0), (1, 0, 1, 0, 0), (0, 1, 0, 1, 0), (1, 0, 0, 1, 0), (0, 1, 1, 0, 0)]
    S2 = [(a1 * 2 + a2, b1 * 2 + b2, c1 * 2 + c2, d1 * 2 + d2, k1 + k2)
          for a1, b1, c1, d1, k1 in S1 for a2, b2, c2, d2, k2 in S1]
    assert len(S2) == 36

    classes = {}
    for s in S2:
        par = tuple(bin(s[i]).count("1") % 2 for i in range(4))
        assert sum(par) % 2 == 0
        classes.setdefault(par, []).append(s)
    assert len(classes[(0, 0, 0, 0)]) == 6
    assert len(classes[(1, 0, 0, 1)]) == 4
    assert len(classes[(0, 1, 0, 1)]) == 4
    assert len(classes[(0, 0, 1, 1)]) == 4
    assert (0, 0, 0, 1) not in classes

    S2_18 = classes[(0, 0, 0, 0)] + classes[(1, 0, 0, 1)] + classes[(0, 1, 0, 1)] + classes[(0, 0, 1, 1)]
    assert len(S2_18) == 18
    Q_exact = [Fraction(1, 24) if tuple(bin(s[i]).count("1") % 2 for i in range(4)) == (0, 0, 0, 0) else Fraction(1, 16)
               for s in S2_18]
    assert sum(Q_exact) == 1
    mu_e = [Fraction(3, 8), Fraction(1, 8), Fraction(1, 8), Fraction(3, 8)]
    mu_o = [Fraction(1, 8), Fraction(3, 8), Fraction(3, 8), Fraction(1, 8)]
    target_mus = [mu_e, mu_e, mu_e, mu_o]
    for leg in range(4):
        for v in range(4):
            assert sum(q for q, s in zip(Q_exact, S2_18) if s[leg] == v) == target_mus[leg][v]

    A0_exact = 3.75 * math.log(2.0) + 0.25 * math.log(3.0)
    H_Q = -sum(float(q) * math.log(float(q)) for q in Q_exact)
    assert abs(H_Q - A0_exact) < 1e-14
    rhs_0 = 6.0 * math.log(2.0) - math.log(3.0)
    viol_0 = A0_exact - rhs_0
    assert abs(viol_0 - (1.25 * math.log(3.0) - 2.25 * math.log(2.0))) < 1e-14
    assert viol_0 < -0.1863
    print(f"[SEC 2 PASS] Scoped unequal-marginal counterexample (e=1/4, c=0): deficit={viol_0:.8f}")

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

    mus_14_f = [[float(x) for x in m] for m in target_mus]
    D_sum_14 = 3.0 * math.log(3.0) - 4.0 * math.log(2.0)
    for cname, cval in [("kappa", KAPPA), ("4*kappa", 4.0 * KAPPA)]:
        Aj, err = sinkhorn(S2_18, mus_14_f, cval, 2000)
        assert err < 1e-13
        Asl = 2.0 * math.log(4.0 + 2.0 * math.exp(cval / 2.0))
        viol = Aj - (Asl - D_sum_14)
        assert viol < -0.188
        print(f"[SEC 2 PASS] Unequal e=1/4 c={cname:7s}: deficit={viol:.8f} (err={err:.1e})")

    e_int = 0.26
    mu_ei = [(1 - e_int) / 2, e_int / 2, e_int / 2, (1 - e_int) / 2]
    mu_oi = [e_int / 2, (1 - e_int) / 2, (1 - e_int) / 2, e_int / 2]
    Aj_int, err_int = sinkhorn(S2, [mu_ei, mu_ei, mu_ei, mu_oi], KAPPA, 1000)
    assert err_int < 1e-13
    viol_int = Aj_int - (2.0 * math.log(4.0 + 2.0 * math.exp(KAPPA / 2.0)) - 4.0 * (math.log(2.0) - H_bin(e_int)))
    assert viol_int < -0.13
    print(f"[SEC 2 PASS] Interior unequal e=0.26 c=kappa: deficit={viol_int:.8f}")

    # Remark 2.2 (numerical diagnostic): 10 basis directional second derivatives around t_*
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
    f0 = eval_score([mu_eq] * 4, 3.0)
    assert abs(f0 - 0.39452249281) < 1e-8
    max_h = max((eval_score([[mu_eq[v] + eps * dmus[i][v] for v in range(4)] for i in range(4)], 3.0)
                 - 2.0 * f0
                 + eval_score([[mu_eq[v] - eps * dmus[i][v] for v in range(4)] for i in range(4)], 3.0)) / (eps * eps)
                for _, dmus in basis)
    assert max_h < -7.0
    print(f"[SEC 2 PASS] Numerical 10-mode directional curvature at p=3: max d2S/de2={max_h:.4f} (uncertified mixed Hessian)")


def check_section3_441_extraction_and_box_certs():
    S441 = [s for s in product(range(3), repeat=4) if s[0] + s[1] == s[2] + s[3]]
    assert len(S441) == 19

    def orbit_name(s):
        a, b, c, d = s
        if s == (0, 0, 0, 0): return '0000'
        if s == (1, 1, 1, 1): return '1111'
        if s == (2, 2, 2, 2): return '2222'
        if sorted([a, b]) == [0, 1] and sorted([c, d]) == [0, 1]: return '1010'
        if sorted([a, b]) == [0, 2] and sorted([c, d]) == [0, 2]: return '0202'
        if sorted([a, b]) == [1, 2] and sorted([c, d]) == [1, 2]: return '1212'
        if (sorted([a, b]) == [0, 2] and [c, d] == [1, 1]) or ([a, b] == [1, 1] and sorted([c, d]) == [0, 2]): return '0211'
        raise ValueError(s)

    ORBITS = ['0000', '1010', '0202', '0211', '1111', '1212', '2222']
    ORBIT_OF = {s: orbit_name(s) for s in S441}
    assert {o: sum(1 for s in S441 if ORBIT_OF[s] == o) for o in ORBITS} == {
        '0000': 1, '1010': 4, '0202': 4, '0211': 4, '1111': 1, '1212': 4, '2222': 1
    }

    # --- Prop 3.2(1): Exact reproduction of A, B rank-1 collision ---
    A = [(0, 2, 1, 1), (1, 0, 0, 1), (2, 0, 1, 1), (0, 1, 1, 0),
         (1, 1, 0, 2), (0, 1, 1, 0), (1, 1, 2, 0), (1, 0, 0, 1)]
    B = [(1, 0, 0, 1), (0, 2, 1, 1), (2, 0, 1, 1), (0, 1, 1, 0),
         (1, 1, 0, 2), (0, 1, 1, 0), (1, 1, 2, 0), (1, 0, 0, 1)]
    assert all(c in S441 for c in A) and all(c in S441 for c in B)
    for leg in range(4):
        assert tuple(sum(1 for c in A if c[leg] == v) for v in range(3)) == (3, 4, 1)
        assert tuple(sum(1 for c in B if c[leg] == v) for v in range(3)) == (3, 4, 1)
    shared = [leg + 1 for leg in range(4) if [c[leg] for c in A] == [c[leg] for c in B]]
    assert shared == [4]
    signs = (1, 1, -1, -1)
    D_AB = [[Fraction(signs[leg] * (B[t][leg] - A[t][leg])) for t in range(8)] for leg in range(4)]
    v_row = [Fraction(x) for x in (1, -1, 0, 0, 0, 0, 0, 0)]
    assert D_AB == [v_row, [-2 * x for x in v_row], v_row, [Fraction(0)] * 8]
    assert mat_rank_frac(D_AB) == 1
    print("[SEC 3 PASS] Exact A, B rank-1 collision reproduced: histogram=(3,4,1), shared=[4], diff=(v,-2v,v,0), rank=1")

    # --- Prop 3.2(2): Complete classification of projective lines fixing leg 4 ---
    def norm_dir(d):
        g = reduce(gcd, [abs(x) for x in d if x != 0])
        d = tuple(x // g for x in d)
        for x in d:
            if x != 0:
                if x < 0:
                    d = tuple(-y for y in d)
                break
        return d

    lines = {}
    for s1 in S441:
        for s2 in S441:
            if s1 < s2 and s1[3] == s2[3]:
                nd = norm_dir(tuple(signs[i] * (s2[i] - s1[i]) for i in range(4)))
                lines.setdefault(nd, []).append((s1, s2))
    assert len(lines) == 6
    RANK1_LINES = {nd: pairs for nd, pairs in lines.items() if sum(1 for x in nd if x != 0) == 3}
    RANK1_2WORD = {nd: pairs for nd, pairs in lines.items() if sum(1 for x in nd if x != 0) == 2}
    assert set(RANK1_LINES.keys()) == {(1, -2, 1, 0), (1, 1, -2, 0), (2, -1, -1, 0)}
    assert len(RANK1_2WORD) == 3 and all(len(v) == 13 for v in RANK1_2WORD.values())
    for nd, pairs in RANK1_LINES.items():
        assert len(pairs) == 4
        pts = [pt for pair in pairs for pt in pair]
        assert len(pts) == len(set(pts)) == 8  # pairwise disjoint endpoints
    print("[SEC 3 PASS] Exhaustive 6-line classification verified: 3 rank-1 1-word lines of 4 disjoint pairs each")

    # --- Prop 3.2(3): No second single-slot tight conservation law on S_{4,4,1} ---
    cons_mat = []
    for s in S441:
        row = [Fraction(0)] * 12
        for i in range(4):
            row[3 * i + s[i]] = Fraction(1)
        cons_mat.append(row)
    rk_cons = mat_rank_frac(cons_mat)
    assert rk_cons == 8 and (12 - rk_cons) == 4
    print("[SEC 3 PASS] Conservation-law system has exact Q-rank 8, nullity 4 (no second single-slot tight hash)")

    # --- Exact rational flattening ranks of B_{1111} and B_{1010} ---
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
        Bblk = {}
        for p1, (a1, a2) in enumerate(s1):
            for p2, (b1, b2) in enumerate(s2):
                for p3, (c1, c2) in enumerate(s3):
                    for p4, (d1, d2) in enumerate(s4):
                        v = T_val(a1, b1, c1, d1, lam) * T_val(a2, b2, c2, d2, lam)
                        if v != 0:
                            Bblk[(p1, p2, p3, p4)] = v
        M13 = [[Bblk.get((i, j, k, l), Fraction(0)) for j in range(4) for l in range(4)] for i in range(4) for k in range(4)]
        M14 = [[Bblk.get((i, j, k, l), Fraction(0)) for j in range(4) for k in range(4)] for i in range(4) for l in range(4)]
        M12 = [[Bblk.get((i, j, k, l), Fraction(0)) for k in range(4) for l in range(4)] for i in range(4) for j in range(4)]
        return mat_rank_frac(M13), mat_rank_frac(M14), mat_rank_frac(M12)

    assert block_ranks(st1, st1, st1, st1, Fraction(-1)) == (10, 10, 4)
    assert block_ranks(st1, st1, st1, st1, Fraction(1)) == (16, 16, 10)
    assert block_ranks(st1, st1, st1, st1, Fraction(2)) == (16, 16, 16)
    assert block_ranks(st1, st0, st1, st0, Fraction(-1)) == (7, 16, 4)
    assert block_ranks(st1, st0, st1, st0, Fraction(1)) == (7, 16, 12)
    assert block_ranks(st1, st0, st1, st0, Fraction(2)) == (7, 16, 16)
    print("[SEC 3 PASS] Exact rational flattening ranks of B_{1111} and B_{1010} verified")

    # --- Helpers for weak-duality continuous-box certification (Theorem 3.4) ---
    def A1_dual_upper_and_Q(p, r_map):
        """Returns (rigorous weak-duality upper bound on A1(p; r), approximate primal Q1)."""
        w0 = {s: math.exp(r_map[s]) for s in S441}
        f = [1.0, 1.0, 1.0]
        for _ in range(600):
            Z = 0.0
            m = [0.0, 0.0, 0.0]
            for s in S441:
                val = w0[s] * f[s[0]] * f[s[1]] * f[s[2]] * f[s[3]]
                Z += val
                for leg in range(4):
                    m[s[leg]] += val
            m = [x / (4.0 * Z) for x in m]
            if max(abs(m[v] - p[v]) for v in range(3)) < 1e-14:
                break
            for v in range(3):
                if p[v] > 0 and m[v] > 0:
                    f[v] *= (p[v] / m[v]) ** 0.25
            sc = f[1] if f[1] > 0 else max(f)
            f = [x / sc for x in f]
        lam = [math.log(f[0]), 0.0, math.log(f[2])]
        # Rigorous weak-duality upper bound valid for ANY lam:
        args = [r_map[s] + sum(lam[s[i]] for i in range(4)) for s in S441]
        mx = max(args)
        Z = sum(math.exp(ar - mx) for ar in args)
        A1_up = mx + math.log(Z) - 4.0 * sum(p[v] * lam[v] for v in range(3))
        Q1 = {s: math.exp(r_map[s] + sum(lam[s[i]] for i in range(4)) - mx) / Z for s in S441}
        return A1_up, Q1

    def pair_wt_hist_dual_upper(P, p, r_map, i, j):
        """Rigorous weak-duality UPPER BOUND on e_ij^wt(P, r) preserving leg (k, l) marginals p."""
        other = [m for m in range(4) if m not in (i, j)]
        k, l = other[0], other[1]
        Pij = {}
        for s, v in P.items():
            Pij[(s[i], s[j])] = Pij.get((s[i], s[j]), 0.0) + v
        u = sum(P[s] * r_map[s] for s in S441)
        x = [0.0, 0.0, 0.0, 0.0]

        def eval_dual(xv):
            lk = [xv[0], 0.0, xv[1]]
            ll = [xv[2], 0.0, xv[3]]
            val = -(p[0] * lk[0] + p[2] * lk[2] + p[0] * ll[0] + p[2] * ll[2]) - u
            g = [-p[0], -p[2], -p[0], -p[2]]
            H = [[0.0] * 4 for _ in range(4)]
            for (a, b), prob in Pij.items():
                if prob <= 1e-18:
                    continue
                cands = [s for s in S441 if s[i] == a and s[j] == b]
                args = [r_map[s] + lk[s[k]] + ll[s[l]] for s in cands]
                mx = max(args)
                exps = [math.exp(ar - mx) for ar in args]
                Z = sum(exps)
                val += prob * (mx + math.log(Z))
                probs = [e / Z for e in exps]
                feats = [[1.0 if s[k] == 0 else 0.0, 1.0 if s[k] == 2 else 0.0,
                          1.0 if s[l] == 0 else 0.0, 1.0 if s[l] == 2 else 0.0] for s in cands]
                mf = [sum(probs[idx] * feats[idx][m] for idx in range(len(cands))) for m in range(4)]
                for m in range(4):
                    g[m] += prob * mf[m]
                    for n in range(4):
                        H[m][n] += prob * sum(probs[idx] * (feats[idx][m] - mf[m]) * (feats[idx][n] - mf[n])
                                              for idx in range(len(cands)))
            return val, g, H

        for _ in range(100):
            val, g, H = eval_dual(x)
            if max(abs(gi) for gi in g) < 1e-12:
                break
            M = [[H[r][c] + (1e-6 if r == c else 0.0) for c in range(4)] + [-g[r]] for r in range(4)]
            for col in range(4):
                piv = max(range(col, 4), key=lambda r: abs(M[r][col]))
                M[col], M[piv] = M[piv], M[col]
                pv = M[col][col]
                for c in range(col, 5):
                    M[col][c] /= pv
                for r in range(4):
                    if r != col:
                        fac = M[r][col]
                        for c in range(col, 5):
                            M[r][c] -= fac * M[col][c]
            dx = [M[r][4] for r in range(4)]
            nrm = max(abs(d) for d in dx)
            if nrm > 5.0:
                dx = [d * 5.0 / nrm for d in dx]
            step = 1.0
            while step > 1e-8:
                xn = [x[m] + step * dx[m] for m in range(4)]
                vn, _, _ = eval_dual(xn)
                if vn <= val + 1e-12:
                    x = xn
                    break
                step *= 0.5
        # Return weak-duality upper bound evaluated directly at final x (valid for any x):
        return eval_dual(x)[0]

    def dep_2part_rate(P, r_map, mode):
        alphas = [Fraction(-2), Fraction(-1), Fraction(-1, 2), Fraction(1, 2), Fraction(1), Fraction(2)]
        Sset = set(S441)
        best_val = -1.0
        for alpha in alphas:
            tot = 0.0
            for s in S441:
                if P[s] <= 1e-18:
                    continue
                z = 1.0
                for d in (-2, -1, 1, 2):
                    cf = alpha * d
                    if cf.denominator != 1:
                        continue
                    c = int(cf)
                    if mode == 'adj':
                        e = (s[0], s[1] + d, s[2], s[3] + d)
                        t2 = (s[0] + c, s[1] + d, s[2] + c, s[3] + d)
                    else:
                        e = (s[0], s[1], s[2] + d, s[3] - d)
                        t2 = (s[0] + c, s[1] - c, s[2] + d, s[3] - d)
                    if e in Sset and t2 in Sset:
                        z += math.exp(r_map[e] - r_map[s])
                tot += P[s] * math.log(z)
            if tot > best_val:
                best_val = tot
        return best_val

    def build_rat_dist(m_orbit, denom=10000):
        P_rat = {s: Fraction(m_orbit[ORBIT_OF[s]], denom) for s in S441}
        assert sum(P_rat.values()) == 1
        assert all(v > 0 for v in P_rat.values())
        p_rat = tuple(sum(P_rat[s] for s in S441 if s[0] == v) for v in range(3))
        for leg in range(4):
            assert tuple(sum(P_rat[s] for s in S441 if s[leg] == v) for v in range(3)) == p_rat
        return P_rat, p_rat

    def verify_continuous_box_certificate(label, R_lo, R_up, m_P, m_Q0, expected_min_phi):
        P_rat, p_rat = build_rat_dist(m_P)
        Q0_rat, p0_rat = build_rat_dist(m_Q0)
        assert p0_rat == p_rat, "Q0 must match P's exact rational leg marginals!"
        P = {s: float(v) for s, v in P_rat.items()}
        Q0 = {s: float(v) for s, v in Q0_rat.items()}
        p = tuple(float(v) for v in p_rat)
        Hp = H_dist(p)
        E = H_dist(P.values())
        H_Q0 = H_dist(Q0.values())
        theta = (E - Hp) / 2.0
        P_adj = {}
        P_opp = {}
        for s, v in P.items():
            P_adj[(s[0], s[2])] = P_adj.get((s[0], s[2]), 0.0) + v
            P_opp[(s[0], s[1])] = P_opp.get((s[0], s[1]), 0.0) + v
        H_adj = H_dist(P_adj.values())
        H_opp = H_dist(P_opp.values())
        r1_tgt_max = max(sum((P[s1] + P[s2]) * H_bin(P[s1] / (P[s1] + P[s2])) for s1, s2 in pairs)
                         for pairs in RANK1_LINES.values())

        # Check 3 r-independent target-pruning conditions
        assert r1_tgt_max < theta
        assert E - H_adj < theta
        assert E - H_opp < theta

        corners = [{'0000': 4 * K ** 2, '1010': r10, '0202': 2.0, '0211': r0211, '1111': r11, '1212': 2.0, '2222': 1.0}
                   for r10 in (R_lo[0], R_up[0])
                   for r0211 in (R_lo[1], R_up[1])
                   for r11 in (R_lo[2], R_up[2])]
        min_phi = 1e9
        min_corner = None
        max_res = -1e9
        worst_tag = ""
        for idx, c in enumerate(corners):
            rm = {s: math.log(c[ORBIT_OF[s]]) for s in S441}
            A1_up, _ = A1_dual_upper_and_Q(p, rm)
            u = sum(P[s] * rm[s] for s in S441)
            phi_lo = (W / 2.0) * (Hp + (E + 4.0 * u - A1_up) / 3.0 - 2.0 * math.log(3.0))
            if phi_lo < min_phi:
                min_phi = phi_lo
                min_corner = (idx, c['1010'], c['0211'], c['1111'])
            b_aff = (H_Q0 - E + sum((Q0[s] - P[s]) * rm[s] for s in S441)) / 3.0
            r1_wt = max(sum(P[s1] * math.log(1.0 + math.exp(rm[s2] - rm[s1]))
                            + P[s2] * math.log(1.0 + math.exp(rm[s1] - rm[s2])) for s1, s2 in pairs)
                        for pairs in RANK1_LINES.values())
            e_adj = pair_wt_hist_dual_upper(P, p, rm, 0, 2)
            e_opp = pair_wt_hist_dual_upper(P, p, rm, 0, 1)
            d_adj = dep_2part_rate(P, rm, 'adj')
            d_opp = dep_2part_rate(P, rm, 'opp')
            res_map = {
                'tgt_r1': r1_tgt_max - theta,
                'tgt_adj': (E - H_adj) - theta,
                'tgt_opp': (E - H_opp) - theta,
                'r1_wt': r1_wt - (theta + 3.0 * b_aff),
                '3p_adj': e_adj - (theta + 2.0 * b_aff),
                '3p_opp': e_opp - (theta + 2.0 * b_aff),
                '2p_ind_adj': e_adj + (E - H_adj) - (2.0 * theta + b_aff),
                '2p_ind_opp': e_opp + (E - H_opp) - (2.0 * theta + b_aff),
                '2p_dep_adj': d_adj - (theta + b_aff),
                '2p_dep_opp': d_opp - (theta + b_aff),
            }
            for tag, val in res_map.items():
                if val > max_res:
                    max_res = val
                    worst_tag = f"{tag}@c{idx}"
        assert max_res < -0.005, f"{label} failed residual check: {max_res} ({worst_tag})"
        assert min_phi > expected_min_phi, f"{label} score {min_phi} below {expected_min_phi}"
        print(f"[SEC 3 PASS] 8-corner box [{label}]: certified Phi>={min_phi:.6f} "
              f"(min at c{min_corner[0]}: R0211={min_corner[2]:.1f}), max_res={max_res:+.6f} ({worst_tag})")
        return min_phi, min_corner

    # --- Explicit non-monotonicity check in R(B_{0211}) ---
    # 1. On the conditional edge box's rational target m_P_edge: Phi(R0211=4) < Phi(R0211=2)
    m_P_edge = {'0000': 3125, '1010': 1151, '0202': 99, '0211': 55, '1111': 1191, '1212': 109, '2222': 28}
    P_ed_rat, p_ed_rat = build_rat_dist(m_P_edge)
    P_ed = {s: float(v) for s, v in P_ed_rat.items()}
    p_ed = tuple(float(v) for v in p_ed_rat)
    rm_ed2 = {s: math.log({'0000': 4 * K ** 2, '1010': 4 * K, '0202': 2.0, '0211': 2.0, '1111': 5.25, '1212': 2.0, '2222': 1.0}[ORBIT_OF[s]]) for s in S441}
    rm_ed4 = {s: math.log({'0000': 4 * K ** 2, '1010': 4 * K, '0202': 2.0, '0211': 4.0, '1111': 5.25, '1212': 2.0, '2222': 1.0}[ORBIT_OF[s]]) for s in S441}
    A1_e2, _ = A1_dual_upper_and_Q(p_ed, rm_ed2)
    A1_e4, Q1_e4 = A1_dual_upper_and_Q(p_ed, rm_ed4)
    phi_e2 = (W / 2.0) * (H_dist(p_ed) + (H_dist(P_ed.values()) + 4.0 * sum(P_ed[s] * rm_ed2[s] for s in S441) - A1_e2) / 3.0 - 2.0 * math.log(3.0))
    phi_e4 = (W / 2.0) * (H_dist(p_ed) + (H_dist(P_ed.values()) + 4.0 * sum(P_ed[s] * rm_ed4[s] for s in S441) - A1_e4) / 3.0 - 2.0 * math.log(3.0))
    assert phi_e4 < phi_e2 - 2e-4  # Increasing R(B_{0211}) from 2 to 4 strictly lowers Phi!
    assert 4.0 * sum(P_ed[s] for s in S441 if ORBIT_OF[s] == '0211') < sum(Q1_e4[s] for s in S441 if ORBIT_OF[s] == '0211')
    # 2. On the high-R(B_{1111}) optimum P_hi: even dPsi/dr_{0211} < 0 at R(B_{0211})=2!
    R0211_tri = 2.0 ** ((3.0 * math.sqrt(2.0) + 1.0) / (2.0 * math.sqrt(2.0)))
    p_hi = (0.489014, 0.470828, 0.040158)
    rm_hi2 = {s: math.log({'0000': 4 * K ** 2, '1010': 4 * K, '0202': 2.0, '0211': 2.0, '1111': 4 * K ** 2, '1212': 2.0, '2222': 1.0}[ORBIT_OF[s]]) for s in S441}
    rm_hiT = {s: math.log({'0000': 4 * K ** 2, '1010': 4 * K, '0202': 2.0, '0211': R0211_tri, '1111': 4 * K ** 2, '1212': 2.0, '2222': 1.0}[ORBIT_OF[s]]) for s in S441}
    # Compute Q4* at rm_hi2 using same Sinkhorn solver with c=4
    _, P_hi = A1_dual_upper_and_Q(p_hi, {s: 4.0 * rm_hi2[s] for s in S441})
    A1_h2, Q1_h2 = A1_dual_upper_and_Q(p_hi, rm_hi2)
    A1_hT, Q1_hT = A1_dual_upper_and_Q(p_hi, rm_hiT)
    phi_h2 = (W / 2.0) * (H_dist(p_hi) + (H_dist(P_hi.values()) + 4.0 * sum(P_hi[s] * rm_hi2[s] for s in S441) - A1_h2) / 3.0 - 2.0 * math.log(3.0))
    phi_hT = (W / 2.0) * (H_dist(p_hi) + (H_dist(P_hi.values()) + 4.0 * sum(P_hi[s] * rm_hiT[s] for s in S441) - A1_hT) / 3.0 - 2.0 * math.log(3.0))
    assert phi_hT < phi_h2 - 0.005
    assert 4.0 * sum(P_hi[s] for s in S441 if ORBIT_OF[s] == '0211') < sum(Q1_h2[s] for s in S441 if ORBIT_OF[s] == '0211')
    print(f"[SEC 3 PASS] Explicit non-monotonicity verified: P_edge ({phi_e2:.6f} -> {phi_e4:.6f}); P_hi ({phi_h2:.6f} -> {phi_hT:.6f})")

    # --- Three certified continuous-box results (Table in §3.5) ---
    # 1. Proved box [4, 4K^2] x [2, 4] x [4e^G4, 4K^2]
    phi_proved, _ = verify_continuous_box_certificate(
        "Proved box",
        (4.0, 2.0, 4.0 * math.exp(G4)),
        (4.0 * K ** 2, 4.0, 4.0 * K ** 2),
        {'0000': 3892, '1010': 806, '0202': 135, '0211': 127, '1111': 1253, '1212': 140, '2222': 23},
        {'0000': 3142, '1010': 1107, '0202': 151, '0211': 243, '1111': 557, '1212': 71, '2222': 13},
        0.2311,
    )
    assert phi_proved < EDGE_CEIL < C_STAR

    # 2. Conditional edge-ceiling box [4K, 4K^2] x [2, 4] x [5.25, 4K^2]
    phi_edge, c_edge = verify_continuous_box_certificate(
        "Conditional edge box",
        (4.0 * K, 2.0, 5.25),
        (4.0 * K ** 2, 4.0, 4.0 * K ** 2),
        m_P_edge,
        {'0000': 2697, '1010': 1296, '0202': 92, '0211': 207, '1111': 713, '1212': 51, '2222': 6},
        EDGE_CEIL,
    )
    assert c_edge[2] == 4.0  # minimizing corner has R(B_{0211}) at its UPPER bound 4!

    # 3. Conditional c_* box [4K, 4K^2] x [2, 4] x [6.92, 4K^2]
    m_P_cstar = {'0000': 2728, '1010': 1000, '0202': 85, '0211': 54, '1111': 2365, '1212': 83, '2222': 19}
    phi_cstar, c_cstar = verify_continuous_box_certificate(
        "Conditional c_* box",
        (4.0 * K, 2.0, 6.92),
        (4.0 * K ** 2, 4.0, 4.0 * K ** 2),
        m_P_cstar,
        {'0000': 1863, '1010': 1388, '0202': 54, '0211': 205, '1111': 1359, '1212': 47, '2222': 2},
        C_STAR,
    )
    assert c_cstar[2] == 2.0  # non-monotone concave profile bends down after R0211=3.614 to 0.475590 at 4.0!

    # --- Prop 3.7: Universal off-edge rank floor on E_2 \ l_0 ---
    for a in range(-4, 5):
        for b in range(-4, 5):
            for c in (-2, -1, 1, 2):
                rk13 = (1 if 3 * a + b + c != 0 else 0) + (3 if c - b != 0 else 0) + (5 if c + b != 0 else 0)
                rk14 = (1 if 3 * b + a + c != 0 else 0) + (3 if c - a != 0 else 0) + (5 if c + a != 0 else 0)
                assert max(rk13, rk14) >= 4
                if max(rk13, rk14) == 4:
                    assert a == -c and b == -c
    print("[SEC 3 PASS] Universal off-edge rank floor max(rk_13|24, rk_14|23) >= 4 verified")


def main():
    check_section1_flat_obstructions()
    check_section2_unequal_counterexample()
    check_section3_441_extraction_and_box_certs()
    print("\nALL CHECKS PASSED")


if __name__ == "__main__":
    main()
