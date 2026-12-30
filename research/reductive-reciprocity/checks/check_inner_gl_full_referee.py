#!/usr/bin/env python3
"""Independent referee checks for INNER-GL-FULL-CLOSURE (inner GL_m(D)).

Pure Python, exact arithmetic with Fractions.  Nothing here is a proof of
representation theory; each block tests a finite combinatorial consequence
that the referee report uses, by a route independent of the draft's own
script (checks/check_inner_gl_support.js).

  1. Minimal-string division (Theorem A): greedy division vs brute force.
  2. Unitary decode-or-reject (Section 6): greedy outermost-point decoding
     vs brute-force enumeration of centred decompositions, including
     uniqueness and the K | L and integral-endpoint tests.
  3. Formula (6) of inner-gl-speh.md re-derived from Badulescu
     Prop. 3.6(b) by an independent Moeglin--Waldspurger involution on each
     inner line; rank check exposing the swap in Badulescu (3.10) when s>2.
  4. Weil-part identity (7) and Jordan discrepancy (7a) on the outputs.
  5. Regrouping: the standard decoration (sum over minimal cusps) equals
     the discrete / unitary-spectral local parameter (length hK).
  6. Real quaternionic places: infinitesimal characters and the trace-zero
     complex-conjugation comparison for even strings.
  7. C-group map [g,mu] -> (mu^{n-1} g, mu^2): kernel and image.
"""
from fractions import Fraction as Fr
from collections import Counter
from itertools import product
import random

random.seed(20261230)
half = Fr(1, 2)


def X(k):
    """Centred string X_k = {-(k-1)/2, ..., (k-1)/2}."""
    return [Fr(-(k - 1), 2) + i for i in range(k)]


# ---------------------------------------------------------------- 1. division
def divide(m, K):
    """Greedy division of a coefficient list m (exponents 0..len-1) by
    1+T+...+T^{K-1}; returns quotient list or None."""
    v = list(m)
    q = [0] * max(0, len(m) - K + 1)
    for j in range(len(v)):
        if v[j] < 0:
            return None
        if v[j] == 0:
            continue
        if j + K > len(v):
            return None
        a = v[j]
        q[j] = a
        for t in range(K):
            v[j + t] -= a
            if v[j + t] < 0:
                return None
    return q


def encode(q, K):
    m = [0] * (len(q) + K - 1)
    for j, a in enumerate(q):
        for t in range(K):
            m[j + t] += a
    return m


def brute_quotients(m, K, cap):
    L = len(m) - K + 1
    if L <= 0:
        return [] if any(m) else [[]]
    sols = []
    for q in product(range(cap + 1), repeat=L):
        if encode(list(q), K) == list(m):
            sols.append(list(q))
    return sols


n1 = 0
for K in range(1, 5):
    for length in range(1, 7):
        for m in product(range(3), repeat=length):
            sols = brute_quotients(m, K, 2 * 3)
            g = divide(m, K)
            assert len(sols) <= 1, (m, K, sols)
            if sols:
                assert g == sols[0], (m, K, g, sols)
            else:
                assert g is None, (m, K, g)
            n1 += 1
print(f"[1] minimal-string division agrees with brute force on {n1} inputs")


# ------------------------------------------------------ 2. unitary decoding
def decode_unitary(M, c, K):
    """M: Counter {integer exponent j: multiplicity}; c: centre (Fraction).
    Greedy outermost-point decoding into centred intervals of lengths L with
    K | L and integral endpoints.  Returns Counter {L: mult} or None."""
    M = Counter({j: a for j, a in M.items() if a})
    out = Counter()
    while M:
        j = max(M, key=lambda x: (abs(x - c), x))
        dist = abs(j - c)
        L = 2 * dist + 1
        if L.denominator != 1:
            return None
        L = int(L)
        if L % K:
            return None
        lo, hi = c - Fr(L - 1, 2), c + Fr(L - 1, 2)
        if lo.denominator != 1 or hi.denominator != 1:
            return None
        a = M[j]
        for e in range(int(lo), int(hi) + 1):
            M[e] -= a
            if M[e] < 0:
                return None
            if M[e] == 0:
                del M[e]
        out[L] += a
    return out


def interval(c, L):
    return [c - Fr(L - 1, 2) + i for i in range(L)]


