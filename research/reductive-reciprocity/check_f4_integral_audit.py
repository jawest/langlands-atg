"""Independent replay for f4-integral-audit.md. Python 3.8+, no packages.

Run from this directory. Reuses only the root enumeration of
check_f4_principal_level.py (as check_f4_integral_bridge.py does).
Sections:
  A  Shan weight conversion, 1+9+16 shape, real labels, wall, multiplicity signs
  B  Coxeter link valuations at several depths, transverse data, sharp local
     WD shapes on the 26, complex conjugation trace
  C  the chamber countermodel of f4-integral-bridge.md section 5: module
     relations, self-adjoint perfect pairing, and the projectivity test for
     every admissible colouring
  D  finite Hecke algebra facts used by the projectivity argument
"""
from pathlib import Path
from fractions import Fraction as Fr
import random
src = Path(__file__).with_name('check_f4_principal_level.py').read_text()
exec(src.split('def det(A):')[0])

# ---------------------------------------------------------------- A
# Euclidean F4 for the dual group D, simple roots in the order of the note.
E = lambda *v: tuple(Fr(x) for x in v)
half = Fr(1, 2)
simD = [E(0, 1, -1, 0), E(0, 0, 1, -1), E(0, 0, 0, 1), (half, -half, -half, -half)]
eucl = lambda x: tuple(sum(c * s[i] for c, s in zip(x, simD)) for i in range(4))
R = [eucl(x) for x in roots]
ip = lambda u, v: sum(a * b for a, b in zip(u, v))
co = lambda g: tuple(2 * c / ip(g, g) for c in g)          # coroot of D = root of G
assert len(R) == 48 and sorted({ip(g, g) for g in R}) == [1, 2]
# Shan: lambda=(1,1,0,4) on Bourbaki fundamental weights of G; rho adds 1 each.
# G Bourbaki alpha_1..alpha_4 = D simple roots in reverse order (long/short swap).
lam_plus_rho = (2, 2, 1, 5)
Lam = E(17, 8, 3, 2)
assert tuple(ip(Lam, g) for g in simD) == tuple(reversed(lam_plus_rho))
assert 2 * 1 + 3 * 1 + 2 * 0 + 4 + 8 == max(ip(Lam, g) for g in R if ip(g, g) == 1)  # Shan Rem. 3.6.2
w26 = sorted([ip(Lam, g) for g in R if ip(g, g) == 1] + [0, 0])
std = [Fr(15), Fr(10), Fr(5), Fr(4)]
nine = sorted([0] + std + [-x for x in std])
spin16 = sorted(sum(e * x for e, x in zip(eps, std)) / 2
                for eps in product((1, -1), repeat=4))
assert w26 == sorted([0] + nine + spin16), 'V=1+9+16 with Delta_{30,20,10,8}'
# Orientation: r4 sends the standard spin centre 2e1 to s2=(1,1,1,1).
refl = lambda v, g: tuple(a - 2 * ip(v, g) / ip(g, g) * b for a, b in zip(v, g))
assert refl(Lam, simD[3]) == E(15, 10, 5, 4) and refl(E(2, 0, 0, 0), simD[3]) == E(1, 1, 1, 1)
s = [E(2, 0, 0, 0), E(1, 1, 1, 1), E(1, 1, 1, -1)]
x0 = E(Fr(11, 2), Fr(5, 2), Fr(3, 2), half)
assert x0 == tuple(sum(g[i] for g in R if ip(g, Lam) > 0) / 2 for i in range(4))  # rho
sgn = lambda x: [(-1) ** int(ip(x, t)) for t in s]
xs = E(0, 0, 0, 1)
assert sgn(x0) == [-1, 1, -1] and sgn(xs) == [1, -1, -1]
compact = lambda h: [g for g in R if ip(co(g), h) % 2 == 0]
assert len(compact(add(x0, x0))) == 48                       # compact form
hs = add(xs, x0)
assert len(compact(hs)) == 20                                # split: dim K = 24
# Dalal: S_xi uses the Harish-Chandra parameter Lam; only the D-root e3-e4 has value 1.
wall = [g for g in R if ip(Lam, g) == 1 and g in simD]
assert wall == [E(0, 0, 1, -1)] and wall[0] in compact(hs)
# Arthur-sign consistency with Shan: middle orientation <-> s2; compact +, split -.
coef = [a - b for a, b in zip(sgn(x0), sgn(xs))]
assert coef == [-2, 2, 0] and Fr(1, 2) * (coef[0] * 0 + coef[1] * 8) / 8 == 1
print('A: Shan conversion, 1+9+16, labels, wall, coefficient (-2,2,0) -> 1: OK')

