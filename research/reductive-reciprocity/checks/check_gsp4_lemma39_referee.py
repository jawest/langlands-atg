#!/usr/bin/env python3
"""Independent referee check of GSP4-FULL-CLOSURE Lemma 3.9 (original-Levi
graded WD theorem), written from Roberts-Schmidt's tables, not from the
dossier's case analysis.

Model.  A Weil character is (x, s) with x in (1/2)Z the nu-exponent and
s = (q1, q2, g): q1, q2 in Z/2 label two independent quadratic characters
xi, xi' (ramified or not -- only group relations matter, so wild quadratic
characters at p = 2 are covered), g in Z a generic unitary character gamma.
A supercuspidal 2-dimensional block is (U, t): the base Weil representation
phi_pi twisted by the character t; U carries its self-twist group T_U
(subset of quadratic labels).  The p = 2 possibilities are all modelled:
primitive (T_U = {1}), dihedral (T_U = {1, xi}), triply imprimitive
(T_U = {1, xi, xi', xi xi'}).

N may map a slot of type eta to a slot of type eta*nu only (the WD relation
r N r^-1 = |.| N); block-to-block maps are c * S_t with S_t the fixed
intertwiner U -> U (x) t (identity for t = 1, a traceless Pauli matrix
otherwise).  N must be skew for the spin symplectic form and must induce the
forced Steinberg arrows of the graded pieces.  Every resulting class is
classified by the isotypic rank data of N^k (type-A quiver invariants),
matched against Roberts-Schmidt Table A.7, and tested for membership of its
L-packet's canonical member in the Jordan-Hoelder set of the ORIGINAL
induction (RS Table A.1 and tables (2.9)-(2.11)).
"""
from fractions import Fraction as Fr
from itertools import product

NU = (Fr(1), (0, 0, 0))
ONE = (Fr(0), (0, 0, 0))
XI = (Fr(0), (1, 0, 0))
XIP = (Fr(0), (0, 1, 0))
GAM = (Fr(0), (0, 0, 1))


def cm(a, b):
    return (a[0] + b[0], ((a[1][0] + b[1][0]) % 2, (a[1][1] + b[1][1]) % 2, a[1][2] + b[1][2]))


def cinv(a):
    return (-a[0], (a[1][0], a[1][1], -a[1][2]))


def nu(x):
    return (Fr(x), (0, 0, 0))


def mul(*cs):
    r = ONE
    for c in cs:
        r = cm(r, c)
    return r


# Pauli intertwiners for quadratic self-twists (traceless, mutually anticommuting)
S_OF = {(0, 0, 0): [[1, 0], [0, 1]], (1, 0, 0): [[1, 0], [0, -1]],
        (0, 1, 0): [[0, 1], [1, 0]], (1, 1, 0): [[0, 1], [-1, 0]]}


class Space:
    """Slots: ('L', char) or ('B', U, twist).  U = (name, frozenset T_U)."""

    def __init__(self, slots, pairs):
        self.slots = slots
        self.coords = []
        idx = 0
        for s in slots:
            k = 1 if s[0] == 'L' else 2
            self.coords.append(list(range(idx, idx + k)))
            idx += k
        self.dim = idx
        assert self.dim == 4
        J = [[Fr(0)] * 4 for _ in range(4)]
        for (i, j) in pairs:
            ci, cj = self.coords[i], self.coords[j]
            if i == j:                     # self-paired block
                a, b = ci
                J[a][b], J[b][a] = Fr(1), Fr(-1)
            elif len(ci) == 1:             # line pair
                J[ci[0]][cj[0]], J[cj[0]][ci[0]] = Fr(1), Fr(-1)
            else:                          # paired blocks <x1,y2> + <x2,y1>
                (u1, u2), (v1, v2) = ci, cj
                J[u1][v2], J[v2][u1] = Fr(1), Fr(-1)
                J[u2][v1], J[v1][u2] = Fr(-1), Fr(1)
        self.J = J

    def type_of(self, i):
        s = self.slots[i]
        if s[0] == 'L':
            return ('L', s[1])
        U, t = s[1], s[2]
        cands = [cm(t, (Fr(0), q)) for q in U[1]]
        return ('B', U[0], min(cands))

    def arrow_twist(self, i, j):
        """None if no W-map slot i -> slot j twisted by nu; else S label."""
        si, sj = self.slots[i], self.slots[j]
        if si[0] != sj[0]:
            return None
        if si[0] == 'L':
            return (0, 0, 0) if sj[1] == cm(si[1], NU) else None
        if si[1] != sj[1]:
            return None
        ratio = cm(sj[2], cinv(cm(si[2], NU)))
        if ratio[0] != 0 or ratio[1][2] != 0:
            return None
        q = ratio[1]
        return q if q in si[1][1] else None


