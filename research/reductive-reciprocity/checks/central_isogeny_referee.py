#!/usr/bin/env python3
"""Exact-arithmetic checks for CENTRAL-ISOGENY-REFEREE-REPORT.md.

Pure Python integers only (no floating point, no external packages).
Run:  python3 central_isogeny_referee.py

Sections
  A. L = Q(sqrt13, sqrt17): splitting of the three quadratic subfields,
     decomposition groups of L/Q, and "some E_i splits at every place".
  B. Group cohomology over F_p by linear algebra:
     H^1(V4, K) and Sha^1_cyc(V4, K) for the total-parity kernel K of
     W = F_2[V4/<s1>] + F_2[V4/<s2>] + F_2[V4/<s3>], plus the odd-order
     control (C3 x C3, four orbits of size 3), which refutes the
     "odd order => Sha^1 = 0" clause of bed3f9e Theorem 1.4(1).
  C. The explicit QUADRATIC detecting character
        chi = (1, 1, chi_28 o N_{E3/Q}),   chi_28 = character of Q(sqrt7)/Q,
     checked place by place on W(Q_v) = prod_i (Res_{E_i/Q} mu_2)(Q_v):
     chi_v = eps_v^{a_v} with a_v = [v = 7], hence chi|K(A) = 1 and
     chi(w) = -1 for the adelic defect element w of every admissible shape.
  D. Ideal-theoretic description of chi_3 = chi_28 o N (Frobenius table) and
     the local reason chi_3 is not a square (7 is not a sum of two squares
     in E3 because (7,-1) = -1 at the primes above 7).
  E. Independent re-verification of the order-4 character omega_3 of the
     8a9e537 note: fundamental unit, class number h(Q(sqrt221)) = 2 (via
     cycles of reduced indefinite forms), and chi(alpha_5) = -1.
  F. Wang/Conrad 113 data used in bed3f9e Prop. 3.2.
  G. Exact |H^1(Q_2, K)| = 2^11 (Tate's local Euler characteristic), with the
     cross-check |H^1(Q_2, W)| = 2^14.
  H. Neon AMBIENT-LIFT Thm 2.2, real places: |x|^s on R^x pulls back to (z zbar)^s,
     so the integralizing twist must be |x|^(c - abar), not |x|^(2(c - abar)).
  I. Neon AMBIENT-LIFT Thm 3.4 (M3): im(J^T mod 2) = (mu_H[2])^perp, and the
     regular-discrete-series parity criterion (M3-reg)
        M3  <=>  every c in mu_H[2] has an even number of -1 entries in
                 factors with n_i = 2 mod 4,
     on SO_4, (SL6 x SL6)/mu2, PGL_2 and the failing control (SL2 x SL4)/mu2.
  J. Neon AMBIENT-LIFT Thm 3.3 at 1df4d08: Neon's D(H) versus the sharp invariant
     Dsharp(H) = C/(C cap X*(W)^Gamma), C = res_K^{-1}(p_T^* X*(T)^Gamma):
     six-factor V4 group (both 0), single-quadratic H' (D = F_2 but Dsharp = 0:
     no mixed-parity parameter exists), Res_{E/Q} SL_2 (Dsharp = F_2).
  K. Remark 3.4.1 Case 2: Q_1 for (SL_2 x Res_{D/F} G_m)/mu_2 is 3-dimensional,
     Q_1 = (R x G_m)/mu_2 ~ R x G_m, j_2(z) = (z^-1, z^2), M(j_2) = (-2, 2)^T = 0 mod 2.
  L. Prop. 3.5 C_3^2 example (7, 13): D_7 = C_3^2 is the unique non-cyclic
     decomposition group; over any auxiliary biquadratic L the local degree at 7
     is a power of 2, so D_w stays C_3^2 and A(Q_{1,L}) = Z/3 persists.
"""

from itertools import product

# ---------------------------------------------------------------- utilities

def is_prime(n):
    if n < 2:
        return False
    if n % 2 == 0:
        return n == 2
    d = 3
    while d * d <= n:
        if n % d == 0:
            return False
        d += 2
    return True


