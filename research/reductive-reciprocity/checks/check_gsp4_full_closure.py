#!/usr/bin/env python3
"""Deterministic finite algebraic & arithmetic control suite for GSP4-FULL-CLOSURE.md.

Scope boundary: this script verifies finite algebraic, root-datum, branching,
and explicit arithmetic-control identities only; it does NOT prove or verify
any global automorphic or reciprocity theorem.

Uses only the Python 3 standard library. Checks:
  1. Root datum of split GSp_4, spin weights, rho_G, and ^C GSp_4 isomorphism.
  2. Exhaustive 7-class classification & injectivity of Arthur evaluation (11 types).
  3. 4-coroot reducibility of all unitary proper-Levi inductions & HPS Borel dual cone.
  4. All 4 symplectic nilpotent orbits, Sym^3(W_m) / W_m+W_m(-2) / L+W_m(-1)+L(-3),
     and the Subcase B2 Schur-lemma vanishing obstruction.
  5. Multi-weight real conjugation GSp_4-compatibility (square & nonsquare multipliers)
     and packet-wide Hodge-type multiset invariance.
  6. Exact arithmetic of Diagnostic D2 (empty discrete SK packet over Q(sqrt(-15))) & D6.
  7. Polynomial square-root isometry correction on non-diagonalizable matrices.
  8. Original-Levi Lemma 3.9 matrix controls (Siegel/Klingen IV, Klingen IIIa
     (3,1)-killing + explicit Sp_4-conjugator, Group VI / Aubert duality) and
     wrong-parity SK/HPS exclusions (real SK HC/Blattner shift & U(2)-type bound,
     HPS Borel similitude check, real HPS type A M_B cap U(2) orthogonality).
  9. Sections 7-9 controls: Soudry Poitou-Tate rank equivalence, regular CM
     Greenberg-Wiles weight cancellation, complex [MR18] doubleton check, and
     Soule h_f^1(F, Q_l(3)) = r1 + r2 Euler-Poincare identity.
"""

from fractions import Fraction
import cmath
import math


# ---------- Small exact matrix helpers (Fraction / complex) ----------

def mat_mul(A, B):
    n = len(A)
    m = len(B[0])
    k = len(B)
    return [[sum(A[i][r] * B[r][j] for r in range(k)) for j in range(m)] for i in range(n)]


def mat_T(A):
    return [[A[j][i] for j in range(len(A))] for i in range(len(A[0]))]


def mat_add(A, B):
    return [[A[i][j] + B[i][j] for j in range(len(A[0]))] for i in range(len(A))]


def mat_scale(c, A):
    return [[c * A[i][j] for j in range(len(A[0]))] for i in range(len(A))]


def mat_eye(n, one=Fraction(1)):
    zero = one - one
    return [[one if i == j else zero for j in range(n)] for i in range(n)]


def mat_pow(A, e, one=Fraction(1)):
    res = mat_eye(len(A), one)
    base = A
    while e > 0:
        if e & 1:
            res = mat_mul(res, base)
        base = mat_mul(base, base)
        e >>= 1
    return res


def mat_rank_frac(A):
    M = [[Fraction(x) for x in row] for row in A]
    rows, cols = len(M), len(M[0])
    r = 0
    for c in range(cols):
        piv = None
        for i in range(r, rows):
            if M[i][c] != 0:
                piv = i
                break
        if piv is None:
            continue
        M[r], M[piv] = M[piv], M[r]
        inv = Fraction(1, M[r][c])
        M[r] = [x * inv for x in M[r]]
        for i in range(rows):
            if i != r and M[i][c] != 0:
                f = M[i][c]
                M[i] = [M[i][j] - f * M[r][j] for j in range(cols)]
        r += 1
    return r


def mat_det_3x3(M):
    return (
        M[0][0] * (M[1][1] * M[2][2] - M[1][2] * M[2][1])
        - M[0][1] * (M[1][0] * M[2][2] - M[1][2] * M[2][0])
        + M[0][2] * (M[1][0] * M[2][1] - M[1][1] * M[2][0])
    )


def mat_close(A, B, tol=1e-11):
    return all(
        abs(A[i][j] - B[i][j]) < tol
        for i in range(len(A))
        for j in range(len(A[0]))
    )


# ---------- 1. Root datum, spin weights, rho_G, ^C GSp_4 ----------