# ---------------------------------------------------------------- B
ell = 97
a = next(z for z in range(2, ell) if pow(z, 12, ell) == 1 and all(pow(z, j, ell) != 1 for j in (4, 6)))
ht = [sum(x) for x in ext]
assert ht == [-11, 1, 1, 1, 1]
def val(n, m):
    v = 0
    while n % ell == 0 and v < m:
        n //= ell; v += 1
    return v
for d in (1, 2, 3):
    N = d + 3; m = ell ** N
    teich = pow(a, ell ** N, m)
    q = teich * (1 + ell ** d) % m
    u = teich * (1 + 2 * ell ** d) % m
    assert [val((pow(u, h, m) if h > 0 else pow(pow(u, -1, m), -h, m)) - q, N) for h in ht] == [d] * 5
    # Coxeter: the full defect of Phi_12(q) is d, so the finite block is the d-version.
    assert val((q ** 4 - q ** 2 + 1) % m, N) == d
print('B: all five Coxeter links have valuation exactly d for d=1,2,3; v(Phi12(q))=d')
# Sharp WD shape of N=dV(X_gamma) on the 26: short versus long root.
def jordan(g):
    gv = co(g); c = {}
    for mu in [h for h in R if ip(h, h) == 1] + [E(0, 0, 0, 0)] * 2:
        k = int(ip(mu, gv)); c[k] = c.get(k, 0) + 1
    top = max(c); blocks = []
    while c:
        k = max(c)
        size = k + 1 if k >= 0 else 0
        for j in range(k, -k - 1, -2):
            c[j] -= 1
            if not c[j]: del c[j]
        blocks.append(size)
    return sorted(blocks, reverse=True)
short_g = simD[3]; long_g = E(-1, -1, 0, 0)                     # alpha_4 and -theta
assert jordan(short_g) == [3] + [2] * 8 + [1] * 7
assert jordan(long_g) == [2] * 6 + [1] * 14
in_spin9 = lambda g: g[0] == int(g[0]) and all(c == int(c) for c in g)  # standard frame
assert not in_spin9(short_g) and in_spin9(long_g)
print('B: N on 26 has Jordan type 3+2^8+1^7 (short, transverse) and 2^6+1^14 (long, -theta in Spin9)')
# Complex conjugation: 5+,4- on the nine gives trace 2 on 26 (split Cartan involution).
ang = [1, 1, 0, 0]  # two rotation planes by pi
tr9 = 1 + sum(2 * (-1 if t else 1) for t in ang)
tr16 = prod((1j ** t + (-1j) ** t) for t in ang)
assert tr9 == 1 and abs(tr16) < 1e-12 and 1 + tr9 + tr16.real == 2
print('B: complex conjugation trace on 26 is 2 (C3+A1 involution)')

