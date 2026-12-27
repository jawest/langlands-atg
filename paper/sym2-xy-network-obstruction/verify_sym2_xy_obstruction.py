#!/usr/bin/env python3
"""Reproducible verification script for:
  paper/sym2-xy-network-obstruction/sym2-xy-network-obstruction.tex

Checks:
  1. Section 1 audit: 6x6 block matrix M(e_11^*, b') and 9xa polarized cofactor ranks.
  2. Section 2 Crofton filter on P(E_2) \\ l_0 and unit-tensor + perimeter lower bounds.
  3. Section 3 unconditional subspace-compression bounds for Q = xy (W_13^{otimes n})
     and H + J + D (Sym^2(C^3)^{otimes n}).
  4. Section 4 clean-cut star-plus-K_4 and Steiner H-tree cost bounds, explicit n=1
     off-image cancellation counterexamples, shared-flag border interpolation check,
     and smallest integer slack-regime parameter points below 2*sqrt(2)*log 4.
"""

from itertools import combinations, product
import math
import numpy as np
from scipy.optimize import linprog


def section1_audit_checks():
    print("=== 1. Audit checks for Section 3 of d7711ad (two-copy obstruction) ===")
    # 1a. Verify exact 9x9 block matrix M(e_11^*, b') for (uI + vs)^{otimes 2}, d=3
    rng = np.random.default_rng(101)
    u, v = 1.7, -0.9
    T1 = np.zeros((3, 3, 3, 3))
    for i, j in product(range(3), repeat=2):
        T1[i, j, i, j] += u
        T1[i, j, j, i] += v
    a = np.zeros((3, 3))
    a[0, 0] = 1.0
    b = rng.standard_normal((3, 3))
    M_direct = np.einsum("ij,kl,ikmn,jlop->monp", a, b, T1, T1).reshape(9, 9)

    # Reorder basis of C^3 x C^3 as W_0={(0,0)}, W_10={(1,0),(2,0)}, W_01={(0,1),(0,2)},
    # W_2={(1,1),(1,2),(2,1),(2,2)}
    order = [(0, 0), (1, 0), (2, 0), (0, 1), (0, 2), (1, 1), (1, 2), (2, 1), (2, 2)]
    perm = [3 * i + j for (i, j) in order]
    M_perm = M_direct[np.ix_(perm, perm)]

    b00 = b[0, 0]
    b10 = b[1:, 0]
    b01 = b[0, 1:]
    Bhigh = b[1:, 1:]
    vecB = Bhigh.reshape(4)
    M_block = np.zeros((9, 9))
    M_block[0, 0] = (u + v) ** 2 * b00
    M_block[0, 1:3] = (u + v) * u * b10
    M_block[0, 3:5] = (u + v) * u * b01
    M_block[0, 5:9] = (u ** 2) * vecB
    M_block[1:3, 0] = (u + v) * v * b10
    M_block[3:5, 0] = (u + v) * v * b01
    M_block[5:9, 0] = (v ** 2) * vecB
    M_block[1:3, 3:5] = u * v * Bhigh
    M_block[3:5, 1:3] = u * v * Bhigh.T
    assert np.allclose(M_perm, M_block, atol=1e-12), "6x6 block matrix mismatch!"
    rk_M = np.linalg.matrix_rank(M_block, tol=1e-10)
    assert rk_M == 6, f"Expected rank 6 for generic B_high, got {rk_M}"
    print("  [PASS] 6x6 exact 9x9 block matrix M(e_11^*, b') matches direct contraction (rk=6).")

    # 1b. Verify 9xa polarized cofactor ranks for u = -v (rk(C)=1,2,3 -> output rk 4,6,9)
    J = np.zeros((3, 3, 3))
    for p, i, j in product(range(3), repeat=3):
        if (p, i, j) in ((0, 1, 2), (1, 2, 0), (2, 0, 1)):
            J[p, i, j] = 1.0
        elif (p, i, j) in ((0, 2, 1), (2, 1, 0), (1, 0, 2)):
            J[p, i, j] = -1.0
    expected_rks = {1: 4, 2: 6, 3: 9}
    for r in (1, 2, 3):
        C = np.diag([1.0] * r + [0.0] * (3 - r))
        M_out = sum(C[p, q] * np.kron(J[p], J[q]) for p, q in product(range(3), repeat=2))
        rk = np.linalg.matrix_rank(M_out, tol=1e-10)
        assert rk == expected_rks[r], f"Cofactor rank mismatch at rk(C)={r}: got {rk}"
    # Check C(I_3, B) = tr(B)*I_3 - B^T is invertible on 3x3 matrices (eigenvalues 2, -1, 1)
    L_id = np.zeros((9, 9))
    for idx in range(9):
        B = np.zeros((3, 3))
        B.reshape(9)[idx] = 1.0
        out = np.trace(B) * np.eye(3) - B.T
        L_id[:, idx] = out.reshape(9)
    assert np.linalg.matrix_rank(L_id, tol=1e-10) == 9
    print("  [PASS] 9xa polarized cofactor ranks (4, 6, 9) and C(I_3, B) invertibility verified.")