def zeros():
    return [[Fr(0)] * 4 for _ in range(4)]


def mm(A, B):
    return [[sum(A[i][k] * B[k][j] for k in range(4)) for j in range(4)] for i in range(4)]


def tr(A):
    return [list(r) for r in zip(*A)]


def rank(M):
    M = [list(r) for r in M]
    rows, cols = len(M), len(M[0]) if M else 0
    r = 0
    for c in range(cols):
        p = next((i for i in range(r, rows) if M[i][c] != 0), None)
        if p is None:
            continue
        M[r], M[p] = M[p], M[r]
        for i in range(rows):
            if i != r and M[i][c] != 0:
                f = M[i][c] / M[r][c]
                M[i] = [a - f * b for a, b in zip(M[i], M[r])]
        r += 1
    return r


def nullspace(A, n):
    M = [list(r) for r in A]
    piv, r = [], 0
    for c in range(n):
        p = next((i for i in range(r, len(M)) if M[i][c] != 0), None)
        if p is None:
            continue
        M[r], M[p] = M[p], M[r]
        inv = 1 / M[r][c]
        M[r] = [x * inv for x in M[r]]
        for i in range(len(M)):
            if i != r and M[i][c] != 0:
                f = M[i][c]
                M[i] = [a - f * b for a, b in zip(M[i], M[r])]
        piv.append(c)
        r += 1
    free = [c for c in range(n) if c not in piv]
    basis = []
    for fc in free:
        x = [Fr(0)] * n
        x[fc] = Fr(1)
        for i, pc in enumerate(piv):
            x[pc] = -M[i][fc]
        basis.append(x)
    return basis


def N_from(space, arrows_vals):
    """arrows_vals: dict (i, j) -> value; builds N with N(slot i) in slot j."""
    N = zeros()
    for (i, j), val in arrows_vals.items():
        q = space.arrow_twist(i, j)
        assert q is not None, ("illegal arrow", i, j)
        S = S_OF[q]
        ci, cj = space.coords[i], space.coords[j]
        if len(ci) == 1:
            N[cj[0]][ci[0]] += val
        else:
            for a in range(2):
                for b in range(2):
                    N[cj[a]][ci[b]] += val * S[a][b]
    return N


def signature(space, N):
    types = {}
    for i in range(len(space.slots)):
        types.setdefault(space.type_of(i), []).extend(space.coords[i])
    sig = []
    Nk = [[Fr(int(i == j)) for j in range(4)] for i in range(4)]
    for k in range(1, 4):
        Nk = mm(N, Nk)
        for T1, c1 in types.items():
            for T2, c2 in types.items():
                sub = [[Nk[a][b] for b in c1] for a in c2]
                r = rank(sub)
                if r:
                    sig.append((k, T1, T2, r))
    dims = tuple(sorted((T, len(c)) for T, c in types.items()))
    return (dims, tuple(sorted(sig)))