# ---------------------------------------------------------------- C
p = ell; marks = [2, 3, 4, 2]
def model(simple_slopes):
    k = len(simple_slopes[0])
    s0 = tuple(-sum(mk * sl[c] for mk, sl in zip(marks, simple_slopes)) for c in range(k))
    sl = [s0] + list(simple_slopes)
    colors = []
    for v in sl:
        nz = [c for c in range(k) if v[c] % p]
        assert len(nz) == 1 and all(v[c] == 0 for c in range(k) if c not in nz)
        colors.append(nz[0])
    res = [(1 - 2 * sum(x)) * pow(sl[i][colors[i]], -1, p) % p for i, x in enumerate(ext)]
    for c in range(k):
        r = [res[i] for i in range(5) if colors[i] == c]
        assert len(set(r)) == len(r) and 0 not in r
    n = [colors.count(c) for c in range(k)]
    top = tuple(x + 1 for x in n); z0 = (0,) * k
    box = lambda t: list(product(*(range(i + 1) for i in t)))
    binom = lambda m, j: prod(m - i for i in range(j)) * pow(prod(range(1, j + 1)), -1, p) % p
    def ser(x):
        h = [sum(xi * v[c] for xi, v in zip(x, sl[1:])) for c in range(k)]
        return {j: pow(a, sum(x), p) * prod(binom(hh, jj) for hh, jj in zip(h, j)) % p for j in box(top)}
    def mul(f, g):
        r = {}
        for i, x in f.items():
            for j, y in g.items():
                t = add(i, j)
                if x and y and all(u <= v for u, v in zip(t, top)):
                    r[t] = (r.get(t, 0) + x * y) % p
        return r
    def inv(f):
        r = {}; c = pow(f[z0], -1, p)
        for j in box(top):
            r[j] = ((j == z0) - sum(f.get(t, 0) * r[add(j, t, -1)] for t in box(j) if any(t))) * c % p
        return r
    def dg(x):
        A = ser(x); Am = dict(A); Am[z0] = (Am[z0] - 1) % p
        r = mul({j: (a - 1) * y % p for j, y in A.items()}, inv(Am))
        return {j: r.get(j, 0) for j in box(top)}
    Dg = [dg(x) for x in roots]
    pat = {w: frozenset(i for i, x in enumerate(ext) if sign(w, x)) for w in W}
    lim = lambda S: tuple(sum(colors[i] == c for i in S) for c in range(k))
    edges = {}
    for w in W:
        for i, g in enumerate(gen[1:]):
            v = tuple(g[j] for j in w); d = Dg[w.index(i)]
            b = {j: (a * (j == z0) - y) % p for j, y in d.items()}
            sh = tuple(l - r for l, r in zip(lim(pat[v] - pat[w]), lim(pat[w] - pat[v])))
            edges[w, i] = (v, d, b, sh)
    keys = [(w, j) for w in W for j in box(lim(pat[w]))]
    def T(i, f):
        out = {}
        for w in W:
            v, d, b, sh = edges[w, i]
            for j in box(lim(pat[w])):
                t = sum(d[e] * f.get((w, add(j, e, -1)), 0) for e in box(j))
                js = add(j, sh)
                if min(js) >= 0:
                    t += sum(b[e] * f.get((v, add(js, e, -1)), 0) for e in box(js))
                if t % p: out[w, j] = t % p
        return out
    def eigdim(scalar):
        index = {kk: n for n, kk in enumerate(keys)}; piv = {}
        def red(u):
            while u:
                i = max(u)
                if i not in piv:
                    c = pow(u[i], -1, p); piv[i] = {j: z * c % p for j, z in u.items()}; return
                c = u[i]
                for j, z in piv[i].items():
                    y = (u.get(j, 0) - c * z) % p
                    if y: u[j] = y
                    else: u.pop(j, None)
        for w in W:
            for i in range(4):
                v, d, b, sh = edges[w, i]
                for j in box(lim(pat[w])):
                    u = {index[w, j]: scalar % p}
                    for e in box(j):
                        cidx = index[w, add(j, e, -1)]; u[cidx] = (u.get(cidx, 0) - d[e]) % p
                    js = add(j, sh)
                    if min(js) >= 0:
                        for e in box(js):
                            cidx = index[v, add(js, e, -1)]; u[cidx] = (u.get(cidx, 0) - b[e]) % p
                    red({x: y for x, y in u.items() if y})
        return len(keys) - len(piv)
    pos = [x for x in roots if sum(x) > 0]
    def cS(w):
        r = {z0: 1}
        for al in pos:
            A = ser(roots[w.index(roots.index(al))])
            den = {j: -y % p for j, y in A.items()}; den[z0] = (den[z0] + 1) % p
            num = {j: -a * y % p for j, y in A.items()}; num[z0] = (num[z0] + 1) % p
            if num[z0] == 0:
                c = next(cc for cc in range(k) if num.get(tuple(int(t == cc) for t in range(k)), 0))
                e = tuple(int(t == c) for t in range(k))
                num = {add(j, e, -1): y for j, y in num.items() if j[c] > 0}
            r = mul(mul(r, num), inv(den))
        return r
    def pairing():
        C = {w: cS(w) for w in W}
        assert all(C[w][z0] for w in W), 'unit factor: reduced pairing perfect'
        def pr(f, g):
            t = 0
            for w in W:
                L = lim(pat[w])
                fw = {j: f.get((w, j), 0) for j in box(L)}; gw = {j: g.get((w, j), 0) for j in box(L)}
                t += mul(mul(C[w], fw), gw).get(L, 0)
            return t % p
        return pr
    points = prod(x + 1 for x in n)
    return dict(T=T, keys=keys, eigdim=eigdim, pairing=pairing, points=points, colors=colors)

def lin(*terms):
    r = {}
    for c, f in terms:
        for kk, y in f.items(): r[kk] = (r.get(kk, 0) + c * y) % p
    return {x: y for x, y in r.items() if y}

