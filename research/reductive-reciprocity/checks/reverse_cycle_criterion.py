#!/usr/bin/env python3
"""Exact finite controls for REVERSE-AMBIGUITY-CYCLE-CRITERION.md. Pure Python, exact arithmetic.

[1] Cycle elimination (Lemma 2.1). In L^f x| <gamma>, with gamma permuting the coordinates,
    zeta.s.gamma and s.gamma are L^f-conjugate iff, for every gamma-cycle D, (prod_D zeta) Y_D(s) ~_L Y_D(s).
    This is brute force over all conjugators, for L = SL2(F3) and SL2(F5) and several permutations.
    The lemma is exact: no semisimplicity is used.
[2] Central symmetry (Theorem 2.2). In Ĥ = (S x C)/{(z, j(z)^-1)} with S = SL2(F3)^2, we take several Galois
    actions on C and several coupled, possibly non-injective, maps j: Z(S) -> C. Then
      c.x ~_Ĥ x  <=>  c in (1-gamma)C . j({zeta : (prod_D zeta) Y_D ~ Y_D for all cycles D}).
    This is brute force over all conjugators in Ĥ.
[3] Regular CM-induced monodromy (§5.4). Γ0 acts regularly, with a central involution c (complex conjugation),
    generic CM-constrained cycle products, H = SL_n/mu_d and b = n/d. We compute m_g exactly and check m_g = o(g).
    We then compute
      A_w = {alpha: alpha(g) in mu_{m_g}^b},  delta = {chi^b},
    and check the Sylow-cyclic vanishing theorem. Models:
    Q8, Q16, 2T, Dic3, C4xC2 (with c), M27xC2, M27xC2xC2, Q8xC9, Q8xM27.
[4] Linked coordinates (§5.5). Two regular Q8 coordinates with C = (mu8 x mu8)/<(-1,-1)> have Ob != 0,
    (of order 4), although each coordinate alone (C = mu8 x mu8) has Ob = 0. The rank-eight SL8/mu4 example of main
    is recovered as the case K = mu2 x 1.
[5] Strong local test (§4, §5.4). For the regular Q8 representation, a cyclic decomposition group D gives an explicit diagonal
    intertwiner with Y r Y^-1 = eta r and eta^2 = alpha. For D = Q8, no character eta has eta^2 = alpha != 1.
[6] Identity component of the CM-induced models (§6). The Gamma0-translates of a generic CM weight vector span the
    c-anti-invariant subspace (rank n/2 mod a large prime, hence over Q). So the identity component is the torus
    t_{cx} t_x = 1 used in [3].
[7] Determinant obstruction (§6). For M27xC2 (n = 54, b = 3), complex conjugation is 27 transpositions, so
    det r(c) = -1. No z has z^54 = -1 and z^6 = 1, so r admits no SL_54/mu_3-valued normalization: the rank-54
    realization is obstructed. For M27xC2xC2 (n = 108) and Q8xM27 (n = 216) every regular permutation sign is +1.
"""
import itertools, random
from fractions import Fraction as Fr
from math import gcd

def lcm(a, b): return a * b // gcd(a, b)

# ------------------------------------------------------------------ SL2(F_p)
def sl2(p):
    els = []
    for a, b, c, d in itertools.product(range(p), repeat=4):
        if (a * d - b * c) % p == 1:
            els.append((a, b, c, d))
    return els
def mm(p):
    def mul(x, y):
        a, b, c, d = x; e, f, g, h = y
        return ((a*e + b*g) % p, (a*f + b*h) % p, (c*e + d*g) % p, (c*f + d*h) % p)
    return mul
def minv(p):
    return lambda x: (x[3], (-x[1]) % p, (-x[2]) % p, x[0])
def conj_classes(els, mul, inv):
    cls = {}
    for x in els:
        if x in cls: continue
        orb = {mul(mul(g, x), inv(g)) for g in els}
        rep = min(orb)
        for y in orb: cls[y] = rep
    return cls