def self_dual_orders(pieces, dual):
    """Orders of the graded pieces for which the flag is self-dual: piece at
    position k has its dual at position (len-1-k)."""
    from itertools import permutations
    n = len(pieces)
    out = []
    for perm in permutations(range(n)):
        if all(perm[n - 1 - k] == dual[perm[k]] for k in range(n)):
            out.append(perm)
    return out


def enumerate_classes(space, forced, pieces, dual):
    """All classes of skew W-equivariant N, block upper triangular for some
    self-dual ordering of the graded pieces (sub first), inducing exactly the
    forced (Steinberg) arrows on the graded pieces."""
    piece_of = {}
    for k, P in enumerate(pieces):
        for sl in P:
            piece_of[sl] = k
    sigs = {}
    for order in self_dual_orders(pieces, dual):
        pos = {pc: k for k, pc in enumerate(order)}
        legal = [(i, j) for i in range(len(space.slots)) for j in range(len(space.slots))
                 if space.arrow_twist(i, j) is not None and
                 (pos[piece_of[j]] < pos[piece_of[i]] or (i, j) in forced)]
        _enumerate(space, forced, legal, sigs)
    return sigs


def _enumerate(space, forced, legal, sigs):
    nv = len(legal)
    # linear constraint matrix for skewness: entries of N^T J + J N, linear in vars
    rows = []
    for a in range(4):
        for b in range(4):
            row = []
            for v in range(nv):
                Nv = N_from(space, {legal[v]: Fr(1)})
                M = [[x + y for x, y in zip(r1, r2)] for r1, r2 in zip(mm(tr(Nv), space.J), mm(space.J, Nv))]
                row.append(M[a][b])
            rows.append(row)
    basis = nullspace(rows, nv)
    grid = [Fr(v) for v in (-2, -1, 0, 1, 2)]
    for coeffs in product(grid, repeat=len(basis)):
        vals = [sum(c * bv[v] for c, bv in zip(coeffs, basis)) for v in range(nv)]
        av = {legal[v]: vals[v] for v in range(nv) if vals[v] != 0}
        if any(av.get(f, 0) == 0 for f in forced):
            continue
        N = N_from(space, av)
        sigs.setdefault(signature(space, N), av)


