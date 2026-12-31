#!/usr/bin/env python3
"""Independent referee checks for FIXED-CENTRE-SIGN-SPECTRUM.md (at baf8963).

Pure Python 3, standard library only, exact integer / cyclotomic arithmetic.
None of this proves representation theory or class field theory.  Each block
tests a finite consequence that the referee report
(FIXED-CENTRE-SIGN-SPECTRUM-REFEREE.md) relies on.

  A. The p = 3889 witness: primality, complete splitting in
     K = Q(sqrt37, sqrt157, sqrt173, sqrt197, sqrt233), the five square roots,
     427^4 = -1, the Hensel lift z, z^{mn} = 1, xi_p(-1) = -1 and
     omega_p(z) = -1 for a faithful character mod p.  Also: for odd p,
     z^4 = -1 is solvable in Q_p iff p = 1 mod 8; list every prime up to
     3889 that is admissible for the sign test on this K (only 3889 is);
     -1 is an h-th power in Z_p^x iff v_2(h) < v_2(p-1), and otherwise a
     character of order 2^{v_2(p-1)} mod p is odd (report, section 6.3).
  B. The five-radicand field: cyclic decomposition groups (so
     U = Q = wedge^2 F_2^5) and the ten pair-prime certificates of index 2^10.
  C. The alternating map: all 374 subspaces R of F_2^5; dim W_R = C(dim R, 2);
     fixed-centre list (codim R <= s = 2) versus the varying-character list
     (codim R <= 2s = 4) at seed rank k = 4.
  D. Section 3 bookkeeping: the permutation sign epsilon of a finite abelian
     group (closed formula, homomorphism, nontrivial iff the 2-Sylow is
     cyclic and nontrivial), the three towers used for r = 0, 1, 2, the
     Frobenius-cycle determinant (-1)^{f-1}, and the distinct-label
     prescription (k distinct unit characters of product one; only the
     identity of a simply transitive action preserves the labels).
  E. Galois-side stress test of the key lemma (Section 2).  For random and
     structured finite monomial groups G with an irreducible representation
     rho of degree k, every elementary abelian group X' of quadratic
     self-twists and every involution t lying in all their kernels with
     det rho(t) = -1 must satisfy |X'| divides k.  Without such t only the
     bound dim X' <= 2 v_2(k) holds; both bounds are shown to be attained.
     Graded form (report, section 6.2): t of order dividing 2^j in all the
     kernels with det rho(t) != 1 forces dim X' <= v_2(k) + j - 1 (tested
     for j = 1, 2, 3; attained for j = 2 at k = 4 and by an explicit k = 8
     example).  D_4 on C^2 shows the hypothesis "t in every kernel" cannot
     be weakened to "t in one kernel".

Run:  python3 -I checks/check_fixed_centre_referee.py   (about one minute)
"""
import random
from itertools import combinations, product
from math import comb, gcd

random.seed(20261231)

FAILURES = []


def check(cond, msg):
    if not cond:
        FAILURES.append(msg)
        print("  FAIL:", msg)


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


