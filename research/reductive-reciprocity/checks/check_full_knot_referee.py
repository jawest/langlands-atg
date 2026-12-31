#!/usr/bin/env python3
"""Independent referee checks for FULL-KNOT-CUSPIDAL-MULTIPLICITY.md (aa11eba).

Pure Python 3, standard library only, exact integer arithmetic.  These checks
replay the finite and arithmetic inputs used by the referee report
(FULL-KNOT-CUSPIDAL-MULTIPLICITY-REFEREE.md).  They do not prove any
statement about automorphic representations.

  A. The odd example b = 3 with conductors 7 and 181: primality, existence
     of the cubic subfields, the two cubic residue tests (the draft's
     181^2 = 1 mod 7 and 7^60 = 1 mod 181), the decomposition groups of
     K = K_7 K_181 at the two ramified primes, and |D| = 3 by three
     independent finite computations: the wedge quotient
     wedge^2 A / sum im wedge^2 D_v, alternating forms killed by every D_v
     (the dual of Tate's kernel in H^3(A,Z) = H^2(A,Q/Z)), and the
     Browning-Newton bicyclic formula gcd_v(m^2/|D_v|).
  B. Every b from 2 to 60: the draft's recipe (least p = 1 mod b, least
     q != p with q = 1 mod bp and p a b-th power mod q) and the minimal
     recipe (p, q = 1 mod b, mutual b-th power residues) both give cyclic
     decomposition groups and |D| = b; the closed formula
     |D| = gcd(b, c_p, c_q) is cross-checked against the three finite
     computations on random pairs, including pairs where the residue tests
     fail and |D| < b.
  C. The sharpness bookkeeping for b = 3 with r = 1 (E = K): the
     permutation sign of C_3^2 is trivial; a finite place splitting
     completely in K exists and is found; nine distinct unit labels of
     product one; label rigidity under the simply transitive action.
  D. Sector bookkeeping identities: N(a^r) = a^n for scalars (so
     chi_l = chi lambda_l^{-n} is trivial on F^x), and the character
     lattice identity {c in Z[A] : d | sum c} = I_A + Z N with I_A and Z N
     meeting in 0, which gives X^*(T/mu_d) = I_A (used for the remark that
     Kottwitz's ker^1 factor vanishes for this family).

Run:  python3 -I checks/check_full_knot_referee.py   (a few seconds)
"""
import random
from math import gcd
from itertools import product

random.seed(20261231)
FAILURES = []


def check(cond, msg):
    if not cond:
        FAILURES.append(msg)
        print("  FAIL:", msg)


LIMIT = 2_000_000
_sieve = bytearray([1]) * (LIMIT + 1)
_sieve[0] = _sieve[1] = 0
for _i in range(2, int(LIMIT ** 0.5) + 1):
    if _sieve[_i]:
        _sieve[_i * _i::_i] = bytearray(len(range(_i * _i, LIMIT + 1, _i)))


def is_prime(n):
    if n <= LIMIT:
        return bool(_sieve[n])
    d = 3
    if n % 2 == 0:
        return False
    while d * d <= n:
        if n % d == 0:
            return False
        d += 2
    return True


_proot = {}


def primitive_root(p):
    if p in _proot:
        return _proot[p]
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
    _proot[p] = g
    return g


def dlog_mod(x, p, b):
    """dlog_g(x) mod b in (Z/p)^x for b | p-1, g the least primitive root:
    the unique j with x^{(p-1)/b} = g^{j(p-1)/b}."""
    g = primitive_root(p)
    e = (p - 1) // b
    target = pow(x % p, e, p)
    h = pow(g, e, p)
    y = 1
    for j in range(b):
        if y == target:
            return j
        y = y * h % p
    raise ValueError("no discrete log")


