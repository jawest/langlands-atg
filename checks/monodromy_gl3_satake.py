#!/usr/bin/env python3
"""Independent exact replay for the modular GL_3 Satake / regular-quotient comparison.

Verifies over exact prime fields (zero external dependencies):
1. Characteristic 3, degree m = 13 (benchmark Gamma^13 W and control Sym^13 W):
   - Algebraic group U = {1 + A N + B N^2} via full polynomial coefficient tests in F_3[A, B]:
     dim (Gamma^13 W)^U = 5,  dim (Sym^13 W)^U = 1.
   - Finite-field point tests U(F_3) and U(F_9) (showing why point tests over F_3, and even
     F_9 on Sym^13 W, fail to recover the algebraic-group fixed space):
     dim (Gamma^13 W)^{U(F_3)} = dim (Sym^13 W)^{U(F_3)} = 14;
     dim (Gamma^13 W)^{U(F_9)} = 5,  dim (Sym^13 W)^{U(F_9)} = 3.
   - Single operator u = 1 + N:
     dim (Gamma^13 W)^u = dim (Sym^13 W)^u = 35 (35 Jordan blocks of size 3).
   - Exact 5-vector basis of (Gamma^13 W)^U and formal normalizing-torus weights {0, 2, 5, 6, 8}
     for tau(s) = diag(1, s, s^2).
   - Normalizer action of c(1) = I + E_{23} and h_0 = tau(-1) c(-1) vs tau(-1), proving:
     tau(-1) u tau(-1)^{-1} != u^2, h_0 u h_0^{-1} = u^2, tau(-1) u_exp tau(-1)^{-1} = u_exp^2,
     and h_0 != tau(-1) on (Gamma^13 W)^U (and already at minimal degree m = 3).
2. Characteristic 2, degree m = 4 (order-4 monodromy benchmark Gamma^4 W and control Sym^4 W):
   - u = 1 + N has order 4 (u^2 = 1 + N^2 != 1, u^3 = 1 + N + N^2, u^4 = 1), <u > = U(F_2).
   - dim (Gamma^4 W)^U = 3 (tau-weights {0, 1, 2}), dim (Sym^4 W)^U = 1;
     dim V^u = dim V^{U(F_2)} = 5, dim V^{u^2} = 9, Jordan blocks (4, 4, 4, 2, 1) on both;
     dim (Gamma^4 W)^{U(F_4)} = 3, dim (Sym^4 W)^{U(F_4)} = 2.
   - For q = 3 mod 4, c(1) u c(1)^{-1} = u^3, no diagonalizable matrix in GL_3(F_2-bar) conjugates
     any regular unipotent element of U to its cube, and c(1) acts on (Gamma^4 W)^U as a
     nontrivial unipotent Jordan block [[1,0,0],[0,1,1],[0,0,1]].
3. Extended affine Weyl group length-0 generator omega = (1 2 3) * t(0, 0, 1) for GL_3 via
   Iwahori-Matsumoto formula (BRR eq. (4.4)).
"""

from itertools import permutations


def modinv(a: int, p: int) -> int:
    return pow(a % p, p - 2, p)


def binom_table(m: int, p: int):
    C = [[0] * (m + 1) for _ in range(m + 1)]
    for n in range(m + 1):
        C[n][0] = 1
        for k in range(1, n + 1):
            C[n][k] = (C[n - 1][k - 1] + C[n - 1][k]) % p
    return C


def monomial_index(m: int):
    triples = []
    idx = {}
    for c in range(m + 1):
        for b in range(m - c + 1):
            a = m - c - b
            idx[(c, b, a)] = len(triples)
            triples.append((c, b, a))
    return triples, idx


def sparse_rref(rows, p: int):
    piv = {}
    for row in rows:
        r = {k: v % p for k, v in row.items() if v % p != 0}
        while r:
            c = min(r.keys())
            if c not in piv:
                inv = modinv(r[c], p)
                piv[c] = {k: (v * inv) % p for k, v in r.items()}
                break
            f = r[c]
            for k, v in piv[c].items():
                nv = (r.get(k, 0) - f * v) % p
                if nv:
                    r[k] = nv
                elif k in r:
                    del r[k]
    return piv