def legendre(a, p):
    r = pow(a % p, (p - 1) // 2, p)
    return -1 if r == p - 1 else r


def sqrt_mod(a, p):
    """Tonelli-Shanks, independent of the draft's table."""
    a %= p
    if a == 0:
        return 0
    assert legendre(a, p) == 1
    q, s = p - 1, 0
    while q % 2 == 0:
        q //= 2
        s += 1
    z = 2
    while legendre(z, p) != -1:
        z += 1
    m, c, t, r = s, pow(z, q, p), pow(a, q, p), pow(a, (q + 1) // 2, p)
    while t != 1:
        i, t2 = 0, t
        while t2 != 1:
            t2 = t2 * t2 % p
            i += 1
        b = pow(c, 1 << (m - i - 1), p)
        m, c, t, r = i, b * b % p, t * b * b % p, r * b % p
    return r


def mult_order(a, p):
    o, x = 1, a % p
    while x != 1:
        x = x * a % p
        o += 1
    return o


def primitive_root(p):
    fac, n, d = set(), p - 1, 2
    while d * d <= n:
        while n % d == 0:
            fac.add(d)
            n //= d
        d += 1
    if n > 1:
        fac.add(n)
    g = 2
    while any(pow(g, (p - 1) // f, p) == 1 for f in fac):
        g += 1
    return g


def dlog(x, g, p):
    y, e = 1, 0
    while y != x % p:
        y = y * g % p
        e += 1
    return e


RADICANDS = (37, 157, 173, 197, 233)

# ---------------------------------------------------------------- Part A
print("A. The p = 3889 witness")
p = 3889
check(is_prime(p), "3889 is prime")
check(all(p != a for a in RADICANDS), "3889 is not a radicand")
claimed = dict(zip(RADICANDS, (1241, 779, 806, 1776, 769)))
for a, r in claimed.items():
    check(r * r % p == a, f"claimed sqrt of {a} mod {p}")
    r2 = sqrt_mod(a, p)
    check(r2 in (r, p - r), f"Tonelli-Shanks agrees for {a}")
print("  square roots:", {a: claimed[a] for a in RADICANDS}, "verified")
# Every radicand is 1 mod 4, so K/Q is unramified outside the five radicands;
# 3889 is unramified, and a nonzero square mod p in every factor means split.
check(all(a % 4 == 1 for a in RADICANDS), "radicands are 1 mod 4")
check(all(legendre(a, p) == 1 for a in RADICANDS), "3889 splits completely")
check(pow(427, 4, p) == p - 1, "427^4 = -1 mod p")
check(mult_order(427, p) == 8, "427 has order 8 mod p")
check((p - 1) % 16 == 0 and (p - 1) % 32 != 0, "v_2(p-1) = 4")
# Hensel: f(z) = z^4 + 1, f'(z) = 4 z^3 is a unit since p is odd.
check(4 * pow(427, 3, p) % p != 0, "Hensel derivative is a unit")
z, mod = 427, p
for _ in range(5):
    mod2 = mod * p
    fz = (pow(z, 4, mod2) + 1) % mod2
    inv = pow(4 * pow(z, 3, mod2), -1, mod2)
    z = (z - fz * inv) % mod2
    mod = mod2
check((pow(z, 4, mod) + 1) % mod == 0, "Hensel lift z^4 = -1 mod p^6")
m_exp, n_rank, h_len, k_rank = 2, 16, 4, 4
check(n_rank == h_len * k_rank and (m_exp * k_rank) % 2 == 0, "mk even, n = kh")
check(pow(z, m_exp * n_rank, mod) == 1, "z^{mn} = z^32 = 1, so z lies in T(Q_p)")
# A faithful Dirichlet character chi mod p: chi(g) = exp(2 pi i / (p-1)).
# Record values as exponents e (value exp(2 pi i e/(p-1))).  The local
# component xi_p on Z_p^x is chi or chi^{-1} according to convention; the
# values at -1 and the final sign do not depend on that choice.
g = primitive_root(p)
P1 = p - 1
e_minus1 = dlog(p - 1, g, p)
check(e_minus1 == P1 // 2, "chi(-1) = -1 for a faithful chi")
e_z = dlog(427, g, p)          # xi_p(z) depends only on z mod p (tame)
for sgn in (1, -1):
    xi_z = sgn * e_z % P1
    psi_z = (-4 * xi_z) % P1  # psi = xi^{-4} on scalars
    check(psi_z == P1 // 2, "omega_p(z) = psi_p(z) = xi_p(z)^{-4} = -1")
    check((4 * xi_z) % P1 == P1 // 2, "xi_p(z)^h = xi_p(-1) = -1")
print(f"  primitive root {g}; dlog(-1) = {e_minus1}; dlog(427) = {e_z};"
      " omega_p(z) = -1 confirmed in both conventions")
# For odd p: -1 is a 4th power in Z_p^x iff p = 1 mod 8 (Hensel + cyclic F_p^x).
for q in range(3, 4000, 2):
    if is_prime(q):
        has = any(pow(x, 4, q) == q - 1 for x in range(1, q))
        check(has == (q % 8 == 1), f"z^4=-1 solvable mod {q} iff q = 1 mod 8")
adm = [q for q in range(3, p + 1) if is_prime(q) and q % 8 == 1
       and q not in RADICANDS and all(legendre(a, q) == 1 for a in RADICANDS)]
print("  primes <= 3889 admissible for the sign test with h = 4 on this K:", adm)
check(p in adm, "3889 is admissible")
# Optimality of the sign test at odd p over Q (report, section 6.3): -1 is an
# h-th power in Z_p^x iff v_2(h) < v_2(p-1); otherwise a character mu mod p of
# order 2^{v_2(p-1)} has mu^h = 1 and mu(-1) = -1, so h-th roots of both
# parities exist at p.
for q in range(3, 2000, 2):
    if not is_prime(q):
        continue
    e2 = ((q - 1) & -(q - 1)).bit_length() - 1
    gq = primitive_root(q)
    for hh in (1, 2, 4, 8, 16, 3, 6, 12):
        v2h = (hh & -hh).bit_length() - 1
        is_pow = any(pow(x, hh, q) == q - 1 for x in range(1, q))
        check(is_pow == (v2h < e2), f"-1 h-th power mod {q}, h={hh}")
    # mu(g) = exp(2 pi i / 2^e2); mu(-1) = exp(2 pi i ((q-1)/2) / 2^e2)
    check(((q - 1) // 2) % (1 << e2) == (1 << (e2 - 1)), f"mu(-1) = -1 mod {q}")
# The real place is split but has no real z with z^4 = -1; the sign test
# at h = 4 genuinely needs a finite place.

# ---------------------------------------------------------------- Part B
print("B. Five-radicand field")
check(all(is_prime(a) for a in RADICANDS), "radicands prime")
for i, j in combinations(range(5), 2):
    check(legendre(RADICANDS[j], RADICANDS[i]) == 1,
          f"{RADICANDS[j]} is a square mod {RADICANDS[i]}")
ten_roots = [(3, 5, 7, 14), (4, 36, 62), (71, 38), (6,)]
for i, roots in enumerate(ten_roots):
    for off, r in enumerate(roots):
        a, b = RADICANDS[i], RADICANDS[i + 1 + off]
        check(r * r % a == b % a, f"TEN-SIGNS root {r}^2 = {b} mod {a}")
# So each ramified prime is nonsplit in exactly one quadratic factor: all
# decomposition groups are cyclic (2 and infinity are unramified/split), the
# local wedges vanish and Q = wedge^2 F_2^5; with m = 2, c = 1 and U = Q.
pair_primes = {(0, 1): 23, (0, 2): 19, (0, 3): 13, (0, 4): 257, (1, 2): 7,
               (1, 3): 229, (1, 4): 41, (2, 3): 71, (2, 4): 127, (3, 4): 67}
rows = []
for pr, q in pair_primes.items():
    check(is_prime(q), f"{q} prime")
    bits = tuple(1 if legendre(a, q) == -1 else 0 for a in RADICANDS)
    # lambda_ij(q) = -1 iff both factors are inert at q (Artin symbol = bits);
    # at the radicands only one factor is nonsplit and q is a unit elsewhere.
    signs = tuple(int(bits[a] and bits[b]) for a, b in pair_primes)
    rows.append(signs)
    check(sum(bits) == 2 and bits[pr[0]] == bits[pr[1]] == 1,
          f"bit row at {q} is the pair {pr}")
check(sorted(rows) == sorted(tuple(int(i == j) for j in range(10))
                             for i in range(10)), "pair table is the identity")
print("  cyclic decomposition groups and ten independent signs: index 2^10")

# ---------------------------------------------------------------- Part C
print("C. Alternating map on F_2^5")
D = 5
PAIRS = list(combinations(range(D), 2))


def span(vecs):
    s = {0}
    for v in vecs:
        s |= {x ^ v for x in s}
    return frozenset(s)


def rank_f2(rowsbits):
    basis = []
    for r in rowsbits:
        for b in basis:
            r = min(r, r ^ b)
        if r:
            basis.append(r)
    return len(basis)


def wedge(u, v):
    w = 0
    for idx, (i, j) in enumerate(PAIRS):
        if ((u >> i) & 1) * ((v >> j) & 1) ^ ((u >> j) & 1) * ((v >> i) & 1):
            w |= 1 << idx
    return w


subspaces = {frozenset({0})}
frontier = [frozenset({0})]
while frontier:
    new = []
    for S in frontier:
        for v in range(1, 1 << D):
            if v not in S:
                T = frozenset(S | {x ^ v for x in S})
                if T not in subspaces:
                    subspaces.add(T)
                    new.append(T)
    frontier = new
check(len(subspaces) == 374, "374 subspaces of F_2^5")
by_dim = {}
results = []
for S in subspaces:
    dimR = len(S).bit_length() - 1
    basis = []
    for v in sorted(S):
        if v and v not in span(basis):
            basis.append(v)
    W = [wedge(u, v) for u, v in combinations(basis, 2)]
    # W_R is spanned by wedges of all pairs of elements; bilinearity reduces
    # to basis pairs.  Check that on a sample of all pairs as well.
    dimW = rank_f2(W)
    if dimR <= 3:
        check(rank_f2([wedge(u, v) for u in S for v in S]) == dimW,
              "basis pairs span W_R")
    check(dimW == comb(dimR, 2), "dim W_R = C(dim R, 2)")
    by_dim[dimR] = by_dim.get(dimR, 0) + 1
    results.append((D - dimR, 10 - dimW))
check(by_dim == {0: 1, 1: 31, 2: 155, 3: 155, 4: 31, 5: 1}, "Gaussian counts")
s = 2
fixed = sorted({2 ** e for cod, e in results if cod <= s})
vary = sorted({2 ** e for cod, e in results if cod <= 2 * s})
print("  fixed-centre list, codim <= 2:", fixed)
print("  varying-character list, codim <= 4:", vary)
check(fixed == [1, 16, 128], "fixed-centre list is {1,16,128}")
check(vary == [1, 16, 128, 512, 1024], "varying list reaches 1024")
check([2 ** (10 - comb(5 - r, 2)) for r in range(3)] == [1, 16, 128],
      "closed formula 2^{10 - C(5-r,2)}")

# ---------------------------------------------------------------- Part D
print("D. Section 3 bookkeeping")


def abelian_group(orders):
    return list(product(*[range(o) for o in orders]))


def perm_sign(perm):
    seen, sign = set(), 1
    for i in range(len(perm)):
        if i in seen:
            continue
        j, L = i, 0
        while j not in seen:
            seen.add(j)
            j = perm[j]
            L += 1
        if L % 2 == 0:
            sign = -sign
    return sign


def elt_order(x, orders):
    o = 1
    for xi, n in zip(x, orders):
        oi = n // gcd(n, xi)
        o = o * oi // gcd(o, oi)
    return o


def two_sylow_cyclic_nontrivial(orders):
    twos = [n & -n for n in orders if n % 2 == 0]
    return len(twos) == 1


type_list = []
for n1 in range(1, 33):
    type_list.append((n1,))
    for n2 in range(2, 33):
        if n1 > 1 and n2 % n1 == 0 and n1 * n2 <= 64:
            type_list.append((n1, n2))
            for n3 in range(n2, 65):
                if n3 % n2 == 0 and n1 * n2 * n3 <= 64:
                    type_list.append((n1, n2, n3))
cnt = 0
for orders in type_list:
    G = abelian_group(orders)
    index = {x: i for i, x in enumerate(G)}
    k = len(G)
    eps = {}
    for x in G:
        perm = [index[tuple((a + b) % n for a, b, n in zip(x, y, orders))]
                for y in G]
        eps[x] = perm_sign(perm)
        o = elt_order(x, orders)
        check(eps[x] == (-1) ** ((o - 1) * (k // o)), f"sign formula {orders}")
    for x in G:
        for y in G:
            xy = tuple((a + b) % n for a, b, n in zip(x, y, orders))
            if eps[xy] != eps[x] * eps[y]:
                check(False, f"epsilon multiplicative {orders}")
    nontriv = any(v == -1 for v in eps.values())
    check(nontriv == two_sylow_cyclic_nontrivial(orders),
          f"epsilon nontrivial iff 2-Sylow cyclic nontrivial {orders}")
    cnt += 1
print(f"  epsilon formula and criterion on {cnt} abelian groups of order <= 64")
towers = {0: (4,), 1: (2, 2), 2: (2, 2)}   # Gal(E/Q) for r = dim X, k = 4
for r, orders in towers.items():
    print(f"  r = {r}: Gal(E/Q) = {'x'.join('C%d' % o for o in orders)},"
          f" epsilon {'nontrivial' if two_sylow_cyclic_nontrivial(orders) else 'trivial'}")
# Frobenius cycle of length f: eigenvalues zeta_f^j alpha^{1/f}, product
# alpha * zeta_f^{f(f-1)/2} = (-1)^{f-1} alpha.  In exponents mod 2f:
for f in range(1, 200):
    check((f * (f - 1)) % (2 * f) == (0 if f % 2 else f), f"cycle det f={f}")
# Distinct labels: orders 3,4,5,... in inverse pairs (+ trivial for odd k).
from fractions import Fraction
for k in range(1, 65):
    labels = []
    for j in range(k // 2):
        labels += [Fraction(1, 3 + j), Fraction(-1, 3 + j) % 1]
    if k % 2:
        labels.append(Fraction(0))
    check(len(set(labels)) == k and sum(labels) % 1 == 0,
          f"k={k} distinct labels with product one")
    # simply transitive action of Z/k on the k places: only 0 keeps labels
    for gshift in range(1, k):
        if all(labels[(i + gshift) % k] == labels[i] for i in range(k)):
            check(False, "nontrivial shift preserving labels")
print("  distinct-label prescription and label rigidity for k <= 64")

# ---------------------------------------------------------------- Part E
print("E. Galois-side stress test of the Section 2 lemma")


class Cyc:
    """Z[zeta_N], N = 2^a, basis 1, zeta, ..., zeta^{N/2-1} (Phi_N = x^{N/2}+1)."""

    def __init__(self, N):
        self.N, self.H = N, N // 2

    def mono(self, e):
        e %= self.N
        v = [0] * self.H
        if e < self.H:
            v[e] = 1
        else:
            v[e - self.H] = -1
        return v

    def add(self, x, y):
        return [a + b for a, b in zip(x, y)]

    def mul(self, x, y):
        H = self.H
        out = [0] * H
        for i, a in enumerate(x):
            if a:
                for j, b in enumerate(y):
                    if b:
                        t = i + j
                        if t < H:
                            out[t] += a * b
                        else:
                            out[t - H] -= a * b
        return out

    def conj(self, x):
        out = [0] * self.H
        for i, a in enumerate(x):
            if a:
                v = self.mono(-i)
                out = [o + a * w for o, w in zip(out, v)]
        return out


def mono_mul(A, B, N):
    pA, eA = A
    pB, eB = B
    k = len(pA)
    return (tuple(pA[pB[j]] for j in range(k)),
            tuple((eB[j] + eA[pB[j]]) % N for j in range(k)))


def closure(gens, N, cap):
    k = len(gens[0][0])
    ident = (tuple(range(k)), (0,) * k)
    elts, idx = [ident], {ident: 0}
    frontier = [ident]
    while frontier:
        new = []
        for x in frontier:
            for gg in gens:
                y = mono_mul(x, gg, N)
                if y not in idx:
                    idx[y] = len(elts)
                    elts.append(y)
                    new.append(y)
                    if len(elts) > cap:
                        return None, None
        frontier = new
    return elts, idx


def analyse(gens, N, cap=6000):
    elts, idx = closure(gens, N, cap)
    if elts is None:
        return None
    C = Cyc(N)
    k = len(gens[0][0])
    ng = len(gens)
    tr = []
    for (pp, ee) in elts:
        v = [0] * C.H
        for j in range(k):
            if pp[j] == j:
                v = C.add(v, C.mono(ee[j]))
        tr.append(v)
    tot = [0] * C.H
    for v in tr:
        tot = C.add(tot, C.mul(v, C.conj(v)))
    if tot != [len(elts)] + [0] * (C.H - 1):
        return "reducible"
    # A homomorphism G -> {+-1} is fixed by its values on the generators,
    # encoded as a bitmask c.  Along a BFS spanning tree each element gets a
    # generator-parity word w_i; then f_c(i) = (-1)^{|c & w_i|}.  The masks c
    # that really define homomorphisms are those orthogonal to every
    # Cayley-graph relation w_{i g} + w_i + e_g.
    rt = [[idx[mono_mul(x, gg, N)] for gg in gens] for x in elts]
    w = [None] * len(elts)
    w[0] = 0
    order = [0]
    for i in order:
        for gi in range(ng):
            j = rt[i][gi]
            if w[j] is None:
                w[j] = w[i] ^ (1 << gi)
                order.append(j)
    rel = set()
    for i in range(len(elts)):
        for gi in range(ng):
            r = w[rt[i][gi]] ^ w[i] ^ (1 << gi)
            if r:
                rel.add(r)
    par = lambda x: bin(x).count("1") & 1
    quad = [c for c in range(1 << ng) if all(not par(c & r) for r in rel)]
    zero = [0] * C.H
    selftw = [c for c in quad
              if all(tr[i] == zero for i in range(len(elts)) if par(c & w[i]))]
    sset = set(selftw)
    check(all((a ^ b) in sset for a in selftw for b in selftw),
          "self-twists closed under products")
    # all subgroups of the elementary abelian group X_full
    sub = {frozenset([0])}
    front = [frozenset([0])]
    while front:
        nxt = []
        for S in front:
            for c in selftw:
                if c not in S:
                    T = frozenset(S | {c ^ x for x in S})
                    if T not in sub:
                        sub.add(T)
                        nxt.append(T)
        front = nxt
    # Elements t of 2-power order with det rho(t) != 1.  T[j] collects those
    # with t^{2^j} = 1; j = 1 gives the odd involutions of the draft's lemma.
    # The graded form proved in the report: if t in all kernels of X' has
    # t^{2^j} = 1 and det rho(t) != 1, then dim X' <= v_2(k) + j - 1.
    T = {1: [], 2: [], 3: []}
    ident = elts[0]
    for i, (pp, ee) in enumerate(elts):
        if not i:
            continue
        sgn = perm_sign(pp)
        ex = (sum(ee) + (N // 2 if sgn == -1 else 0)) % N
        if ex == 0:
            continue
        x, o = elts[i], 1
        while x != ident and o <= 8:
            x = mono_mul(x, elts[i], N)
            o += 1
        for j in (1, 2, 3):
            if x == ident and (1 << j) % o == 0:
                T[j].append(i)
    s2 = (k & -k).bit_length() - 1
    rfull = len(selftw).bit_length() - 1
    check(len(selftw) == 1 << rfull, "self-twists form a 2-group")
    check(rfull <= 2 * s2, f"dim X_full <= 2 v_2(k) (k={k})")
    best = {1: -1, 2: -1, 3: -1}
    for S in sub:
        r = len(S).bit_length() - 1
        for j in (1, 2, 3):
            if any(all(not par(c & w[i]) for c in S) for i in T[j]):
                best[j] = max(best[j], r)
                check(r <= s2 + j - 1,
                      f"GRADED LEMMA VIOLATED: j={j} dim X'={r} k={k}")
                if j == 1:
                    check(k % len(S) == 0, f"LEMMA VIOLATED: |X'|={len(S)} k={k}")
    return dict(order=len(elts), k=k, s=s2, rfull=rfull, best_odd=best[1],
                best2=best[2], best3=best[3])


def regular_of(perm_elts):
    """Left regular action of a permutation group given by its elements."""
    index = {x: i for i, x in enumerate(perm_elts)}
    return [tuple(index[tuple(x[y[j]] for j in range(len(y)))]
                  for y in perm_elts) for x in perm_elts]


def regular_perms(orders):
    G = abelian_group(orders)
    index = {x: i for i, x in enumerate(G)}
    return [tuple(index[tuple((a + b) % n for a, b, n in zip(x, y, orders))]
                  for y in G) for x in G]


def dihedral_perms(k):
    rot = tuple((i + 1) % k for i in range(k))
    ref = tuple((-i) % k for i in range(k))
    out, cur = [], tuple(range(k))
    for _ in range(k):
        out.append(cur)
        out.append(tuple(ref[c] for c in cur))
        cur = tuple(rot[c] for c in cur)
    return out


def q8_regular():
    # Q8 = {+-1, +-i, +-j, +-k} as signed quaternion units, left regular action
    units = [(s, u) for s in (1, -1) for u in "1ijk"]
    table = {("1", x): (1, x) for x in "1ijk"}
    table.update({(x, "1"): (1, x) for x in "1ijk"})
    table.update({("i", "i"): (-1, "1"), ("j", "j"): (-1, "1"),
                  ("k", "k"): (-1, "1"), ("i", "j"): (1, "k"),
                  ("j", "i"): (-1, "k"), ("j", "k"): (1, "i"),
                  ("k", "j"): (-1, "i"), ("k", "i"): (1, "j"),
                  ("i", "k"): (-1, "j")})
    index = {x: n for n, x in enumerate(units)}

    def m(a, b):
        s, u = table[(a[1], b[1])]
        return (a[0] * b[0] * s, u)
    return [tuple(index[m(x, y)] for y in units) for x in units]


PERM_POOLS = {
    2: [regular_perms((2,))],
    3: [regular_perms((3,)), dihedral_perms(3)],
    4: [regular_perms((4,)), regular_perms((2, 2)), dihedral_perms(4)],
    6: [regular_perms((6,)), regular_of(dihedral_perms(3)), dihedral_perms(6)],
    8: [regular_perms((8,)), regular_perms((2, 4)), regular_perms((2, 2, 2)),
        q8_regular(), regular_of(dihedral_perms(4)), dihedral_perms(8)],
}

stats = {}
tested = 0


def record(res):
    global tested
    if not isinstance(res, dict):
        return
    tested += 1
    key = res["k"]
    st = stats.setdefault(key, dict(groups=0, max_rfull=0, max_odd=-1,
                                    sat_full=0, sat_odd=0, max2=-1, max3=-1))
    st["max2"] = max(st["max2"], res["best2"])
    st["max3"] = max(st["max3"], res["best3"])
    st["groups"] += 1
    st["max_rfull"] = max(st["max_rfull"], res["rfull"])
    st["max_odd"] = max(st["max_odd"], res["best_odd"])
    if res["rfull"] == 2 * res["s"]:
        st["sat_full"] += 1
    if res["best_odd"] == res["s"]:
        st["sat_odd"] += 1


# structured: Pauli/Heisenberg groups on C^{2^s}, with and without extras
def pauli(sdim, N):
    k = 1 << sdim
    gens = []
    for b in range(sdim):
        x = 1 << b
        gens.append((tuple(z ^ x for z in range(k)), (0,) * k))
        gens.append((tuple(range(k)),
                     tuple((N // 2) * ((z >> b) & 1) for z in range(k))))
    return gens


for sdim in (1, 2, 3):
    for N in (2, 4):
        base = pauli(sdim, N)
        record(analyse(base, N))
        k = 1 << sdim
        # adjoin a diagonal element of order 2 or 4 to break some twists
        for _ in range(6):
            extra = (tuple(range(k)),
                     tuple(random.randrange(N) for _ in range(k)))
            record(analyse(base + [extra], N, cap=20000))

# structured k = 8 case for the graded bound: Pauli(2) tensor Ind of a
# character of the diagonal group of C^4 under C_2^2 translations.  Here
# X_full has dimension 4 = v_2(8) + 1 (one anticommuting pair, two commuting
# twists) and t = 1 x diag(i,1,1,1) of order 4 lies in every kernel with
# det rho(t) = i^2 = -1: the j = 2 bound is attained although no odd
# involution exists in those kernels.
def pauli_tensor_ind():
    N, k = 4, 8
    pts = [(a, b) for a in range(2) for b in range(4)]
    ix = {q: n for n, q in enumerate(pts)}
    ident = tuple(range(k))
    gX = (tuple(ix[(1 - a, b)] for a, b in pts), (0,) * k)
    gZ = (ident, tuple(2 * a for a, b in pts))
    t1 = (tuple(ix[(a, b ^ 1)] for a, b in pts), (0,) * k)
    t2 = (tuple(ix[(a, b ^ 2)] for a, b in pts), (0,) * k)
    d = (ident, tuple(1 if b == 0 else 0 for a, b in pts))
    return [gX, gZ, t1, t2, d], N


gens8, N8 = pauli_tensor_ind()
res8 = analyse(gens8, N8, cap=20000)
check(isinstance(res8, dict) and res8["rfull"] == 4 and res8["best2"] == 4
      and res8["best_odd"] <= 3, "structured graded example (k=8, j=2)")
record(res8)

# The hypothesis "every twist in X is trivial at v" cannot be weakened to
# "trivial for one twist": for D_4 acting on C^2 the full self-twist group has
# dimension 2 = 2 v_2(2), and the reflection diag(1,-1) is an odd involution
# lying in the kernel of exactly one nontrivial twist.
d4 = [((1, 0), (0, 1)), ((0, 1), (0, 1))]
resd4 = analyse(d4, 2)
check(isinstance(resd4, dict) and resd4["order"] == 8 and resd4["rfull"] == 2
      and resd4["best_odd"] == 1, "D_4: dim X_full 2 beside an odd involution")
record(resd4)

# random monomial groups over small transitive permutation pools
trials = {2: 400, 3: 150, 4: 900, 6: 150, 8: 500}
for k, ntr in trials.items():
    for _ in range(ntr):
        N = random.choice((2, 4) if k >= 6 else (2, 4, 8))
        pool = random.choice(PERM_POOLS[k])
        ngen = random.choice((2, 2, 3))
        gens = []
        for _ in range(ngen):
            pp = random.choice(pool)
            if random.random() < 0.3:
                pp = tuple(range(k))
            gens.append((pp, tuple(random.randrange(N) for _ in range(k))))
        record(analyse(gens, N))
print(f"  irreducible monomial representations tested: {tested}")
for k in sorted(stats):
    st = stats[k]
    s2 = (k & -k).bit_length() - 1
    print(f"  k={k} (v_2={s2}): groups {st['groups']}, max dim X_full"
          f" {st['max_rfull']} (bound {2*s2}, attained {st['sat_full']}x),"
          f" max dim X' with odd involution {st['max_odd']}"
          f" (bound {s2}, attained {st['sat_odd']}x);"
          f" graded j=2: {st['max2']} (bound {min(s2 + 1, 2 * s2)}),"
          f" j=3: {st['max3']} (bound {min(s2 + 2, 2 * s2)})")
for k in (2, 4, 8):
    s2 = (k & -k).bit_length() - 1
    check(stats[k]["max_rfull"] == 2 * s2, f"2v_2(k) attained for k={k}")
    check(stats[k]["max_odd"] == s2, f"v_2(k) attained with odd t, k={k}")
# the graded bound s + 1 at j = 2 is attained in the sample for k = 4, 8
for k in (4, 8):
    s2 = (k & -k).bit_length() - 1
    check(stats[k]["max2"] == s2 + 1, f"graded j=2 bound attained, k={k}")

print()
if FAILURES:
    print(f"{len(FAILURES)} FAILURES")
    raise SystemExit(1)
print("all checks passed")
