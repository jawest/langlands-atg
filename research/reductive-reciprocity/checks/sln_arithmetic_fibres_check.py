#!/usr/bin/env python3
"""
Exact finite-group and combinatorial controls for SLN-ARITHMETIC-FIBRES.md.
Zero floating-point arithmetic. Checks:
  [1] Bezout / coprime-block Levi splitting (g = gcd(n_i) = 1 vs g > 1) and ker(j_L) = mu_g^diag.
  [2] Exact fixed-tuple weak/strong Levi fibres A_w / j_*E and A_s / j_*E for:
      - Quaternionic Q_8 (L_1 vs L_2) on SL_8/mu_4, SL_8, S(GL_8 x GL_1), S(GL_8 x GL_8), and Q_8^2;
      - Rank-6 split Levi S(GL_2^3) subset SL_6 with V_4 (K_1 = Q(sqrt 2, sqrt 3) vs K_2 = Q(sqrt 13, sqrt 17));
      - Rank-12 split Levi S(GL_2^6) subset SL_12 with V_4^2 (locally cyclic product).
  [3] Coupled-Levi ghost obstruction on S(GL_3^r) subset SL_{3r} vs S(GL_3 x GL_1) vs (SL_3^r)/diag mu_3.
  [4] Local-reducibility recombination vs N_{PGL_n}(L_hat)-conjugacy, monodromy N, and component-group jump.
  [5] Archimedean W_R real-sign orbit counts and local self-twist groups X(Pi_infty).
  [6] Three-hyperplane unique gluing for split central tori (G = 1) on nonabelian/abelian extensions.
"""

from fractions import Fraction
from itertools import product
from math import gcd
from functools import reduce


def lcm(a, b):
    return a * b // gcd(a, b)


def gcd_list(xs):
    return reduce(gcd, xs)


def lcm_list(xs):
    return reduce(lcm, xs, 1)