# ----------------------------------------------------------- RS Table A.7
def rs_reps(group, **p):
    """Return (space, {rep_name: arrows}) for the RS group instance, using the
    RS rho ordering e1..e4 and the N_i of Table A.7 (entry (i,j): e_j -> e_i)."""
    L = lambda c: ('L', c)
    if group in ('II', 'III', 'IV', 'V', 'VI'):
        s, ch, xi = p.get('sigma', ONE), p.get('chi', ONE), p.get('xi', XI)
        rho = {'II': [mul(ch, ch, s), mul(nu(Fr(1, 2)), ch, s), mul(nu(Fr(-1, 2)), ch, s), s],
               'III': [mul(nu(Fr(1, 2)), ch, s), mul(nu(Fr(-1, 2)), ch, s), mul(nu(Fr(1, 2)), s), mul(nu(Fr(-1, 2)), s)],
               'IV': [mul(nu(Fr(3, 2)), s), mul(nu(Fr(1, 2)), s), mul(nu(Fr(-1, 2)), s), mul(nu(Fr(-3, 2)), s)],
               'V': [mul(nu(Fr(1, 2)), s), mul(nu(Fr(1, 2)), xi, s), mul(nu(Fr(-1, 2)), xi, s), mul(nu(Fr(-1, 2)), s)],
               'VI': [mul(nu(Fr(1, 2)), s), mul(nu(Fr(1, 2)), s), mul(nu(Fr(-1, 2)), s), mul(nu(Fr(-1, 2)), s)]}[group]
        sp = Space([L(c) for c in rho], [(0, 3), (1, 2)])
        Ns = {'N1': {(2, 1): 1}, 'N2': {(3, 0): 1}, 'N3': {(3, 0): 1, (2, 1): 1},
              'N4': {(1, 0): 1, (3, 2): -1}, 'N5': {(1, 0): 1, (2, 1): 1, (3, 2): -1}}
        table = {'II': {'IIa': 'N1', 'IIb': None}, 'III': {'IIIa': 'N4', 'IIIb': None},
                 'IV': {'IVa': 'N5', 'IVb': 'N4', 'IVc': 'N1', 'IVd': None},
                 'V': {'Va': 'N3', 'Vb': 'N1', 'Vc': 'N2', 'Vd': None},
                 'VI': {'VIa': 'N3', 'VIc': 'N1', 'VId': None}}[group]
        reps = {}
        for name, Nn in table.items():
            arr = {} if Nn is None else {k: Fr(v) for k, v in Ns[Nn].items()}
            reps[name] = arr
        return sp, reps
    U = p['U']
    if group in ('VII', 'VIII', 'IX'):
        ch = {'VII': p.get('chi'), 'VIII': ONE, 'IX': cm(p.get('xi', XI), nu(1))}[group]
        base = nu(Fr(-1, 2)) if group == 'IX' else ONE
        sp = Space([('B', U, cm(base, ch)), ('B', U, base)], [(0, 1)])
        if group == 'IX':
            return sp, {'IXa': {(1, 0): Fr(1)}, 'IXb': {}}
        return sp, ({'VII': {}} if group == 'VII' else {'VIIIa': {}})
    if group in ('X', 'XI'):
        s = p.get('sigma', ONE)
        if group == 'X':
            sp = Space([L(cm(s, p['omega'])), ('B', U, s), L(s)], [(0, 2), (1, 1)])
            return sp, {'X': {}}
        sp = Space([L(mul(nu(Fr(1, 2)), s)), ('B', U, s), L(mul(nu(Fr(-1, 2)), s))], [(0, 2), (1, 1)])
        return sp, {'XIa': {(2, 0): Fr(1)}, 'XIb': {}}
    raise ValueError(group)


PACKET = {'Va': ['Va', 'Va*'], 'VIa': ['VIa', 'VIb'], 'VIIIa': ['VIIIa', 'VIIIb'], 'XIa': ['XIa', 'XIa*']}


def run_case(name, space, forced, group, rs_params, JH, expect=None, pieces=None, dual=None):
    classes = enumerate_classes(space, forced, pieces, dual)
    rs_sp, reps = rs_reps(group, **rs_params)
    # same rho (as multiset of types)
    assert sorted(map(str, (space.type_of(i) for i in range(len(space.slots))))) == \
        sorted(map(str, (rs_sp.type_of(i) for i in range(len(rs_sp.slots))))), name
    rs_sig = {}
    for rname, arr in reps.items():
        rs_sig.setdefault(signature(rs_sp, N_from(rs_sp, arr)), []).append(rname)
    found = set()
    for sig in classes:
        assert sig in rs_sig, (name, "class not in RS Table A.7", sig)
        names = rs_sig[sig]
        assert len(names) == 1, (name, names)
        rep = names[0]
        packet = PACKET.get(rep, [rep])
        canonical = packet[0]            # generic member (listed first) or sole member
        assert canonical in JH, (name, rep, packet, JH)
        found.add(rep)
    if expect is not None:
        assert found == set(expect), (name, found, expect)
    return found