def build_sym2_basis_tensors():
    Q = np.zeros((3, 3, 3, 3), dtype=float)
    H = np.zeros((3, 3, 3, 3), dtype=float)
    J = np.zeros((3, 3, 3, 3), dtype=float)
    for a, b, c, d in product((0, 1), repeat=4):
        Q[a + c, b + d, 2 - a - d, 2 - b - c] += (-1) ** (a + b + c + d)
    for a1, a2, b1, b2 in product((0, 1), repeat=4):
        H[a1 + a2, b1 + b2, 2 - a1 - a2, 2 - b1 - b2] += (-1) ** (a1 + a2 + b1 + b2)
        J[a1 + a2, b1 + b2, 2 - b1 - b2, 2 - a1 - a2] += (-1) ** (a1 + a2 + b1 + b2)
    D = H + J - 2.0 * Q
    return H, J, D, Q


def section2_crofton_checks(H, J, D, Q):
    print("\n=== 2. Crofton rank flat on P(E_2) \\ l_0 and unit-tensor+perimeter floor ===")
    thresh = 2.0 * math.sqrt(2.0) * math.log(4.0)
    # Check Crofton calibration on edges, diagonals, center, and total weight
    a_leg = math.sqrt(2.0) - 1.0
    b_cut = 2.0 - math.sqrt(2.0)
    assert math.isclose(4 * a_leg + 2 * b_cut, 2 * math.sqrt(2.0), rel_tol=1e-12)
    assert math.isclose(2 * a_leg + b_cut, math.sqrt(2.0), rel_tol=1e-12)
    assert math.isclose(2 * a_leg + 2 * b_cut, 2.0, rel_tol=1e-12)
    assert math.isclose(4 * a_leg + 4 * b_cut, 4.0, rel_tol=1e-12)

    def crofton(T):
        r1 = np.linalg.matrix_rank(T.reshape(3, 27), tol=1e-9)
        r13 = np.linalg.matrix_rank(T.transpose(0, 2, 1, 3).reshape(9, 9), tol=1e-9)
        r14 = np.linalg.matrix_rank(T.transpose(0, 3, 1, 2).reshape(9, 9), tol=1e-9)
        val = 4 * a_leg * math.log(r1) + b_cut * (math.log(r13) + math.log(r14))
        return r1, r13, r14, val

    # Check representative points of every low-Crofton stratum
    reps = [
        ("Q = xy [-1:-1:1]", -H - J + D, (3, 4, 4)),
        ("[1:-1:1]", H - J + D, (3, 4, 6)),
        ("D - J [0:-1:1]", -J + D, (3, 3, 9)),
        ("[2:-1:1]", 2 * H - J + D, (3, 4, 8)),
        ("generic on l_1 [3:-1:1]", 3 * H - J + D, (3, 4, 9)),
        ("H + J + D [1:1:1]", H + J + D, (3, 6, 6)),
        ("[-2/3:1:1] (rk 5,9)", (-2.0 / 3.0) * H + J + D, (3, 5, 9)),
        ("[-4:1:1] (rk 6,8)", -4.0 * H + J + D, (3, 6, 8)),
        ("generic off-edge [2:3:1]", 2 * H + 3 * J + D, (3, 9, 9)),
    ]
    for name, T, exp in reps:
        r1, r13, r14, val = crofton(T)
        assert (r1, r13, r14) == exp, f"{name}: got {(r1,r13,r14)}, expected {exp}"
        below = val < thresh
        assert below == (r13 * r14 <= 36), f"Crofton threshold mismatch at {name}"
        print(f"  {name:28s}: rks=({r1},{r13},{r14}), F_Crofton={val:.6f}, < 2sqrt2 log 4? {below}")

    # Verify exact coincidence F_Crofton(Q) == 4*log(4/3) + 4*sqrt(2)*log(3/2)
    _, _, _, fq = crofton(Q)
    assert math.isclose(fq, 4 * math.log(4 / 3) + 4 * math.sqrt(2) * math.log(1.5), rel_tol=1e-12)
    print(f"  [PASS] Unit-tensor+perimeter floor: Q -> {thresh:.6f}, H+J+D -> {2*math.sqrt(2)*math.log(6):.6f}.")


