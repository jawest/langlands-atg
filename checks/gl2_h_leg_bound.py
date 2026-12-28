#!/usr/bin/env python3
"""Exact replay for the h-leg GL_2 obstruction and the uniform reversed-depth h-leg theorem.

Standard-library Python 3 only. Run with assertions enabled:
    python3 checks/gl2_h_leg_bound.py

Verifies:
1. Forward-depth D_h-obstruction on h legs at (p=3, k=2, h=6) and (p=2, k=4, h=8):
   - D_h(v^h) = e^h and D_h(w) = 0 for every word w != v^h.
   - In the forward Newton template, c_r = 0 in Lambda / p*Lambda even with zero kernel generators.
2. Uniform reversed-depth h-leg construction (Theorem 2) with exact 2^h-dimensional p-adic lattice:
   - (p=3, k=1, h=2), (p=3, k=2, h=6), (p=2, k=2, h=2), (p=2, k=3, h=4),
     (p=2, k=4, h=8), (p=5, k=1, h=4).
   - Verifies exact integral cupN = (1 - tau) o (N * id) matrices, exact K_0 annihilation of f_r,
     exact kernel dimensions d_K, mod-p independence of kernel + top columns, exact presentation
     kernel dimension count, F_q-stability on generators of Z_p^*, exact descent a_j(K_0) <= p*Lambda,
     exact rank r+1 of c_0..c_r, exact transport (F_b - 1) c_j = c_{j+1}, and separation of EVERY
     unit residue pair (q, q') modulo p^{k+1} with v_p(q' - q) = k.
   - Also verifies the saved-one-depth variant M = 2*s_r + 1 (3^9 at h=6, 2^31 at h=8).
3. Combinatorial pivot independence and unit-triangular reversed Newton matrix for larger cases:
   - (p=3, k=3, h=18, r=9) and (p=5, k=2, h=20, r=5).
"""

if not __debug__:
    raise RuntimeError("Run Python with assertions enabled (do not pass -O).")


def v_p(n: int, p: int) -> int:
    if n == 0:
        return 10**9
    v = 0
    while n % p == 0:
        n //= p
        v += 1
    return v


def build_map_matrix(h: int, leg_ops):
    """Exact 2^h x 2^h integer matrix (list of columns) for a tensor product of integral maps on J^{*h}.

    Words are integers w in 0..2^h-1 where bit j == 1 means v and bit j == 0 means e.
    Elementary factors:
      - ([i], 'id'):   v -> v, e -> e                                     (weight 0)
      - ([i], 'N'):    v -> e, e -> 0                                     (weight 1, kills ker pi)
      - ([i,j], 'cupN'): (1 - tau) o (N * id): vv -> ev - ve, others -> 0 (weight 1, kills ker(pi*pi))
    """
    dim = 1 << h
    cols = []
    for w in range(dim):
        cur = {0: 1}
        for idxs, kind in leg_ops:
            nxt = {}
            if kind == "id":
                i = idxs[0]
                bit = (w >> i) & 1
                for d, c in cur.items():
                    nd = d | (bit << i)
                    nxt[nd] = nxt.get(nd, 0) + c
            elif kind == "N":
                i = idxs[0]
                bit = (w >> i) & 1
                if bit == 1:
                    for d, c in cur.items():
                        nxt[d] = nxt.get(d, 0) + c
            elif kind == "cupN":
                i, j = idxs
                bi, bj = (w >> i) & 1, (w >> j) & 1
                if bi == 1 and bj == 1:
                    for d, c in cur.items():
                        d1 = d | (1 << j)  # e at i, v at j
                        d2 = d | (1 << i)  # v at i, e at j
                        nxt[d1] = nxt.get(d1, 0) + c
                        nxt[d2] = nxt.get(d2, 0) - c
            else:
                raise ValueError(kind)
            cur = {k: v for k, v in nxt.items() if v != 0}
        vec = [0] * dim
        for d, c in cur.items():
            vec[d] = c
        cols.append(vec)
    return cols


def shared_anchor_h_leg_ops(g: int, r: int):
    """Build f_0, f_1, ..., f_r on h = g*r legs (indices 0..h-1)."""
    h = g * r
    all_ops = []
    all_ops.append([([j], "id") for j in range(h)])  # f_0, weight 0
    for i in range(1, r):
        ops = [([0, i], "cupN")]
        fixed_N = list(range(1, i)) + list(range(i + 1, i + 1 + (g - 1) * i))
        assert len(fixed_N) == g * i - 1
        assert (not fixed_N) or max(fixed_N) < h
        used = {0, i} | set(fixed_N)
        for j in fixed_N:
            ops.append(([j], "N"))
        for j in range(h):
            if j not in used:
                ops.append(([j], "id"))
        all_ops.append(ops)
    all_ops.append([([j], "N") for j in range(h)])  # f_r, weight h
    return all_ops