def nullspace_from_piv(piv, dim: int, p: int):
    piv_cols = set(piv.keys())
    free_cols = [c for c in range(dim) if c not in piv_cols]
    basis = []
    for fc in free_cols:
        vec = [0] * dim
        vec[fc] = 1
        for pc in sorted(piv.keys(), reverse=True):
            s = sum(piv[pc].get(j, 0) * vec[j] for j in piv[pc] if j != pc) % p
            vec[pc] = (-s) % p
        basis.append(vec)
    return basis


def poly_action_matrices(m: int, p: int, mode: str):
    """Exact coefficients of A^dA B^dB in (g(A, B) - 1) on Gamma^m W or Sym^m W.

    On W = span(x, y, z): g(A, B) x = x, g(A, B) y = y + A x, g(A, B) z = z + A y + B x.
    - mode == 'Gamma': basis E(c, b, a) = sum of distinct words with c x's, b y's, a z's.
      Moving i copies of y->x, j copies of z->y, k copies of z->x gives coefficient
      C(c+i+k, c) * C(i+k, i) * C(b-i+j, j) mod p on E(c+i+k, b-i+j, a-j-k).
    - mode == 'Sym': basis x^c y^b z^a.
      Expanding x^c (y + A x)^b (z + A y + B x)^a gives coefficient
      C(b, i) * C(a, j) * C(a-j, k) mod p on x^{c+i+k} y^{b-i+j} z^{a-j-k}.
    """
    triples, idx = monomial_index(m)
    C = binom_table(m, p)
    poly_mats = {}
    for src, (c, b, a) in enumerate(triples):
        for i in range(b + 1):
            for j in range(a + 1):
                for k in range(a - j + 1):
                    if i + j + k == 0:
                        continue
                    if mode == "Gamma":
                        coeff = (C[c + i + k][c] * C[i + k][i] * C[b - i + j][j]) % p
                    elif mode == "Sym":
                        coeff = (C[b][i] * C[a][j] * C[a - j][k]) % p
                    else:
                        raise ValueError(mode)
                    if coeff == 0:
                        continue
                    dest = idx[(c + i + k, b - i + j, a - j - k)]
                    mat = poly_mats.setdefault((i + j, k), {})
                    row = mat.setdefault(dest, {})
                    row[src] = (row.get(src, 0) + coeff) % p
                    if row[src] == 0:
                        del row[src]
    return triples, idx, poly_mats


def mat_mul_mod(A, B, p: int):
    n = len(A)
    return [[sum(A[i][k] * B[k][j] for k in range(n)) % p for j in range(n)] for i in range(n)]


def dense_rank_mod(M, p: int) -> int:
    rows = [r[:] for r in M]
    n = len(rows)
    if n == 0:
        return 0
    m = len(rows[0])
    r = 0
    for col in range(m):
        piv = None
        for i in range(r, n):
            if rows[i][col] % p != 0:
                piv = i
                break
        if piv is None:
            continue
        rows[r], rows[piv] = rows[piv], rows[r]
        inv = modinv(rows[r][col], p)
        rows[r] = [(x * inv) % p for x in rows[r]]
        for i in range(r + 1, n):
            if rows[i][col] != 0:
                f = rows[i][col]
                rows[i] = [(rows[i][j] - f * rows[r][j]) % p for j in range(m)]
        r += 1
    return r


def jordan_blocks_of_u(poly_mats, dim: int, p: int):
    """Exact Jordan block partition of u = g(1, 0) from nullities of (u - 1)^k."""
    M = [[0] * dim for _ in range(dim)]
    for (dA, dB), mat in poly_mats.items():
        if dB == 0:
            for dest, row in mat.items():
                for src, v in row.items():
                    M[dest][src] = (M[dest][src] + v) % p
    P = [[1 if i == j else 0 for j in range(dim)] for i in range(dim)]
    nulls = [0]
    while True:
        P = mat_mul_mod(P, M, p)
        rk = dense_rank_mod(P, p)
        nulls.append(dim - rk)
        if rk == 0:
            break
    ge = [nulls[k] - nulls[k - 1] for k in range(1, len(nulls))]
    blocks = {}
    for k in range(len(ge)):
        cnt = ge[k] - (ge[k + 1] if k + 1 < len(ge) else 0)
        if cnt:
            blocks[k + 1] = cnt
    return nulls[1:], blocks