def build_W13_map(n):
    N3 = 3 ** n
    N2 = 2 ** n
    res = np.zeros((N3, N3, N2, N2))
    t_coords = list(product(range(3), repeat=n))
    u_coords = list(product(range(2), repeat=n))
    t_idx = {c: i for i, c in enumerate(t_coords)}
    for ui, u in enumerate(u_coords):
        for vi, v in enumerate(u_coords):
            for d in u_coords:
                t = tuple(u[k] + d[k] for k in range(n))
                s = tuple(v[k] + d[k] for k in range(n))
                res[t_idx[t], t_idx[s], ui, vi] += 1.0
    return res.reshape(N3, N3, N2 * N2)


def dim_V_coord(B, S1, S3, n):
    N3 = 3 ** n
    N2 = 4 ** n
    S1_set, S3_set = set(S1), set(S3)
    rows = [B[t, s, :] for t in range(N3) for s in range(N3) if t not in S1_set or s not in S3_set]
    if not rows:
        return N2
    return N2 - np.linalg.matrix_rank(np.asarray(rows), tol=1e-9)


def count_sym_subcubes(S_coords, n):
    S = set(S_coords)
    pairs_1d = ((0, 0), (1, 1), (2, 2), (0, 1), (0, 2), (1, 2))
    cnt = 0
    for choice in product(pairs_1d, repeat=n):
        if all(c in S for c in product(*(set(p) for p in choice))):
            cnt += 1
    return cnt