cases = 0
out = []
# ---------------- Siegel, tau = lambda St, twisted so chi_0 = lambda^{-1}
for lam, group, prm, JH, exp in [
        (nu(Fr(3, 2)), 'IV', {}, {'IVa', 'IVc'}, ['IVa', 'IVc']),
        (nu(Fr(1, 2)), 'VI', {}, {'VIa', 'VIc'}, ['VIa', 'VIc']),
        (cm(XI, nu(Fr(1, 2))), 'V', {}, {'Va', 'Vc'}, ['Va', 'Vc']),
        (cm(XIP, nu(Fr(1, 2))), 'V', {'xi': XIP}, {'Va', 'Vc'}, ['Va', 'Vc']),
        (GAM, 'II', {'chi': GAM, 'sigma': cinv(GAM)}, {'IIa'}, ['IIa']),
        (cm(XI, nu(Fr(3, 2))), 'II', {'chi': cm(XI, nu(Fr(3, 2))), 'sigma': cinv(cm(XI, nu(Fr(3, 2))))}, {'IIa'}, ['IIa']),
        (cm(GAM, nu(Fr(1, 2))), 'II', {'chi': cm(GAM, nu(Fr(1, 2))), 'sigma': cinv(cm(GAM, nu(Fr(1, 2))))}, {'IIa'}, ['IIa'])]:
    sp = Space([('L', cinv(lam)), ('L', nu(Fr(-1, 2))), ('L', nu(Fr(1, 2))), ('L', lam)], [(0, 3), (1, 2)])
    f = run_case(f"Siegel St lam={lam}", sp, [(1, 2)], group, prm, JH, exp,
                 pieces=[[0], [1, 2], [3]], dual={0: 2, 1: 1, 2: 0})
    out.append(f"Siegel lam*St x lam^-1, lam={lam[0]},{lam[1]}: {sorted(f)} subset JH={sorted(JH)}")
    cases += 1

# ---------------- Siegel, tau supercuspidal: chi_0, chi_0 U, chi_0 omega_U
UVARS = {'primitive': frozenset({(0, 0, 0)}), 'dihedral': frozenset({(0, 0, 0), (1, 0, 0)}),
         'triply': frozenset({(0, 0, 0), (1, 0, 0), (0, 1, 0), (1, 1, 0)})}
for uname, T in UVARS.items():
    U = ('pi', T)
    # omega_tau = nu (Group XI): chi_0 = nu^{-1/2}, block twist relative to phi_pi is 1
    sp = Space([('L', nu(Fr(-1, 2))), ('B', U, ONE), ('L', nu(Fr(1, 2)))], [(0, 2), (1, 1)])
    f = run_case(f"Siegel sc XI {uname}", sp, [], 'XI', {'U': U}, {'XIa', 'XIb'}, ['XIa', 'XIb'],
                 pieces=[[0], [1], [2]], dual={0: 2, 1: 1, 2: 0})
    out.append(f"Siegel supercuspidal omega=nu, U {uname}: {sorted(f)}")
    for om in (GAM, cm(XI, NU), XI):              # irreducible (X); xi*nu nonsquare
        sp = Space([('L', ONE), ('B', U, ONE), ('L', om)], [(0, 2), (1, 1)])
        f = run_case(f"Siegel sc X {uname}", sp, [], 'X', {'U': U, 'omega': om}, {'X'}, ['X'],
                     pieces=[[0], [1], [2]], dual={0: 2, 1: 1, 2: 0})
        cases += 1
    cases += 1
out.append("Siegel supercuspidal omega in {gamma, xi*nu, xi}: only X (N = 0 forced)")

# ---------------- Klingen, tau = alpha St:  alpha S2 (+) chi_1 alpha S2
for chi1, alpha, group, prm, JH, exp in [
        (nu(2), nu(-1), 'IV', {}, {'IVa', 'IVb'}, ['IVa', 'IVb']),
        (nu(1), ONE, 'III', {'chi': nu(1)}, {'IIIa'}, ['IIIa']),
        (ONE, ONE, 'VI', {}, {'VIa', 'VIb'}, ['VIa']),
        (XI, ONE, 'III', {'chi': XI}, {'IIIa'}, ['IIIa']),
        (cm(XI, NU), ONE, 'III', {'chi': cm(XI, NU)}, {'IIIa'}, ['IIIa']),
        (GAM, ONE, 'III', {'chi': GAM}, {'IIIa'}, ['IIIa'])]:
    a_lo, a_hi = cm(alpha, nu(Fr(-1, 2))), cm(alpha, nu(Fr(1, 2)))
    sp = Space([('L', a_lo), ('L', a_hi), ('L', cm(chi1, a_lo)), ('L', cm(chi1, a_hi))], [(0, 3), (1, 2)])
    f = run_case(f"Klingen St chi1={chi1}", sp, [(0, 1), (2, 3)], group, prm, JH, exp,
                 pieces=[[0, 1], [2, 3]], dual={0: 1, 1: 0})
    out.append(f"Klingen chi1 x alpha*St, chi1={chi1[0]},{chi1[1]}: {sorted(f)} subset JH={sorted(JH)}")
    cases += 1