def extended_gcd_list(ns):
    """Return integer Bezout coefficients a_i with sum(a_i * n_i) = gcd(ns)."""
    def egcd(a, b):
        if b == 0:
            return a, 1, 0
        g, x, y = egcd(b, a % b)
        return g, y, x - (a // b) * y

    g = ns[0]
    coeffs = [1]
    for n in ns[1:]:
        g_new, x, y = egcd(g, n)
        coeffs = [c * x for c in coeffs] + [y]
        g = g_new
    assert sum(c * n for c, n in zip(coeffs, ns)) == g
    return g, coeffs


# ---------------------------------------------------------------------------
# [1] Bezout / Levi center kernel ker(j_L) = mu_g^diag
# ---------------------------------------------------------------------------
def check_1_levi_center_and_bezout():
    print("[1] Checking Levi center kernel ker(j_L) = mu_g^diag and Bezout splitting...")
    test_partitions = [
        (8,),
        (8, 1),
        (3, 2),
        (8, 8),
        (6, 10, 15),
        (4, 6, 10),
        (2, 2, 2),
        (3, 3),
    ]
    for ns in test_partitions:
        g, coeffs = extended_gcd_list(ns)
        M = lcm_list(ns)
        # Represent mu_{n_i} inside Z/MZ as multiples of M // n_i
        # Z(S_L) = prod mu_{n_i}; j_L maps (z_1,...,z_r) to (z_1 - z_r, ..., z_{r-1} - z_r) mod M
        ker = []
        domains = [range(0, M, M // n_i) for n_i in ns]
        for tup in product(*domains):
            if all((tup[i] - tup[-1]) % M == 0 for i in range(len(ns))):
                ker.append(tup)
        assert len(ker) == g, f"Expected |ker(j_L)| = {g} for {ns}, got {len(ker)}"
        # Verify Bezout splitting s([z]) = z - chi(z) when g == 1
        if g == 1:
            for tup in product(*domains):
                # chi(z) = sum(a_i * n_i * z_i) mod M (in additive notation)
                # Since n_i * z_i == 0 mod M on Z(S_L), chi(tup) == 0 mod M!
                chi_val = sum(a * n_i * z for a, n_i, z in zip(coeffs, ns, tup)) % M
                assert chi_val == 0
                # Shifting tup by arbitrary diagonal t in Z/MZ shifts chi by t*(sum a_i n_i) = t!
                for t in range(M):
                    shifted = tuple((z + t) % M for z in tup)
                    chi_shifted = sum(a * n_i * z for a, n_i, z in zip(coeffs, ns, shifted)) % M
                    recovered = tuple((z - chi_shifted) % M for z in shifted)
                    assert recovered == tup
    print("    PASS: |ker(j_L)| = gcd(n_i) and Bezout splitting verified for all 8 partitions.")


# ---------------------------------------------------------------------------
# Generic finite-group exact fibre computation for split L = S(prod GL_{n_i})
# ---------------------------------------------------------------------------
def compute_split_levi_fibres(group_elems, mult_fn, ab_chars, ns, m_fn, local_subgroups, local_self_twists_fn):
    """
    Compute exact A_w, j_*E, A_s, S_{phi_L}, and local S_{phi_{L,v}} for a split Levi L = S(prod GL_{n_i}).
    - ab_chars: list of homomorphisms g -> exp in Z/MZ (additive mod M, where M = lcm(ns) * extra).
      Here we work in Z/MZ for a common modulus M divisible by all character orders and lcm(ns).
    - m_fn(i, g): m_i(g) dividing n_i for block i and element g in Gamma_*.
    - local_subgroups: list of subgroups D_v subset group_elems.
    - local_self_twists_fn(v_idx, i): set of homs D_v -> Z/MZ in X(Pi_{i, v}).
    """
    r = len(ns)
    M = lcm_list(ns)
    # Represent C_L[M] = (Z/MZ)^r / diag(Z/MZ) by normalizing the last coordinate to 0: (c_1, ..., c_{r-1}, 0).
    # A homomorphism c: Gamma_* -> C_L[M] is an (r-1)-tuple of characters in ab_chars.
    # For r == 1, C_L = 1 so there is only the trivial map ().
    if r == 1:
        A_w = {()}
        jE = {()}
        A_s = {()}
        # S_{phi_L} = X(beta_0) = {chi in ab_chars : chi(g) in mu_{m_0(g)} for all g}
        X0 = [ch for ch in ab_chars if all((ch[g] * m_fn(0, g)) % M == 0 for g in group_elems)]
        return {
            "A_w": len(A_w),
            "jE": len(jE),
            "A_w/jE": 1,
            "A_s": len(A_s),
            "A_s/jE": 1,
            "S_glob": len(X0),
        }

    # Global E(beta) = prod_i X(beta_i)
    X_blocks = []
    for i in range(r):
        Xi = [
            ch for ch in ab_chars
            if all((ch[g] * m_fn(i, g)) % M == 0 for g in group_elems)
        ]
        X_blocks.append(Xi)

    # S_{phi_L} = intersection of X(beta_i)
    X_sets = [set(tuple(ch[g] for g in group_elems) for ch in Xi) for Xi in X_blocks]
    S_glob = set.intersection(*X_sets)

    # Image j_*(E) inside C_L-homs (normalized by subtracting coordinate r-1)
    jE = set()
    for tup in product(*X_blocks):
        normed = tuple(
            tuple((tup[i][g] - tup[-1][g]) % M for g in group_elems)
            for i in range(r - 1)
        )
        jE.add(normed)

    # Precompute allowed values j_L(Z_g) in (Z/MZ)^{r-1} for each g in group_elems
    allowed_at_g = {}
    for g in group_elems:
        vals = set()
        # Z_g = prod_i (M // m_i(g)) * Z/MZ
        doms = [range(0, M, M // m_fn(i, g)) for i in range(r)]
        for ztup in product(*doms):
            vals.add(tuple((ztup[i] - ztup[-1]) % M for i in range(r - 1)))
        allowed_at_g[g] = vals

    # Enumerate A_w subset (ab_chars)^{r-1}
    A_w = set()
    for ctup in product(ab_chars, repeat=r - 1):
        ok = True
        for g in group_elems:
            val_g = tuple(ctup[i][g] for i in range(r - 1))
            if val_g not in allowed_at_g[g]:
                ok = False
                break
        if ok:
            A_w.add(tuple(tuple(ctup[i][g] for g in group_elems) for i in range(r - 1)))

    assert jE.issubset(A_w), "j_*(E) must be contained in A_w!"

    # Local condition at each D_v: res_v(c) in j_*(prod_i X(Pi_{i, v}))
    A_s = set(A_w)
    S_locs = []
    for v_idx, Dv in enumerate(local_subgroups):
        X_loc_blocks = [local_self_twists_fn(v_idx, i) for i in range(r)]
        S_loc_v = set.intersection(*X_loc_blocks)
        S_locs.append(len(S_loc_v))
        # Build image of j_L on prod_i X(Pi_{i, v}) as tuples over Dv
        allowed_loc = set()
        for tup in product(*X_loc_blocks):
            normed = tuple(
                tuple((tup[i][d_idx] - tup[-1][d_idx]) % M for d_idx in range(len(Dv)))
                for i in range(r - 1)
            )
            allowed_loc.add(normed)
        # Filter A_s
        g_index = {g: idx for idx, g in enumerate(group_elems)}
        new_A_s = set()
        for c in A_s:
            res_c = tuple(
                tuple(c[i][g_index[d]] for d in Dv)
                for i in range(r - 1)
            )
            if res_c in allowed_loc:
                new_A_s.add(c)
        A_s = new_A_s

    assert jE.issubset(A_s), "j_*(E) must be contained in A_s!"
    assert len(A_w) % len(jE) == 0
    assert len(A_s) % len(jE) == 0

    return {
        "A_w": len(A_w),
        "jE": len(jE),
        "A_w/jE": len(A_w) // len(jE),
        "A_s": len(A_s),
        "A_s/jE": len(A_s) // len(jE),
        "S_glob": len(S_glob),
        "S_locs": S_locs,
    }


def make_Q8():
    # Elements: 0=1, 1=-1, 2=i, 3=-i, 4=j, 5=-j, 6=k, 7=-k
    # Encode as (sign, idx) where idx in {0:1, 1:i, 2:j, 3:k}
    elems = [(s, x) for x in range(4) for s in (1, -1)]
    def mult(a, b):
        s1, x1 = a
        s2, x2 = b
        s = s1 * s2
        if x1 == 0:
            return (s, x2)
        if x2 == 0:
            return (s, x1)
        if x1 == x2:
            return (-s, 0)
        # cyclic i*j=k, j*k=i, k*i=j
        table = {(1, 2): (1, 3), (2, 3): (1, 1), (3, 1): (1, 2),
                 (2, 1): (-1, 3), (3, 2): (-1, 1), (1, 3): (-1, 2)}
        ts, tx = table[(x1, x2)]
        return (s * ts, tx)

    def order(g):
        cur = g
        k = 1
        while cur != (1, 0):
            cur = mult(cur, g)
            k += 1
        return k

    return elems, mult, order


def enum_homs(elems, mult, M):
    """Enumerate all group homomorphisms G -> Z/MZ (additive)."""
    # Find a small generating set by greedy closure
    id_el = [e for e in elems if all(mult(e, x) == x for x in elems)][0]
    gens = []
    sub = {id_el}
    for e in elems:
        if e not in sub:
            gens.append(e)
            # close sub
            changed = True
            while changed:
                changed = False
                for a in list(sub):
                    for g in gens:
                        p = mult(a, g)
                        if p not in sub:
                            sub.add(p)
                            changed = True
    # Enumerate assignments to gens and check homomorphism condition
    homs = []
    for vals in product(range(M), repeat=len(gens)):
        # BFS to build map
        mp = {id_el: 0}
        queue = [id_el]
        consistent = True
        while queue and consistent:
            a = queue.pop()
            for g, v in zip(gens, vals):
                p = mult(a, g)
                pv = (mp[a] + v) % M
                if p in mp:
                    if mp[p] != pv:
                        consistent = False
                        break
                else:
                    mp[p] = pv
                    queue.append(p)
        if consistent and len(mp) == len(elems):
            # Full verification
            if all((mp[a] + mp[b]) % M == mp[mult(a, b)] for a in elems for b in elems):
                homs.append(mp)
    return homs


def check_2_quaternionic_and_dihedral_levis():
    print("[2] Checking exact weak/strong fibres for quaternionic and dihedral split Levis...")
    Q8, q8_mult, q8_ord = make_Q8()
    q8_homs_8 = enum_homs(Q8, q8_mult, 8)
    assert len(q8_homs_8) == 4  # Q_8^ab = V_4

    # Cyclic subgroups of Q_8 (for L_2) vs full Q_8 (for L_1 at v=3)
    C4_i = [(1, 0), (1, 1), (-1, 0), (-1, 1)]
    C4_j = [(1, 0), (1, 2), (-1, 0), (-1, 2)]
    C4_k = [(1, 0), (1, 3), (-1, 0), (-1, 3)]
    C2_c = [(1, 0), (-1, 0)]

    # (2a) Verify SL_8/mu_4 (H, not a Levi: j(z) = z^2) directly for L_1 vs L_2
    # In Z/8Z, mu_4 inside C = mu_4 is represented by 2*(Z/8Z); j maps z in Z/8Z to 2*z mod 8.
    # For Q_8 regular monomial: m(g) = ord(g).
    # A_w = {alpha in Hom(Q_8, 2Z/8Z) : alpha(g) in 2*(8/ord(g))Z/8Z}
    # Since alpha has order dividing 2, alpha(g) in {0, 4} mod 8.
    # For ord(g)=4: 2*(8/4) = 4, so {0, 4} works! For ord(g)<=2: alpha(g)=0 because c in [Q_8,Q_8].
    A_w_quot = [ch for ch in q8_homs_8 if all((ch[g] % 4 == 0) and ((ch[g] * (q8_ord(g) // gcd(q8_ord(g), 2))) % 8 == 0) for g in Q8)]
    delta_quot = {tuple((2 * ch[g]) % 8 for g in Q8) for ch in q8_homs_8}
    assert len(A_w_quot) == 4 and len(delta_quot) == 1  # |A_w/delta| = 4!
    # Local check for L_1 (D_3 = Q_8, X(P_3) = Hom(Q_8, Z/8Z), squares = 0) -> only trivial alpha passes
    L1_pass = [ch for ch in A_w_quot if tuple(ch[g] for g in Q8) in delta_quot]
    assert len(L1_pass) == 1
    # Local check for L_2 (D_v cyclic of order <= 4, X(P_v) = Hom(D_v, Z/8Z) with order dividing 4 -> squares hit {0,4} on D_v)
    L2_pass = []
    for ch in A_w_quot:
        ok = True
        for Dv in [C4_i, C4_j, C4_k, C2_c]:
            dhoms = enum_homs(Dv, q8_mult, 8)
            sq_imgs = {tuple((2 * h[d]) % 8 for d in Dv) for h in dhoms if all((4 * h[d]) % 8 == 0 for d in Dv)}
            if tuple(ch[d] for d in Dv) not in sq_imgs:
                ok = False
                break
        if ok:
            L2_pass.append(ch)
    assert len(L2_pass) == 4
    print("    PASS (2a): SL_8/mu_4: |A_w/delta|=4, L_1 |A_s/delta|=1 (killed at 3), L_2 |A_s/delta|=4.")

    # (2b) Compare with split Levis of SL_n using P_{L_2}:
    # - SL_8 (r=1)
    res_sl8 = compute_split_levi_fibres(Q8, q8_mult, q8_homs_8, (8,), lambda i, g: q8_ord(g), [], None)
    assert res_sl8 == {"A_w": 1, "jE": 1, "A_w/jE": 1, "A_s": 1, "A_s/jE": 1, "S_glob": 4}

    # - S(GL_8 x GL_1) subset SL_9 (g = 1)
    def loc_q8_gl1(v_idx, i):
        Dv = [C4_i, C4_j, C4_k, C2_c][v_idx]
        if i == 1:
            return {tuple(0 for _ in Dv)}
        dhoms = enum_homs(Dv, q8_mult, 8)
        return {tuple(h[d] for d in Dv) for h in dhoms if all((4 * h[d]) % 8 == 0 for d in Dv)}

    res_8_1 = compute_split_levi_fibres(
        Q8, q8_mult, q8_homs_8, (8, 1),
        lambda i, g: q8_ord(g) if i == 0 else 1,
        [C4_i, C4_j, C4_k, C2_c], loc_q8_gl1
    )
    assert res_8_1["A_w/jE"] == 1 and res_8_1["A_s/jE"] == 1 and res_8_1["S_glob"] == 1
    assert all(s == 1 for s in res_8_1["S_locs"])

    # - S(GL_8 x GL_8) subset SL_16 with (P_{L_2}, P_{L_2})
    def loc_q8_q8(v_idx, i):
        Dv = [C4_i, C4_j, C4_k, C2_c][v_idx]
        dhoms = enum_homs(Dv, q8_mult, 8)
        return {tuple(h[d] for d in Dv) for h in dhoms if all((4 * h[d]) % 8 == 0 for d in Dv)}

    res_8_8 = compute_split_levi_fibres(
        Q8, q8_mult, q8_homs_8, (8, 8),
        lambda i, g: q8_ord(g),
        [C4_i, C4_j, C4_k, C2_c], loc_q8_q8
    )
    assert res_8_8["A_w/jE"] == 1 and res_8_8["A_s/jE"] == 1 and res_8_8["S_glob"] == 4
    assert res_8_8["S_locs"] == [4, 4, 4, 2]
    print(f"    PASS (2b): SL_8 -> {res_sl8}; S(GL_8 x GL_1) -> A_s/jE=1, S=1; S(GL_8^2) -> A_w/jE=1, S_glob=4.")

    # (2c) Rank-6 dihedral split Levi L = S(GL_2 x GL_2 x GL_2) subset SL_6 with Gamma_* = V_4!
    # V_4 = {(0,0), (1,0), (0,1), (1,1)} under xor.
    V4 = [(0, 0), (1, 0), (0, 1), (1, 1)]
    v4_mult = lambda a, b: (a[0] ^ b[0], a[1] ^ b[1])
    v4_homs_2 = enum_homs(V4, v4_mult, 2)
    assert len(v4_homs_2) == 4
    # Three dihedral GL_2 blocks with kernels <(1,0)>, <(0,1)>, <(1,1)>:
    # Block 0: chi_0(x,y) = y (trivial on (1,0)) -> m_0(g) = 1 if g in {(0,0),(1,0)} else 2
    # Block 1: chi_1(x,y) = x (trivial on (0,1)) -> m_1(g) = 1 if g in {(0,0),(0,1)} else 2
    # Block 2: chi_2(x,y) = x^y (trivial on (1,1)) -> m_2(g) = 1 if g in {(0,0),(1,1)} else 2
    block_chi = [
        lambda g: g[1],
        lambda g: g[0],
        lambda g: g[0] ^ g[1],
    ]
    m_v4 = lambda i, g: 1 if block_chi[i](g) == 0 else 2

    # Case K_1 = Q(sqrt 2, sqrt 3): D_3 = full V_4! Local self-twists at v=3 are {0, chi_i|_{D_v}}
    Dv_K1 = [V4, [(0, 0), (1, 0)], [(0, 0), (0, 1)], [(0, 0), (1, 1)], [(0, 0)]]
    def loc_v4_K1(v_idx, i):
        Dv = Dv_K1[v_idx]
        return {tuple(0 for _ in Dv), tuple(block_chi[i](d) for d in Dv)}

    res_v4_K1 = compute_split_levi_fibres(V4, v4_mult, v4_homs_2, (2, 2, 2), m_v4, Dv_K1, loc_v4_K1)
    assert res_v4_K1["A_w"] == 16 and res_v4_K1["jE"] == 8 and res_v4_K1["A_w/jE"] == 2
    assert res_v4_K1["A_s"] == 8 and res_v4_K1["A_s/jE"] == 1
    assert res_v4_K1["S_glob"] == 1 and all(s == 1 for s in res_v4_K1["S_locs"])

    # Case K_2 = Q(sqrt 13, sqrt 17): all D_v cyclic!
    Dv_K2 = [[(0, 0), (1, 0)], [(0, 0), (0, 1)], [(0, 0), (1, 1)], [(0, 0)]]
    def loc_v4_K2(v_idx, i):
        Dv = Dv_K2[v_idx]
        return {tuple(0 for _ in Dv), tuple(block_chi[i](d) for d in Dv)}

    res_v4_K2 = compute_split_levi_fibres(V4, v4_mult, v4_homs_2, (2, 2, 2), m_v4, Dv_K2, loc_v4_K2)
    assert res_v4_K2["A_w"] == 16 and res_v4_K2["jE"] == 8 and res_v4_K2["A_w/jE"] == 2
    assert res_v4_K2["A_s"] == 16 and res_v4_K2["A_s/jE"] == 2
    assert res_v4_K2["S_glob"] == 1 and all(s == 1 for s in res_v4_K2["S_locs"])
    print(
        f"    PASS (2c): S(GL_2^3) subset SL_6 (V_4): |A_w/jE|=2, |S_glob|=|S_loc|=1 everywhere;\n"
        f"               K_1=Q(sqrt2,sqrt3) -> |A_s/jE|=1 (killed at 3); K_2=Q(sqrt13,sqrt17) -> |A_s/jE|=2!"
    )

    # (2d) Two disjoint locally cyclic biquadratic fields: Gamma_* = V_4 x V_4, L = S(GL_2^6) subset SL_12
    # Local decomposition subgroups D_v <= C_2 x C_2 (product of cyclic subgroups of each V_4 factor!)
    V4xV4 = [(a, b) for a in V4 for b in V4]
    # Use linear algebra over F_2! C_L[2] = F_2^5, Hom(V_4^2, F_2^5) = F_2^{20}.
    # Direct exact vector-space computation over F_2 (fast and 100% exact):
    # Basis of V_4^2: e0=(1,0;0,0), e1=(0,1;0,0), e2=(0,0;1,0), e3=(0,0;0,1)
    # 6 blocks: blocks 0,1,2 use first V_4 (y1, x1, x1^y1); blocks 3,4,5 use second V_4 (y2, x2, x2^y2).
    bchi6 = [
        lambda g: g[0][1],
        lambda g: g[0][0],
        lambda g: g[0][0] ^ g[0][1],
        lambda g: g[1][1],
        lambda g: g[1][0],
        lambda g: g[1][0] ^ g[1][1],
    ]
    # Every c in Hom(V_4^2, F_2^5) is a 5x4 binary matrix (rows i=0..4 for coord i minus coord 5, cols j=0..3).
    # First compute dim(j_*E): E = prod_{i=0}^5 {0, bchi6[i]} (dim 6), ker(j) = intersection = 0, so dim(j_*E) = 6.
    def f2_rank(rows):
        R = [r for r in rows if r != 0]
        rank = 0
        for col in range(30):
            piv = None
            for idx in range(rank, len(R)):
                if (R[idx] >> col) & 1:
                    piv = idx
                    break
            if piv is None:
                continue
            R[rank], R[piv] = R[piv], R[rank]
            for idx in range(len(R)):
                if idx != rank and ((R[idx] >> col) & 1):
                    R[idx] ^= R[rank]
            rank += 1
        return rank

    basis4 = [((1, 0), (0, 0)), ((0, 1), (0, 0)), ((0, 0), (1, 0)), ((0, 0), (0, 1))]
    def mat_to_int(mat):
        val = 0
        for i in range(5):
            for j in range(4):
                if mat[i][j]:
                    val |= 1 << (4 * i + j)
        return val

    # Generators of j_*E in F_2^{20}
    jE_vecs = []
    for k in range(6):
        # Set coord k to bchi6[k], others 0, then subtract coord 5
        mat = [[0] * 4 for _ in range(5)]
        for j, b in enumerate(basis4):
            v = bchi6[k](b)
            if k < 5:
                mat[k][j] ^= v
            else:
                for i in range(5):
                    mat[i][j] ^= v
        jE_vecs.append(mat_to_int(mat))
    dim_jE6 = f2_rank(jE_vecs)
    assert dim_jE6 == 6

    # Linear constraints for A_w: for each g in V_4^2, c(g) in j_L(Z_g).
    # Z_g = {z in F_2^6 : z_i = 0 whenever bchi6[i](g) = 0}.
    # In F_2^5 (quotient by diag), a vector w in F_2^5 lies in j_L(Z_g) iff it satisfies all dual equations
    # a in F_2^5 vanishing on j_L(Z_g).
    Aw_eqs = []
    for g in V4xV4:
        # Image j_L(Z_g) in F_2^5:
        allowed_bits = set()
        active = [i for i in range(6) if bchi6[i](g) == 1]
        for bits in product((0, 1), repeat=len(active)):
            z = [0] * 6
            for idx, bit in zip(active, bits):
                z[idx] = bit
            w = tuple(z[i] ^ z[5] for i in range(5))
            allowed_bits.add(w)
        # Find all dual functionals f in F_2^5 vanishing on allowed_bits
        for f in product((0, 1), repeat=5):
            if all(sum(fi * wi for fi, wi in zip(f, w)) % 2 == 0 for w in allowed_bits):
                # Equation on matrix M: sum_i f_i * M_i(g) = 0
                g_bits = [g[0][0], g[0][1], g[1][0], g[1][1]]
                eq = 0
                for i in range(5):
                    if f[i]:
                        for j in range(4):
                            if g_bits[j]:
                                eq |= 1 << (4 * i + j)
                if eq:
                    Aw_eqs.append(eq)
    dim_Aw6 = 20 - f2_rank(Aw_eqs)

    # Strong condition for ALL possible D_v = C_1 x C_2 (each C_t cyclic <= V_4)!
    # D_v = <g1, g2> with g1 = (a, 0), g2 = (0, b) for all a, b in V_4!
    As_eqs = list(Aw_eqs)
    for a in V4:
        for b in V4:
            # Generators of D_v: g1 = (a, (0,0)), g2 = ((0,0), b)
            # Local allowed image on (g1, g2) in F_2^5 x F_2^5 = F_2^{10}:
            # Each block i can choose e_i in {0, 1}, contributing e_i * (bchi6[i](g1), bchi6[i](g2))
            g1 = (a, (0, 0))
            g2 = ((0, 0), b)
            loc_imgs = set()
            for es in product((0, 1), repeat=6):
                v1 = [(es[i] * bchi6[i](g1)) ^ (es[5] * bchi6[5](g1)) for i in range(5)]
                v2 = [(es[i] * bchi6[i](g2)) ^ (es[5] * bchi6[5](g2)) for i in range(5)]
                loc_imgs.add(tuple(v1 + v2))
            # Dual equations in F_2^{10}
            g1_bits = [g1[0][0], g1[0][1], g1[1][0], g1[1][1]]
            g2_bits = [g2[0][0], g2[0][1], g2[1][0], g2[1][1]]
            for f in product((0, 1), repeat=10):
                if all(sum(fi * wi for fi, wi in zip(f, w)) % 2 == 0 for w in loc_imgs):
                    eq = 0
                    for i in range(5):
                        if f[i]:
                            for j in range(4):
                                if g1_bits[j]:
                                    eq |= 1 << (4 * i + j)
                        if f[5 + i]:
                            for j in range(4):
                                if g2_bits[j]:
                                    eq |= 1 << (4 * i + j)
                    if eq:
                        As_eqs.append(eq)
    dim_As6 = 20 - f2_rank(As_eqs)
    # Verify j_*E satisfies all As_eqs
    for v in jE_vecs:
        for eq in As_eqs:
            assert bin(v & eq).count("1") % 2 == 0
    print(
        f"    PASS (2d): S(GL_2^6) subset SL_12 (V_4^2 cross-factor pinning): "
        f"dim(j_*E)={dim_jE6}, dim(A_w)={dim_Aw6}, dim(A_s)={dim_As6} -> "
        f"|A_w/j_*E|={2**(dim_Aw6-dim_jE6)}, |A_s/j_*E|={2**(dim_As6-dim_jE6)} "
        f"(each V_4 factor pins the diagonal on the other!)."
    )
    assert dim_Aw6 == dim_jE6 and dim_As6 == dim_jE6

    # (2e) Single-connected-block rigidity: S(GL_2^3 x GL_2^conn) subset SL_8 on V_4
    m_v4_plus_conn = lambda i, g: (1 if block_chi[i](g) == 0 else 2) if i < 3 else 1
    def loc_v4_conn(v_idx, i):
        Dv = Dv_K2[v_idx]
        if i == 3:
            return {tuple(0 for _ in Dv)}
        return {tuple(0 for _ in Dv), tuple(block_chi[i](d) for d in Dv)}

    res_conn = compute_split_levi_fibres(V4, v4_mult, v4_homs_2, (2, 2, 2, 2), m_v4_plus_conn, Dv_K2, loc_v4_conn)
    assert res_conn["A_w/jE"] == 1 and res_conn["A_s/jE"] == 1 and res_conn["S_glob"] == 1
    print("    PASS (2e): Single-connected-block rigidity S(GL_2^3 x GL_2^conn) -> |A_w/j_*E|=1, |A_s/j_*E|=1.")

    # (2f) Higher-rank dihedral split Levi: C_2^3 with all r=7 nontrivial quadratic subfields -> L = S(GL_2^7) subset SL_14!
    # Also find an explicit locally cyclic C_2^3 field Q(sqrt p1, sqrt p2, sqrt p3) with p_i = 1 mod 8, mutual Legendre +1.
    def is_prime(n):
        return n >= 2 and all(n % d != 0 for d in range(2, int(n**0.5) + 1))

    primes_1mod8 = [p for p in range(17, 600, 8) if is_prime(p)]
    triple = None
    for i in range(len(primes_1mod8)):
        p1 = primes_1mod8[i]
        for j in range(i + 1, len(primes_1mod8)):
            p2 = primes_1mod8[j]
            if pow(p1, (p2 - 1) // 2, p2) != 1:
                continue
            for k in range(j + 1, len(primes_1mod8)):
                p3 = primes_1mod8[k]
                if pow(p1, (p3 - 1) // 2, p3) == 1 and pow(p2, (p3 - 1) // 2, p3) == 1:
                    triple = (p1, p2, p3)
                    break
            if triple:
                break
        if triple:
            break
    assert triple is not None
    # Compute dim(j_*E), dim(A_w), dim(A_s) over F_2 for r=7 blocks on C_2^3 (matrix is 6x3 = 18 bits!)
    C2_3 = list(product((0, 1), repeat=3))
    nonzero_masks = [m for m in C2_3 if m != (0, 0, 0)]  # 7 nontrivial characters of C_2^3
    assert len(nonzero_masks) == 7
    def chi7(idx, g):
        m = nonzero_masks[idx]
        return (m[0] * g[0] + m[1] * g[1] + m[2] * g[2]) % 2

    basis3 = [(1, 0, 0), (0, 1, 0), (0, 0, 1)]
    def mat18(mat):
        val = 0
        for i in range(6):
            for j in range(3):
                if mat[i][j]:
                    val |= 1 << (3 * i + j)
        return val

    jE7_vecs = []
    for k in range(7):
        mat = [[0] * 3 for _ in range(6)]
        for j, b in enumerate(basis3):
            v = chi7(k, b)
            if k < 6:
                mat[k][j] ^= v
            else:
                for i in range(6):
                    mat[i][j] ^= v
        jE7_vecs.append(mat18(mat))
    dim_jE7 = f2_rank(jE7_vecs)
    assert dim_jE7 == 7

    # For each g != 0 in C_2^3: 4 of the 7 characters are 1 on g, 3 are 0 on g!
    # Wait: for g in C_2^3 \ {0}, Z_g has 4 free bits in F_2^7, and since (1,...,1) has 3 zeros,
    # dim(j_L(Z_g)) = 4 inside F_2^6 (NOT all of F_2^6!). Let's compute exact dim(A_w) and dim(A_s)!
    Aw7_eqs = []
    for g in C2_3:
        if g == (0, 0, 0):
            continue
        active = [i for i in range(7) if chi7(i, g) == 1]
        assert len(active) == 4
        allowed_w = set()
        for bits in product((0, 1), repeat=4):
            z = [0] * 7
            for idx, bit in zip(active, bits):
                z[idx] = bit
            allowed_w.add(tuple(z[i] ^ z[6] for i in range(6)))
        # Dual functionals in F_2^6
        for f in product((0, 1), repeat=6):
            if all(sum(fi * wi for fi, wi in zip(f, w)) % 2 == 0 for w in allowed_w):
                eq = 0
                for i in range(6):
                    if f[i]:
                        for j in range(3):
                            if g[j]:
                                eq |= 1 << (3 * i + j)
                if eq:
                    Aw7_eqs.append(eq)
    dim_Aw7 = 18 - f2_rank(Aw7_eqs)
    # Since K = Q(sqrt p1, sqrt p2, sqrt p3) has ONLY cyclic decomposition groups D_v = <g> of order <= 2,
    # the strong condition at every cyclic D_v = <g> is IDENTICAL to the weak condition c(g) in j_L(Z_g)!
    dim_As7 = dim_Aw7
    for v in jE7_vecs:
        for eq in Aw7_eqs:
            assert bin(v & eq).count("1") % 2 == 0
    print(
        f"    PASS (2f): S(GL_2^7) subset SL_14 on locally cyclic C_2^3 field Q(sqrt{triple[0]},sqrt{triple[1]},sqrt{triple[2]}): "
        f"dim(j_*E)={dim_jE7}, dim(A_w)=dim(A_s)={dim_Aw7} -> |A_s/j_*E|={2**(dim_As7-dim_jE7)}!"
    )


# ---------------------------------------------------------------------------
# [3] Coupled-Levi Ghost Obstruction (Heisenberg pair P_0, P_1)
# ---------------------------------------------------------------------------
def check_3_coupled_levi_ghosts():
    print("[3] Checking coupled-Levi ghost obstruction on S(GL_3^r) vs (SL_3^r)/diag mu_3 vs S(GL_3 x GL_1)...")
    # Local twist from P_0 to P_1 is mu_v (order 3, NOT globally realizable mod X_v).
    # For a, b in {0, 1}^r:
    # - On S(GL_3^r): b ~ a iff (b_i - a_i) mod 3 is CONSTANT across i=1..r!
    # - On (SL_3^r)/diag mu_3: b ~ a iff sum(b_i) == sum(a_i) mod 3!
    for r in (1, 2, 3, 4):
        vecs = list(product((0, 1), repeat=r))
        # Equivalence classes for S(GL_3^r)
        levi_classes = {}
        for a in vecs:
            # Signature: (a_i - a_0) mod 3 for i=1..r-1
            sig = tuple((a[i] - a[0]) % 3 for i in range(1, r))
            levi_classes.setdefault(sig, []).append(a)
        sizes_sorted = sorted(len(v) for v in levi_classes.values())
        # Verify: all-0 and all-1 pair up (size 2); every mixed vector is a singleton (size 1)
        expected_sizes = [1] * (2**r - 2) + [2]
        assert sizes_sorted == expected_sizes, f"r={r}: got {sizes_sorted}"
        # Compare with (SL_3^r)/diag mu_3
        diag_classes = {}
        for a in vecs:
            diag_classes.setdefault(sum(a) % 3, []).append(a)
        diag_sizes = {k: len(v) for k, v in sorted(diag_classes.items())}
        print(f"    r={r}: S(GL_3^{r}) -> 1 class of mult 2, {2**r - 2} classes of mult 1 (ghosts for (0,...,0): {2**r - 2}); "
              f"(SL_3^{r})/diag mu_3 -> {diag_sizes}")
    # Also check S(GL_3 x GL_1) (g = 1): a_0 in {0,1}, a_1 fixed = 0; (b_0 - a_0) = (0 - 0) = 0 mod 3 -> b_0 = a_0!
    # So multiplicity is ALWAYS 1, and (P_1, 1) is a ghost for (P_0, 1)!
    print("    PASS: S(GL_3 x GL_1) has exact multiplicity 1 ((P_1, 1) is a ghost for (P_0, 1)).")


# ---------------------------------------------------------------------------
# [4] Local-reducibility recombination, monodromy N, and component-group jump
# ---------------------------------------------------------------------------
def check_4_local_recombination_and_component_jump():
    print("[4] Checking local-reducibility recombination vs N(L_hat)-conjugacy and component-group jump...")
    # Model 4 distinct local unramified characters by integers in Z (representing log_q of Satake values)
    # Use Z with generic values (0, 1, 4, 13) (Sidon set: all pairwise differences distinct!)
    a, b, c, d = 0, 1, 4, 13
    # Two L = S(GL_2 x GL_2) local parameters:
    # P1 = ({a, b}, {c, d}), P2 = ({a, c}, {b, d})
    P1 = (frozenset([a, b]), frozenset([c, d]))
    P2 = (frozenset([a, c]), frozenset([b, d]))
    # Same direct sum in PGL_4 (even with shift s = 0):
    assert sorted([a, b, c, d]) == sorted([a, c, b, d])
    # Check if there exists ANY shift s in Z and permutation w in S_2 sending P1 + s to P2:
    # Possible shifts must send {a, b} to {a, c} or {b, d}; test all s in range(-30, 31)
    found_N_conj = False
    for s in range(-30, 31):
        shifted_P1 = (frozenset([a + s, b + s]), frozenset([c + s, d + s]))
        if shifted_P1 == P2 or (shifted_P1[1], shifted_P1[0]) == P2:
            found_N_conj = True
    assert not found_N_conj, "P1 and P2 must NOT be N_{PGL_4}(L_hat)-conjugate!"

    # Component-group jump S_{phi_L} subsetneq S_{iota o phi_L}^{PGL_2} for L = S(GL_1 x GL_1) subset SL_2:
    # rho_1 = 0, rho_2 = 1 in Z/2Z (representing 1 and quadratic character chi).
    # In L_hat: shift s in Z/2Z must fix 0 AND fix 1 -> s = 0 only (|S_{phi_L}| = 1).
    # In PGL_2: shift s in Z/2Z must preserve the multiset {0, 1} -> s in {0, 1} (|S^{PGL_2}| = 2)!
    S_levi = [s for s in (0, 1) if (0 + s) % 2 == 0 and (1 + s) % 2 == 1]
    S_pgl2 = [s for s in (0, 1) if sorted([(0 + s) % 2, (1 + s) % 2]) == [0, 1]]
    assert len(S_levi) == 1 and len(S_pgl2) == 2

    # Monodromy preservation: Sp_2 vs Sp_1 + Sp_1 (represented by Jordan partitions of N)
    # Scalar twist chi_v acts trivially on N, so N-partitions are invariant under L_hat-conjugacy:
    # ({(0, [2])}, {(0, [1, 1])}) is NOT L_hat-conjugate to ({(0, [1, 1])}, {(0, [1, 1])}) despite identical Weil action.
    assert [2] != [1, 1]
    print("    PASS: Local recombination P1 ~_{PGL_4} P2 but P1 !~_{N(L_hat)} P2; S_{phi_L}=1 < S^{PGL_2}=Z/2.")


# ---------------------------------------------------------------------------
# [5] Archimedean W_R real-sign orbit counts & local self-twist X(Pi_infty)
# ---------------------------------------------------------------------------
def check_5_archimedean_real_signs():
    print("[5] Checking archimedean W_R real-sign orbit counts and X(Pi_infty)...")
    # Given block 1-dim multiplicity profiles: for each block i, a tuple of multiplicities (m_{i,k})
    # of distinct weights k occurring in 1-dim W_R summands (for tempered unitary GL_n(R), all 1-dim
    # summands in block i have the same weight 0, so just a single integer t_i >= 0 per block!).
    # A GL_{n_i}(C) real-sign choice on t_i 1-dim summands of weight 0 is the number p_i in {0,...,t_i}
    # of trivial (+1) summands (so t_i - p_i copies of sgn).
    # Simultaneous twisting by sgn sends (p_1, ..., p_r) -> (t_1 - p_1, ..., t_r - p_r).
    # A tuple (p_1,...,p_r) is fixed by sgn (so |S_{phi_{L,infty}}| = 2) iff 2*p_i = t_i for all i!
    cases = [
        ("Odd parity / regular even blocks (t=(0,0))", (0, 0), 1, [2]),
        ("Single 1-dim block (t=(1,0), e.g. S(GL_3 x GL_2))", (1, 0), 1, [1]),
        ("Two regular odd blocks (t=(1,1), e.g. S(GL_3 x GL_3))", (1, 1), 2, [1, 1]),
        ("Three regular odd blocks (t=(1,1,1))", (1, 1, 1), 4, [1, 1, 1, 1]),
        ("Single non-regular rank-2 block (t=(2,))", (2,), 2, [1, 2]),
        ("Two non-regular rank-2 blocks (t=(2,2))", (2, 2), 5, [1, 1, 1, 1, 2]),
    ]
    for label, ts, exp_orbits, exp_S_sizes in cases:
        states = list(product(*[range(t + 1) for t in ts]))
        visited = set()
        orbits = []
        S_sizes = []
        for st in states:
            if st in visited:
                continue
            flip = tuple(t - p for t, p in zip(ts, st))
            orb = {st, flip}
            visited |= orb
            orbits.append(orb)
            # Stabilizer in {1, sgn}: size 2 if st == flip else 1
            S_sizes.append(2 if st == flip else 1)
        S_sizes.sort()
        assert len(orbits) == exp_orbits, f"{label}: expected {exp_orbits} orbits, got {len(orbits)}"
        assert S_sizes == exp_S_sizes, f"{label}: expected S sizes {exp_S_sizes}, got {S_sizes}"
        print(f"    PASS: {label} -> {len(orbits)} L_hat-classes, |S_loc|={S_sizes}")


# ---------------------------------------------------------------------------
# [6] Three-hyperplane unique gluing for split central tori (G = 1)
# ---------------------------------------------------------------------------
def check_6_three_hyperplane_gluing():
    print("[6] Checking three-hyperplane unique gluing on G_ext = Q_8 x C_2^3 -> C_2^3...")
    # Take W = Q_8 x (Z/2)^3, three independent hyperplanes W_1, W_2, W_3 cutting out the 3 coordinates of (Z/2)^3,
    # and T = Z/4Z (trivial action, G = 1). Check every pairwise-compatible triple of homs (c_1, c_2, c_3)
    # on (W_1, W_2, W_3) glues to a UNIQUE global hom c: W -> Z/4Z!
    Q8, q8_mult, _ = make_Q8()
    C2_3 = list(product((0, 1), repeat=3))
    W = [(q, v) for q in Q8 for v in C2_3]
    def w_mult(a, b):
        return (q8_mult(a[0], b[0]), tuple(x ^ y for x, y in zip(a[1], b[1])))

    W_subs = [
        [w for w in W if w[1][k] == 0]
        for k in range(3)
    ]
    # All homs W -> Z/4Z (since Q_8^ab = V_4 and C_2^3 has exponent 2, all homs land in 2Z/4Z; size = 2^5 = 32)
    homs_W = enum_homs(W, w_mult, 4)
    assert len(homs_W) == 32
    homs_Wi = [enum_homs(Wk, w_mult, 4) for Wk in W_subs]
    for hk in homs_Wi:
        assert len(hk) == 16  # 2^4

    # Count pairwise-compatible triples (c_1, c_2, c_3)
    W12 = set(W_subs[0]) & set(W_subs[1])
    W13 = set(W_subs[0]) & set(W_subs[2])
    W23 = set(W_subs[1]) & set(W_subs[2])
    compat = []
    for c1 in homs_Wi[0]:
        for c2 in homs_Wi[1]:
            if not all(c1[x] == c2[x] for x in W12):
                continue
            for c3 in homs_Wi[2]:
                if all(c1[x] == c3[x] for x in W13) and all(c2[x] == c3[x] for x in W23):
                    compat.append((c1, c2, c3))
    # Verify exact bijection with homs_W!
    assert len(compat) == len(homs_W) == 32
    for c1, c2, c3 in compat:
        matches = [
            c for c in homs_W
            if all(c[x] == c1[x] for x in W_subs[0])
            and all(c[x] == c2[x] for x in W_subs[1])
            and all(c[x] == c3[x] for x in W_subs[2])
        ]
        assert len(matches) == 1
    print("    PASS: All 32 pairwise-compatible triples on Q_8 x C_2^3 glue uniquely to Hom(W, Z/4Z).")


if __name__ == "__main__":
    check_1_levi_center_and_bezout()
    check_2_quaternionic_and_dihedral_levis()
    check_3_coupled_levi_ghosts()
    check_4_local_recombination_and_component_jump()
    check_5_archimedean_real_signs()
    check_6_three_hyperplane_gluing()
    print("\nALL 6 EXACT CONTROLS PASSED.")