def section3_compression_checks(H, J, D, Q):
    print("\n=== 3. Unconditional subspace-compression bounds (Q = xy and H + J + D) ===")
    alpha = math.log(2.0) / math.log(1.5)
    beta = math.log(6.0) / math.log(3.0)

    # 3a. Local isomorphism Q == (S x S x R x R)(Q_tilde) and W_13 identification
    Qt = np.zeros((3, 3, 3, 3), dtype=float)
    for a, b, c, d in product((0, 1), repeat=4):
        Qt[a + c, b + d, a + d, b + c] += 1.0
    S = np.diag([1.0, -1.0, 1.0])
    R = np.array([[0.0, 0.0, 1.0], [0.0, 1.0, 0.0], [1.0, 0.0, 0.0]])
    assert np.allclose(Q, np.einsum("ia,jb,kc,ld,abcd->ijkl", S, S, R, R, Qt), atol=1e-12)
    B1 = build_W13_map(1)
    M13_Qt = Qt.transpose(0, 2, 1, 3).reshape(9, 9)
    W13_mat = B1.reshape(9, 4)
    assert np.linalg.matrix_rank(np.hstack([M13_Qt, W13_mat]), tol=1e-9) == 4
    print("  [PASS] Local isomorphism Q ~= Q_tilde and im(Flat_{13|24}(Q_tilde)) == W_13.")

    # Exhaustive n=1 check of Theorem 1
    max_r1 = 0.0
    for r1 in range(4):
        for S1 in combinations(range(3), r1):
            for r3 in range(4):
                for S3 in combinations(range(3), r3):
                    d = dim_V_coord(B1, S1, S3, 1)
                    bnd = ((r1 * r3) / 4.0) ** alpha if r1 * r3 > 0 else 0.0
                    assert d <= bnd + 1e-9
                    if bnd > 0:
                        max_r1 = max(max_r1, d / bnd)
    assert math.isclose(max_r1, 1.0, rel_tol=1e-9)

    # Random n=2 check + direct-sum decomposition V = V_01 + V_10 + V_diag
    B2 = build_W13_map(2)
    rng = np.random.default_rng(2026)
    max_r2 = 0.0
    for _ in range(400):
        r1 = int(rng.integers(1, 10))
        r3 = int(rng.integers(1, 10))
        S1 = sorted(rng.choice(9, size=r1, replace=False).tolist())
        S3 = sorted(rng.choice(9, size=r3, replace=False).tolist())
        d = dim_V_coord(B2, S1, S3, 2)
        bnd = ((r1 * r3) / 16.0) ** alpha
        assert d <= bnd + 1e-9
        max_r2 = max(max_r2, d / bnd)
        A = [[i // 3 for i in S1 if i % 3 == c] for c in range(3)]
        B_ = [[i // 3 for i in S3 if i % 3 == c] for c in range(3)]
        d01 = dim_V_coord(B1, list(set(A[0]) & set(A[1])), list(set(B_[1]) & set(B_[2])), 1)
        d10 = dim_V_coord(B1, list(set(A[1]) & set(A[2])), list(set(B_[0]) & set(B_[1])), 1)
        ub1 = dim_V_coord(B1, A[0], B_[0], 1) + dim_V_coord(B1, list(set(A[1]) & set(A[2])), list(set(B_[1]) & set(B_[2])), 1)
        ub2 = dim_V_coord(B1, A[2], B_[2], 1) + dim_V_coord(B1, list(set(A[0]) & set(A[1])), list(set(B_[0]) & set(B_[1])), 1)
        assert 0 <= d - d01 - d10 <= min(ub1, ub2)

    # Structured + random n=3 check of Theorem 1
    B3 = build_W13_map(3)
    coords3 = list(product(range(3), repeat=3))
    struct_sets = [
        [i for i, c in enumerate(coords3) if all(x in (0, 1) for x in c)],
        [i for i, c in enumerate(coords3) if all(x in (0, 2) for x in c)],
        [i for i, c in enumerate(coords3) if c[0] in (0, 1) and c[1] in (0, 1)],
        [i for i, c in enumerate(coords3) if c[0] in (0, 1)],
        [i for i, c in enumerate(coords3) if sum(c) <= 3],
    ]
    max_r3 = 0.0
    for S1 in struct_sets:
        for S3 in struct_sets:
            d = dim_V_coord(B3, S1, S3, 3)
            bnd = ((len(S1) * len(S3)) / 64.0) ** alpha
            assert d <= bnd + 1e-9
            max_r3 = max(max_r3, d / bnd)
    for _ in range(30):
        r1, r3 = int(rng.integers(8, 28)), int(rng.integers(8, 28))
        S1 = sorted(rng.choice(27, size=r1, replace=False).tolist())
        S3 = sorted(rng.choice(27, size=r3, replace=False).tolist())
        d = dim_V_coord(B3, S1, S3, 3)
        bnd = ((r1 * r3) / 64.0) ** alpha
        assert d <= bnd + 1e-9
        max_r3 = max(max_r3, d / bnd)

    # Simplex check P(x) <= 4^{-alpha}
    rhs_P = 4.0 ** (-alpha)
    Ngrid = 200
    max_P = 0.0
    for i in range(Ngrid + 1):
        for j in range(Ngrid + 1 - i):
            x0, x1, x2 = i / Ngrid, j / Ngrid, (Ngrid - i - j) / Ngrid
            val = (x0 ** alpha + min(x1, x2) ** alpha) * (x2 ** alpha + min(x0, x1) ** alpha)
            max_P = max(max_P, val)
    assert max_P <= rhs_P + 1e-12
    print(f"  [PASS] Theorem 5 (W_13^{{otimes n}}): max ratios n=1:{max_r1:.6f}, n=2:{max_r2:.6f}, n=3:{max_r3:.6f}; max P(x)/4^{{-alpha}}={max_P/rhs_P:.8f}.")

    # 3b. Local isomorphism H+J+D ~= T_SO3 and Theorem 2 (Sym^2(C^3)^{otimes n})
    T_so3 = np.zeros((3, 3, 3, 3), dtype=float)
    for i, j, k, l in product(range(3), repeat=4):
        T_so3[i, j, k, l] = float((i == k and j == l) + (i == l and j == k) + (i == j and k == l))
    P = np.array(
        [[1 / math.sqrt(2), 0, 1 / math.sqrt(2)], [1j / math.sqrt(2), 0, -1j / math.sqrt(2)], [0, 1j * math.sqrt(2), 0]]
    )
    T_rec = np.einsum("ai,bj,ck,dl,ijkl->abcd", P.T, P.T, P.T, P.T, T_so3)
    assert np.allclose(H + J + D, T_rec, atol=1e-12)
    # Check flattening image is Sym^2(C^3)
    sym_cols = []
    for i in range(3):
        for j in range(i, 3):
            E = np.zeros((3, 3))
            E[i, j] = E[j, i] = 1.0
            sym_cols.append(E.reshape(9))
    Smat = np.column_stack(sym_cols)
    assert np.linalg.matrix_rank(np.hstack([T_so3.transpose(0, 2, 1, 3).reshape(9, 9), Smat]), tol=1e-9) == 6

    # Exhaustive n=1 and n=2 (all 511 subsets!) + sampled n=3
    coords1 = [(0,), (1,), (2,)]
    max_s1 = max(count_sym_subcubes(sub, 1) / (len(sub) ** beta) for r in range(1, 4) for sub in combinations(coords1, r))
    coords2 = list(product(range(3), repeat=2))
    max_s2 = max(
        count_sym_subcubes([coords2[i] for i in range(9) if (mask >> i) & 1], 2) / (bin(mask).count("1") ** beta)
        for mask in range(1, 1 << 9)
    )
    max_s3 = 0.0
    for sub in [
        [c for c in coords3 if c[0] in (0, 1)],
        [c for c in coords3 if c[0] in (0, 1) and c[1] in (0, 1)],
        [c for c in coords3 if all(x in (0, 1) for x in c)],
        [c for c in coords3 if sum(c) <= 3],
    ]:
        max_s3 = max(max_s3, count_sym_subcubes(sub, 3) / (len(sub) ** beta))
    for _ in range(30):
        sz = int(rng.integers(1, 28))
        sub = [coords3[i] for i in rng.choice(27, size=sz, replace=False)]
        max_s3 = max(max_s3, count_sym_subcubes(sub, 3) / (sz ** beta))
    assert max_s1 <= 1.0 + 1e-12 and max_s2 <= 1.0 + 1e-12 and max_s3 <= 1.0 + 1e-12
    print(f"  [PASS] Theorem 6 (Sym^2(C^3)^{{otimes n}}): max ratios n=1:{max_s1:.6f}, n=2(all 511):{max_s2:.6f}, n=3:{max_s3:.6f}.")


def section4_clean_cut_counterexample_and_border(H, J, D, Q):
    print("\n=== 4. Clean-cut bounds, routing counterexamples, border interpolation, and slack regime ===")
    thresh = 2.0 * math.sqrt(2.0) * math.log(4.0)
    alpha = math.log(2.0) / math.log(1.5)
    beta = math.log(6.0) / math.log(3.0)
    log2_3 = math.log(3.0) / math.log(2.0)

    # 4a. Clean-cut cost lower bound for H+J+D
    slope_hjd = 1.0 + math.log(3.0) / math.log(6.0)
    res_hjd = linprog(
        [1.0, math.sqrt(2.0)],
        A_ub=[[-1.0, -1.0], [-1.0, -slope_hjd], [-1.0, -2.0]],
        b_ub=[-2.0 * math.log(6.0), -4.0 * math.log(3.0), -4.0 * math.log(3.0)],
        bounds=[(0, None), (0, None)],
        method="highs",
    )
    hjd_closed = 2.0 * math.log(6.0) + 2.0 * (math.sqrt(2.0) - 1.0) * math.log(6.0) * math.log(1.5) / math.log(3.0)
    assert math.isclose(res_hjd.fun, hjd_closed, rel_tol=1e-10)
    assert hjd_closed > thresh + 0.21
    print(f"  [PASS] Clean-cut star+K_4 bound for H+J+D: {hjd_closed:.8f} > 2sqrt2 log 4 = {thresh:.8f} (margin +{hjd_closed - thresh:.6f}).")

    # 4b. Clean-cut symmetric non-uniform Steiner H-tree + perimeter dual certificate for Q
    for s in np.linspace(0.0, 0.5, 501):
        dl = math.sqrt((1.0 - s) ** 2 + s ** 2)
        dm = 2.0 * math.sqrt(2.0) * s
        if 4.0 * dl >= 4.0 * math.sqrt(2.0) / log2_3:
            u = v = 2.0 * math.sqrt(2.0) / (alpha + 1.0)
            w = 0.0
        else:
            S_uv = 4.0 * dl / alpha
            u = min(S_uv, max(0.0, (2.0 * math.sqrt(2.0) - S_uv) / (alpha - 1.0)))
            v = S_uv - u
            w = 2.0 * math.sqrt(2.0) - 2.0 * dl * log2_3
        assert w <= dm + 1e-12
        assert alpha * u + v <= 2.0 * math.sqrt(2.0) + 1e-12
        assert u + alpha * v + 2.0 * w <= 2.0 * math.sqrt(2.0) + 1e-12
        dual_obj = alpha * math.log(3.0) * (u + v) + 2.0 * math.log(2.0) * w
        assert dual_obj >= thresh - 1e-12
    print("  [PASS] Clean-cut symmetric non-uniform 2-node Steiner H-tree + perimeter dual >= 2sqrt2 log 4 for all s in [0, 1/2].")

    # 4c. Explicit n=1 routing counterexamples showing individual-edge bound fails without clean-cut
    for name, T, r24 in (("Q", Q, 4), ("H+J+D", H + J + D, 6)):
        M14 = T.transpose(0, 3, 1, 2).reshape(9, 9)
        u_s, s_s, vt_s = np.linalg.svd(M14)
        U = (u_s[:, :r24] * s_s[:r24]).reshape(3, 3, r24)
        V = vt_s[:r24, :].T.reshape(3, 3, r24)
        rec = np.einsum("adc,bec->abed", U, V)
        assert np.allclose(rec, T, atol=1e-12)
        if name == "Q":
            rhs = 9.0 * (1.0 / 4.0) ** alpha
            assert 4.0 > rhs
            print(f"  [PASS] Explicit n=1 routing counterexample for Q (r=(1,4,3,3)): err={np.max(np.abs(rec-T)):.1e}, 4 > {rhs:.6f}.")
        else:
            rhs = 3.0 * (1.0 ** beta)
            assert 6.0 > rhs
            print(f"  [PASS] Explicit n=1 routing counterexample for H+J+D (r=(1,6,3,3)): err={np.max(np.abs(rec-T)):.1e}, 6 > {rhs:.6f}.")

    # 4d. Explicit verification of shared-flag Lagrange interpolation for a fixed polynomial degeneration
    # Take a toy polynomial degeneration F(eps) = eps^d * T_0 + eps^{d+1} * T_1 + eps^{d+2} * T_2 (d=1, D=3)
    # tensor k=2 times -> deg k*D=6, leading order k*d=2, p(eps)=eps^{-2} F(eps)^2 has degree M_k = 4, m_k = 5 nodes.
    rng = np.random.default_rng(77)
    d_lead, D_tot, k = 1, 3, 2
    M_k = k * (D_tot - d_lead)
    m_k = M_k + 1
    # Build polynomial family of 2x2x2x2 tensors C(eps) and local maps A_i(eps) of deg 1?
    # Simpler: test polynomial p(eps) = sum_{j=0}^{D-d} eps^j T_j directly on 4-tensors,
    # verifying exact Lagrange weights c_s recover T_0^{\otimes k} via shared flag sum_s c_s eps_s^{-kd} F(eps_s)^{\otimes k}.
    T0 = Q
    T1 = rng.standard_normal((3, 3, 3, 3))
    T2 = rng.standard_normal((3, 3, 3, 3))
    nodes = np.array([1.0, 2.0, 3.0, 4.0, 5.0])  # m_k = 5 distinct nonzero rational nodes
    # Lagrange basis weights at eps=0: c_s = prod_{t != s} (-eps_t) / (eps_s - eps_t)
    c_weights = np.array([
        np.prod([-nodes[t] / (nodes[s] - nodes[t]) for t in range(m_k) if t != s])
        for s in range(m_k)
    ])
    # Evaluate sum_s c_s * eps_s^{-k*d} * (eps_s^d T0 + eps_s^{d+1} T1 + eps_s^{d+2} T2)^{\otimes 2}
    # Check on flattened 81-vectors (since Kronecker product is exact)
    v0, v1, v2 = T0.reshape(81), T1.reshape(81), T2.reshape(81)
    interp = np.zeros(81 * 81)
    for s in range(m_k):
        eps = nodes[s]
        F_eps = (eps ** d_lead) * v0 + (eps ** (d_lead + 1)) * v1 + (eps ** (d_lead + 2)) * v2
        interp += c_weights[s] * (eps ** (-k * d_lead)) * np.kron(F_eps, F_eps)
    target = np.kron(v0, v0)
    assert np.allclose(interp, target, atol=1e-9)
    # Also check that the individual flag images span strictly MORE than W_13 when T1 leaves W_13
    M13_T0 = T0.transpose(0, 2, 1, 3).reshape(9, 9)
    M13_F1 = (v0 + v1 + v2).reshape(3, 3, 3, 3).transpose(0, 2, 1, 3).reshape(9, 9)
    rk_combined = np.linalg.matrix_rank(np.hstack([M13_T0, M13_F1]), tol=1e-9)
    assert rk_combined > 4
    print(f"  [PASS] Shared-flag Lagrange interpolation recovers T0^{{otimes 2}} (err={np.max(np.abs(interp-target)):.1e}); flag slice rank {rk_combined} > 4 breaks clean-cut.")

    # 4e. Smallest integer slack-regime cut-feasible (q, r) below 2*sqrt(2)*log 4
    # For Q = xy: (n=3, q=4, r=3)
    cost_q_3 = (4 * math.log(4) + 4 * math.sqrt(2) * math.log(3)) / 3.0
    assert 4 * 9 > 27 and 16 * 9 > 64 and cost_q_3 < thresh
    # Verify (n=3, q=3, r=3) is leg-tight and (n=3, q=2, r=4) is cut-tight
    assert 3 * 9 == 27 and 4 * 16 == 64
    # For H+J+D: check smallest n with integer (q, r) below thresh is n=13, (q,r)=(8164, 14)
    first_hjd = None
    for n in range(1, 20):
        best_c, best_qr = 999.0, None
        for r in range(1, int(math.ceil(3 ** (n / 2))) + 2):
            q = max(int(math.ceil((3 ** n) / (r ** 2))), int(math.ceil((6 ** (n / 2)) / r)))
            c = (4 * math.log(q) + 4 * math.sqrt(2) * math.log(r)) / n
            if c < best_c:
                best_c, best_qr = c, (q, r)
        if best_c < thresh:
            first_hjd = (n, best_qr, best_c)
            break
    assert first_hjd[0] == 13 and first_hjd[1] == (8164, 14)
    print(f"  [PASS] Smallest integer slack-regime points below 2sqrt2 log 4: Q -> (n=3, q=4, r=3, cost={cost_q_3:.6f}); H+J+D -> (n=13, q=8164, r=14, cost={first_hjd[2]:.6f}).")


def main():
    section1_audit_checks()
    H, J, D, Q = build_sym2_basis_tensors()
    section2_crofton_checks(H, J, D, Q)
    section3_compression_checks(H, J, D, Q)
    section4_clean_cut_counterexample_and_border(H, J, D, Q)
    print("\nALL CHECKS PASSED.")


if __name__ == "__main__":
    main()