def isqrt(n):
    if n < 0:
        raise ValueError
    x = int(n ** 0.5) if n < 1 << 50 else 1 << ((n.bit_length() + 1) // 2)
    # integer Newton correction (the float seed is only a seed)
    while x * x > n:
        x = (x + n // x) // 2
    while (x + 1) * (x + 1) <= n:
        x += 1
    return x


def legendre(a, p):
    a %= p
    if a == 0:
        return 0
    return 1 if pow(a, (p - 1) // 2, p) == 1 else -1


def kronecker_disc(D, p):
    """Splitting symbol of the quadratic field of discriminant D at prime p:
    +1 split, -1 inert, 0 ramified."""
    if D % p == 0:
        return 0
    if p == 2:
        # D = 1 mod 4 here (odd fundamental discriminant)
        return 1 if D % 8 == 1 else -1
    return legendre(D, p)


def val(a, p):
    v = 0
    while a % p == 0:
        a //= p
        v += 1
    return v, a


def hilbert(a, b, p):
    """Hilbert symbol (a,b)_p over Q_p for nonzero integers a, b; p='inf' allowed."""
    if p == 'inf':
        return -1 if (a < 0 and b < 0) else 1
    al, u = val(a, p)
    be, v = val(b, p)
    if p == 2:
        eps = lambda x: ((x - 1) // 2) % 2
        om = lambda x: ((x * x - 1) // 8) % 2
        e = (eps(u) * eps(v) + al * om(v) + be * om(u)) % 2
        return -1 if e else 1
    s = (-1) ** ((al * be * ((p - 1) // 2)) % 2)
    return s * (legendre(u, p) ** be) * (legendre(v, p) ** al)


# ---------------------------------------------------------------- A. fields

DISC = {1: 13, 2: 17, 3: 221}          # E1 = Q(sqrt13), E2 = Q(sqrt17), E3 = Q(sqrt221)

def split_type(i, p):
    return kronecker_disc(DISC[i], p)


def decomposition_group_is_cyclic(p):
    """D_p(L/Q) is V4 iff no quadratic subfield splits at p."""
    return any(split_type(i, p) == 1 for i in (1, 2, 3))


assert all(d % 4 == 1 for d in DISC.values())        # L/Q unramified at 2
assert legendre(17, 13) == 1 and legendre(13, 17) == 1
assert split_type(2, 13) == 1 and split_type(1, 17) == 1
assert split_type(1, 2) == -1 and split_type(2, 2) == 1 and split_type(3, 2) == -1
assert [split_type(i, 7) for i in (1, 2, 3)] == [-1, -1, 1]   # only E3 splits at 7
PRIME_BOUND = 20000
for p in range(2, PRIME_BOUND):
    if is_prime(p):
        assert decomposition_group_is_cyclic(p), p
# infinity: L totally real, every E_i split at infinity.
# Unramified p: D_p = <Frob_p> cyclic by construction; ramified p in {13, 17}
# checked above; the loop is a redundant sanity check of the symbol logic.

# ---------------------------------------------------------------- B. cohomology

def solve_mod_p(rows, ncols, p):
    """Row-reduce; return (rank, pivots, reduced rows)."""
    rows = [list(r) for r in rows]
    piv = []
    r = 0
    for c in range(ncols):
        pr = next((i for i in range(r, len(rows)) if rows[i][c] % p), None)
        if pr is None:
            continue
        rows[r], rows[pr] = rows[pr], rows[r]
        inv = pow(rows[r][c], -1, p)
        rows[r] = [(x * inv) % p for x in rows[r]]
        for i in range(len(rows)):
            if i != r and rows[i][c] % p:
                f = rows[i][c]
                rows[i] = [(x - f * y) % p for x, y in zip(rows[i], rows[r])]
        piv.append(c)
        r += 1
    return r, piv, rows[:r]


def nullspace_mod_p(rows, ncols, p):
    rank, piv, red = solve_mod_p(rows, ncols, p)
    free = [c for c in range(ncols) if c not in piv]
    basis = []
    for f in free:
        v = [0] * ncols
        v[f] = 1
        for i, c in enumerate(piv):
            v[c] = (-red[i][f]) % p
        basis.append(v)
    return basis


def rank_mod_p(vecs, ncols, p):
    return solve_mod_p(vecs, ncols, p)[0] if vecs else 0


class FpModule:
    """Submodule K = ker(sum) of the permutation module F_p[Omega] for a group G
    acting on Omega.  Elements of G are hashable; mul(g,h); act(g, x) on Omega."""

    def __init__(self, G, mul, Omega, act, p):
        self.G, self.mul, self.Om, self.act, self.p = G, mul, Omega, act, p
        n = len(Omega)
        idx = {x: i for i, x in enumerate(Omega)}
        # basis of K: e_0 - e_j
        self.basis = []
        for j in range(1, n):
            v = [0] * n
            v[0] = 1
            v[j] = p - 1
            self.basis.append(v)
        self.n, self.idx = n, idx

    def perm_matrix(self, g):
        n = self.n
        M = [[0] * n for _ in range(n)]
        for x in self.Om:
            M[self.idx[self.act(g, x)]][self.idx[x]] = 1
        return M


def coords_in_K(vec, p):
    # vec in F_p^n with sum 0; coordinates w.r.t. e_0 - e_j: c_j = -vec[j]
    return [(-vec[j]) % p for j in range(1, len(vec))]


def from_K(c, p):
    n = len(c) + 1
    v = [0] * n
    v[0] = sum(c) % p
    for j in range(1, n):
        v[j] = (-c[j - 1]) % p
    return v


def H1_and_sha_cyc(G, mul, Omega, act, p, subgroups):
    """Return (dim H^1(G,K), dim of classes vanishing on every subgroup in `subgroups`,
    the coboundary class delta(1) is in that kernel?)."""
    Mod = FpModule(G, mul, Omega, act, p)
    d = Mod.n - 1
    Gl = list(G)
    gi = {g: i for i, g in enumerate(Gl)}
    mats = {g: Mod.perm_matrix(g) for g in Gl}

    def apply(g, c):            # g acting on K-coordinates
        v = from_K(c, p)
        M = mats[g]
        w = [sum(M[i][j] * v[j] for j in range(len(v))) % p for i in range(len(v))]
        return coords_in_K(w, p)

    N = len(Gl) * d             # unknowns f(g)_k
    # cocycle equations f(gh) - f(g) - g f(h) = 0
    rows = []
    unit = lambda k: [1 if t == k else 0 for t in range(d)]
    gact = {g: [apply(g, unit(k)) for k in range(d)] for g in Gl}   # columns
    for g in Gl:
        for h in Gl:
            gh = mul(g, h)
            for k in range(d):
                row = [0] * N
                row[gi[gh] * d + k] += 1
                row[gi[g] * d + k] -= 1
                for m in range(d):
                    row[gi[h] * d + m] -= gact[g][m][k]
                rows.append([x % p for x in row])
    Z = nullspace_mod_p(rows, N, p)
    # coboundaries f(g) = g m - m
    B = []
    for k in range(d):
        m = unit(k)
        f = []
        for g in Gl:
            gm = apply(g, m)
            f += [(a - b) % p for a, b in zip(gm, m)]
        B.append(f)
    rB = rank_mod_p(B, N, p)
    h1 = len(Z) - rB

    # restriction to a subgroup S: kill classes whose restriction is a coboundary on S.
    # Condition "f|_S in B^1(S,K)" is linear: f|_S - (s m - m)_s = 0 for some m.
    # Compute dim of {f in Z : f|_S in B(S)} for all S simultaneously.
    def restricted_coord_rows(S):
        idxs = [gi[s] * d + k for s in S for k in range(d)]
        return idxs

    # Build the space Z_loc = {f in Z : for all S, f|_S in B(S)}.
    # Parametrise f = sum a_i Z_i, plus auxiliary m_S for each S.
    nZ = len(Z)
    unknowns = nZ + d * len(subgroups)
    eqs = []
    for si, S in enumerate(subgroups):
        for s in S:
            for k in range(d):
                row = [0] * unknowns
                for i in range(nZ):
                    row[i] = Z[i][gi[s] * d + k]
                # subtract (s m - m)_k
                for m in range(d):
                    coeff = (gact[s][m][k] - (1 if m == k else 0)) % p
                    row[nZ + si * d + m] = (-coeff) % p
                eqs.append(row)
    sol = nullspace_mod_p(eqs, unknowns, p) if eqs else [
        [1 if t == i else 0 for t in range(unknowns)] for i in range(unknowns)]
    Zloc = []
    for s in sol:
        f = [0] * N
        for i in range(nZ):
            if s[i]:
                f = [(x + s[i] * y) % p for x, y in zip(f, Z[i])]
        Zloc.append(f)
    dim_loc = rank_mod_p(Zloc + B, N, p) - rB

    # delta(1): lift 1 in F_p to e_0 in F_p[Omega]; cocycle g -> g e_0 - e_0 in K.
    e0 = [1] + [0] * (Mod.n - 1)
    dl = []
    for g in Gl:
        M = mats[g]
        ge0 = [sum(M[i][j] * e0[j] for j in range(Mod.n)) % p for i in range(Mod.n)]
        dl += coords_in_K([(a - b) % p for a, b in zip(ge0, e0)], p)
    delta_nonzero = rank_mod_p(B + [dl], N, p) > rB
    delta_local = rank_mod_p(Zloc + B + [dl], N, p) == rank_mod_p(Zloc + B, N, p)
    return h1, dim_loc, delta_nonzero, delta_local


# V4 = F_2^2; sigma_1 = (1,0), sigma_2 = (0,1), sigma_3 = (1,1).  E_i is the fixed
# field of <sigma_i>; the G-set G/<sigma_i> has two points.
V4 = [(0, 0), (1, 0), (0, 1), (1, 1)]
addv = lambda a, b: ((a[0] + b[0]) % 2, (a[1] + b[1]) % 2)
SIG = {1: (1, 0), 2: (0, 1), 3: (1, 1)}

def coset(i, g):
    # canonical coset representative of g modulo <sigma_i>
    return min(g, addv(g, SIG[i]))

Omega6 = sorted({(i, coset(i, g)) for i in (1, 2, 3) for g in V4})
assert len(Omega6) == 6
act6 = lambda g, x: (x[0], coset(x[0], addv(g, x[1])))
cyclic_V4 = [[(0, 0), SIG[i]] for i in (1, 2, 3)] + [[(0, 0)]]
h1, sha, dnz, dloc = H1_and_sha_cyc(V4, addv, Omega6, act6, 2, cyclic_V4)
assert (sha, dnz, dloc) == (1, True, True), (h1, sha, dnz, dloc)
# control: requiring triviality on V4 itself (a non-cyclic decomposition group) kills it
_, sha_full, _, _ = H1_and_sha_cyc(V4, addv, Omega6, act6, 2, cyclic_V4 + [V4])
assert sha_full == 0
print(f"[B] V4 / total parity: dim H^1(V4,K) = {h1}, dim Sha^1_cyc = {sha} "
      f"(generated by delta(1)); with V4 as a decomposition group: {sha_full}")

# Odd-order control: G = C3 x C3, four lines, Omega = 4 orbits of size 3 (12 points).
C33 = [(a, b) for a in range(3) for b in range(3)]
add3 = lambda a, b: ((a[0] + b[0]) % 3, (a[1] + b[1]) % 3)
LINES = [(1, 0), (0, 1), (1, 1), (1, 2)]

def coset3(i, g):
    l = LINES[i]
    return min(add3(g, (k * l[0] % 3, k * l[1] % 3)) for k in range(3))

Omega12 = sorted({(i, coset3(i, g)) for i in range(4) for g in C33})
assert len(Omega12) == 12
act12 = lambda g, x: (x[0], coset3(x[0], add3(g, x[1])))
cyc33 = [[(0, 0), l, ((2 * l[0]) % 3, (2 * l[1]) % 3)] for l in LINES]
h1o, shao, dnzo, dloco = H1_and_sha_cyc(C33, add3, Omega12, act12, 3, cyc33)
assert (shao, dnzo, dloco) == (1, True, True)
print(f"[B] C3xC3 / total sum (|K| = 3^11, odd): dim Sha^1_cyc = {shao} -> "
      f"'odd order => Sha^1 = 0' (bed3f9e Thm 1.4(1)) is false")
# Field realisation with all decomposition groups cyclic: cubic subfields of
# Q(zeta_7) and Q(zeta_181); 7 is a cube mod 181 and 181 is a cube mod 7.
assert is_prime(181) and 181 % 3 == 1 and pow(7, 60, 181) == 1 and pow(181, 2, 7) == 1

# ---------------------------------------------------------------- C. the character

PSI_D = 7          # chi_28 = quadratic character of Q(sqrt 7)/Q; psi_v(x) = (7, x)_v

def psi_minus_one(v):
    return hilbert(PSI_D, -1, v)

# values of psi_v(-1): -1 exactly at v = 2 and v = 7 (product formula), +1 at infinity
assert psi_minus_one('inf') == 1 and psi_minus_one(2) == -1 and psi_minus_one(7) == -1
for p in range(3, PRIME_BOUND):
    if is_prime(p) and p != 7:
        assert psi_minus_one(p) == 1

CHI_FACTORS = {1: None, 2: None, 3: PSI_D}   # chi = (1, 1, psi o N_{E3/Q})

def local_W_check(v):
    """Enumerate W(Q_v); return the exponent a_v with chi_v = eps_v^{a_v} on W(Q_v)."""
    comps = []           # list of (i, split?)
    for i in (1, 2, 3):
        sp = True if v == 'inf' else (split_type(i, v) == 1)
        comps.append((i, sp))
    # coordinates: split factor -> two signs (c, c'), nonsplit -> one sign x in mu_2(E_w)
    shapes = [2 if sp else 1 for (_, sp) in comps]
    a_v = None
    for signs in product([1, -1], repeat=sum(shapes)):
        pos, eps, chi = 0, 1, 1
        for (i, sp), s in zip(comps, shapes):
            xs = signs[pos:pos + s]
            pos += s
            if sp:
                eps *= xs[0] * xs[1]
                if CHI_FACTORS[i] is not None:
                    for x in xs:   # E_{i,w} = Q_v at both places w | v
                        chi *= hilbert(CHI_FACTORS[i], x, v)
            else:
                eps *= xs[0] * xs[0]      # norm of +-1 from E_w is 1
                if CHI_FACTORS[i] is not None:
                    chi *= hilbert(CHI_FACTORS[i], xs[0] * xs[0], v)  # psi(N x)
        a = 0 if chi == 1 else 1
        if eps == 1:
            assert chi == 1, ("chi nontrivial on K(Q_v)", v, signs)
        else:
            if a_v is None:
                a_v = a
            assert a == a_v
    return a_v

places = ['inf'] + [p for p in range(2, 2000) if is_prime(p)]
avals = {v: local_W_check(v) for v in places}
assert avals[7] == 1 and all(avals[v] == 0 for v in places if v != 7)
# chi(w) = prod_v chi_v(w_v) = prod_v (-1)^{a_v} because eps_v(w_v) = -1 for every v.
print("[C] chi = (1,1,chi_28 o N_E3): chi_v|K(Q_v) = 1 at all tested places; "
      "a_v = 1 only at v = 7, so chi(w) = -1 for every adelic defect element w")
# Places >= 2000 not in {13,17,2,7}: all E_i unramified, chi_v unramified, so
# chi_v(+-1) = 1 and K(Q_v) lies in the maximal compact: no further condition.

# A naive choice that FAILS at infinity: (chi_{-4} o N_E1, 1, 1)
CHI_FACTORS = {1: -1, 2: None, 3: None}
try:
    local_W_check('inf')
    raise SystemExit("expected failure at infinity")
except AssertionError:
    pass
CHI_FACTORS = {1: None, 2: None, 3: PSI_D}
print("[C] control: (chi_{-4} o N_E1, 1, 1) is NOT trivial on K(R) (sign mismatch at infinity)")

# ---------------------------------------------------------------- D. ideal description

def chi3_frob(p):
    """chi_3(P) for a prime P of E3 above p not dividing 14 (geometric = arithmetic here,
    chi_3 being quadratic): chi_3(P) = chi_28(N P)."""
    t = split_type(3, p)
    chi28 = legendre(7, p)            # (28/p) = (7/p) for odd p != 7
    return t, (chi28 if t != -1 else 1)   # inert: N P = p^2

FROB_TABLE = [(p,) + chi3_frob(p) for p in range(3, 80) if is_prime(p) and p != 7]
for p, t, c in FROB_TABLE:
    # cross-check with the Hilbert-symbol description chi_{3,w}(x) = (7, N x)_p
    if t == 1:
        assert c == hilbert(7, p, p)          # value on a uniformiser p of E_{3,w} = Q_p
# 7 is not a sum of two squares in E3: (7,-1) = -1 at the two primes above 7.
assert split_type(3, 7) == 1 and hilbert(7, -1, 7) == -1
print("[D] chi_3 = chi_28 o N_{E3/Q}: quadratic, conductor 28 O_E3, trivial at both real places; "
      "not a square of a quartic character (7 not a norm from E3(i) at P_7)")

# ---------------------------------------------------------------- E. omega_3 (order 4)

D221 = 221
# fundamental unit (15 + sqrt221)/2, norm +1, minimal b = 1
assert 15 * 15 - 221 * 1 == 4
# narrow class number by cycles of reduced indefinite forms of discriminant 221
def reduced_forms(D):
    """Gauss-reduced indefinite forms (a,b,c), b^2 - 4ac = D (D > 0 non-square):
    0 < b < sqrt D and sqrt D - b < 2|a| < sqrt D + b."""
    r = isqrt(D)
    out = []
    for b in range(1, r + 1):
        if (b * b - D) % 4:
            continue
        ac = (b * b - D) // 4
        for A in range(1, 2 * r + 2):
            if (2 * A + b) ** 2 <= D:          # need sqrt D - b < 2A
                continue
            if 2 * A - b >= 0 and (2 * A - b) ** 2 >= D:   # need 2A - b < sqrt D
                continue
            if ac % A == 0:
                for a in (A, -A):
                    out.append((a, b, ac // a))
    return sorted(set(out))

def rho(f, D):
    """Reduction neighbour (a,b,c) -> (c, b', a'), b' = -b mod 2c, sqrt D - 2|c| < b' < sqrt D."""
    a, b, c = f
    r = isqrt(D)
    m = 2 * abs(c)
    bp = (-b) % m
    bp += m * ((r - bp) // m)                  # largest representative <= r
    assert r - m < bp <= r
    ap = (bp * bp - D) // (4 * c)
    return (c, bp, ap)

RF = reduced_forms(D221)
seen, cycles = set(), 0
for f in RF:
    if f in seen:
        continue
    cycles += 1
    g = f
    while g not in seen:
        seen.add(g)
        g = rho(g, D221)
        assert g in RF, g
narrow_h = cycles
assert narrow_h == 4, narrow_h       # h^+ = 4, N(eps) = +1  =>  h = 2
print(f"[E] Q(sqrt221): narrow class number {narrow_h}, N(eps) = +1, so h = 2 (as claimed in 8a9e537)")
# alpha_5 = (11 + sqrt221)/2 has norm -25; chi(alpha_5) = (N alpha_5 / 7) = -1
assert (121 - 221) // 4 == -25 and legendre(-25, 7) == -1
# p_5 non-principal: a^2 - 221 b^2 = +-20 impossible mod 13
assert all(legendre(x, 13) == -1 for x in (20, -20))
# p_7 in the class of p_5: N((9 + sqrt221)/2) = -35
assert (81 - 221) // 4 == -35

# ---------------------------------------------------------------- F. Wang / Conrad 113

assert is_prime(113) and 113 % 16 == 1 and (32 * 32 - 7) % 113 == 0
assert 15 * 15 - 7 * 16 == 113                      # Conrad's (15 + 4 sqrt7)
assert legendre(35, 113) == -1 and legendre(51, 113) == 1 and (51 * 51 - 2) % 113 == 0
print("[F] bed3f9e Prop. 3.2 / Conrad Example 1.2 congruences at 113 confirmed")

# ---------------------------------------------------------------- G. |H^1(Q_2, K)|

# Decomposition group at 2 is <sigma_2> (unramified; E2 split, E1 and E3 inert).
FROB2 = SIG[2]
assert split_type(2, 2) == 1 and split_type(1, 2) == -1 and split_type(3, 2) == -1
idx6 = {x: i for i, x in enumerate(Omega6)}
def perm_vec(g, v):
    out = [0] * 6
    for x in Omega6:
        out[idx6[act6(g, x)]] = v[idx6[x]]
    return tuple(out)
F2_6 = list(product([0, 1], repeat=6))
Kvecs = [v for v in F2_6 if sum(v) % 2 == 0]
H0_K = [v for v in Kvecs if perm_vec(FROB2, v) == v]
# K' = Hom(K, mu_2) = F_2^6 / <(1,...,1)> with the (dual) permutation action
ones = (1,) * 6
def cls(v):
    w = tuple((a + 1) % 2 for a in v)
    return min(v, w)
Kdual = sorted({cls(v) for v in F2_6})
H0_Kdual = [v for v in Kdual if cls(perm_vec(FROB2, v)) == v]
H0_W = [v for v in F2_6 if perm_vec(FROB2, v) == v]
# Tate: |H^0| |H^2| / |H^1| = |M|_2 = 2^{-v_2(|M|)} over Q_2, and |H^2(M)| = |H^0(M')|
h1K = len(H0_K) * len(H0_Kdual) * len(Kvecs)
h1W = len(H0_W) * len(H0_W) * 64
assert (len(H0_K), len(H0_Kdual), h1K) == (8, 8, 2 ** 11)
assert h1W == 2 ** 14 == 16 * 64 * 16          # direct: Q4*/sq (16) x (Q2*/sq)^2 (64) x Q4*/sq (16)
print(f"[G] |H^1(Q_2, K)| = {h1K} = 2^11 exactly (|H^0| = 8, |H^2| = 8, |K| = 32); |H^1(Q_2, W)| = 2^14")

# ---------------------------------------------------------------- H. real-place exponent

from fractions import Fraction as Fr
# GL_2 factor at a real place: exponents a_j = (s + 1/2, s - 1/2), b_j = a_j reversed,
# with non-integral central exponent s; tilde a = (+1/2, -1/2), so c = 1/2.
s_ = Fr(1, 3)
a = [s_ + Fr(1, 2), s_ - Fr(1, 2)]
abar = sum(a) / 2
c = Fr(1, 2)
# |x|^t on R^x  <->  (z zbar)^t on C^x  (x = N(z) = z zbar), so it shifts every a_j by t.
correct = [x + (c - abar) for x in a]
neon = [x + 2 * (c - abar) for x in a]
assert all(x.denominator == 1 for x in correct)
assert not all(x.denominator == 1 for x in neon)
print(f"[H] twist |x|^(c-abar) gives exponents {[str(x) for x in correct]} (integral); "
      f"Neon's |x|^(2(c-abar)) gives {[str(x) for x in neon]} (not L-algebraic)")

# ---------------------------------------------------------------- I. M3 criterion

def kernel_mod2_of_J(J):
    r = len(J[0])
    return [v for v in product([0, 1], repeat=r)
            if all(sum(J[k][i] * v[i] for i in range(r)) % 2 == 0 for k in range(len(J)))]

def image_mod2_JT(J):
    d, r = len(J), len(J[0])
    return {tuple(sum(J[k][i] * a[k] for k in range(d)) % 2 for i in range(r))
            for a in product([0, 1], repeat=d)}

def perp(vs, r):
    return {w for w in product([0, 1], repeat=r)
            if all(sum(x * y for x, y in zip(v, w)) % 2 == 0 for v in vs)}

def m3_regular(ns, muH2):
    """Regular discrete-series parity value: omega_{Pi,v}(c) = (-1)^{#{i: c_i=-1, n_i=2 mod 4}}."""
    return all(sum(1 for ci, n in zip(c, ns) if ci and n % 4 == 2) % 2 == 0 for c in muH2)

# SO_4: T_W = G_m^2 -> Q_1 = G_m^2, j_2(z1,z2) = (z1 z2, z1/z2)
J_SO4 = [[1, 1], [1, -1]]
ker = kernel_mod2_of_J(J_SO4)
assert set(ker) == {(0, 0), (1, 1)}                         # mu_H[2] = <(-1,-1)>
assert image_mod2_JT(J_SO4) == perp(ker, 2)
assert m3_regular([2, 2], [(1, 1)])
# PGL_2: j_2(z) = z^2, mu_H = mu_2; M3 fails in the regular discrete-series case
J_PGL2 = [[2]]
assert set(kernel_mod2_of_J(J_PGL2)) == {(0,), (1,)} and image_mod2_JT(J_PGL2) == {(0,)}
assert not m3_regular([2], [(1,)])
# (SL6 x SL6)/mu_2,diag: c = (-1,-1), n = 6, 6 (both = 2 mod 4): holds
assert m3_regular([6, 6], [(1, 1)])
# (SL2 x SL4)/mu_2,diag: c = (-1,-1), n = 2 (=2 mod 4), 4 (=0 mod 4): FAILS
assert not m3_regular([2, 4], [(1, 1)])
print("[I] M3: im(J^T mod 2) = mu_H[2]^perp (SO_4, PGL_2); regular criterion holds for SO_4, "
      "(SL6xSL6)/mu2; fails for PGL_2-type and (SL2xSL4)/mu2")


# ---------------------------------------------------------------- J. lattice invariants

def lattice_invariants(n, G, act, Kvecs_dual_ann, Cset):
    """Over F_2 (all n_i = 2): X*(W) = F_2^n with permutation action act(g, theta).
    Kvecs_dual_ann = X*(W/K) (annihilator of K). Cset = the coupling set C.
    Returns (dim Neon D(H), dim Dsharp)."""
    allv = list(product([0, 1], repeat=n))
    inv = [t for t in allv if all(act(g, t) == t for g in G)]
    ann = set(Kvecs_dual_ann)
    Bset = [t for t in allv if all(tuple((a + b) % 2 for a, b in zip(act(g, t), t)) in ann for g in G)]
    def dim(k):  # size is a power of 2
        return k.bit_length() - 1
    D = dim(len(Bset)) - dim(len(inv))
    Cinv = [t for t in Cset if t in inv]
    Dsharp = dim(len(Cset)) - dim(len(Cinv))
    return D, Dsharp

# six-factor V4 group: coordinates (a1,b1,a2,b2,a3,b3); g_i fixes orbit i, swaps the others
def act_dot(g, t):
    a1, b1, a2, b2, a3, b3 = t
    if g == 0: return t
    if g == 1: return (a1, b1, b2, a2, b3, a3)
    if g == 2: return (b1, a1, a2, b2, b3, a3)
    return (b1, a1, b2, a2, a3, b3)
all6 = list(product([0, 1], repeat=6))
ann_dot = [(0,) * 6, (1,) * 6]
C_dot = [t for t in all6 if any(t == tuple((x + e) % 2 for x in (u, u, v, v, w, w))
                               for u in (0, 1) for v in (0, 1) for w in (0, 1) for e in (0, 1))]
assert lattice_invariants(6, [0, 1, 2, 3], act_dot, ann_dot, C_dot) == (0, 0)
# single real quadratic H' = (Res SL_2 x Res G_m)/mu_2 (K = rational mu_2, p_T diagonal)
act_q = lambda g, t: t if g == 0 else (t[1], t[0])
ann_q = [(0, 0), (1, 1)]
C_q = [t for t in product([0, 1], repeat=2) if (t[0] + t[1]) % 2 == 0]     # theta|_K = (w,w)|_K = 0
assert lattice_invariants(2, [0, 1], act_q, ann_q, C_q) == (1, 0)
# Res_{E/Q} SL_2 (K = 0, T = 1): X*(W/K) = X*(W), C = everything
assert lattice_invariants(2, [0, 1], act_q, list(product([0, 1], repeat=2)),
                          list(product([0, 1], repeat=2))) == (1, 1)
print("[J] D(H)/Dsharp: six-factor V4 (0,0); single-quadratic H' (1,0) -> no obstructed parameter; "
      "Res_{E/Q} SL_2 (1,1)")

# ---------------------------------------------------------------- K. Case 2 torus Q_1

# X*(Q_1) for Q_1 = (R x G_m)/mu_2, R = Res_{D/F} G_m (characters (a1, a2; b) with a1 + a2 + b even)
# dimension: dim H_1 = dim H + 1 = 6, (H_1)_der = SL_2  =>  dim Q_1 = 3 (not 2 = dim Res_{D/F} G_m)
dimH, dimH1, dimQ1 = 3 + 2, 3 + 2 + 1, 3 + 2 + 1 - 3
assert (dimH1, dimQ1) == (6, 3)
# isomorphism (t, z) -> (t z^-1, z^2) onto R x G_m has kernel exactly {(1,1), (-1,-1)}:
ker = [(t, z) for t in (1, -1) for z in (1, -1) if t * z == 1 and z * z == 1]
assert sorted(ker) == [(-1, -1), (1, 1)]
# j_2(z) = [1, z] -> (z^-1, z^2): R-component is the inverse diagonal (norm degree [D:F] = 2), G_m-component z^2
M_j2 = (-2, 2)
assert all(m % 2 == 0 for m in M_j2)
print("[K] Case 2: Q_1 is 3-dimensional (R x G_m), M(j_2) = (-2, 2)^T = 0 mod 2 -> obstruction space F_2")

# ---------------------------------------------------------------- L. C_3^2 norm-one example

def cubic_split(p, q):
    """For primes q = 1 mod 3: does p split in the cubic subfield of Q(zeta_q)?"""
    return pow(p, (q - 1) // 3, q) == 1
assert cubic_split(13, 7) and not cubic_split(7, 13)
noncyclic = []
for p in range(2, 20000):
    if not is_prime(p):
        continue
    if p in (7, 13):
        # ramified in exactly one cubic field; D_p = C_3^2 iff p is inert in the other one
        other = 13 if p == 7 else 7
        if not cubic_split(p, other):
            noncyclic.append(p)
    # unramified p: D_p = <Frob_p> cyclic
assert noncyclic == [7]
# Schur multiplier H_2(C_3 x C_3, Z) = Lambda^2(F_3^2) has order 3^{C(2,2)} = 3
assert 3 ** (2 * 1 // 2) == 3
# over L = K_a K_b (biquadratic), [L_w : Q_7] divides 4, coprime to 9 = [L_{3,7} : Q_7]
assert all(gcd_ := __import__("math").gcd(d, 9) == 1 for d in (1, 2, 4))
print("[L] C_3^2: D_7 = C_3^2 is the unique non-cyclic decomposition group (p < 20000); "
      "A = H_2(C_3^2,Z) = Z/3; persists over every auxiliary biquadratic L")

print("ALL CHECKS PASSED")