def section1():
    print("[1] cycle elimination in L^f x| <gamma> (brute force over all conjugators)")
    rnd = random.Random(1)
    total = 0
    for p, perms in [(3, [(1, 2, 0), (1, 0, 2), (0, 1, 2)]), (5, [(1, 0)])]:
        L = sl2(p); mul = mm(p); inv = minv(p); cls = conj_classes(L, mul, inv)
        e = (1, 0, 0, 1); m1 = (p - 1, 0, 0, p - 1)
        for perm in perms:
            f = len(perm)
            # gamma acts on L^f by (gamma.s)_i = s_{perm^-1(i)}
            pinv = [0] * f
            for i, j in enumerate(perm): pinv[j] = i
            act = lambda s: tuple(s[pinv[i]] for i in range(f))
            cycles = []; seen = set()
            for i in range(f):
                if i in seen: continue
                D = []; k = i
                while k not in seen: seen.add(k); D.append(k); k = perm[k]
                cycles.append(D)
            def ret(s, D):
                # return product along the cycle: s_i s_{g^-1 i} ... (f_D factors)
                i = D[0]; Y = e; k = i
                for _ in range(len(D)):
                    Y = mul(Y, s[k]); k = pinv[k]
                return Y
            allconj = list(itertools.product(L, repeat=f)) if len(L) ** f <= 20000 else None
            for trial in range(12 if p == 3 else 4):
                s = tuple(rnd.choice(L) for _ in range(f))
                for zeta in itertools.product([e, m1], repeat=f):
                    zs = tuple(mul(z, x) for z, x in zip(zeta, s))
                    # brute: exists a with a s gamma(a)^-1 = zeta s
                    target = zs
                    found = False
                    for a in allconj:
                        ga = act(a)
                        if all(mul(mul(a[i], s[i]), inv(ga[i])) == target[i] for i in range(f)):
                            found = True; break
                    pred = all(cls[ret(zs, D)] == cls[ret(s, D)] for D in cycles)
                    assert found == pred, (p, perm, s, zeta)
                    total += 1
    print("    %d (s, zeta) pairs: brute-force twisted conjugacy == cyclewise criterion" % total)
    return True