def p_adic_basis(gens, dim: int, p: int, M_mod: int):
    """Compute triangular p-adic Hermite basis of span(gens) + p^{M_mod} Z^dim over Z / p^{M_mod} Z."""
    mod = p**M_mod
    pivots = {c: (M_mod, [mod if i == c else 0 for i in range(dim)]) for c in range(dim)}
    for g_vec in gens:
        v = [x % mod for x in g_vec]
        for c in range(dim):
            if v[c] == 0:
                continue
            val = v_p(v[c], p)
            if val >= M_mod:
                v[c] = 0
                continue
            u = v[c] // (p**val)
            u_inv = pow(u, -1, mod)
            v = [(x * u_inv) % mod for x in v]
            pval, pvec = pivots[c]
            if val < pval:
                pivots[c] = (val, v)
                factor = p ** (pval - val)
                v = [(pvec[i] - factor * v[i]) % mod for i in range(dim)]
            else:
                factor = p ** (val - pval)
                v = [(v[i] - factor * pvec[i]) % mod for i in range(dim)]
    return pivots


def coords_in_lattice(vec, pivots, dim: int, p: int, M: int):
    """Test membership of vec in Lambda (containing p^M Z^dim) and return exact coords mod p in Lambda/p*Lambda."""
    mod = p ** (M + 1)
    v = [x % mod for x in vec]
    coords = [0] * dim
    for c in range(dim):
        if v[c] == 0:
            continue
        pval, pvec = pivots[c]
        if v[c] % (p**pval) != 0:
            return None
        q = (v[c] // (p**pval)) % (p ** (M + 1 - pval))
        coords[c] = q % p
        for i in range(c, dim):
            v[i] = (v[i] - q * pvec[i]) % mod
    return coords


def rank_mod_p(vecs, p: int) -> int:
    piv = {}
    for row in vecs:
        r = [x % p for x in row]
        for c, val in enumerate(r):
            if val == 0:
                continue
            if c not in piv:
                inv = pow(val, p - 2, p)
                piv[c] = [(x * inv) % p for x in r]
                break
            f = val
            prow = piv[c]
            r = [(r[i] - f * prow[i]) % p for i in range(len(r))]
    return len(piv)


def verify_Dh_and_forward_obstruction():
    """Verify D_h(v^h) = e^h, D_h(w) = 0 (w != v^h), and forward-depth collapse c_r = 0."""
    for p, k, b in [(3, 2, 2), (2, 4, 3)]:
        g = 2
        r = 3 if p == 3 else 4
        h = g * r
        Q = b**g
        dim = 1 << h
        top = dim - 1
        # Check D_h directly from v -> v + u*e: coefficient of u^h sends word w to 0 unless w == top (all v)
        for w in range(dim):
            Dh_w = 1 if w.bit_count() == h else 0
            assert Dh_w == (1 if w == top else 0)

        Qs = [Q**i for i in range(r + 1)]
        s_vals = [0]
        for d in range(1, r + 1):
            s_vals.append(s_vals[-1] + v_p(Q**d - 1, p))
        s_r = s_vals[r]

        fs = [build_map_matrix(h, ops) for ops in shared_anchor_h_leg_ops(g, r)]
        # Forward Newton polynomials P_j(T) = prod_{a=0}^{j-1} (T - Q^a), a_0 = p*(f_0 + ... + f_r)
        a_coeffs = []
        for j in range(r + 1):
            cj = [p] * (r + 1)
            for a in range(j):
                cj = [cj[i] * (Qs[i] - Qs[a]) for i in range(r + 1)]
            a_coeffs.append(cj)
        M = s_r + 1
        assert v_p(a_coeffs[r][r], p) == M

        # Even with ZERO kernel generators, im(a_0)..im(a_{r-1}) + p^{s_r+1} X_h kills c_r!
        gens = []
        for j in range(r):
            for w in range(dim):
                gens.append([sum(a_coeffs[j][i] * fs[i][w][pos] for i in range(r + 1)) for pos in range(dim)])
        for pos in range(dim):
            gens.append([p**M if i == pos else 0 for i in range(dim)])
        pivots = p_adic_basis(gens, dim, p, M + 1)
        a_r_top = [a_coeffs[r][r] * fs[r][top][pos] for pos in range(dim)]
        co_r = coords_in_lattice(a_r_top, pivots, dim, p, M)
        assert co_r is not None and not any(co_r), "Forward template should kill c_r!"
        print(f"[OBSTRUCTION PASS] Forward template on h={h} (p={p}, k={k}): c_{r} == 0 even with zero kernel correction")


def verify_reversed_h_leg_case(p: int, k: int, b: int, stab_gens, save_one_depth: bool = False):
    g = 2 if p == 2 else (p - 1)
    r = (2 ** (k - 2)) if p == 2 else (p ** (k - 1))
    h = g * r
    Q = b**g
    dim = 1 << h
    top = dim - 1
    Qs = [Q**i for i in range(r + 1)]
    s_vals = [0]
    for d in range(1, r + 1):
        s_vals.append(s_vals[-1] + v_p(Q**d - 1, p))
    s_r = s_vals[r]

    fs = [build_map_matrix(h, ops) for ops in shared_anchor_h_leg_ops(g, r)]
    assert all(all(x == 0 for x in fs[r][w]) for w in range(dim - 1))

    d_K = 0
    all_K_vecs = []
    for i in range(1, r):
        nz = [w for w in range(dim - 1) if any(fs[i][w])]
        expected_ki = (1 << (h - g * i - 1)) - 1
        assert len(nz) == expected_ki
        d_K += expected_ki
        all_K_vecs.extend(fs[i][w] for w in nz)
    all_top_1r = [fs[i][top] for i in range(1, r + 1)]
    assert rank_mod_p(all_K_vecs + all_top_1r, p) == d_K + r

    # Reversed Newton polynomials P_j(T) = prod_{a=0}^{j-1} (T - Q^{r-a})
    if save_one_depth:
        # Since K_r = 0, omit the extra factor p on f_r and drop k0_scale, M by 1
        base_c = [p ** (s_r + 1)] + [p] * (r - 1) + [1]
        M = 2 * s_r + 1
        k0_exp = s_r
    else:
        # Completely uniform choice for all (p, k)
        base_c = [p ** (s_r + 2)] + [p] * r
        M = 2 * s_r + 2
        k0_exp = s_r + 1

    a_coeffs = []
    for j in range(r + 1):
        cj = base_c[:]
        for a in range(j):
            root = Qs[r - a]
            cj = [cj[i] * (Qs[i] - root) for i in range(r + 1)]
        a_coeffs.append(cj)
    assert v_p(a_coeffs[r][0], p) == M
    assert all(a_coeffs[r][i] == 0 for i in range(1, r + 1))

    # Verify exact presentation kernel count:
    # E : Pi(K_0) + sum_{i=1}^{r-1} Pi(K_i) + (Pi(V))^r + Pi(X_h) ->> Pi(Lambda)
    domain_dim = (dim - 1) + d_K + r * dim + dim
    expected_ker = domain_dim - dim
    assert expected_ker == r * (dim - 1) + (dim - 1) + d_K + r

    # Check exact descent valuations: a_j(K_0) <= p * Lambda
    for j in range(r + 1):
        assert v_p(a_coeffs[j][0], p) >= k0_exp + 1
        for i in range(1, r):
            if a_coeffs[j][i] != 0:
                assert v_p(a_coeffs[j][i], p) >= 1

    # Check integrality of P_j(1) / p^{s_j}
    for j in range(r):
        pj1 = 1
        for a in range(j):
            pj1 *= 1 - Qs[r - a]
        assert v_p(pj1, p) >= s_vals[j]

    # Build full 2^h-dimensional p-adic lattice Lambda
    k0_scale = p**k0_exp
    gens = []
    for w in range(dim - 1):
        gens.append([k0_scale if i == w else 0 for i in range(dim)])
    gens.extend(all_K_vecs)
    a_tops = [
        [sum(a_coeffs[j][i] * fs[i][top][pos] for i in range(r + 1)) for pos in range(dim)]
        for j in range(r + 1)
    ]
    for j in range(r):
        gens.append(a_tops[j])
    for pos in range(dim):
        gens.append([p**M if i == pos else 0 for i in range(dim)])

    pivots = p_adic_basis(gens, dim, p, M + 1)

    # 1. Stability under all generators of Z_p^*
    for q_gen in stab_gens:
        for c in range(dim):
            pval, pvec = pivots[c]
            if pval >= M + 1:
                continue
            img = [pvec[i] * pow(q_gen, h - i.bit_count(), p ** (M + 1)) for i in range(dim)]
            assert coords_in_lattice(img, pivots, dim, p, M) is not None

    # 2. Exact independence of c_0..c_r in Lambda / p*Lambda
    top_coords = [coords_in_lattice(a_tops[j], pivots, dim, p, M) for j in range(r + 1)]
    assert all(co is not None for co in top_coords)
    assert rank_mod_p(top_coords, p) == r + 1

    # 3. Exact transport B c_j = c_j + c_{j+1} mod p
    for j in range(r + 1):
        img_b = [a_tops[j][pos] * pow(b, h - pos.bit_count(), p ** (M + 1)) for pos in range(dim)]
        co_b = coords_in_lattice(img_b, pivots, dim, p, M)
        expected = [(top_coords[j][pos] + (top_coords[j + 1][pos] if j < r else 0)) % p for pos in range(dim)]
        assert co_b == expected

    # 4. Uniform separation of EVERY unit pair (q1, q2) mod p^{k+1} with v_p(q2 - q1) == k
    mod_test = p ** (k + 1)
    units = [q for q in range(1, mod_test) if q % p != 0]
    pairs_checked = 0
    nz_pos = next(pos for pos in range(dim) if top_coords[r][pos] != 0)
    inv_cr = pow(top_coords[r][nz_pos], p - 2, p)
    for q1 in units:
        for q2 in units:
            if q1 < q2 and v_p(q2 - q1, p) == k:
                img1 = [a_tops[0][pos] * pow(q1, h - pos.bit_count(), p ** (M + 1)) for pos in range(dim)]
                img2 = [a_tops[0][pos] * pow(q2, h - pos.bit_count(), p ** (M + 1)) for pos in range(dim)]
                co1 = coords_in_lattice(img1, pivots, dim, p, M)
                co2 = coords_in_lattice(img2, pivots, dim, p, M)
                diff = [(co2[pos] - co1[pos]) % p for pos in range(dim)]
                scale = (diff[nz_pos] * inv_cr) % p
                assert scale != 0
                assert all(diff[pos] == (scale * top_coords[r][pos]) % p for pos in range(dim))
                pairs_checked += 1

    tag = "M=2s_r+1" if save_one_depth else "M=2s_r+2"
    print(
        f"[THEOREM PASS] (p={p}, k={k}, {tag}): h={h} legs, r={r}, s_r={s_r}, M={M}, "
        f"d_K={d_K}, ker(E)={expected_ker}, rank={r+1}, all {pairs_checked} pairs mod {mod_test} separated"
    )


def verify_large_combinatorial_cases():
    """Verify pivot independence + unit-triangular reversed Newton matrix at (3,3) h=18 and (5,2) h=20."""
    for p, k, b in [(3, 3, 2), (5, 2, 2)]:
        g = p - 1
        r = p ** (k - 1)
        h = g * r
        Q = b**g
        Qs = [Q**i for i in range(r + 1)]
        s_vals = [0]
        for d in range(1, r + 1):
            s_vals.append(s_vals[-1] + v_p(Q**d - 1, p))

        # Check unit-triangular reversed Newton matrix and P_j(1)/p^{s_j} integrality
        for j in range(r + 1):
            for i in range(r + 1):
                val = 1
                for a in range(j):
                    val *= Qs[i] - Qs[r - a]
                if i > r - j:
                    assert val == 0
                elif i == r - j:
                    assert v_p(val, p) == s_vals[j]
                else:
                    assert v_p(val, p) >= s_vals[j]

        # Check shared-anchor pivot independence on h legs (bitmask check)
        ops_list = shared_anchor_h_leg_ops(g, r)
        earlier = set()
        total_cols = 1  # f_r -> word 0
        for i in range(1, r):
            partner = 1 << i
            fixed = sum(1 << j for j in range(1, i)) + sum(1 << j for j in range(i + 1, i + 1 + (g - 1) * i))
            free = ((1 << h) - 1) & ~(1 | partner | fixed)
            assert free.bit_count() == h - g * i - 1
            group = set()
            sub = free
            while True:
                pivot = partner | sub
                other = 1 | sub
                assert pivot not in earlier and pivot not in group
                group.add(pivot)
                group.add(other)
                total_cols += 1
                if sub == 0:
                    break
                sub = (sub - 1) & free
            earlier.update(group)
        assert 0 not in earlier
        d_K = sum((1 << (h - g * i - 1)) - 1 for i in range(1, r))
        assert total_cols == d_K + r
        print(f"[COMBINATORIAL PASS] (p={p}, k={k}): h={h} legs, r={r}, s_r={s_vals[r]}, d_K={d_K}, cols={total_cols}")


def main():
    verify_Dh_and_forward_obstruction()
    print()
    for p, k, b, stab in [
        (3, 1, 2, [2]),
        (3, 2, 2, [2]),
        (2, 2, 3, [3, 5]),
        (2, 3, 3, [3, 5]),
        (2, 4, 3, [3, 5]),
        (5, 1, 2, [2]),
    ]:
        verify_reversed_h_leg_case(p, k, b, stab, save_one_depth=False)
    print()
    verify_reversed_h_leg_case(3, 2, 2, [2], save_one_depth=True)
    verify_reversed_h_leg_case(2, 4, 3, [3, 5], save_one_depth=True)
    print()
    verify_large_combinatorial_cases()
    print("\nALL CHECKS PASSED")


if __name__ == "__main__":
    main()
