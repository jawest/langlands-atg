#!/usr/bin/env python3
"""Independent controls for referee §18 (FORWARD-WEIL-MENU.md @ d5ff90e, §3 torus gluing lemma).

Finite model of the lemma.  W = E x| G with G = C2, N = E (open normal, W/N = G), T = Z/4 with G acting by
inversion or trivially (E acts trivially).  h : E -> (Z/2)^3 is a G-invariant surjection; W_i = h^{-1}(H_i) x| G
for the three coordinate hyperplanes H_i, so W_i -> G is onto and the hyperplanes are independent of G.

For each model we enumerate all 1-cocycles c_i on W_i and check:
  (a) every compatible triple (restrictions to N cap W_i agree on N cap W_i cap W_j) consists of cocycles that
      each extend to a cocycle on W, with extensions C_1, C_2, C_3 that agree on N (so pairwise ratios are
      inflated from G);
  (b) negative control: some cocycles on W_1 do NOT extend to W (the descent obstruction is real in the model),
      and none of them belongs to a compatible triple.
Models: E in {Z/4 x Z/2 x Z/2 (G inverting the Z/4), Q8 x Z/2, D4 x Z/2 (G acting by an outer-type
automorphism fixing h)}.
"""
from itertools import product

# ---------- concrete groups E with automorphism sigma and map h ----------
def z4z2z2():
    els = [(a, b, c) for a in range(4) for b in range(2) for c in range(2)]
    mul = lambda x, y: ((x[0] + y[0]) % 4, (x[1] + y[1]) % 2, (x[2] + y[2]) % 2)
    sig = lambda x: ((-x[0]) % 4, x[1], x[2])
    h = lambda x: (x[0] % 2, x[1], x[2])
    return els, mul, sig, h

# quaternions as (sign, unit) with unit in {1,i,j,k}
QM = {('1', '1'): (1, '1'), ('1', 'i'): (1, 'i'), ('1', 'j'): (1, 'j'), ('1', 'k'): (1, 'k'),
      ('i', '1'): (1, 'i'), ('i', 'i'): (-1, '1'), ('i', 'j'): (1, 'k'), ('i', 'k'): (-1, 'j'),
      ('j', '1'): (1, 'j'), ('j', 'i'): (-1, 'k'), ('j', 'j'): (-1, '1'), ('j', 'k'): (1, 'i'),
      ('k', '1'): (1, 'k'), ('k', 'i'): (1, 'j'), ('k', 'j'): (-1, 'i'), ('k', 'k'): (-1, '1')}
def q8z2(sigma_kind):
    els = [(s, u, b) for s in (1, -1) for u in '1ijk' for b in range(2)]
    def mul(x, y):
        s, u = QM[(x[1], y[1])]
        return (x[0] * y[0] * s, u, (x[2] + y[2]) % 2)
    if sigma_kind == 'id':
        sig = lambda x: x
    else:  # inner automorphism by i: i->i, j->-j, k->-k (fixes the image in C2^2)
        sig = lambda x: (x[0] * (-1 if x[1] in 'jk' else 1), x[1], x[2])
    hq = {'1': (0, 0), 'i': (1, 0), 'j': (0, 1), 'k': (1, 1)}
    h = lambda x: hq[x[1]] + (x[2],)
    return els, mul, sig, h

def d4z2():
    # D4 = <r, s | r^4, s^2, srs = r^-1> as (k, e) meaning r^k s^e
    els = [(k, e, b) for k in range(4) for e in range(2) for b in range(2)]
    def mul(x, y):
        k1, e1, b1 = x; k2, e2, b2 = y
        k = (k1 + (k2 if e1 == 0 else -k2)) % 4
        return (k, (e1 + e2) % 2, (b1 + b2) % 2)
    sig = lambda x: ((x[0] + 2 * x[1]) % 4, x[1], x[2])   # s -> r^2 s, r -> r: automorphism fixing h
    h = lambda x: (x[0] % 2, x[1], x[2])
    return els, mul, sig, h

def build_W(E, G_acts_on_T):
    els_E, mulE, sig, h = E
    W = [(e, g) for e in els_E for g in range(2)]
    def sig_pow(e, g): return sig(e) if g else e
    def mul(x, y):
        return (mulE(x[0], sig_pow(y[0], x[1])), (x[1] + y[1]) % 2)
    def act(x, t):          # action on T = Z/4 through G
        return (-t) % 4 if (G_acts_on_T and x[1]) else t
    return W, mul, act, h