# ---------------- Klingen, tau supercuspidal:  U (+) chi_1 U
for uname, T in UVARS.items():
    U = ('pi', T)
    configs = [(nu(1), 'VII', {'chi': nu(1)}, {'VII'}, ['VII']),
               (ONE, 'VIII', {}, {'VIIIa', 'VIIIb'}, ['VIIIa']),
               (GAM, 'VII', {'chi': GAM}, {'VII'}, ['VII'])]
    if (1, 0, 0) in T:
        configs += [(cm(XI, NU), 'IX', {'xi': XI}, {'IXa', 'IXb'}, ['IXa', 'IXb']),
                    (XI, 'VII', {'chi': XI}, {'VII'}, ['VII'])]
    else:
        configs += [(cm(XI, NU), 'VII', {'chi': cm(XI, NU)}, {'VII'}, ['VII'])]
    if (0, 1, 0) in T:
        configs += [(cm(XIP, NU), 'IX', {'xi': XIP}, {'IXa', 'IXb'}, ['IXa', 'IXb'])]
    for chi1, group, prm, JH, exp in configs:
        prm = dict(prm, U=U)
        if group == 'IX':
            base = nu(Fr(-1, 2))
        else:
            base = ONE
        sp = Space([('B', U, cm(base, chi1)), ('B', U, base)], [(0, 1)])
        f = run_case(f"Klingen sc {uname} chi1={chi1}", sp, [], group, prm, JH, exp,
                     pieces=[[0], [1]], dual={0: 1, 1: 0})
        out.append(f"Klingen supercuspidal U {uname}, chi1={chi1[0]},{chi1[1]}: {sorted(f)}")
        cases += 1

# ---------------- Borel data (full Borel induction): every class is a Groups I-VI rep
for group, prm, chis in [
        ('IV', {}, (nu(2), nu(1), nu(Fr(-3, 2)))),
        ('V', {}, (cm(NU, XI), XI, nu(Fr(-1, 2)))),
        ('VI', {}, (nu(1), ONE, nu(Fr(-1, 2)))),
        ('III', {'chi': GAM}, (GAM, nu(1), nu(Fr(-1, 2)))),
        ('II', {'chi': GAM}, (cm(GAM, nu(Fr(1, 2))), cm(GAM, nu(Fr(-1, 2))), ONE))]:
    c1, c2, c0 = chis
    spin = [c0, cm(c0, c2), cm(c0, c1), mul(c0, c1, c2)]
    sp = Space([('L', c) for c in spin], [(0, 3), (1, 2)])
    allreps = {'II': {'IIa', 'IIb'}, 'III': {'IIIa', 'IIIb'}, 'IV': {'IVa', 'IVb', 'IVc', 'IVd'},
               'V': {'Va', 'Vb', 'Vc', 'Vd'}, 'VI': {'VIa', 'VIb', 'VIc', 'VId'}}[group]
    f = run_case(f"Borel {group}", sp, [], group, prm, allreps,
                 pieces=[[0], [1], [2], [3]], dual={0: 3, 1: 2, 2: 1, 3: 0})
    out.append(f"Borel group {group}: classes {sorted(f)} (all canonical members Borel-supported)")
    cases += 1

for line in out:
    print("  " + line)
print(f"Lemma 3.9 referee enumeration: {cases} original-Levi data, every graded "
      f"F-ss class has its canonical L-packet member in the original induction")