def section2():
    print("[2] central symmetry in Ĥ = (S x C)/{(z, j(z)^-1)}, S = SL2(F3)^2 (brute force)")
    p = 3; L = sl2(p); mul = mm(p); inv = minv(p); cls = conj_classes(L, mul, inv)
    e = (1, 0, 0, 1); m1 = (2, 0, 0, 2)
    # Z(S) = {+-1}^2 encoded as bits (e1, e2)
    zS = [(a, b) for a in (0, 1) for b in (0, 1)]
    zmat = lambda bit: m1 if bit else e
    configs = []
    # each config: (name, C order spec as tuple of moduli, j, gamma-action on C, swap?)
    configs.append(("C=(Z/4)^2 swapped, j injective induced", (4, 4), lambda z: (2 * z[0], 2 * z[1]),
                    lambda c: (c[1], c[0]), True))
    configs.append(("C=Z/2 trivial, j(z)=z1+z2 (coupled, ker = diagonal)", (2,), lambda z: ((z[0] + z[1]) % 2,),
                    lambda c: c, True))
    configs.append(("C=Z/4 with gamma=-1, j(z)=2(z1+z2)", (4,), lambda z: ((2 * (z[0] + z[1])) % 4,),
                    lambda c: ((-c[0]) % 4,), True))
    configs.append(("no swap, C=Z/2 x Z/4 trivial, j(z)=(z1+z2, 2 z2)", (2, 4), lambda z: ((z[0] + z[1]) % 2, (2 * z[1]) % 4),
                    lambda c: c, False))
    configs.append(("no swap, C=Z/4 with gamma=-1, j(z)=2 z1 (K = second factor)", (4,), lambda z: ((2 * z[0]) % 4,),
                    lambda c: ((-c[0]) % 4,), False))
    rnd = random.Random(7); tested = 0
    for name, mods, j, gC, swap in configs:
        Cel = list(itertools.product(*[range(m) for m in mods]))
        cadd = lambda a, b: tuple((x + y) % m for x, y, m in zip(a, b, mods))
        cneg = lambda a: tuple((-x) % m for x, m in zip(a, mods))
        # equivariance check j(gamma z) = gamma j(z)
        gz = (lambda z: (z[1], z[0])) if swap else (lambda z: z)
        assert all(j(gz(z)) == gC(j(z)) for z in zS)
        gS = (lambda s: (s[1], s[0])) if swap else (lambda s: s)
        def canon(s, c):
            best = None
            for z in zS:
                s2 = (mul(s[0], zmat(z[0])), mul(s[1], zmat(z[1])))
                c2 = cadd(c, cneg(j(z)))
                k = (s2, c2)
                if best is None or k < best: best = k
            return best
        Hel = {canon((a, b), c) for a in L for b in L for c in Cel}
        def hmul(x, y):  # in Ĥ
            return canon((mul(x[0][0], y[0][0]), mul(x[0][1], y[0][1])), cadd(x[1], y[1]))
        def hinv(x):
            return canon((inv(x[0][0]), inv(x[0][1])), cneg(x[1]))
        def gam(x):
            return canon(gS(x[0]), gC(x[1]))
        cycles = [[0, 1]] if swap else [[0], [1]]
        def ret(s, D):
            if len(D) == 1: return s[D[0]]
            return mul(s[0], s[1])  # return product for the swap: s_0 s_1 (gamma^-1(0) = 1)
        oneminus = {cadd(c, cneg(gC(c))) for c in Cel}
        for trial in range(6):
            s = (rnd.choice(L), rnd.choice(L)); c0 = rnd.choice(Cel)
            x = canon(s, c0)
            for c in Cel:
                cx = canon(s, cadd(c, c0))
                # brute force: y x gamma(y)^-1 == c x ?
                brute = any(hmul(hmul(y, x), hinv(gam(y))) == cx for y in Hel)
                Zg = [z for z in zS if all(cls[ret((mul(zmat(z[0]), s[0]), mul(zmat(z[1]), s[1])), D)] == cls[ret(s, D)] for D in cycles)]
                pred = any(cadd(u, j(z)) == c for u in oneminus for z in Zg)
                assert brute == pred, (name, s, c0, c)
                tested += 1
        print("    %-58s ok" % name)
    print("    %d twisted elements x central twists checked" % tested)
    return True

# ------------------------------------------------------------------ abstract finite groups
class Grp:
    def __init__(s, name, els, mul, gens, c):
        s.name, s.els, s.mul, s.gens, s.c = name, list(els), mul, gens, c
        s.e = next(x for x in s.els if all(mul(x, y) == y for y in s.els[:5]))
        s.idx = {x: i for i, x in enumerate(s.els)}
        s.ord = {x: s._order(x) for x in s.els}
    def _order(s, x):
        k, y = 1, x
        while y != s.e: y = s.mul(y, x); k += 1
        return k
    def chars(s, N=None):
        """Hom(G, Q/Z) (values in (1/N)Z/Z if N is given) as dicts of Fractions mod 1, via BFS on generators.
        A generator g can only take values in (1/o(g))Z/Z."""
        res = []
        rngs = [[Fr(v, s.ord[g]) for v in range(s.ord[g])] for g in s.gens]
        for vals in itertools.product(*rngs):
            if N is not None and any((v * N) % 1 for v in vals): continue
            val = {s.e: Fr(0)}; fr = [s.e]; ok = True
            while fr and ok:
                nf = []
                for x in fr:
                    for g, v in zip(s.gens, vals):
                        y = s.mul(g, x); vv = (val[x] + v) % 1
                        if y in val:
                            if val[y] != vv: ok = False; break
                        else: val[y] = vv; nf.append(y)
                    if not ok: break
                fr = nf
            if ok and len(val) == len(s.els): res.append(val)
        return res
    def sylow_cyclic(s, p):
        # Sylow p cyclic iff some element has order = p-part of |G|
        pp = 1; n = len(s.els)
        while n % p == 0: pp *= p; n //= p
        return any(s.ord[x] == pp for x in s.els)