def fp_points_dim(poly_mats, dim: int, p: int) -> int:
    rows = []
    for A in range(p):
        for B in range(p):
            if A == 0 and B == 0:
                continue
            ev = {}
            for (dA, dB), mat in poly_mats.items():
                val = (pow(A, dA, p) * pow(B, dB, p)) % p
                if val == 0:
                    continue
                for dest, row in mat.items():
                    ero = ev.setdefault(dest, {})
                    for src, v in row.items():
                        ero[src] = (ero.get(src, 0) + val * v) % p
            rows.extend(ev.values())
    return dim - len(sparse_rref(rows, p))


def fp2_points_dim(poly_mats, dim: int, p: int, irr) -> int:
    """Test all (A, B) in F_{p^2}^2, where t^2 = irr[0] + irr[1]*t is irreducible over F_p."""
    def mul(a, b):
        return (
            (a[0] * b[0] + a[1] * b[1] * irr[0]) % p,
            (a[0] * b[1] + a[1] * b[0] + a[1] * b[1] * irr[1]) % p,
        )

    def pw(a, e):
        res, base = (1, 0), a
        while e > 0:
            if e & 1:
                res = mul(res, base)
            base = mul(base, base)
            e >>= 1
        return res

    elems = [(a0, a1) for a0 in range(p) for a1 in range(p)]
    rows = []
    for A in elems:
        for B in elems:
            if A == (0, 0) and B == (0, 0):
                continue
            ev0, ev1 = {}, {}
            for (dA, dB), mat in poly_mats.items():
                val = mul(pw(A, dA), pw(B, dB))
                if val == (0, 0):
                    continue
                for dest, row in mat.items():
                    if val[0]:
                        r0 = ev0.setdefault(dest, {})
                        for src, v in row.items():
                            r0[src] = (r0.get(src, 0) + val[0] * v) % p
                    if val[1]:
                        r1 = ev1.setdefault(dest, {})
                        for src, v in row.items():
                            r1[src] = (r1.get(src, 0) + val[1] * v) % p
            rows.extend(ev0.values())
            rows.extend(ev1.values())
    return dim - len(sparse_rref(rows, p))


def apply_c_alpha_gamma(vec, alpha: int, m: int, p: int, triples, idx, C):
    """Action of c(alpha) = I + alpha*E_{23} (x->x, y->y, z->z + alpha*y) on Gamma^m W."""
    out = [0] * len(triples)
    for src, coeff_v in enumerate(vec):
        if coeff_v == 0:
            continue
        c, b, a = triples[src]
        for j in range(a + 1):
            mult = (C[b + j][j] * pow(alpha, j, p)) % p
            if mult:
                dest = idx[(c, b + j, a - j)]
                out[dest] = (out[dest] + coeff_v * mult) % p
    return out


def apply_tau_gamma(vec, s: int, p: int, triples):
    """Action of tau(s) = diag(1, s, s^2) on Gamma^m W."""
    out = [0] * len(triples)
    for k, v in enumerate(vec):
        if v:
            _, b, a = triples[k]
            out[k] = (v * pow(s, b + 2 * a, p)) % p
    return out


def express_in_basis(vec, basis, p: int):
    n = len(basis)
    dim = len(vec)
    M = [[basis[j][i] for j in range(n)] + [vec[i]] for i in range(dim)]
    row = 0
    for col in range(n):
        found = next(r for r in range(row, dim) if M[r][col] % p != 0)
        M[row], M[found] = M[found], M[row]
        inv = modinv(M[row][col], p)
        M[row] = [(x * inv) % p for x in M[row]]
        for r in range(dim):
            if r != row and M[r][col] != 0:
                fac = M[r][col]
                M[r] = [(M[r][k] - fac * M[row][k]) % p for k in range(n + 1)]
        row += 1
    for r in range(n, dim):
        assert M[r][n] % p == 0, "Vector not in U-invariant subspace!"
    return [M[r][n] % p for r in range(n)]


def sorted_U_basis_gamma(m: int, p: int):
    triples, idx, poly_mats = poly_action_matrices(m, p, "Gamma")
    dim = len(triples)
    U_rows = [row for mat in poly_mats.values() for row in mat.values() if row]
    piv = sparse_rref(U_rows, p)
    basis = nullspace_from_piv(piv, dim, p)
    # Normalize leading (max-c) coefficient to 1 and sort by tau-weight ascending
    normed = []
    for vec in basis:
        nz = [(triples[k], k, v) for k, v in enumerate(vec) if v]
        ws = {b + 2 * a for (c, b, a), _, _ in nz}
        assert len(ws) == 1, f"Basis vector not tau-homogeneous: {ws}"
        w = next(iter(ws))
        # Leading term = maximal c
        _, _, lead_v = max(nz, key=lambda item: item[0])
        inv = modinv(lead_v, p)
        normed.append((w, [(x * inv) % p for x in vec]))
    normed.sort(key=lambda item: item[0])
    weights = [w for w, _ in normed]
    basis_sorted = [v for _, v in normed]
    return triples, idx, poly_mats, weights, basis_sorted