def brute_unitary(M, c, K, maxL):
    """All decompositions of M into centred intervals (centre c) of lengths
    divisible by K, integral points, lengths <= maxL."""
    lengths = [L for L in range(K, maxL + 1, K)
               if all(x.denominator == 1 for x in interval(c, L))]
    target = Counter({j: a for j, a in M.items() if a})
    total = sum(target.values())
    sols = []

    def rec(i, cur, used):
        if used == total:
            if cur == target:
                sols.append(Counter({L: n for L, n in zip(lengths, cnt) if n}))
            return
        if i == len(lengths):
            return
        L = lengths[i]
        n = 0
        while used + n * L <= total:
            cnt[i] = n
            new = cur.copy()
            for x in interval(c, L):
                new[int(x)] += n
            if all(new[k] <= target.get(k, 0) for k in new):
                rec(i + 1, new, used + n * L)
            n += 1
        cnt[i] = 0

    cnt = [0] * len(lengths)
    rec(0, Counter(), 0)
    return sols


n2 = 0
centres = [Fr(0), half, Fr(1), Fr(-3, 2), Fr(1, 3)]
for K in (1, 2, 3):
    for c in centres:
        for lo in range(-3, 1):
            for vals in product(range(3), repeat=5):
                M = Counter({lo + i: v for i, v in enumerate(vals) if v})
                if not M:
                    continue
                sols = brute_unitary(M, c, K, 13)
                g = decode_unitary(M, c, K)
                assert len(sols) <= 1, (M, c, K, sols)
                if sols:
                    assert g == sols[0], (M, c, K, g, sols)
                else:
                    assert g is None, (M, c, K, g)
                n2 += 1