def quat(a, b):  # unit quaternions {+-1,+-i,+-j,+-k} as (index, sign)
    tab = {(0, 0): (0, 1), (0, 1): (1, 1), (0, 2): (2, 1), (0, 3): (3, 1), (1, 0): (1, 1), (2, 0): (2, 1), (3, 0): (3, 1),
           (1, 1): (0, -1), (2, 2): (0, -1), (3, 3): (0, -1), (1, 2): (3, 1), (2, 1): (3, -1),
           (2, 3): (1, 1), (3, 2): (1, -1), (3, 1): (2, 1), (1, 3): (2, -1)}
    k, sg = tab[(a[0], b[0])]
    return (k, sg * a[1] * b[1])
Q8els = [(k, s) for k in range(4) for s in (1, -1)]
def Q8(): return Grp("Q8", Q8els, quat, [(1, 1), (2, 1)], (0, -1))
def M27mul(x, y): return ((x[0] + pow(4, x[1], 9) * y[0]) % 9, (x[1] + y[1]) % 3)
M27els = [(a, b) for a in range(9) for b in range(3)]
def prod(G1, G2, name, c):
    els = [(x, y) for x in G1.els for y in G2.els]
    mul = lambda u, v: (G1.mul(u[0], v[0]), G2.mul(u[1], v[1]))
    gens = [(g, G2.e) for g in G1.gens] + [(G1.e, h) for h in G2.gens]
    return Grp(name, els, mul, gens, c)
def cyc(n, name=None):
    return Grp(name or "C%d" % n, list(range(n)), lambda a, b: (a + b) % n, [1], None)
def models():
    out = []
    out.append(Q8())
    # Q16: a^i b^e, a^8=1, b^2=a^4, b a b^-1 = a^-1
    def q16(x, y):
        i, e = x; k, f = y
        if e == 0: return ((i + k) % 8, f)
        # b a^k = a^-k b
        i2 = (i - k) % 8
        if f == 0: return (i2, 1)
        return ((i2 + 4) % 8, 0)  # b*b = a^4
    out.append(Grp("Q16", [(i, e) for i in range(8) for e in (0, 1)], q16, [(1, 0), (0, 1)], (4, 0)))
    # SL2(F3) = 2T with c = -1
    L = sl2(3); mul = mm(3)
    out.append(Grp("2T=SL2(F3)", L, mul, [(1, 1, 0, 1), (0, 1, 2, 0)], (2, 0, 0, 2)))
    # Dic3 = C3 x| C4, y acts by inversion, c = y^2
    out.append(Grp("Dic3", [(x, y) for x in range(3) for y in range(4)],
                   lambda u, v: ((u[0] + (-1) ** u[1] * v[0]) % 3, (u[1] + v[1]) % 4), [(1, 0), (0, 1)], (0, 2)))
    C4C2 = prod(cyc(4), cyc(2), "C4xC2", (2, 0))
    out.append(C4C2)
    M27 = Grp("M27", M27els, M27mul, [(1, 0), (0, 1)], None)
    out.append(prod(M27, cyc(2), "M27xC2", ((0, 0), 1)))
    out.append(prod(M27, prod(cyc(2), cyc(2), "C2xC2", (1, 0)), "M27xC2xC2", ((0, 0), (1, 0))))
    out.append(prod(Q8(), cyc(9), "Q8xC9", ((0, -1), 0)))
    out.append(prod(Q8(), M27, "Q8xM27", ((0, -1), (0, 0))))
    return out