astra = model([(1, 0), (0, 2), (0, 1), (0, -5)])
assert len(astra['keys']) == 5664
random.seed(7)
f = {kk: random.randrange(p) for kk in astra['keys']}
g = {kk: random.randrange(p) for kk in astra['keys']}
T = astra['T']
for i in range(4):
    Tf = T(i, f); assert lin((1, T(i, Tf)), (-(a - 1), Tf), (-a, f)) == {}
braid = {(0, 1): 3, (1, 2): 4, (2, 3): 3}
for i in range(4):
    for j in range(i + 1, 4):
        L = Rr = f
        for t in range(braid.get((i, j), 2)):
            L = T([i, j][t % 2], L); Rr = T([j, i][t % 2], Rr)
        assert lin((1, L), (-1, Rr)) == {}
pr = astra['pairing']()
assert pr(f, g) and all(pr(T(i, f), g) == pr(f, T(i, g)) for i in range(4))
print('C: countermodel satisfies quadratic+braid relations, T_i self-adjoint, reduced pairing perfect (mod 97)')
assert (astra['eigdim'](a), astra['eigdim'](-1)) == (1, 14) and astra['points'] == 12
# Every admissible colouring: a colour without alpha_0 needs >=2 simple links with sum m_i s_i = 0.
variants = {
    'one colour': [(1,), (2,), (3,), (4,)],
    '{0,1}|{2,3,4}': [(-2, 0), (0, -6), (0, 5), (0, -1)],
    '{0,2}|{1,3,4}': [(0, -5), (-6, 0), (0, -1), (0, 7)],
    '{0,3}|{1,2,4}': [(0, -6), (0, 2), (6, 0), (0, 3)],
    '{0,4}|{1,2,3}': [(0, -3), (0, -2), (0, 3), (3, 0)],
    '{0,1,2}|{3,4}': [(-3, 0), (5, 0), (0, -6), (0, 12)],
    '{0,1,3}|{2,4}': [(5, 0), (0, 6), (-1, 0), (0, -9)],
    '{0,1,4}|{2,3}': [(2, 0), (0, -4), (0, 3), (-3, 0)],
    '{0,2,3}|{1,4}': [(0, -5), (2, 0), (6, 0), (0, 5)],
    '{0,2,4}|{1,3}': [(0, 6), (-2, 0), (0, -3), (-3, 0)],
    '{0,3,4}|{1,2}': [(0, -3), (0, 2), (-5, 0), (-2, 0)],
}
for name, sl in variants.items():
    M = model(sl)
    got = (M['eigdim'](a), M['eigdim'](-1)); want = (1, M['points'])
    assert got != want
    print(f'C: {name:15s} generic (sph,sgn)={want}  reduced={got}  -> fails projective sign/spherical base change')

# ---------------------------------------------------------------- D
# Regular finite Hecke algebra mod 97 at q=a: sign and index eigenspaces are lines.
Wl = list(W); idx = {w: n for n, w in enumerate(Wl)}
def left(i, vec):
    out = {}
    g = gen[1:][i]
    for w, c in vec.items():
        sw = tuple(g[j] for j in w)
        if W[sw] > W[w]: out[sw] = (out.get(sw, 0) + c) % p
        else:
            out[w] = (out.get(w, 0) + (a - 1) * c) % p
            out[sw] = (out.get(sw, 0) + a * c) % p
    return out
def regdim(scalar):
    piv = {}
    rows = []
    for i in range(4):
        cols = {}
        for w in Wl:
            for x, c in left(i, {w: 1}).items():
                cols.setdefault(idx[x], {})[idx[w]] = c
        for r in range(len(Wl)):
            u = dict(cols.get(r, {})); u[r] = (u.get(r, 0) - scalar) % p
            rows.append({x: y for x, y in u.items() if y})
    for u in rows:
        while u:
            i = max(u)
            if i not in piv:
                c = pow(u[i], -1, p); piv[i] = {j: z * c % p for j, z in u.items()}; break
            c = u[i]
            for j, z in piv[i].items():
                y = (u.get(j, 0) - c * z) % p
                if y: u[j] = y
                else: u.pop(j, None)
    return len(Wl) - len(piv)
assert regdim(-1) == 1 and regdim(a) == 1
assert sum(pow(a, l, p) for l in W.values()) % p == 0          # sign lattice not projective
for i in range(1, 5):
    assert sum(pow(a, l, p) for l in sub(0, i).values()) % p    # proper parabolics banal
    assert sum(pow(a, l, p) for l in vertex[i].values()) % p    # non-hyperspecial vertices banal
print('D: regular H_fin has 1-dim sign and index eigenspaces mod 97; P_W(q)=0; other vertices banal')