# Consistency with Theorem A: every decoded datum is support-admissible.
for _ in range(2000):
    K = random.choice([1, 2, 3, 4])
    c = random.choice([Fr(0), half, Fr(5, 2)])
    blocks = Counter()
    for _ in range(random.randint(1, 4)):
        L = K * random.randint(1, 3)
        if all(x.denominator == 1 for x in interval(c, L)):
            blocks[L] += random.randint(1, 2)
    if not blocks:
        continue
    M = Counter()
    for L, a in blocks.items():
        for x in interval(c, L):
            M[int(x)] += a
    assert decode_unitary(M, c, K) == blocks
    lo = min(M)
    arr = [M.get(lo + i, 0) for i in range(max(M) - lo + 1)]
    q = divide(arr, K)
    assert q is not None
    # each length hK contributes h starts spaced by K
    starts = Counter()
    for L, a in blocks.items():
        for y in range(L // K):
            starts[int(c - Fr(L - 1, 2)) + K * y - lo] += a
    assert q == [starts.get(i, 0) for i in range(len(q))]
    n2 += 1
print(f"[2] unitary decode-or-reject agrees with brute force/Theorem A on {n2} inputs")


# ------------------------------------------- 3. MW involution and formula (6)
def mw_dual(ms):
    """Moeglin--Waldspurger algorithm for the Zelevinsky/Aubert involution on
    a multisegment on ONE line; segments are (begin, end) with integer
    (or common-coset) endpoints, step 1.  Returns the dual multisegment."""
    ms = [list(s) for s in ms]
    out = []
    while ms:
        e = max(s[1] for s in ms)
        chain = []
        cur_end = e
        prev_begin = None
        while True:
            cands = [i for i, s in enumerate(ms)
                     if s[1] == cur_end and i not in chain and
                     (prev_begin is None or s[0] < prev_begin)]
            if not cands:
                break
            # shortest segment = largest beginning
            i = max(cands, key=lambda i: ms[i][0])
            chain.append(i)
            prev_begin = ms[i][0]
            cur_end -= 1
        r = len(chain)
        out.append((e - r + 1, e))
        for i in chain:
            ms[i][1] -= 1
        ms = [s for s in ms if s[0] <= s[1]]
    return sorted(out)


def speh_ms(b, k):
    """k segments of length b with centres X_k (Speh u(St_b, k))."""
    return sorted((x - Fr(b - 1, 2), x + Fr(b - 1, 2)) for x in X(k))


# sanity: MW is an involution and transposes Speh rectangles (Prop. 2.9)
for b in range(1, 6):
    for k in range(1, 6):
        d = mw_dual(speh_ms(b, k))
        assert d == speh_ms(k, b), (b, k, d)
        assert mw_dual(d) == speh_ms(b, k)
for _ in range(300):
    ms = []
    for _ in range(random.randint(1, 5)):
        a = random.randint(-3, 3)
        ms.append((Fr(a), Fr(a + random.randint(0, 3))))
    assert mw_dual(mw_dual(ms)) == sorted(ms), ms


def inner_param_via_mw(s, l, k):
    """Parameter (multiset of (centre, Jordan length)) of |LJ|(u(St_l(sigma0),k))
    computed as |i'(ubar(tau', l))| with tau' = C(St_k(sigma0)) = T^u(rho', k/s),
    Badulescu Prop. 3.6(b); rho' = C(St_s(sigma0)) has step s and parameter
    tau (x) S_s.  Returns Counter of (centre, length) in units where tau has
    centre 0."""
    assert k % s == 0
    kp = k // s
    # ubar(tau', l): segments of rho' (step s) of length kp centred at x in X_l
    lines = {}
    for x in X(l):
        res = (x % s)
        lines.setdefault(res, []).append(x)
    out = Counter()
    for res, xs in lines.items():
        # rescale exponent e -> (e - res)/s on this line
        ms = [((x - res) / s - Fr(kp - 1, 2), (x - res) / s + Fr(kp - 1, 2))
              for x in xs]
        for (a, b) in mw_dual(ms):
            c_len = int(b - a + 1)
            centre = res + s * (a + b) / 2
            out[(centre, s * c_len)] += 1
    return out


def formula6(s, b, k):
    """Draft / inner-gl-speh formula (6) (case s does not divide b, k = s h)."""
    h = k // s
    q, r = divmod(b, s)
    out = Counter()
    for y in X(h):
        for z in X(r):
            out[(s * y + z, s * (q + 1))] += 1
        if q > 0:
            for z in X(s - r):
                out[(s * y + z, s * q)] += 1
    return out


def formula39(s, l, k):
    """Badulescu (3.9): r factors nu^z u'(C(St_{(a+1)s}), k/s), z in X_r and
    s-r factors nu^z u'(C(St_{as}), k/s), z in X_{s-r}; u' has step s."""
    a, r = divmod(l, s)
    kp = k // s
    out = Counter()
    for z in X(r):
        for y in X(kp):
            out[(z + s * y, s * (a + 1))] += 1
    if a > 0:
        for z in X(s - r):
            for y in X(kp):
                out[(z + s * y, s * a)] += 1
    return out


def formula310_rank(s, l, k):
    """Inner rank (in units of rho') of Badulescu (3.10) as printed."""
    bb = k - s * (k // s) + l - s * (l // s)
    first = 0 if l // s == 0 else bb * (l // s) * ((k - 1) // s + 1)
    second = 0 if k // s == 0 else (s - bb) * ((l - 1) // s + 1) * (k // s)
    return first + second


def weil(param):
    w = Counter()
    for (c, L), n in param.items():
        for x in X(L):
            w[c + x] += n
    return w


def J(param):
    return sum(n * L * L for (c, L), n in param.items())


n3 = swaps = 0
for s in range(2, 7):
    for b in range(1, 3 * s + 2):
        if b % s == 0:
            continue
        for h in range(1, 4):
            k = s * h
            mw = inner_param_via_mw(s, b, k)
            f6 = formula6(s, b, k)
            f39 = formula39(s, b, k)
            assert mw == f6 == f39, (s, b, k, mw, f6, f39)
            # relevance: every Jordan length divisible by s
            assert all(L % s == 0 for (c, L) in f6)
            # (7): same Weil part as split sum_{x in X_k} tau nu^x (x) S_b
            split = Counter({(x, b): 1 for x in X(k)})
            assert weil(f6) == weil(split)
            # (7a): J increase = k r (s - r) per unit of p
            r = b % s
            assert J(f6) - J(split) == k * r * (s - r)
            # rank of (3.10) as printed vs. target l*k/s
            target = b * k // s
            if formula310_rank(s, b, k) != target:
                swaps += 1
                assert s > 2 and 2 * r != s
            n3 += 1
print(f"[3,4] formula (6) = Badulescu (3.9) = MW dual of Prop. 3.6(b) "
      f"in {n3} cases; (3.10) as printed has wrong rank in {swaps} cases (all s>2)")


# ----------------------------------------------------- 5. regrouping
def inner_cusp_param(s, b, K, centre):
    """Local parameter of the minimal inner cusp factor for one split block
    tau (x) S_b, length K, real centre `centre` (draft (5)-(6))."""
    if b % s == 0:
        return Counter({(centre + x, b): 1 for x in X(K)})
    f = formula6(s, b, K)
    return Counter({(centre + c, L): n for (c, L), n in f.items()})


n5 = 0
for s in range(1, 6):
    for b in range(1, 2 * s + 2):
        K = 1 if b % s == 0 else s
        for Kmult in (1, 2):
            Kc = K * Kmult  # any compatible minimal length multiple works
            for h in range(1, 5):
                std = Counter()
                for y in X(h):
                    std += inner_cusp_param(s, b, Kc, Kc * y)
                disc = inner_cusp_param(s, b, Kc * h, Fr(0))
                assert std == disc, (s, b, Kc, h)
                n5 += 1
print(f"[5] standard decoration = discrete/spectral parameter in {n5} cases")


# ------------------------------------------- 6. real quaternionic places
def real_char_string_infchar(K, s0):
    """Split: character sgn^e |.|^{s0} along K-string -> exponents s0+X_K.
    Inner (K=2h): lambda o Nrd -> blocks lambda nu^{2y} (x) Ind(z/|z|),
    exponents 2y +- 1/2 shifted by s0."""
    split = sorted(s0 + x for x in X(K))
    inner = sorted(s0 + 2 * y + e for y in X(K // 2) for e in (half, -half))
    return split, inner


for K in (2, 4, 6, 8):
    for s0 in (Fr(1, 2), Fr(-3, 2), Fr(0), Fr(5, 2)):
        sp, inn = real_char_string_infchar(K, s0)
        assert sp == inn

# trace of phi(j)D: character sgn^eps |.|^t (t integral) contributes
# (-1)^(eps+t); a two-dimensional block contributes 0 and is an involution.
n6 = 0
for _ in range(3000):
    K = 2 * random.randint(1, 4)
    chars = [(random.randint(0, 1), random.randint(-4, 4))
             for _ in range(random.randint(0, 3))]
    two_dim = random.randint(0, 3)
    tr = 0
    for j0 in [random.randint(-3, 3) for _ in range(random.randint(1, 3))]:
        for i in range(K):            # one K-string of Tate twists
            for (eps, t) in chars:
                tr += (-1) ** (eps + t + j0 + i)
            tr += 0 * two_dim
    assert tr == 0
    n6 += 1


def phiD_2dim(p, q):
    """phi(j) D for Ind_{C^x}^{W_R}(z^p zbar^q), p != q integers:
    phi(j) = [[0, (-1)^{p+q}],[1, 0]] in the standard basis (j^2 = -1 acts by
    (-1)^{p+q}), D = i^{-(p+q)} scalar.  Return the square (should be 1)."""
    sign = (-1) ** (p + q)
    Dsq = (-1) ** (p + q)                # (i^{-(p+q)})^2
    return sign * Dsq


for p in range(-5, 6):
    for q in range(-5, 6):
        if p != q:
            assert phiD_2dim(p, q) == 1
print(f"[6] quaternionic infinitesimal characters and trace-zero signs: {n6} random strings")


# --------------------------------------------------------- 7. C-group map
def cmap(g, mu, n):
    return (mu ** (n - 1) * g, mu ** 2)


n7 = 0
for n in range(1, 9):
    e = (-1) ** (n - 1)
    # kernel on scalars g = x I: solve mu^2 = 1, mu^{n-1} x = 1
    ker = [(x, mu) for x in (1, -1) for mu in (1, -1)
           if cmap(x, mu, n) == (1, 1)]
    assert sorted(ker) == sorted([(1, 1), (e, -1)])
    for _ in range(50):
        hdiag = complex(random.uniform(-2, 2), random.uniform(-2, 2))
        s_ = complex(random.uniform(0.5, 2), random.uniform(-1, 1))
        mu = s_ ** 0.5
        g = mu ** (1 - n) * hdiag
        h2, s2 = cmap(g, mu, n)
        assert abs(h2 - hdiag) < 1e-9 and abs(s2 - s_) < 1e-9
        n7 += 1
print(f"[7] C-group isogeny kernel {{(1,1),((-1)^(n-1)I,-1)}} and surjectivity: {n7} checks")
print("all inner GL full-closure referee checks passed")