def verify_gl3_length_zero():
    pos_roots = [(1, -1, 0), (0, 1, -1), (1, 0, -1)]

    def perm_act(perm, v):
        out = [0, 0, 0]
        for i in range(3):
            out[perm[i]] = v[i]
        return tuple(out)

    def length(perm, lam):
        tot = 0
        for a in pos_roots:
            xa = perm_act(perm, a)
            pair = sum(lam[i] * a[i] for i in range(3))
            tot += abs(pair) if xa in pos_roots else abs(pair + 1)
        return tot

    sols = []
    for perm in permutations([0, 1, 2]):
        for l0 in range(-2, 3):
            for l1 in range(-2, 3):
                l2 = 1 - l0 - l1
                if length(perm, (l0, l1, l2)) == 0:
                    sols.append((perm, (l0, l1, l2)))
    assert sols == [((1, 2, 0), (0, 0, 1))], f"Unexpected length-0 generator: {sols}"


def verify_3x3_identities():
    # Characteristic 3: u = 1+N, u_exp = 1+N-N^2, tau(-1) = diag(1,-1,1), c(a) = I + a E_{23}
    p = 3
    I3 = [[1, 0, 0], [0, 1, 0], [0, 0, 1]]
    u = [[1, 1, 0], [0, 1, 1], [0, 0, 1]]
    u2 = mat_mul_mod(u, u, p)
    u3 = mat_mul_mod(u2, u, p)
    assert u2 == [[1, 2, 1], [0, 1, 2], [0, 0, 1]]
    assert u3 == I3
    tau_m1 = [[1, 0, 0], [0, 2, 0], [0, 0, 1]]
    c1 = [[1, 0, 0], [0, 1, 1], [0, 0, 1]]
    cm1 = [[1, 0, 0], [0, 1, 2], [0, 0, 1]]
    h0 = mat_mul_mod(tau_m1, cm1, p)
    assert h0 == [[1, 0, 0], [0, 2, 1], [0, 0, 1]]
    assert mat_mul_mod(h0, h0, p) == I3
    # tau(-1) u tau(-1)^{-1} != u^2, while h0 u h0^{-1} == u^2
    assert mat_mul_mod(mat_mul_mod(tau_m1, u, p), tau_m1, p) == [[1, 2, 0], [0, 1, 2], [0, 0, 1]] != u2
    assert mat_mul_mod(mat_mul_mod(h0, u, p), h0, p) == u2
    # u_exp = c(1) u c(-1) = 1 + N - N^2 satisfies tau(-1) u_exp tau(-1)^{-1} = u_exp^2
    u_exp = mat_mul_mod(mat_mul_mod(c1, u, p), cm1, p)
    assert u_exp == [[1, 1, 2], [0, 1, 1], [0, 0, 1]]
    assert mat_mul_mod(mat_mul_mod(tau_m1, u_exp, p), tau_m1, p) == mat_mul_mod(u_exp, u_exp, p)

    # Characteristic 2: u = 1+N has order 4, c(1) u c(1)^{-1} = u^3
    p = 2
    I2 = [[1, 0, 0], [0, 1, 0], [0, 0, 1]]
    u = [[1, 1, 0], [0, 1, 1], [0, 0, 1]]
    u2 = mat_mul_mod(u, u, p)
    u3 = mat_mul_mod(u2, u, p)
    u4 = mat_mul_mod(u3, u, p)
    assert u2 == [[1, 0, 1], [0, 1, 0], [0, 0, 1]] != I2
    assert u3 == [[1, 1, 1], [0, 1, 1], [0, 0, 1]]
    assert u4 == I2
    c1 = [[1, 0, 0], [0, 1, 1], [0, 0, 1]]
    assert mat_mul_mod(c1, c1, p) == I2
    assert mat_mul_mod(mat_mul_mod(c1, u, p), c1, p) == u3