def m_regular_cm(G, g):
    """Exact m_g for P_g diag(t) in the regular representation with the CM constraint t_{cx} = t_x^-1.
    Here c-stable cycle products equal 1, and the other cycle products come in generic pairs pi, 1/pi.
    Every cycle has length o(g), so the charpoly is a polynomial in T^{o(g)} and o(g) | m_g. Its coefficient
    of T^{n-o(g)} is -(sum of cycle products); exhibiting a point where it is nonzero shows m_g | o(g)."""
    seen = set(); cycl = []
    for x in G.els:
        if x in seen: continue
        C = []; y = x
        while y not in seen: seen.add(y); C.append(y); y = G.mul(g, y)
        cycl.append(frozenset(C))
    l = G.ord[g]
    assert all(len(C) == l for C in cycl)
    val = {}; t = 2
    for C in cycl:
        if C in val: continue
        if G.c is None:
            val[C] = Fr(t); t += 1; continue
        cC = frozenset(G.mul(G.c, y) for y in C)
        if cC == C: val[C] = Fr(1)
        else: val[C] = Fr(t); val[cC] = Fr(1, t); t += 1
    assert sum(val.values()) != 0
    return l

def split_ambiguity(G, n, b, d, mfun):
    """|A_w| and |delta| for H = SL_n/mu_d with b = n/d (C = mu_n/mu_b = mu_d via t -> t^b)."""
    chs = G.chars()
    def in_mu(v, m): return (v * m) % 1 == 0
    A = [a for a in chs if all(in_mu(a[x], d) and in_mu(a[x], mfun[x] // gcd(mfun[x], b)) for x in G.els)]
    E = [ch for ch in chs if all(in_mu(ch[x], mfun[x]) and in_mu(ch[x], n) for x in G.els)]
    key = lambda a: tuple(a[x] for x in G.els)
    delta = {tuple((b * ch[x]) % 1 for x in G.els) for ch in E}
    Ak = {key(a) for a in A}
    assert delta <= Ak
    return len(Ak), len(delta)

def section3():
    print("[3] regular CM-induced monodromy, H = SL_n/mu_d: exact m_g, |A_w|, |delta|, Sylow test")
    rows = [("Q8", 2), ("Q16", 2), ("2T=SL2(F3)", 2), ("Dic3", 2), ("C4xC2", 2),
            ("M27xC2", 3), ("M27xC2xC2", 3), ("Q8xC9", 6), ("Q8xM27", 6)]
    mods = {G.name: G for G in models()}
    expect = {"Q8": 4, "Q16": 4, "2T=SL2(F3)": 1, "Dic3": 1, "C4xC2": 1, "M27xC2": 3, "M27xC2xC2": 3, "Q8xC9": 4, "Q8xM27": 12}
    for name, b in rows:
        G = mods[name]; n = len(G.els)
        mfun = {x: m_regular_cm(G, x) for x in G.els}
        assert all(mfun[x] == G.ord[x] for x in G.els), name   # m_g = o(g)
        # choose d = n/b
        d = n // b
        nA, nD = split_ambiguity(G, n, b, d, mfun)
        ob = nA // nD
        # Sylow test: Ob_p = 0 whenever Sylow p is cyclic
        primes = [p for p in (2, 3) if n % p == 0]
        cyc_ = {p: G.sylow_cyclic(p) for p in primes}
        ob2 = 1
        while ob % (2 * ob2) == 0: ob2 *= 2
        ob3 = ob // ob2
        if cyc_.get(2, True): assert ob2 == 1, name
        if cyc_.get(3, True): assert ob3 == 1, name
        assert ob == expect[name], (name, ob)
        print("    %-11s n=%3d b=%d d=%3d  m_g=o(g)  |A_w|=%2d |delta|=%2d  |A_w/delta|=%2d   Sylow cyclic: %s"
              % (name, n, b, d, nA, nD, ob, ",".join("%d:%s" % (p, "yes" if cyc_[p] else "no") for p in primes)))
    return True

def section4():
    print("[4] linked coordinates: two regular Q8 coordinates, C = (mu8 x mu8)/K")
    G = Q8(); mfun = {x: G.ord[x] for x in G.els}   # = m_g by [3]
    def run(Kgen, label):
        # C = (Z/8)^2 / <Kgen>; elements normalized
        Kset = {((k * Kgen[0]) % 8, (k * Kgen[1]) % 8) for k in range(8)}
        def norm(u): return min(((u[0] + a) % 8, (u[1] + b) % 8) for a, b in Kset)
        Cel = sorted({norm((a, b)) for a in range(8) for b in range(8)})
        add = lambda u, v: norm((u[0] + v[0], u[1] + v[1]))
        # Hom(Q8, C) by BFS
        homs = []
        for vals in itertools.product(Cel, repeat=2):
            val = {G.e: norm((0, 0))}; fr = [G.e]; ok = True
            while fr and ok:
                nf = []
                for x in fr:
                    for g, v in zip(G.gens, vals):
                        y = G.mul(g, x); vv = add(val[x], v)
                        if y in val:
                            if val[y] != vv: ok = False; break
                        else: val[y] = vv; nf.append(y)
                    if not ok: break
                fr = nf
            if ok: homs.append(val)
        Zg = lambda x: {norm((a, b)) for a in range(0, 8, 8 // mfun[x]) for b in range(0, 8, 8 // mfun[x])}
        A = [h for h in homs if all(h[x] in Zg(x) for x in G.els)]
        chs = G.chars(8)
        E = {tuple(norm((int(c1[x] * 8) % 8, int(c2[x] * 8) % 8)) for x in G.els) for c1 in chs for c2 in chs}
        Ak = {tuple(h[x] for x in G.els) for h in A}
        assert E <= Ak
        print("    %-44s |A_w|=%d |delta|=%d  Ob order %d" % (label, len(Ak), len(E), len(Ak) // len(E)))
        return len(Ak) // len(E)
    assert run((0, 0), "C = mu8 x mu8 (K = 1, unlinked)") == 1
    assert run((4, 4), "C = (mu8 x mu8)/<(-1,-1)> (linked)") == 4
    assert run((4, 0), "C = mu8/mu2 x mu8 (main's SL8/mu4 on factor 1)") == 4
    return True

def section5():
    print("[5] strong test: diagonal intertwiners on cyclic decomposition groups of the regular Q8 representation")
    G = Q8(); els = G.els
    # regular representation matrices over Z[i] are permutation matrices; eta: <g> -> mu4 with eta^2 = alpha
    chs2 = [ch for ch in G.chars(2)]
    ok = True
    for g in els:
        if G.ord[g] != 4: continue
        D = [G.e]; y = g
        while y != G.e: D.append(y); y = G.mul(g, y)
        for alpha in chs2:
            # eta(g^k) = exponent k*t/4 with 2t/4 == alpha(g)
            t = [t for t in range(4) if Fr(2 * t, 4) % 1 == alpha[g]][0]
            eta = {D[k]: Fr(k * t, 4) % 1 for k in range(4)}
            # orbits of D on Q8 by left multiplication; Y scales the line x = d.x0 by eta(d)
            Y = {}
            for x in els:
                if x in Y: continue
                for k, dd in enumerate(D): Y[G.mul(dd, x)] = eta[dd]
            # check: Y r(h) Y^-1 = eta(h) r(h) for h in D, where r(h) e_x = e_{hx}
            for h in D:
                for x in els:
                    lhs = (Y[G.mul(h, x)] - Y[x]) % 1
                    ok &= (lhs == eta[h])
    # noncyclic D = Q8: eta^2 = alpha has no solution for alpha != 1
    chs4 = G.chars(4)
    nosol = all(not any(all((2 * e[x]) % 1 == a[x] for x in els) for e in chs4)
                for a in chs2 if any(a[x] for x in els))
    print("    cyclic D: intertwiner identity holds for all 6 order-4 elements and all 4 alpha:", ok)
    print("    D = Q8: no eta with eta^2 = alpha for the 3 nontrivial alpha:", nosol)
    assert ok and nosol
    return True

def section6():
    print("[6] identity component for the CM-induced models: translates of a generic CM weight span the c-anti-invariants")
    P = 2 ** 31 - 1
    def rank_mod(M):
        M = [r[:] for r in M]; rk = 0; cols = len(M[0])
        for c in range(cols):
            piv = next((i for i in range(rk, len(M)) if M[i][c] % P), None)
            if piv is None: continue
            M[rk], M[piv] = M[piv], M[rk]
            iv = pow(M[rk][c], P - 2, P); M[rk] = [(x * iv) % P for x in M[rk]]
            for i in range(len(M)):
                if i != rk and M[i][c] % P:
                    f = M[i][c]; M[i] = [(x - f * y) % P for x, y in zip(M[i], M[rk])]
            rk += 1
        return rk
    mods = {G.name: G for G in models()}
    rnd = random.Random(2026)
    for name in ("Q8", "M27xC2", "M27xC2xC2", "Q8xC9", "Q8xM27"):
        G = mods[name]; n = len(G.els); idx = G.idx
        w = [0] * n; done = set()
        for x in G.els:
            if x in done: continue
            cx = G.mul(G.c, x); v = rnd.randint(1, 10 ** 9)
            w[idx[x]] = v; w[idx[cx]] = -v; done |= {x, cx}
        inv = {x: next(y for y in G.els if G.mul(x, y) == G.e) for x in G.els}
        rows = [[w[idx[G.mul(inv[g], x)]] for x in G.els] for g in G.els]
        rk = rank_mod(rows)
        assert rk == n // 2, (name, rk)
        print("    %-7s n=%3d: rank of the translates = %d = n/2, so G0 = {t : t_cx t_x = 1} and m_g = o(g) applies" % (name, n, rk))
    return True

def section7():
    print("[7] determinant obstruction at complex conjugation (regular representation into SL_n/mu_b)")
    # r(c) is a regular-representation monomial matrix with r(c)^2 = 1, hence det r(c) = sign of the permutation of c.
    # A lift z r(c) in SL_n with (z r(c))^2 = z^2 in mu_b needs z^n * sign = 1 and z^(2b) = 1.
    mods = {G.name: G for G in models()}
    rows = [("M27xC2", 3, False), ("M27xC2xC2", 3, True), ("Q8", 2, True), ("Q8xM27", 6, True), ("Q8xC9", 6, True)]
    for name, b, expect in rows:
        G = mods[name]; n = len(G.els)
        # sign of left multiplication by c
        seen = set(); sgn = 1
        for x in G.els:
            if x in seen: continue
            l = 0; y = x
            while y not in seen: seen.add(y); y = G.mul(G.c, y); l += 1
            if l % 2 == 0: sgn = -sgn
        # also every element: regular permutation signs (needed to make det r trivial after powering psi)
        allplus = True
        for g in G.els:
            seen = set(); s_ = 1
            for x in G.els:
                if x in seen: continue
                l = 0; y = x
                while y not in seen: seen.add(y); y = G.mul(g, y); l += 1
                if l % 2 == 0: s_ = -s_
            allplus &= (s_ == 1)
        # solvability: z in mu_{2b}: z^n = sgn
        N = 2 * b
        solv = any(((Fr(k, N) * n) % 1) == (Fr(0) if sgn == 1 else Fr(1, 2)) for k in range(N))
        assert solv == expect and (allplus == expect), (name, sgn, solv, allplus)
        print("    %-10s n=%3d b=%d: sign(c)=%+d, all regular signs +1: %-5s  lift of r(c) into SL_n/mu_b exists: %s"
              % (name, n, b, sgn, allplus, solv))
    return True

if __name__ == "__main__":
    import sys
    which = sys.argv[1:] or ["1", "2", "3", "4", "5", "6", "7"]
    table = {"1": section1, "2": section2, "3": section3, "4": section4, "5": section5, "6": section6,
             "7": section7}
    ok = all(table[k]() for k in which)
    print("all checks passed" if ok else "FAILED")