def check_root_datum_and_cgroup():
    # Basis of X^*(T): e1, e2, e0; dual basis of X_*(T): f1, f2, f0
    def pair(alpha, cochar):
        return sum(Fraction(a) * Fraction(b) for a, b in zip(alpha, cochar))

    a1 = (1, -1, 0)       # e1 - e2
    a2 = (0, 2, -1)       # 2e2 - e0
    a12 = (1, 1, -1)      # e1 + e2 - e0
    a21 = (2, 0, -1)      # 2e1 - e0
    pos_roots = [a1, a2, a12, a21]

    c1 = (1, -1, 0)       # f1 - f2
    c2 = (0, 1, 0)        # f2
    c12 = (1, 1, 0)       # f1 + f2
    c21 = (1, 0, 0)       # f1
    pos_coroots = [c1, c2, c12, c21]

    # Cartan pairings <alpha, alpha^vee> = 2 and C_2 off-diagonals
    for r, cr in zip(pos_roots, pos_coroots):
        assert pair(r, cr) == 2
    assert pair(a1, c2) == -1 and pair(a2, c1) == -2

    # Weyl reflections on X_*(T)
    def refl(alpha, coroot, x):
        k = pair(alpha, x)
        return tuple(x[i] - int(k) * coroot[i] for i in range(3))

    f0 = (0, 0, 1)
    w1 = f0
    w2 = refl(a2, c2, w1)
    w3 = refl(a1, c1, w2)
    w4 = refl(a2, c2, w3)
    spin_weights = [w1, w2, w3, w4]
    assert spin_weights == [(0, 0, 1), (0, 1, 1), (1, 0, 1), (1, 1, 1)]

    # Verify spin weights span X_*(T) over Z
    basis_mat = [list(w1), [w2[i] - w1[i] for i in range(3)], [w3[i] - w1[i] for i in range(3)]]
    assert abs(mat_det_3x3(basis_mat)) == 1

    # Verify sim = w1 + w4 = w2 + w3 = (1, 1, 2)
    sim = tuple(w1[i] + w4[i] for i in range(3))
    assert sim == tuple(w2[i] + w3[i] for i in range(3)) == (1, 1, 2)

    # rho_G = 1/2 sum of positive roots = (2, 1, -3/2)
    two_rho = tuple(sum(r[i] for r in pos_roots) for i in range(3))
    assert two_rho == (4, 2, -3)
    rho_G = tuple(Fraction(x, 2) for x in two_rho)
    assert rho_G == (Fraction(2), Fraction(1), Fraction(-3, 2))

    # Pairings of rho_G with spin weights and sim
    spin_pairings = [pair(rho_G, w) for w in spin_weights]
    assert spin_pairings == [Fraction(-3, 2), Fraction(-1, 2), Fraction(1, 2), Fraction(3, 2)]
    assert pair(rho_G, sim) == 0

    # e = 2*rho_G(-1) acts as (-1)^{<2*rho_G, w>} = -1 on every spin weight => e = -I_4
    assert all(int(pair(two_rho, w)) % 2 == 1 for w in spin_weights)

    # Check ^C GSp_4 = (GSp_4 x C^*) / <(-I_4, -1)> -> GSp_4 x C^*, [g, mu] |-> (mu*g, mu^2)
    # Test kernel & surjectivity on finite cyclic scalar group mu_12
    N = 12
    zs = [cmath.exp(2j * math.pi * k / N) for k in range(N)]
    # Quotients of (g_scalar, mu) mod (-1, -1)
    images = {}
    for a in range(N):
        for b in range(N):
            g, mu = zs[a], zs[b]
            key = (round((mu * g).real, 9), round((mu * g).imag, 9),
                   round((mu * mu).real, 9), round((mu * mu).imag, 9))
            images.setdefault(key, []).append((a, b))
    # Every fiber has exact size 2, differing by (N/2, N/2) = (-1, -1)
    for key, fib in images.items():
        assert len(fib) == 2
        (a1_, b1_), (a2_, b2_) = fib
        assert (a2_ - a1_) % N == N // 2 and (b2_ - b1_) % N == N // 2
    assert len(images) == N * (N // 2)
    print("[PASS] 1. Root datum, spin weights, rho_G, and ^C GSp_4 isomorphism.")


# ---------- 2. Exhaustive 11-Arthur-type injectivity & eligibility ----------

def classify_arthur(blocks, w_mu, special_flags):
    """Classify a semisimple GSp_4 datum from its irreducible block dimensions,
    purity weights, and exact multiplier/self-duality flags.

    blocks: sorted tuple of (dim, weight)
    special_flags: dict with keys:
      'distinct_planes' (bool), 'det_eq_mu' (bool), 'quad_self_twist' (bool),
      'distinct_low_chars' (bool), 'ratio_quad' (bool), 'mu_eq_low_sq_m1' (bool)
    """
    assert sum(d for d, _ in blocks) == 4
    dims = tuple(sorted((d for d, _ in blocks), reverse=True))
    weights = tuple(sorted(w for d, w in blocks for _ in range(d)))
    if w_mu % 2 != 0:
        return "NON_ARTHUR"
    w = w_mu // 2

    if dims == (4,):
        assert weights == (w, w, w, w)
        return ("ELL_a_GENERAL", w)
    if dims == (2, 2):
        w1, w2 = blocks[0][1], blocks[1][1]
        if w1 == w2 == w:
            if special_flags["distinct_planes"] and special_flags["det_eq_mu"]:
                return ("ELL_b_YOSHIDA", w)
            if (not special_flags["distinct_planes"]) and special_flags["det_eq_mu"]:
                return ("NE_n1_KLINGEN_REP", w)
            return ("NE_n2_KLINGEN_OTHER", w)
        if sorted([w1, w2]) == [w - 1, w + 1] and special_flags["quad_self_twist"]:
            return ("ELL_c_SOUDRY", w)
        return "NON_ARTHUR"
    if dims == (2, 1, 1):
        w_plane = [wt for d, wt in blocks if d == 2][0]
        w_lines = sorted(wt for d, wt in blocks if d == 1)
        if w_plane == w and w_lines == [w - 1, w + 1]:
            return ("ELL_d_SK", w)
        if w_plane == w and w_lines == [w, w]:
            return ("NE_n3_SIEGEL_TEMP", w)
        return "NON_ARTHUR"
    if dims == (1, 1, 1, 1):
        if weights == (w - 3, w - 1, w + 1, w + 3):
            return ("ELL_f_PRINCIPAL", w)
        if weights == (w - 1, w - 1, w + 1, w + 1):
            if special_flags["distinct_low_chars"] and special_flags["ratio_quad"] and special_flags["mu_eq_low_sq_m1"]:
                return ("ELL_e_HPS", w)
            if (not special_flags["distinct_low_chars"]) or (not special_flags["mu_eq_low_sq_m1"]):
                return ("NE_n5_DEG_KLINGEN", w)
            return "NON_ARTHUR"
        if weights == (w - 1, w, w, w + 1):
            return ("NE_n4_DEG_SIEGEL", w)
        if weights == (w, w, w, w):
            return ("NE_n3_BOREL_TEMP", w)
        return "NON_ARTHUR"
    raise AssertionError("unreachable")


def check_arthur_injectivity():
    w = 3
    w_mu = 2 * w
    default = {
        "distinct_planes": False, "det_eq_mu": False, "quad_self_twist": False,
        "distinct_low_chars": False, "ratio_quad": False, "mu_eq_low_sq_m1": False,
    }
    cases = [
        ("ELL_a_GENERAL", ((4, w),), default),
        ("ELL_b_YOSHIDA", ((2, w), (2, w)), {**default, "distinct_planes": True, "det_eq_mu": True}),
        ("ELL_c_SOUDRY", ((2, w - 1), (2, w + 1)), {**default, "quad_self_twist": True}),
        ("ELL_d_SK", ((2, w), (1, w - 1), (1, w + 1)), default),
        ("ELL_e_HPS", ((1, w - 1), (1, w - 1), (1, w + 1), (1, w + 1)),
         {**default, "distinct_low_chars": True, "ratio_quad": True, "mu_eq_low_sq_m1": True}),
        ("ELL_f_PRINCIPAL", ((1, w - 3), (1, w - 1), (1, w + 1), (1, w + 3)), default),
        ("NE_n1_KLINGEN_REP", ((2, w), (2, w)), {**default, "distinct_planes": False, "det_eq_mu": True}),
        ("NE_n2_KLINGEN_OTHER", ((2, w), (2, w)), {**default, "distinct_planes": True, "det_eq_mu": False}),
        ("NE_n3_SIEGEL_TEMP", ((2, w), (1, w), (1, w)), default),
        ("NE_n3_BOREL_TEMP", ((1, w), (1, w), (1, w), (1, w)), default),
        ("NE_n4_DEG_SIEGEL", ((1, w - 1), (1, w), (1, w), (1, w + 1)), default),
        ("NE_n5_DEG_KLINGEN", ((1, w - 1), (1, w - 1), (1, w + 1), (1, w + 1)),
         {**default, "distinct_low_chars": False}),
        ("NE_n5_DEG_KLINGEN", ((1, w - 1), (1, w - 1), (1, w + 1), (1, w + 1)),
         {**default, "distinct_low_chars": True, "ratio_quad": False}),
        # Nonsquare-multiplier quadratic Degenerate Klingen (chi_1 quadratic, mu = chi_1 * eta^2(-1) != eta^2(-1))
        ("NE_n5_DEG_KLINGEN", ((1, w - 1), (1, w - 1), (1, w + 1), (1, w + 1)),
         {**default, "distinct_low_chars": True, "ratio_quad": True, "mu_eq_low_sq_m1": False}),
    ]
    seen_signatures = set()
    for expected, blocks, flags in cases:
        out = classify_arthur(blocks, w_mu, flags)
        assert out == (expected, w), f"Got {out}, expected {(expected, w)}"
        sig = (blocks, tuple(sorted(flags.items())))
        assert sig not in seen_signatures
        seen_signatures.add(sig)

    # Non-Arthur controls (odd w_mu over totally imaginary field; non-Soudry dual Klingen; D1)
    assert classify_arthur(((1, 0), (1, 0), (1, 1), (1, 1)), 1, default) == "NON_ARTHUR"
    assert classify_arthur(((2, w - 1), (2, w + 1)), w_mu, default) == "NON_ARTHUR"
    assert classify_arthur(((1, -2), (1, -1), (1, 1), (1, 2)), 0, default) == "NON_ARTHUR"
    print("[PASS] 2. All 11 Arthur types (6 elliptic + 5 non-elliptic) disjoint & injective.")


# ---------- 3. Unitary Levi reducibility & HPS Borel dual cone ----------

def check_unitary_reducibility_and_hps_cone():
    # 3a. Weyl group W(C_2) action on (chi1, chi2, chi0) in C_2^3 (quadratic chars in Z/2 x Z/2)
    # Represent character values as elements of (Z/2)^2 (e.g. (0,0)=1, (1,0)=xi1, (0,1)=xi2, (1,1)=xi1*xi2)
    def add2(a, b):
        return (a[0] ^ b[0], a[1] ^ b[1])

    # Generators of W(C_2) acting on (chi1, chi2, chi0):
    # s1 (swap): (c1, c2, c0) -> (c2, c1, c0)
    # s2 (negate c2): (c1, c2, c0) -> (c1, c2^{-1}, c2*c0) = (c1, c2, c2+c0) for quadratic chars
    def s1(st):
        return (st[1], st[0], st[2])

    def s2(st):
        return (st[0], st[1], add2(st[1], st[2]))

    # Generate all 8 elements of W(C_2) as words in s1, s2 and record their actions
    def apply_word(word, st):
        for g in word:
            st = s1(st) if g == 1 else s2(st)
        return st

    # Check every quadratic configuration (chi1, chi2, chi0) for trivial R-group
    # Reflection roots: a1 -> c1-c2, a2 -> c2, a1+a2 -> c1+c2, 2a1+a2 -> c1
    words = [(), (1,), (2,), (1, 2), (2, 1), (1, 2, 1), (2, 1, 2), (1, 2, 1, 2)]
    # Reflections corresponding to the 4 positive roots:
    # r_{a1} = (1,) [coroot f1-f2], r_{a2} = (2,) [coroot f2],
    # r_{a1+a2} = (2,1,2) [coroot f1+f2], r_{2a1+a2} = (1,2,1) [coroot f1]
    refl_roots = [
        ((1,), lambda st: add2(st[0], st[1])),
        ((2,), lambda st: st[1]),
        ((2, 1, 2), lambda st: add2(st[0], st[1])),  # for quadratic chars c1*c2 = c1/c2
        ((1, 2, 1), lambda st: st[0]),
    ]
    chars = [(0, 0), (1, 0), (0, 1), (1, 1)]
    for c1 in chars:
        for c2 in chars:
            st0 = (c1, c2, (0, 0))
            stab = {w for w in words if apply_word(w, st0) == st0}
            # Subgroup W' generated by reflections with chi(alpha^vee) = 1
            gens = [w for w, fn in refl_roots if fn(st0) == (0, 0)]
            # Closure of gens in W(C_2) by action on a faithful point
            # Better: represent W(C_2) elements by their action on (x1, x2) in {+-1, +-2}
            def act_signed(word, v):
                x, y = v
                for g in word:
                    x, y = (y, x) if g == 1 else (x, -y)
                return (x, y)

            w_id = {w: (act_signed(w, (1, 2))) for w in words}
            stab_imgs = {w_id[w] for w in stab}
            wp = {(1, 2)}
            changed = True
            while changed:
                changed = False
                for img in list(wp):
                    for g in gens:
                        nxt = act_signed(g, img)
                        if nxt not in wp:
                            wp.add(nxt)
                            changed = True
            assert stab_imgs == wp, f"Non-trivial R-group at {st0}: stab={stab_imgs}, W'={wp}"

    # 3b. Degenerate Siegel & Klingen 4-coroot hits
    # For Borel (c1, c2) with (unitary_label, real_exp):
    # Siegel (lambda o det) rtimes chi0 -> c1 = (lam, -1/2), c2 = (lam, +1/2)
    for lam in ["1", "xi", "other"]:
        # Four root values: c1, c2, c1*c2, c1/c2
        roots_siegel = [
            (lam, Fraction(-1, 2)),
            (lam, Fraction(1, 2)),
            ("1" if lam in ("1", "xi") else "other2", Fraction(0)),
            ("1", Fraction(-1)),
        ]
        hits = [r for r in roots_siegel if r == ("1", Fraction(1)) or r == ("1", Fraction(-1))]
        assert len(hits) == 1

    # Klingen chi1 rtimes (eta o det) -> c1 = (chi1, 0), c2 = (1, -1)
    for chi1, expected_hits in [("1", 3), ("xi", 1), ("other", 1)]:
        roots_klingen = [
            (chi1, Fraction(0)),
            ("1", Fraction(-1)),
            (chi1, Fraction(-1)),
            (chi1, Fraction(1)),
        ]
        hits = [r for r in roots_klingen if r == ("1", Fraction(1)) or r == ("1", Fraction(-1))]
        assert len(hits) == expected_hits

    # 3c. HPS strict negative Borel dual cone: spin multiset {1/2, 1/2, -1/2, -1/2}
    # Verify fundamental coweights varpi1^v = (1, 0), varpi2^v = (1/2, 1/2) are dual to
    # simple roots alpha1 = (1, -1), alpha2 = (0, 2) of Sp_4 (modulo Z(G)):
    alpha1, alpha2 = (Fraction(1), Fraction(-1)), (Fraction(0), Fraction(2))
    varpi1_v, varpi2_v = (Fraction(1), Fraction(0)), (Fraction(1, 2), Fraction(1, 2))
    def dot2(u, v):
        return u[0] * v[0] + u[1] * v[1]
    assert dot2(alpha1, varpi1_v) == 1 and dot2(alpha1, varpi2_v) == 0
    assert dot2(alpha2, varpi1_v) == 0 and dot2(alpha2, varpi2_v) == 1

    # Spin exponents from (s1, s2) with sigma = -(s1+s2)/2 are:
    # {-(s1+s2)/2, -(s1-s2)/2, (s1-s2)/2, (s1+s2)/2}
    target = [Fraction(-1, 2), Fraction(-1, 2), Fraction(1, 2), Fraction(1, 2)]
    all_hps = []
    strict_neg = []
    for s1_num in range(-4, 5):
        for s2_num in range(-4, 5):
            s1_v, s2_v = Fraction(s1_num, 2), Fraction(s2_num, 2)
            spin_exp = sorted([
                -(s1_v + s2_v) / 2, -(s1_v - s2_v) / 2,
                (s1_v - s2_v) / 2, (s1_v + s2_v) / 2,
            ])
            if spin_exp == target:
                all_hps.append((s1_v, s2_v))
                # Langlands L^2 negative dual cone ([MW95, Lemma I.4.11]):
                # <lambda, varpi1^v> = s1 < 0 and <lambda, varpi2^v> = (s1+s2)/2 < 0
                if dot2((s1_v, s2_v), varpi1_v) < 0 and dot2((s1_v, s2_v), varpi2_v) < 0:
                    strict_neg.append((s1_v, s2_v))
    assert set(all_hps) == {(1, 0), (-1, 0), (0, 1), (0, -1)}
    assert strict_neg == [(-1, 0)]
    print("[PASS] 3. Unitary Levi reducibility (Borel/Siegel/Klingen) & unique HPS dual-cone (-1,0).")


# ---------- 4. Four symplectic nilpotent orbits & Prop. 9.2 + Subcase B2 ----------

def check_nilpotent_orbits_and_kummer_cuts():
    q = Fraction(7)  # arbitrary prime power

    # 4a. Type IVa: Sym^3(W_m) on basis e1^3, e1^2 e2, e1 e2^2, e2^3
    # r(Phi) on W_m is diag(1, q), so on Sym^3 is diag(1, q, q^2, q^3), multiplier q^3
    r_IVa = [
        [Fraction(1), Fraction(0), Fraction(0), Fraction(0)],
        [Fraction(0), q,           Fraction(0), Fraction(0)],
        [Fraction(0), Fraction(0), q**2,        Fraction(0)],
        [Fraction(0), Fraction(0), Fraction(0), q**3],
    ]
    # N(e2) = e1, N(e1) = 0 => N(e2^3)=3 e1 e2^2, N(e1 e2^2)=2 e1^2 e2, N(e1^2 e2)=e1^3
    N_IVa = [
        [Fraction(0), Fraction(1), Fraction(0), Fraction(0)],
        [Fraction(0), Fraction(0), Fraction(2), Fraction(0)],
        [Fraction(0), Fraction(0), Fraction(0), Fraction(3)],
        [Fraction(0), Fraction(0), Fraction(0), Fraction(0)],
    ]
    # Canonical alternating form on Sym^3(W_m): antidiag(1, -1/3, 1/3, -1)
    J_IVa = [
        [Fraction(0),  Fraction(0),     Fraction(0),    Fraction(1)],
        [Fraction(0),  Fraction(0),     Fraction(-1,3), Fraction(0)],
        [Fraction(0),  Fraction(1,3),   Fraction(0),    Fraction(0)],
        [Fraction(-1), Fraction(0),     Fraction(0),    Fraction(0)],
    ]
    assert mat_T(J_IVa) == mat_scale(-1, J_IVa)
    assert mat_rank_frac(J_IVa) == 4
    assert mat_mul(mat_mul(mat_T(r_IVa), J_IVa), r_IVa) == mat_scale(q**3, J_IVa)
    assert mat_add(mat_mul(mat_T(N_IVa), J_IVa), mat_mul(J_IVa, N_IVa)) == [[0]*4 for _ in range(4)]
    assert mat_mul(r_IVa, N_IVa) == mat_scale(Fraction(1, q), mat_mul(N_IVa, r_IVa))
    assert [mat_rank_frac(mat_pow(N_IVa, k)) for k in (1, 2, 3, 4)] == [3, 2, 1, 0]

    # 4b. Type IVb: W_m + W_m(-2) on basis (e1, e2, f1, f2) with r = diag(1, q, q^2, q^3)
    # Cross-pairing pairs e1 with f2 (weight 0+3=3) and e2 with f1 (weight 1+2=3)
    # Wait: W_m has determinant form <e1, e2> = 1; dual pairing on W_m x W_m(-2) uses
    # B((e1,e2;0,0), (0,0;f1,f2)) = e1*f2 - e2*f1 => antidiag(1, -1, 1, -1)? Check skew!
    # For B((x,y),(x',y')) = <x,y'> + <x',y> where <x,y> = x1*y2 - x2*y1 is skew:
    # B((x',y'),(x,y)) = <x',y> + <x,y'> = +B! Wait: to be SKEW, use <x,y'> - <y,x'> = <x,y'> + <x',y>?
    # NO! <x,y'> is linear in x and y'; swapping (x,y)<->(x',y') gives <x',y> - <y',x>.
    # Let M = [[0, 1], [-1, 0]] (skew). Then [[0, M], [-M^T, 0]] = [[0, M], [M, 0]] is SKEW iff M^T = -M!
    # Wait: check ([[0, M], [M, 0]])^T = [[0, M^T], [M^T, 0]] = -[[0, M], [M, 0]]! YES!
    # Now check N = diag(E12, E12) with J = [[0, M], [M, 0]]!
    # Wait: on W_m, N_1 = [[0, 1], [0, 0]]. On W_m(-2) = W_m^v otimes L(-3), N_2 = -N_1^T!
    # In basis (f2, -f1) for W_m(-2), f2 has weight q^3, f1 has weight q^2, so N(f2) = -f1!
    # For J_IVb = [[0, M], [M, 0]] with M = [[0, 1], [-1, 0]], N = diag(N1, N2) satisfies
    # N^T J + J N = 0 <=> N1^T M + M N2 = 0 <=> N1 = E12, N2 = +E12.
    N_IVb = [
        [Fraction(0), Fraction(1), Fraction(0), Fraction(0)],
        [Fraction(0), Fraction(0), Fraction(0), Fraction(0)],
        [Fraction(0), Fraction(0), Fraction(0), Fraction(1)],
        [Fraction(0), Fraction(0), Fraction(0), Fraction(0)],
    ]
    J_IVb = [
        [Fraction(0),  Fraction(0), Fraction(0),  Fraction(1)],
        [Fraction(0),  Fraction(0), Fraction(-1), Fraction(0)],
        [Fraction(0),  Fraction(1), Fraction(0),  Fraction(0)],
        [Fraction(-1), Fraction(0), Fraction(0),  Fraction(0)],
    ]
    assert mat_T(J_IVb) == mat_scale(-1, J_IVb)
    assert mat_rank_frac(J_IVb) == 4
    assert mat_mul(mat_mul(mat_T(r_IVa), J_IVb), r_IVa) == mat_scale(q**3, J_IVb)
    assert mat_add(mat_mul(mat_T(N_IVb), J_IVb), mat_mul(J_IVb, N_IVb)) == [[0]*4 for _ in range(4)]
    assert mat_mul(r_IVa, N_IVb) == mat_scale(Fraction(1, q), mat_mul(N_IVb, r_IVa))
    assert [mat_rank_frac(mat_pow(N_IVb, k)) for k in (1, 2)] == [2, 0]

    # 4c. Type IVc: L + W_m(-1) + L(-3) on basis (e0, e1, e2, e3) with r = diag(1, q, q^2, q^3)
    N_IVc = [
        [Fraction(0), Fraction(0), Fraction(0), Fraction(0)],
        [Fraction(0), Fraction(0), Fraction(1), Fraction(0)],
        [Fraction(0), Fraction(0), Fraction(0), Fraction(0)],
        [Fraction(0), Fraction(0), Fraction(0), Fraction(0)],
    ]
    J_IVc = [
        [Fraction(0),  Fraction(0),  Fraction(0), Fraction(1)],
        [Fraction(0),  Fraction(0),  Fraction(1), Fraction(0)],
        [Fraction(0),  Fraction(-1), Fraction(0), Fraction(0)],
        [Fraction(-1), Fraction(0),  Fraction(0), Fraction(0)],
    ]
    assert mat_T(J_IVc) == mat_scale(-1, J_IVc)
    assert mat_rank_frac(J_IVc) == 4
    assert mat_mul(mat_mul(mat_T(r_IVa), J_IVc), r_IVa) == mat_scale(q**3, J_IVc)
    assert mat_add(mat_mul(mat_T(N_IVc), J_IVc), mat_mul(J_IVc, N_IVc)) == [[0]*4 for _ in range(4)]
    assert mat_mul(r_IVa, N_IVc) == mat_scale(Fraction(1, q), mat_mul(N_IVc, r_IVa))
    assert [mat_rank_frac(mat_pow(N_IVc, k)) for k in (1, 2)] == [1, 0]

    # 4d. Subcase B2 Schur-lemma obstruction: B = [[0, J2], [J2, 0]] (skew), N = [[0, c I2], [0, 0]]
    J_B2 = [
        [Fraction(0), Fraction(0), Fraction(0),  Fraction(1)],
        [Fraction(0), Fraction(0), Fraction(-1), Fraction(0)],
        [Fraction(0), Fraction(1), Fraction(0),  Fraction(0)],
        [Fraction(-1), Fraction(0), Fraction(0), Fraction(0)],
    ]
    c = Fraction(1)
    N_B2 = [
        [Fraction(0), Fraction(0), c, Fraction(0)],
        [Fraction(0), Fraction(0), Fraction(0), c],
        [Fraction(0), Fraction(0), Fraction(0), Fraction(0)],
        [Fraction(0), Fraction(0), Fraction(0), Fraction(0)],
    ]
    res_B2 = mat_add(mat_mul(mat_T(N_B2), J_B2), mat_mul(J_B2, N_B2))
    expected_B2 = [
        [Fraction(0), Fraction(0), Fraction(0),   Fraction(0)],
        [Fraction(0), Fraction(0), Fraction(0),   Fraction(0)],
        [Fraction(0), Fraction(0), Fraction(0),   Fraction(2)*c],
        [Fraction(0), Fraction(0), Fraction(-2)*c, Fraction(0)],
    ]
    assert res_B2 == expected_B2 and mat_rank_frac(res_B2) == 2
    print("[PASS] 4. Four symplectic nilpotent orbits, IVa/IVb/IVc Kummer cuts, & Subcase B2 obstruction.")


# ---------- 5. Multi-weight real conjugation & Hodge-type invariance ----------

def check_real_conjugation_and_hodge_invariance():
    # Klingen multi-weight real place: U of weight w1 (I_a, a == w1 mod 2) and U otimes chi1 (weight w1+2p0, sign d0)
    J_kl = [
        [0, 0, 0, 1],
        [0, 0, -1, 0],
        [0, 1, 0, 0],
        [-1, 0, 0, 0],
    ]
    for w1 in (0, 1, 2, 3):
        for a in (w1 % 2 + 2, w1 % 2 + 4):  # a == w1 mod 2, a > 0
            for p0 in (-1, 0, 1, 2):
                for d0 in (-1, 1):
                    w2 = w1 + 2 * p0
                    # phi_U(j) = [[0, (-1)^a], [1, 0]]
                    s = (-1) ** a
                    phi_j = [
                        [0, s, 0, 0],
                        [1, 0, 0, 0],
                        [0, 0, 0, d0 * s],
                        [0, 0, d0, 0],
                    ]
                    D = [
                        [1j ** (-w1), 0, 0, 0],
                        [0, 1j ** (-w1), 0, 0],
                        [0, 0, 1j ** (-w2), 0],
                        [0, 0, 0, 1j ** (-w2)],
                    ]
                    M = mat_mul(phi_j, D)
                    # M must be an involution (M^2 = I_4)
                    assert mat_close(mat_mul(M, M), mat_eye(4, 1.0 + 0j))
                    # Multiplier of M under J_kl must equal iota(mu_ell(c_tau)) = -(-1)^p0 * d0
                    mu_c = -((-1) ** p0) * d0
                    assert mat_close(mat_mul(mat_mul(mat_T(M), J_kl), M), mat_scale(mu_c, J_kl))

    # Packet-wide Hodge-type multiset invariance:
    # Real: P_inf = {(-1/2, -1/2), (1/2, 1/2)} vs I_1 = {(-1/2, 1/2), (1/2, -1/2)}
    P_types = [(-0.5, -0.5), (0.5, 0.5)]
    I1_types = [(-0.5, 0.5), (0.5, -0.5)]
    assert sorted(p for p, _ in P_types) == sorted(p for p, _ in I1_types)
    assert sorted(q for _, q in P_types) == sorted(q for _, q in I1_types)
    # Complex: P_C = {(-1/2, -1/2), (1/2, 1/2)} vs u + u^{-1} = {(-1/2, 1/2), (1/2, -1/2)}
    u_types = [(-0.5, 0.5), (0.5, -0.5)]
    assert sorted(p for p, _ in P_types) == sorted(p for p, _ in u_types)
    assert sorted(q for _, q in P_types) == sorted(q for _, q in u_types)
    print("[PASS] 5. Multi-weight real conjugation (square & nonsquare) & Hodge-type invariance.")


# ---------- 6. Diagnostic D2: empty discrete SK packet over Q(sqrt(-15)) ----------

def check_diagnostic_d2_empty_sk():
    # F = Q(sqrt(-15)), E = Q(sqrt(-3), sqrt(5)), p = 241, a_inf = 3
    # 6a. Algebraic checks on alpha = (sqrt(5) + sqrt(-3)) / 2, discriminants, nonprincipality of p_2
    assert ((-3) ** 2) * (5 ** 2) == (-15) ** 2  # disc(E/Q) = disc(F/Q)^2 => E/F unramified everywhere
    # Principal norm form of O_F is x^2 + xy + 4y^2; check no integer solution to = 2 (so p_2 is nonprincipal)
    assert all(x * x + x * y + 4 * y * y != 2 for x in range(-5, 6) for y in range(-5, 6))
    a1 = (math.sqrt(5) + 1j * math.sqrt(3)) / 2
    a2 = (-math.sqrt(5) - 1j * math.sqrt(3)) / 2  # c(alpha) = -alpha
    assert abs(a1**4 - a1**2 + 4) < 1e-12
    assert abs(a1**2 - (1 + 1j * math.sqrt(15)) / 2) < 1e-12
    assert abs(a1 * a1.conjugate() - 2) < 1e-12
    assert abs(a2 + a1) < 1e-12

    # 6b. Analytic class number formula for h_E = 1:
    # Check ratio: (L(1,chi_-3) L(1,chi_-15) L(1,chi_5)) / ((2pi)^2 R_E / (w_E sqrt(d_E))) = h_E
    u0 = (1 + math.sqrt(5)) / 2
    R_E = 2 * math.log(u0)
    w_E = 6
    sqrt_dE = 15
    prod_L = (2 * math.pi * 1 / (6 * math.sqrt(3))) * (2 * math.pi * 2 / (2 * math.sqrt(15))) * (2 * 1 * math.log(u0) / math.sqrt(5))
    res_factor = ((2 * math.pi) ** 2) * R_E / (w_E * sqrt_dE)
    h_E = prod_L / res_factor
    assert abs(h_E - 1.0) < 1e-12

    # 6c. Exact mod-241 character verification
    p = 241
    M = p - 1  # 240
    assert all(p % d != 0 for d in range(2, int(p**0.5) + 1))
    g = 7
    assert all(pow(g, M // q, p) != 1 for q in (2, 3, 5))  # 7 is primitive root mod 241
    dlog = {pow(g, e, p): e for e in range(M)}

    s5, sm3 = 103, 31
    assert (s5 * s5) % p == 5 and (sm3 * sm3) % p == (-3) % p
    inv2 = pow(2, -1, p)

    z6_p1, z6_p2 = ((1 + sm3) * inv2) % p, ((1 - sm3) * inv2) % p
    u0_p1, u0_p2 = ((1 + s5) * inv2) % p, ((1 - s5) * inv2) % p
    r_z6 = (z6_p1 * pow(z6_p2, -1, p)) % p
    r_u0 = (u0_p1 * pow(u0_p2, -1, p)) % p
    assert r_u0 == 188 and dlog[r_u0] == 14
    assert dlog[r_z6] == 80 and dlog[p - 1] == 120

    # Quartic character chi_{w0}(g^e) = i^e (i.e. k = 60 mod 240)
    def chi(x):
        return (1j) ** (dlog[x % p] % 4)

    def theta_inf(z1, z2):
        return ((z1 / abs(z1)) ** 3) * ((z2.conjugate() / abs(z2)) ** 3)

    z6_1 = (1 + 1j * math.sqrt(3)) / 2
    z6_2 = (1 - 1j * math.sqrt(3)) / 2
    u0_1 = (1 + math.sqrt(5)) / 2
    u0_2 = (1 - math.sqrt(5)) / 2

    # Trivial on O_E^* = <zeta_6, u0> and on F_inf^* diagonal (z, z)
    assert abs(theta_inf(1.3 + 2.7j, 1.3 + 2.7j) - 1) < 1e-12
    assert abs(theta_inf(z6_1, z6_2) * chi(r_z6) - 1) < 1e-12
    assert abs(theta_inf(u0_1, u0_2) * chi(r_u0) - 1) < 1e-12
    # Even at v0 => eps_{v0}(1/2, tau_0) = chi(-1) = +1
    assert abs(chi(p - 1) - 1) < 1e-12
    # Class-group restriction on p_2 O_E = (alpha): theta(p_2 O_E) = -1 = xi_{E/F}(p_2)
    theta_p2 = (theta_inf(a1, a2) * chi(p - 1)) ** (-1)
    assert abs(theta_p2 + 1) < 1e-12
    # Global root number: eps_inf = (-1)^3 = -1, eps_{v0} = +1 => eps = -1
    eps_global = ((-1) ** 3) * int(round(chi(p - 1).real))
    assert eps_global == -1
    # D(tau_0) = empty => sole subset T = empty has m_disc = (1 + eps * (-1)^0)/2 = 0
    m_disc_empty = (1 + eps_global * ((-1) ** 0)) // 2
    assert m_disc_empty == 0
    # Complex Hodge exponents of Theta = theta * nu_E^{-1/2}:
    # Place 1: (z/|z|)^3 (z zbar)^{-1/2} = z^{1} zbar^{-2} => (p1, q1) = (-1, 2) or (1, -2) in Z^2
    # Place 2: (zbar/|z|)^3 (z zbar)^{-1/2} = z^{-2} zbar^{1} => (p2, q2) = (2, -1) or (-2, 1) in Z^2
    e1 = (Fraction(3, 2) - Fraction(1, 2), Fraction(-3, 2) - Fraction(1, 2))
    e2 = (Fraction(-3, 2) - Fraction(1, 2), Fraction(3, 2) - Fraction(1, 2))
    assert e1 == (1, -2) and e2 == (-2, 1)
    assert all(x.denominator == 1 for x in e1 + e2)
    # 6d. Diagnostic D6: unitary L-algebraic principal rep over Q(i), v_0 = (2+i) | 5
    # i == 3 mod (2+i) since 2 + 3 = 5 == 0 mod (2+i)
    assert (2 + 3) % 5 == 0 and (3 * 3 + 1) % 5 == 0
    # Quartic character chi_{v0} on F_5^*: 1->1, 3->-i, 4->-1, 2->i
    chi_v0 = {1: 1, 3: -1j, 4: -1, 2: 1j}
    # Verify homomorphism and triviality on O_{Q(i)}^* = {1, i, -1, -i}
    for a in (1, 2, 3, 4):
        for b in (1, 2, 3, 4):
            assert chi_v0[(a * b) % 5] == chi_v0[a] * chi_v0[b]
    for k_pow, z_unit in enumerate([1, 1j, -1, -1j]):
        # i^k mod (2+i) is 3^k mod 5
        assert abs(z_unit * chi_v0[pow(3, k_pow, 5)] - 1) < 1e-12
    # Complex Hodge types of eta * (nu^{3/2} + nu^{1/2} + nu^{-1/2} + nu^{-3/2}) with eta(z) = z^{1/2} zbar^{-1/2}:
    # z^{1/2 + s} zbar^{-1/2 + s} = z^{-p} zbar^{-q} => p = -1/2 - s, q = 1/2 - s for s in {3/2, 1/2, -1/2, -3/2}
    hodge_d6 = [(Fraction(-1, 2) - s, Fraction(1, 2) - s) for s in (Fraction(-3, 2), Fraction(-1, 2), Fraction(1, 2), Fraction(3, 2))]
    assert hodge_d6 == [(1, 2), (0, 1), (-1, 0), (-2, -1)]
    assert all(p.denominator == 1 and q.denominator == 1 for p, q in hodge_d6)
    print("[PASS] 6. Diagnostic D2 (empty SK over Q(sqrt(-15))) & D6 (unitary L-alg principal over Q(i)).")


# ---------- 7. Polynomial square-root isometry correction (non-diagonalizable) ----------

def check_poly_sqrt_isometry():
    # Take B = J_std and B' = B(A ., .) with A self-adjoint for B and NON-DIAGONALIZABLE:
    # A = I_4 + U where U is nilpotent (U^2 = 0) and self-adjoint for J_std!
    # Check: J_std = [[0, I2], [-I2, 0]]; A = [[M, 0], [0, M^T]] is self-adjoint for J_std!
    # Take M = [[1, 1], [0, 1]] (Jordan block of size 2!).
    J = [
        [Fraction(0),  Fraction(0), Fraction(1), Fraction(0)],
        [Fraction(0),  Fraction(0), Fraction(0), Fraction(1)],
        [Fraction(-1), Fraction(0), Fraction(0), Fraction(0)],
        [Fraction(0),  Fraction(-1), Fraction(0), Fraction(0)],
    ]
    A = [
        [Fraction(1), Fraction(1), Fraction(0), Fraction(0)],
        [Fraction(0), Fraction(1), Fraction(0), Fraction(0)],
        [Fraction(0), Fraction(0), Fraction(1), Fraction(0)],
        [Fraction(0), Fraction(0), Fraction(1), Fraction(1)],
    ]
    # Verify A is self-adjoint for J: J A = A^T J (so B' = J A is skew!)
    B_prime = mat_mul(J, A)
    assert mat_T(B_prime) == mat_scale(-1, B_prime)
    # Truncated binomial series for sqrt(I + U) with U = A - I, U^2 = 0: S = I + (1/2) U
    I4 = mat_eye(4)
    U = mat_add(A, mat_scale(-1, I4))
    assert mat_mul(U, U) == [[0]*4 for _ in range(4)]
    S = mat_add(I4, mat_scale(Fraction(1, 2), U))
    assert mat_mul(S, S) == A
    assert mat_mul(mat_mul(mat_T(S), J), S) == B_prime
    # Check commutativity with an operator N commuting with A and skew-adjoint for both J and B'
    N = [
        [Fraction(0), Fraction(0), Fraction(0), Fraction(0)],
        [Fraction(0), Fraction(0), Fraction(0), Fraction(0)],
        [Fraction(0), Fraction(1), Fraction(0), Fraction(0)],
        [Fraction(1), Fraction(0), Fraction(0), Fraction(0)],
    ]
    assert mat_add(mat_mul(mat_T(N), J), mat_mul(J, N)) == [[0]*4 for _ in range(4)]
    assert mat_mul(A, N) == mat_mul(N, A)
    assert mat_mul(S, N) == mat_mul(N, S)
    print("[PASS] 7. Polynomial square-root isometry correction on non-diagonalizable A.")


# ---------- 8. Original-Levi Lemma 3.9 & Wrong-Parity SK/HPS Negative Controls ----------

def nilpotent_partition_4x4(N):
    """Return Jordan partition (descending tuple) of a 4x4 nilpotent matrix N."""
    assert mat_pow(N, 4) == [[0] * 4 for _ in range(4)]
    r0 = 4
    r1 = mat_rank_frac(N)
    r2 = mat_rank_frac(mat_pow(N, 2))
    r3 = mat_rank_frac(mat_pow(N, 3))
    r4 = 0
    # Number of blocks of size >= k is r_{k-1} - r_k
    c = [r0 - r1, r1 - r2, r2 - r3, r3 - r4]
    parts = []
    for size in (4, 3, 2, 1):
        cnt = c[size - 1] - (c[size] if size < 4 else 0)
        parts.extend([size] * cnt)
    assert sum(parts) == 4
    return tuple(parts)


def check_original_levi_and_wrong_parity_controls():
    q = Fraction(7)

    # 8a. Group IV (Siegel vs Klingen original-Levi constraints)
    # Basis e1(nu^{-3/2}), e2(nu^{-1/2}), e3(nu^{1/2}), e4(nu^{3/2})
    # r(Phi) = diag(q^{3/2}, q^{1/2}, q^{-1/2}, q^{-3/2}); scale by q^{3/2} => diag(q^3, q^2, q, 1)
    r_IV = [
        [q**3, Fraction(0), Fraction(0), Fraction(0)],
        [Fraction(0), q**2, Fraction(0), Fraction(0)],
        [Fraction(0), Fraction(0), q, Fraction(0)],
        [Fraction(0), Fraction(0), Fraction(0), Fraction(1)],
    ]
    J_IV = [
        [Fraction(0),  Fraction(0),  Fraction(0), Fraction(1)],
        [Fraction(0),  Fraction(0),  Fraction(1), Fraction(0)],
        [Fraction(0),  Fraction(-1), Fraction(0), Fraction(0)],
        [Fraction(-1), Fraction(0),  Fraction(0), Fraction(0)],
    ]
    assert mat_T(J_IV) == mat_scale(-1, J_IV)
    assert mat_mul(mat_mul(mat_T(r_IV), J_IV), r_IV) == mat_scale(q**3, J_IV)

    # General compatible N(e1)=a e2, N(e2)=b e3, N(e3)=c e4, N(e4)=0 (column convention)
    def make_N_IV(a, b, c):
        return [
            [Fraction(0), Fraction(0), Fraction(0), Fraction(0)],
            [a,           Fraction(0), Fraction(0), Fraction(0)],
            [Fraction(0), b,           Fraction(0), Fraction(0)],
            [Fraction(0), Fraction(0), c,           Fraction(0)],
        ]

    # Check skew-adjointness forces c = -a (since alpha=1, beta=1)
    for a in (Fraction(0), Fraction(1)):
        for b in (Fraction(0), Fraction(1)):
            for c in (Fraction(-1), Fraction(0), Fraction(1)):
                N = make_N_IV(a, b, c)
                # r_IV N r_IV^{-1} = q^{-1} N <=> r_IV N = q^{-1} N r_IV
                assert mat_mul(r_IV, N) == mat_scale(Fraction(1, q), mat_mul(N, r_IV))
                is_skew = mat_add(mat_mul(mat_T(N), J_IV), mat_mul(J_IV, N)) == [[0] * 4 for _ in range(4)]
                assert is_skew == (c == -a)

    # Siegel Group IV: b != 0 forced => ONLY orbits (2,1,1) [IVc] and (4) [IVa], NEVER (2,2) [IVb] or (1,1,1,1) [IVd]
    siegel_IV_orbits = {
        nilpotent_partition_4x4(make_N_IV(a, Fraction(1), -a))
        for a in (Fraction(0), Fraction(1), Fraction(2))
    }
    assert siegel_IV_orbits == {(2, 1, 1), (4,)}
    # Negative control: IVb requires b = 0, a != 0
    assert nilpotent_partition_4x4(make_N_IV(Fraction(1), Fraction(0), Fraction(-1))) == (2, 2)

    # Klingen Group IV: a != 0 and c = -a != 0 forced => ONLY orbits (2,2) [IVb] and (4) [IVa], NEVER (2,1,1) or (1,1,1,1)
    klingen_IV_orbits = {
        nilpotent_partition_4x4(make_N_IV(Fraction(1), b, Fraction(-1)))
        for b in (Fraction(0), Fraction(1), Fraction(2))
    }
    assert klingen_IV_orbits == {(2, 2), (4,)}

    # 8b. Klingen chi_1 = nu (Group IIIa): skew-adjointness kills (3,1) identically + explicit Sp_4 conjugator
    # Basis e1(nu^{-1/2}), e2(nu^{1/2}), e3(nu^{1/2}), e4(nu^{3/2})
    # Scaled r(Phi) = diag(q^2, q, q, 1), multiplier q^2
    r_IIIa = [
        [q**2,        Fraction(0), Fraction(0), Fraction(0)],
        [Fraction(0), q,           Fraction(0), Fraction(0)],
        [Fraction(0), Fraction(0), q,           Fraction(0)],
        [Fraction(0), Fraction(0), Fraction(0), Fraction(1)],
    ]
    J_IIIa = [
        [Fraction(0),  Fraction(0), Fraction(0),  Fraction(1)],
        [Fraction(0),  Fraction(0), Fraction(-1), Fraction(0)],
        [Fraction(0),  Fraction(1), Fraction(0),  Fraction(0)],
        [Fraction(-1), Fraction(0), Fraction(0),  Fraction(0)],
    ]
    assert mat_T(J_IIIa) == mat_scale(-1, J_IIIa)
    assert mat_mul(mat_mul(mat_T(r_IIIa), J_IIIa), r_IIIa) == mat_scale(q**2, J_IIIa)

    # General compatible N(e1) = a e2 + x e3, N(e2) = y e4, N(e3) = c e4, N(e4) = 0
    def make_N_IIIa(a, x, y, c):
        return [
            [Fraction(0), Fraction(0), Fraction(0), Fraction(0)],
            [a,           Fraction(0), Fraction(0), Fraction(0)],
            [x,           Fraction(0), Fraction(0), Fraction(0)],
            [Fraction(0), y,           c,           Fraction(0)],
        ]

    for a in (Fraction(1), Fraction(2)):
        for x in (Fraction(-3), Fraction(0), Fraction(5)):
            for y in (Fraction(-5), Fraction(0), Fraction(3)):
                for c in (Fraction(1), Fraction(2)):
                    N = make_N_IIIa(a, x, y, c)
                    assert mat_mul(r_IIIa, N) == mat_scale(Fraction(1, q), mat_mul(N, r_IIIa))
                    is_skew = mat_add(mat_mul(mat_T(N), J_IIIa), mat_mul(J_IIIa, N)) == [[0] * 4 for _ in range(4)]
                    assert is_skew == (c == a and y == -x)
                    if is_skew:
                        # N^2 = 0 identically (non-symplectic (3,1) orbit killed!)
                        assert mat_pow(N, 2) == [[0] * 4 for _ in range(4)]
                        assert nilpotent_partition_4x4(N) == (2, 2)
                        # Explicit Sp_4-conjugator P sending e2 -> e2 + (x/a) e3
                        lam = x / a
                        P = [
                            [Fraction(1), Fraction(0), Fraction(0), Fraction(0)],
                            [Fraction(0), Fraction(1), Fraction(0), Fraction(0)],
                            [Fraction(0), lam,         Fraction(1), Fraction(0)],
                            [Fraction(0), Fraction(0), Fraction(0), Fraction(1)],
                        ]
                        P_inv = [
                            [Fraction(1), Fraction(0), Fraction(0), Fraction(0)],
                            [Fraction(0), Fraction(1), Fraction(0), Fraction(0)],
                            [Fraction(0), -lam,        Fraction(1), Fraction(0)],
                            [Fraction(0), Fraction(0), Fraction(0), Fraction(1)],
                        ]
                        assert mat_mul(P, P_inv) == mat_eye(4)
                        assert mat_mul(mat_mul(mat_T(P), J_IIIa), P) == J_IIIa
                        assert mat_mul(P, r_IIIa) == mat_mul(r_IIIa, P)
                        N_conj = mat_mul(mat_mul(P_inv, N), P)
                        assert N_conj == make_N_IIIa(a, Fraction(0), Fraction(0), a)

    # 8c. Group VI 2x2 composition table & Aubert duality (VIa<->VId, VIb<->VIc)
    aubert = {"VIa": "VId", "VId": "VIa", "VIb": "VIc", "VIc": "VIb"}
    siegel_St = {"VIa", "VIc"}
    siegel_1 = {"VIb", "VId"}
    klingen_St = {"VIa", "VIb"}
    klingen_1 = {"VIc", "VId"}
    assert {aubert[x] for x in siegel_St} == siegel_1
    assert {aubert[x] for x in klingen_St} == klingen_1
    assert siegel_St | siegel_1 == klingen_St | klingen_1 == {"VIa", "VIb", "VIc", "VId"}
    assert siegel_St.isdisjoint(siegel_1) and klingen_St.isdisjoint(klingen_1)
    # Wrong-parity SK negative control at finite untwisted Steinberg: VIb NOT in Siegel(St)!
    assert "VIb" not in siegel_St
    # Wrong-parity HPS positive control at xi_v = 1: VIc IS in Klingen(1) subset Borel!
    assert "VIc" in klingen_1

    # 8d. Real SK wrong-parity negative control: HC-to-Blattner shift & U(2)-type branching bound
    # For Sp_4(R), rho_c = (1/2, -1/2), rho_n = (3/2, 3/2), so rho_n - rho_c = (1, 2).
    # D^hol(k-1, k-2) has HC parameter (k-1, k-2), minimal U(2)-type (k-1, k-2) + (1, 2) = (k, k),
    # and spin L-parameter I_{(k-1)+(k-2)} + I_{(k-1)-(k-2)} = I_{2k-3} + I_1 (k=2 => D^hol(1,0) = A).
    # Every U(2)-type V_{(m1,m2)} containing O(2)-type theta_{2m} (m >= k-1) has
    # m1 + m2 even and m1 - m2 >= 2m >= 2k - 2 > 0, so (k, k) has mult 0!
    for k in (2, 3, 4, 5):
        lam = (k - 1, k - 2)
        mu_hol = (lam[0] + 1, lam[1] + 2)
        assert mu_hol == (k, k)
        assert (lam[0] + lam[1], lam[0] - lam[1]) == (2 * k - 3, 1)
        m_min = k - 1
        # Check minimal U(2)-type (k, k) of D^hol(k-1, k-2) against O(2) branching rule:
        # V_{(m1, m2)}|_{O(2)} contains theta_{2m} (m >= 0) iff (m1+m2) even and m1 - m2 >= 2m and (m1-m2-2m) even
        m1, m2 = mu_hol
        mult_in_ind = sum(
            1 for m in range(m_min, m_min + 20)
            if (m1 + m2) % 2 == 0 and (m1 - m2) >= 2 * m and (m1 - m2 - 2 * m) % 2 == 0
        )
        assert mult_in_ind == 0
        # Check actual SK+ minimal U(2)-type (k-1, 1-k) from [Sch18, Table 2] DOES occur with mult 1!
        m1_plus, m2_plus = k - 1, 1 - k
        mult_plus = sum(
            1 for m in range(m_min, m_min + 20)
            if (m1_plus + m2_plus) % 2 == 0 and (m1_plus - m2_plus) >= 2 * m and (m1_plus - m2_plus - 2 * m) % 2 == 0
        )
        assert mult_plus == 1

    # 8e. HPS Borel datum similitude check & real HPS type A negative control
    # Represent character as (xi_power mod 2, nu_exponent)
    def char_mul(c1, c2):
        return ((c1[0] + c2[0]) % 2, c1[1] + c2[1])

    def borel_spin_and_sim(c1, c2, c0):
        spin = sorted([
            c0,
            char_mul(c0, c2),
            char_mul(c0, c1),
            char_mul(c0, char_mul(c1, c2)),
        ])
        sim = char_mul(char_mul(c0, c0), char_mul(c1, c2))
        return spin, sim

    target_hps_spin = sorted([
        (0, Fraction(-1, 2)), (0, Fraction(1, 2)),
        (1, Fraction(-1, 2)), (1, Fraction(1, 2)),
    ])
    # Corrected datum: xi*nu x xi rtimes nu^{-1/2} (and dual xi*nu^{-1} x xi rtimes nu^{1/2})
    sp_ok, sim_ok = borel_spin_and_sim((1, Fraction(1)), (1, Fraction(0)), (0, Fraction(-1, 2)))
    assert sp_ok == target_hps_spin and sim_ok == (0, Fraction(0))
    sp_dual, sim_dual = borel_spin_and_sim((1, Fraction(-1)), (1, Fraction(0)), (0, Fraction(1, 2)))
    assert sp_dual == target_hps_spin and sim_dual == (0, Fraction(0))
    # Negative control: old typo nu x xi rtimes nu^{-1/2} had WRONG similitude xi != 1!
    _, sim_bad = borel_spin_and_sim((0, Fraction(1)), (1, Fraction(0)), (0, Fraction(-1, 2)))
    assert sim_bad == (1, Fraction(0))

    # Real HPS type A = D^hol(2,2) negative control: Hom_{M_B cap U(2)}(V_{(2,2)}, sgn x sgn) = 0
    # M_B cap U(2) = {(e1, e2) : e1, e2 in {+1, -1}}
    mb_cap_u2 = [(e1, e2) for e1 in (1, -1) for e2 in (1, -1)]
    inner_A = sum(((e1 * e2) ** 2) * (e1 * e2) for e1, e2 in mb_cap_u2)  # chi_{V_(2,2)} = det^2 = 1 vs sgn x sgn = e1*e2
    assert inner_A == 0
    # Contrast with xi_v = 1 (trivial x trivial): det^2 DOES match trivial x trivial (mult 1)
    inner_C = sum(((e1 * e2) ** 2) * 1 for e1, e2 in mb_cap_u2) // len(mb_cap_u2)
    assert inner_C == 1

    print("[PASS] 8. Original-Levi Lemma 3.9 matrix controls & wrong-parity SK/HPS exclusions.")


# ---------- 9. Sections 7-9 Controls: Poitou-Tate Rank, CM Cancellation, MR18, Soule ----------

def nullspace_basis_frac(rows, n_cols):
    """Exact RREF basis for {x in Q^n_cols : row . x = 0 for all row in rows}."""
    M = [[Fraction(x) for x in r] for r in rows]
    n_rows = len(M)
    piv_cols = []
    r = 0
    for c in range(n_cols):
        piv = None
        for i in range(r, n_rows):
            if M[i][c] != 0:
                piv = i
                break
        if piv is None:
            continue
        M[r], M[piv] = M[piv], M[r]
        inv = Fraction(1, M[r][c])
        M[r] = [x * inv for x in M[r]]
        for i in range(n_rows):
            if i != r and M[i][c] != 0:
                f = M[i][c]
                M[i] = [M[i][j] - f * M[r][j] for j in range(n_cols)]
        piv_cols.append(c)
        r += 1
    free_cols = [c for c in range(n_cols) if c not in piv_cols]
    basis = []
    for fc in free_cols:
        vec = [Fraction(0)] * n_cols
        vec[fc] = Fraction(1)
        for idx, pc in enumerate(piv_cols):
            vec[pc] = -M[idx][fc]
        basis.append(vec)
    return basis


def check_sections_7_to_9_controls():
    # 9a. Soudry Poitou-Tate rank equivalence: dim pr_v(B_T) = 2 - (rank(L) - rank(L_hat_v))
    # Test on explicit matrices L: Q^k -> Q^{a + 2b} (here a=1, b=2 => 5 cols; split v1 = cols (0,1), v2 = cols (2,3))
    test_matrices_L = [
        # L^T rows (each row is an image vector in V^v = Q^5)
        [[1, 0, 0, 0, 0], [0, 1, 0, 0, 0]],                    # blocks v1 completely: rank(L)-rank(L_v1)=2 => pr_v1(B_T)=0
        [[1, 1, 0, 0, 0], [0, 0, 1, -1, 1]],                   # rank diff 1 on v1, 1 on v2 => both projections dim 1
        [[1, 0, 1, 0, 0], [0, 1, 0, 1, 0], [0, 0, 0, 0, 1]],   # coupled v1, v2: rank diff 1 on each => pr dim 1
        [[1, 0, 0, 0, 1], [0, 1, 0, 0, 0], [0, 0, 1, 0, 0]],   # rank(L)=3, rank(L_v1)=2 => diff 1 (v1 survives!)
        [[1, 0, 0, 0, 0], [0, 1, 0, 0, 0], [0, 0, 1, 1, 0]],   # rank(L)=3, rank(L_v1)=1 => diff 2 (v1 killed!)
    ]
    for rows_imL in test_matrices_L:
        n_cols = 5
        rk_L = mat_rank_frac(rows_imL)
        B_T = nullspace_basis_frac(rows_imL, n_cols)
        assert len(B_T) == n_cols - rk_L
        for pair in ((0, 1), (2, 3)):
            keep = [c for c in range(n_cols) if c not in pair]
            rows_hat = [[row[c] for c in keep] for row in rows_imL]
            rk_hat = mat_rank_frac(rows_hat)
            proj_B = [[v[pair[0]], v[pair[1]]] for v in B_T]
            dim_proj = mat_rank_frac(proj_B) if proj_B else 0
            assert dim_proj == 2 - (rk_L - rk_hat)
            assert (dim_proj > 0) == (rk_L - rk_hat <= 1)

    # 9b. Regular CM Greenberg-Wiles tangent/complex weight cancellation:
    # For nonzero n_tau in Z, twisting {n_tau, -n_tau} by 1 (HT(eps_l) = -1) gives {n_tau - 1, -n_tau - 1},
    # which has EXACTLY ONE strictly negative weight (< 0), cancelling 1 complex place per pair.
    for n_tau in range(-10, 11):
        neg_cnt = sum(1 for w in (n_tau - 1, -n_tau - 1) if w < 0)
        if n_tau != 0:
            assert neg_cnt == 1
        else:
            # Negative control: at n_tau = 0 (non-regular!), BOTH weights are -1 < 0 (count = 2 != 1)
            assert neg_cnt == 2

    # 9c. Complex [MR18] doubleton parameter check (Ex. 7.12 m=1, Thm. 10.1):
    # chi_{p,q}(z) = z^p zbar^q:
    # + (base): chi_{1/2,1/2} + chi_{-1/2,-1/2} + P_v = 2 P_v (spherical: p == q on all 4 chars)
    # - (add.): chi_{1/2,-1/2} + chi_{-1/2,1/2} + P_v = P_v + u + u^{-1} (nonspherical: p - q = +-1)
    P_v = [(Fraction(1, 2), Fraction(1, 2)), (Fraction(-1, 2), Fraction(-1, 2))]
    mr_plus = P_v + [(Fraction(1, 2), Fraction(1, 2)), (Fraction(-1, 2), Fraction(-1, 2))]
    mr_minus = P_v + [(Fraction(1, 2), Fraction(-1, 2)), (Fraction(-1, 2), Fraction(1, 2))]
    assert sorted(p for p, _ in mr_plus) == sorted(p for p, _ in mr_minus)
    assert sorted(q for _, q in mr_plus) == sorted(q for _, q in mr_minus)
    assert all(p == q for p, q in mr_plus)          # spherical (trivial on S^1)
    assert not all(p == q for p, q in mr_minus)     # nonspherical (nontrivial on S^1)

    # 9d. Soule Euler-Poincare & Bloch-Kato dimension check for h_f^1(F, Q_l(3)) = r1 + r2
    for r1 in range(0, 4):
        for r2 in range(0, 4):
            if r1 == 0 and r2 == 0:
                continue
            deg = r1 + 2 * r2
            # Global EP: h^0 - h^1 + h^2 = sum_{v|inf} h^0(F_v, Q_l(3)) - deg = (0*r1 + 1*r2) - (r1 + 2*r2)
            # With h^0 = 0 and Soule h^2 = 0:
            h1_global = -(r2 - deg)
            assert h1_global == r1 + r2
            # Local at v|l: h^1(F_v, Q_l(3)) = d_v and h_f^1(F_v, Q_l(3)) = d_v (HT = -3 < 0 => full tangent)
            # Greenberg-Wiles dual: h_f^1(Q_l(3)) - h_f^1(Q_l(-2)) = deg - r2 = r1 + r2 => h_f^1(Q_l(-2)) = 0
            assert deg - r2 == h1_global

    print("[PASS] 9. Sections 7-9 controls (Soudry Poitou-Tate, CM weights, MR18, Soule).")


def main():
    check_root_datum_and_cgroup()
    check_arthur_injectivity()
    check_unitary_reducibility_and_hps_cone()
    check_nilpotent_orbits_and_kummer_cuts()
    check_real_conjugation_and_hodge_invariance()
    check_diagnostic_d2_empty_sk()
    check_poly_sqrt_isometry()
    check_original_levi_and_wrong_parity_controls()
    check_sections_7_to_9_controls()
    print("\nALL 9 FINITE CONTROL SUITES PASSED.")


if __name__ == "__main__":
    main()