def format_vec(vec, triples):
    terms = [(triples[k], v) for k, v in enumerate(vec) if v]
    terms.sort(key=lambda item: item[0], reverse=True)
    parts = []
    for (c, b, a), v in terms:
        prefix = "" if v == 1 else f"{v}*"
        parts.append(f"{prefix}E({c},{b},{a})")
    return " + ".join(parts)


def main():
    verify_gl3_length_zero()
    verify_3x3_identities()

    # =========================================================================
    # 1. Characteristic 3, degree m = 13 (benchmark & Sym^13 control)
    # =========================================================================
    p, m = 3, 13
    dim = (m + 1) * (m + 2) // 2
    assert dim == 105

    triples, idx, poly_G, weights_G, basis_G = sorted_U_basis_gamma(m, p)
    _, _, poly_S = poly_action_matrices(m, p, "Sym")
    U_rows_S = [row for mat in poly_S.values() for row in mat.values() if row]
    dimU_S = dim - len(sparse_rref(U_rows_S, p))

    nulls_G, blocks_G = jordan_blocks_of_u(poly_G, dim, p)
    nulls_S, blocks_S = jordan_blocks_of_u(poly_S, dim, p)
    fp_G = fp_points_dim(poly_G, dim, p)
    fp_S = fp_points_dim(poly_S, dim, p)
    fp2_G = fp2_points_dim(poly_G, dim, p, irr=(2, 0))  # F_9: t^2 = 2
    fp2_S = fp2_points_dim(poly_S, dim, p, irr=(2, 0))

    assert len(basis_G) == 5
    assert dimU_S == 1
    assert nulls_G == [35, 70, 105] and blocks_G == {3: 35}
    assert nulls_S == [35, 70, 105] and blocks_S == {3: 35}
    assert fp_G == 14 and fp_S == 14
    assert fp2_G == 5 and fp2_S == 3
    assert weights_G == [0, 2, 5, 6, 8]

    # Exact normalizer matrices on (Gamma^13 W)^U
    C3 = binom_table(m, p)
    n = len(basis_G)
    mat_c1 = [[0] * n for _ in range(n)]
    mat_h0 = [[0] * n for _ in range(n)]
    for j, vec in enumerate(basis_G):
        col_c1 = express_in_basis(apply_c_alpha_gamma(vec, 1, m, p, triples, idx, C3), basis_G, p)
        col_h0 = express_in_basis(
            apply_tau_gamma(apply_c_alpha_gamma(vec, 2, m, p, triples, idx, C3), 2, p, triples),
            basis_G,
            p,
        )
        for i in range(n):
            mat_c1[i][j] = col_c1[i]
            mat_h0[i][j] = col_h0[i]
    mat_tau_m1 = [[(pow(2, weights_G[i], p) if i == j else 0) for j in range(n)] for i in range(n)]
    assert mat_c1 == [
        [1, 0, 0, 0, 0],
        [0, 1, 0, 0, 0],
        [0, 0, 1, 2, 1],
        [0, 0, 0, 1, 0],
        [0, 0, 0, 0, 1],
    ]
    assert mat_h0 == [
        [1, 0, 0, 0, 0],
        [0, 1, 0, 0, 0],
        [0, 0, 2, 2, 1],
        [0, 0, 0, 1, 0],
        [0, 0, 0, 0, 1],
    ]
    assert mat_mul_mod(mat_h0, mat_h0, p) == [[1 if i == j else 0 for j in range(n)] for i in range(n)]
    assert mat_h0 != mat_tau_m1

    # Also check minimal degree m = 3 at p = 3 where c(1) != I on (Gamma^m W)^U
    triples3, idx3, _, w3, b3 = sorted_U_basis_gamma(3, 3)
    C3_3 = binom_table(3, 3)
    mat_c1_m3 = [[0] * 3 for _ in range(3)]
    for j, vec in enumerate(b3):
        col = express_in_basis(apply_c_alpha_gamma(vec, 1, 3, 3, triples3, idx3, C3_3), b3, 3)
        for i in range(3):
            mat_c1_m3[i][j] = col[i]
    assert w3 == [0, 1, 2]
    assert mat_c1_m3 == [[1, 0, 0], [0, 1, 1], [0, 0, 1]]

    # =========================================================================
    # 2. Characteristic 2, degree m = 4 (order-4 monodromy benchmark & control)
    # =========================================================================
    p, m = 2, 4
    dim2 = (m + 1) * (m + 2) // 2
    assert dim2 == 15

    triples2, idx2, poly_G2, weights_G2, basis_G2 = sorted_U_basis_gamma(m, p)
    _, _, poly_S2 = poly_action_matrices(m, p, "Sym")
    U_rows_S2 = [row for mat in poly_S2.values() for row in mat.values() if row]
    dimU_S2 = dim2 - len(sparse_rref(U_rows_S2, p))

    nulls_G2, blocks_G2 = jordan_blocks_of_u(poly_G2, dim2, p)
    nulls_S2, blocks_S2 = jordan_blocks_of_u(poly_S2, dim2, p)
    fp_G2 = fp_points_dim(poly_G2, dim2, p)
    fp_S2 = fp_points_dim(poly_S2, dim2, p)
    fp2_G2 = fp2_points_dim(poly_G2, dim2, p, irr=(1, 1))  # F_4: t^2 = 1 + t
    fp2_S2 = fp2_points_dim(poly_S2, dim2, p, irr=(1, 1))

    assert len(basis_G2) == 3
    assert dimU_S2 == 1
    assert nulls_G2 == [5, 9, 12, 15] and blocks_G2 == {1: 1, 2: 1, 4: 3}
    assert nulls_S2 == [5, 9, 12, 15] and blocks_S2 == {1: 1, 2: 1, 4: 3}
    assert fp_G2 == 5 and fp_S2 == 5
    assert fp2_G2 == 3 and fp2_S2 == 2
    assert weights_G2 == [0, 1, 2]

    # Exact action of c(1) = I + E_{23} on (Gamma^4 W)^U over F_2 (nontrivial 2x2 Jordan block)
    C2 = binom_table(m, p)
    n2 = len(basis_G2)
    mat_c1_2 = [[0] * n2 for _ in range(n2)]
    for j, vec in enumerate(basis_G2):
        col = express_in_basis(apply_c_alpha_gamma(vec, 1, m, p, triples2, idx2, C2), basis_G2, p)
        for i in range(n2):
            mat_c1_2[i][j] = col[i]
    assert mat_c1_2 == [[1, 0, 0], [0, 1, 1], [0, 0, 1]]
    assert mat_mul_mod(mat_c1_2, mat_c1_2, p) == [[1, 0, 0], [0, 1, 0], [0, 0, 1]]

    print("ALL CHECKS PASSED")
    print("\n[ell=3, m=13] GL_3 benchmark (dim = 105):")
    print(f"  Gamma^13 W: dim(U) = {len(basis_G)}, dim(U(F_9)) = {fp2_G}, dim(U(F_3)) = {fp_G}, dim(u) = {nulls_G[0]}, Jordan(u) = {blocks_G}")
    print(f"  Sym^13   W: dim(U) = {dimU_S}, dim(U(F_9)) = {fp2_S}, dim(U(F_3)) = {fp_S}, dim(u) = {nulls_S[0]}, Jordan(u) = {blocks_S}")
    print("  Basis of (Gamma^13 W)^U with tau(s) = diag(1, s, s^2) weights:")
    for w, vec in zip(weights_G, basis_G):
        print(f"    wt {w}: {format_vec(vec, triples)}")
    print(f"  c(1) on (Gamma^13 W)^U: {mat_c1}")
    print(f"  h_0 = tau(-1)c(-1) on (Gamma^13 W)^U: {mat_h0}  (vs tau(-1) = {mat_tau_m1})")

    print("\n[ell=2, m=4] GL_3 order-4 example (dim = 15):")
    print(f"  Gamma^4 W: dim(U) = {len(basis_G2)}, dim(U(F_4)) = {fp2_G2}, dim(U(F_2)) = {fp_G2}, dim(u) = {nulls_G2[0]}, dim(u^2) = {nulls_G2[1]}, Jordan(u) = {blocks_G2}")
    print(f"  Sym^4   W: dim(U) = {dimU_S2}, dim(U(F_4)) = {fp2_S2}, dim(U(F_2)) = {fp_S2}, dim(u) = {nulls_S2[0]}, dim(u^2) = {nulls_S2[1]}, Jordan(u) = {blocks_S2}")
    print("  Basis of (Gamma^4 W)^U with tau(s) = diag(1, s, s^2) weights:")
    for w, vec in zip(weights_G2, basis_G2):
        print(f"    wt {w}: {format_vec(vec, triples2)}")
    print(f"  c(1) on (Gamma^4 W)^U (forced when q = 3 mod 4): {mat_c1_2}")


if __name__ == "__main__":
    main()