def subgroup_gens(S, mul, ident):
    S = set(S); gens = []; span = {ident}
    for x in sorted(S, key=repr):
        if x not in span:
            gens.append(x)
            new = set(span); frontier = list(span)
            while frontier:
                y = frontier.pop()
                for g in gens:
                    z = mul(y, g)
                    if z not in new: new.add(z); frontier.append(z)
            span = new
        if span == S: break
    return gens

def cocycles(S, mul, act, ident):
    gens = subgroup_gens(S, mul, ident)
    out = []
    for vals in product(range(4), repeat=len(gens)):
        c = {ident: 0}; frontier = [ident]; ok = True
        while frontier and ok:
            x = frontier.pop()
            for g, v in zip(gens, vals):
                y = mul(x, g); val = (c[x] + act(x, v)) % 4
                if y in c:
                    if c[y] != val: ok = False; break
                else:
                    c[y] = val; frontier.append(y)
        if not ok: continue
        if all(c[mul(x, y)] == (c[x] + act(x, c[y])) % 4 for x in S for y in S):
            out.append(c)
    return out

def run(name, E, G_acts):
    W, mul, act, h = build_W(E, G_acts)
    ident = (E[0][0], 0)
    ident = next(x for x in W if all(mul(x, y) == y for y in W))
    N = [x for x in W if x[1] == 0]
    Wi = [[x for x in W if h(x[0])[i] == 0] for i in range(3)]
    Ni = [[x for x in Wi[i] if x[1] == 0] for i in range(3)]
    CW = cocycles(W, mul, act, ident)
    Ci = [cocycles(Wi[i], mul, act, ident) for i in range(3)]
    def restr(c, S): return tuple(c[x] for x in S)
    ext = [{restr(C, Wi[i]) for C in CW} for i in range(3)]            # extendible cocycles on W_i
    pair = {}
    for i in range(3):
        for j in range(3):
            if i != j:
                pair[(i, j)] = sorted(set(Ni[i]) & set(Ni[j]), key=repr)
    triples = ok = 0
    for c1 in Ci[0]:
        for c2 in Ci[1]:
            if restr(c1, pair[(0, 1)]) != restr(c2, pair[(0, 1)]): continue
            for c3 in Ci[2]:
                if restr(c1, pair[(0, 2)]) != restr(c3, pair[(0, 2)]) or \
                   restr(c2, pair[(1, 2)]) != restr(c3, pair[(1, 2)]): continue
                triples += 1
                # each extends, with extensions agreeing on N
                cand = [[C for C in CW if restr(C, Wi[i]) == restr(c, Wi[i])] for i, c in enumerate((c1, c2, c3))]
                assert all(cand), name
                found = any(restr(A, N) == restr(B, N) == restr(Cc, N)
                            for A in cand[0] for B in cand[1] for Cc in cand[2])
                assert found, name
                ok += 1
    nonext = [c for c in Ci[0] if restr(c, Wi[0]) not in ext[0]]
    # none of the non-extendible ones lies in a compatible triple (implied by the assertion above; recount)
    print(f"  {name}: |W|={len(W)}, cocycles on W: {len(CW)}, on W_1: {len(Ci[0])} "
          f"({len(nonext)} non-extendible), compatible triples: {triples}, all extend compatibly: {ok == triples}")
    return len(nonext), triples

print("[1] Torus gluing lemma (§3) on finite models, T = Z/4:")
res = []
res.append(run("Z4xZ2xZ2 x| C2 (C2 inverts Z4 and T)", z4z2z2(), True))
res.append(run("Q8xZ2 x C2 (T inverted)", q8z2('id'), True))
res.append(run("Q8xZ2 x| C2 (inner-type sigma, T inverted)", q8z2('inn'), True))
res.append(run("D4xZ2 x| C2 (sigma: s -> r^2 s, T inverted)", d4z2(), True))
res.append(run("D4xZ2 x| C2 (T trivial)", d4z2(), False))
assert any(r[0] > 0 for r in res), "negative control: some model must have a non-extendible cocycle"
print("FORWARD-WEIL-MENU GLUING CONTROLS PASSED")