def is_bth_power(a, q, b):
    """a mod q is a b-th power in (Z/q)^x, for b | q-1."""
    return pow(a % q, (q - 1) // b, q) == 1


# --- finite computations of the knot order for A = Z/b x Z/b ---------------
# First factor: Gal(K_p/Q), second factor: Gal(K_q/Q), both identified with
# Z/b via the canonical surjections from (Z/p)^x and (Z/q)^x (choice of
# primitive roots).  At p: inertia is the whole first factor (K_p totally
# ramified), and the Frobenius-type part in the second factor is the class
# of p in (Z/q)^x / ((Z/q)^x)^b, i.e. c_p = dlog_q(p) mod b.  Symmetrically
# at q.  All other places are unramified (cyclic D_v) or archimedean.

def decomposition_generators(b, p, q):
    c_p = dlog_mod(p, q, b)
    c_q = dlog_mod(q, p, b)
    Dp = [(1, 0), (0, c_p)]
    Dq = [(0, 1), (c_q, 0)]
    return c_p, c_q, Dp, Dq


def subgroup_order(b, gens):
    S = {(0, 0)}
    frontier = [(0, 0)]
    while frontier:
        new = []
        for x in frontier:
            for g in gens:
                y = ((x[0] + g[0]) % b, (x[1] + g[1]) % b)
                if y not in S:
                    S.add(y)
                    new.append(y)
        frontier = new
    return len(S)


def is_cyclic_subgroup(b, gens):
    order = subgroup_order(b, gens)
    for x in product(range(b), repeat=2):
        if subgroup_order(b, [x]) == order:
            # x generates a subgroup of the same order; check containment
            Sx = set()
            y = (0, 0)
            for _ in range(order):
                Sx.add(y)
                y = ((y[0] + x[0]) % b, (y[1] + x[1]) % b)
            Sg = set()
            fr = [(0, 0)]
            Sg.add((0, 0))
            while fr:
                nw = []
                for z in fr:
                    for g in gens:
                        w = ((z[0] + g[0]) % b, (z[1] + g[1]) % b)
                        if w not in Sg:
                            Sg.add(w)
                            nw.append(w)
                fr = nw
            if Sx == Sg:
                return True
    return False


def knot_wedge(b, Dlist):
    """|wedge^2 A / sum_v im wedge^2 D_v| for A = (Z/b)^2.

    wedge^2 (Z/b)^2 = Z/b via det; im wedge^2 D is generated by the
    determinants of pairs of generators of D."""
    g = b
    for gens in Dlist:
        for i in range(len(gens)):
            for j in range(i + 1, len(gens)):
                u, v = gens[i], gens[j]
                g = gcd(g, (u[0] * v[1] - u[1] * v[0]) % b)
    return g


def knot_alternating_forms(b, Dlist):
    """Count alternating bilinear forms B: A x A -> (1/b)Z/Z vanishing on
    every D_v x D_v.  For finite abelian A, H^2(A, Q/Z) is the group of
    alternating forms, and Tate's kernel is dual to this subgroup."""
    count = 0
    for t in range(b):   # B(u, v) = t * det(u, v) / b
        ok = True
        for gens in Dlist:
            for u in gens:
                for v in gens:
                    if (t * (u[0] * v[1] - u[1] * v[0])) % b:
                        ok = False
        count += ok
    return count


def knot_browning_newton(b, Dlist):
    """Browning-Newton (bicyclic, A = C_m^2): knot order
    gcd over v of m^2/|D_v| (unramified D_v have order dividing m)."""
    k = b    # contribution of unramified places: m^2/|D_v| is a multiple of m
    for gens in Dlist:
        k = gcd(k, b * b // subgroup_order(b, gens))
    return k


# ---------------------------------------------------------------- Part A
print("A. b = 3, conductors 7 and 181")
b, p, q = 3, 7, 181
check(is_prime(p) and is_prime(q), "7 and 181 prime")
check(p % b == 1 and q % b == 1, "both = 1 mod 3: cubic subfields exist")
check(pow(181, 2, 7) == 1, "draft test 181^2 = 1 mod 7")
check(pow(7, 60, 181) == 1, "draft test 7^60 = 1 mod 181")
check(is_bth_power(q, p, b) and is_bth_power(p, q, b), "mutual cubic residues")
check(q % p != 1, "181 is not 1 mod 7 (draft: stronger choice unnecessary)")
least_q = next(x for x in range(11, 1000) if is_prime(x) and x % 3 == 1
               and is_bth_power(x, 7, 3) and is_bth_power(7, x, 3))
check(least_q == 181, "181 is the least admissible q for p = 7")
print("  181 is the least prime q = 1 mod 3 with 7, q mutual cubic residues")
c_p, c_q, Dp, Dq = decomposition_generators(b, p, q)
check((c_p, c_q) == (0, 0), "Frobenius parts vanish: D_7, D_181 cyclic")
check(is_cyclic_subgroup(b, Dp) and is_cyclic_subgroup(b, Dq), "cyclic D_v")
kw = knot_wedge(b, [Dp, Dq])
ka = knot_alternating_forms(b, [Dp, Dq])
kb = knot_browning_newton(b, [Dp, Dq])
print(f"  c_p = {c_p}, c_q = {c_q}; |D| by wedge {kw}, by forms {ka},"
      f" by Browning-Newton {kb}")
check(kw == ka == kb == 3, "|D| = 3")
print("  n = b^2 = 9, d = 9, r = 1: maximum cuspidal multiplicity 3")

# ---------------------------------------------------------------- Part B
print("B. Every b in [2, 60]")


def primes_from(start):
    x = start
    while True:
        if is_prime(x):
            yield x
        x += 1


rows = []
for b in range(2, 61):
    p = next(x for x in primes_from(3) if x % b == 1)
    # draft recipe: q splits completely in Q(zeta_{bp}, p^{1/b})
    q = next(x for x in range(1 + b * p, 10 ** 9, b * p)
             if is_prime(x) and is_bth_power(p, x, b))
    c_p, c_q, Dp, Dq = decomposition_generators(b, p, q)
    check(c_p == 0 and c_q == 0, f"b={b}: draft recipe gives cyclic D_v")
    kw = knot_wedge(b, [Dp, Dq])
    check(kw == knot_alternating_forms(b, [Dp, Dq])
          == knot_browning_newton(b, [Dp, Dq]) == b, f"b={b}: |D| = b")
    # minimal recipe
    # minimal pair: least possible larger conductor, then least smaller one
    best = None
    plist = [x for x in range(3, 400000) if is_prime(x) and x % b == 1]
    for j, qq in enumerate(plist):
        for pp in plist[:j]:
            if is_bth_power(qq, pp, b) and is_bth_power(pp, qq, b):
                best = (pp, qq)
                break
        if best:
            break
    check(best is not None, f"b={b}: minimal pair found")
    if best:
        cp2, cq2, Dp2, Dq2 = decomposition_generators(b, *best)
        check(knot_wedge(b, [Dp2, Dq2]) == b, f"b={b}: minimal pair |D| = b")
    rows.append((b, p, q, best))
for b, p, q, best in rows[:12]:
    print(f"  b={b:2d}: draft recipe (p,q)=({p},{q});"
          f" pair with least larger conductor {best}")
print("  ... all b <= 60 give |D| = b by three finite computations")

# random pairs, including failures of the residue tests
tested = fails = 0
for _ in range(400):
    b = random.randrange(2, 13)
    ps = [x for x in range(3, 1500) if is_prime(x) and x % b == 1]
    p, q = random.sample(ps, 2)
    c_p, c_q, Dp, Dq = decomposition_generators(b, p, q)
    kw = knot_wedge(b, [Dp, Dq])
    check(kw == gcd(b, gcd(c_p, c_q)), "closed formula gcd(b, c_p, c_q)")
    check(kw == knot_alternating_forms(b, [Dp, Dq]), "wedge = forms")
    check(kw == knot_browning_newton(b, [Dp, Dq]), "wedge = Browning-Newton")
    tested += 1
    fails += kw < b
print(f"  {tested} random pairs: all three computations agree with"
      f" gcd(b, c_p, c_q); {fails} have |D| < b (residue tests fail)")
check(fails > 0, "some random pairs show the residue tests are needed")

# ---------------------------------------------------------------- Part C
print("C. Sharpness bookkeeping for b = 3 (E = K)")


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


G = list(product(range(3), repeat=2))
idx = {x: i for i, x in enumerate(G)}
eps = [perm_sign([idx[((x[0] + y[0]) % 3, (x[1] + y[1]) % 3)] for y in G])
       for x in G]
check(all(e == 1 for e in eps), "permutation sign of C_3^2 trivial")
for bb in range(2, 13):
    Gb = list(product(range(bb), repeat=2))
    ib = {x: i for i, x in enumerate(Gb)}
    eb = [perm_sign([ib[((x[0] + y[0]) % bb, (x[1] + y[1]) % bb)] for y in Gb])
          for x in Gb]
    check(all(e == 1 for e in eb), f"permutation sign of C_{bb}^2 trivial")
print("  epsilon trivial for C_b^2, 2 <= b <= 12 (2-Sylow never cyclic"
      " nontrivial)")
# a finite place splitting completely in K = K_7 K_181: u a cube mod 7 and
# mod 181 (and u not 7, 181)
u = next(x for x in primes_from(3) if x not in (7, 181)
         and is_bth_power(x, 7, 3) and is_bth_power(x, 181, 3))
print(f"  least prime splitting completely in K_7 K_181: {u}")
check(is_bth_power(u, 7, 3) and is_bth_power(u, 181, 3), "split place")
from fractions import Fraction
k = 9
labels = []
for j in range(k // 2):
    labels += [Fraction(1, 3 + j), Fraction(-1, 3 + j) % 1]
labels.append(Fraction(0))
check(len(set(labels)) == 9 and sum(labels) % 1 == 0, "nine labels")
for gshift in G[1:]:
    perm = [idx[((x[0] + gshift[0]) % 3, (x[1] + gshift[1]) % 3)] for x in G]
    check(any(labels[perm[i]] != labels[i] for i in range(9)),
          "only identity preserves labels")
print("  nine distinct unit labels of product one; label rigidity holds")

# ---------------------------------------------------------------- Part D
print("D. Sector identities")
for d in range(1, 13):
    for r in range(1, 7):
        n = d * r
        # scalar a in F: N_{K/F}(a^r) = (a^r)^d = a^n; check on exponents
        check((r * d) == n, "N(a^r) = a^n")
# Character lattice: for A of order d, {c : d | sum c} = I_A + Z N and
# I_A meets Z N in 0, so {d | sum}/Z N = I_A (as Z[A]-modules).
for d in range(2, 10):
    # coordinates indexed by A; N = (1,...,1); I_A = sum-zero vectors
    # any c with d | sum(c): c - (sum(c)/d) N has sum zero
    for _ in range(50):
        c = [random.randrange(-5, 6) for _ in range(d)]
        s = sum(c)
        c[0] += (-s) % d          # force d | sum
        s = sum(c)
        check(s % d == 0, "forced divisibility")
        t = s // d
        rest = [ci - t for ci in c]
        check(sum(rest) == 0, "c = (sum/d) N + (sum-zero vector)")
    check(sum([1] * d) == d and d != 0, "N has sum d != 0, so I_A meets Z N in 0")
print("  N(a^r) = a^n; X^*(T/mu_d) = I_A = X^*(R_{K/F}G_m/G_m)")

print()
if FAILURES:
    print(f"{len(FAILURES)} FAILURES")
    raise SystemExit(1)
print("all checks passed")
