#!/usr/bin/env python3
"""Finite checks for even-gspin-extension.md. Python >= 3.8, standard library only.
Run python3 check_even_gspin_extension.py. Do not run with assertions disabled.

These replays check finite algebra and arithmetic data used in the note:
the Clifford volume element, the local square criterion for quadratic
characters, the odd-block and centralizer parity lemmas, the tempered
string lemma, the synchronization count, the elliptic curve 21a1, the
splitting data for the B-block family, and the self-paired parity at
every place type.  They do not check automorphy, descent, transfer or
any local Langlands correspondence.
"""
from fractions import Fraction
from itertools import combinations, product
from math import gcd, isqrt, prod

if not __debug__:
    raise RuntimeError("Run without -O, with assertions enabled.")


# ---------------------------------------------------------------------------
# 1. Clifford algebra of a diagonal form: the volume element z_V.
# ---------------------------------------------------------------------------

def cl_mul(x, y, q):
    """Product in the Clifford algebra of sum q_i x_i^2, basis e_S (bitmask S)."""
    out = {}
    for S, a in x.items():
        for T, b in y.items():
            sign = 1
            # reorder e_S e_T: each i in S passes every j in T with j < i
            for i in range(len(q)):
                if S >> i & 1:
                    sign *= (-1) ** bin(T & ((1 << i) - 1)).count("1")
            coeff = a * b * sign
            for i in range(len(q)):
                if S >> i & 1 and T >> i & 1:
                    coeff *= q[i]
            U = S ^ T
            out[U] = out.get(U, 0) + coeff
    return {k: v for k, v in out.items() if v != 0}


def cl_vec(v):
    return {1 << i: Fraction(c) for i, c in enumerate(v) if c}


def reversion(x):
    """Main anti-automorphism e_{i1}...e_{ik} -> e_{ik}...e_{i1}."""
    out = {}
    for S, a in x.items():
        k = bin(S).count("1")
        out[S] = a * (-1) ** (k * (k - 1) // 2)
    return out


def check_volume_element():
    forms = {
        2: (1, -1, 1, -21),
        3: (1, -1, 1, -1, 1, -21),
        4: (1, -1, 1, -1, 1, -1, 3, -7),
    }
    for n, q in forms.items():
        q = tuple(Fraction(c) for c in q)
        z = {(1 << (2 * n)) - 1: Fraction(1)}
        disc = prod(q)
        # z^2 = (-1)^n prod q_i, a scalar in the connected center
        assert cl_mul(z, z, q) == {0: (-1) ** n * disc}
        # Clifford norm nu(z) = z^t z = prod q_i
        assert cl_mul(reversion(z), z, q) == {0: disc}
        # z anticommutes with V, hence commutes with the even algebra
        for i in range(2 * n):
            e = cl_vec([1 if j == i else 0 for j in range(2 * n)])
            zv, vz = cl_mul(z, e, q), cl_mul(e, z, q)
            assert zv == {k: -c for k, c in vz.items()}
        for i, j in combinations(range(2 * n), 2):
            eij = {(1 << i) | (1 << j): Fraction(1)}
            assert cl_mul(z, eij, q) == cl_mul(eij, z, q)
        # a rational reflection u(.)u^{-1}, u anisotropic, sends z to -z
        for u in ([1] + [0] * (2 * n - 1), [1, 2] + [0] * (2 * n - 2), [0] * (2 * n - 1) + [1]):
            uu = cl_vec(u)
            nu = cl_mul(uu, uu, q)[0]
            assert nu != 0
            uinv = {k: c / nu for k, c in uu.items()}
            assert cl_mul(cl_mul(uu, z, q), uinv, q) == {k: -c for k, c in z.items()}
    print("Clifford: z_V central in C^+, z_V v = -v z_V, z_V^2 = (-1)^n disc, "
          "reflections send z_V to -z_V (n = 2, 3, 4).")


# ---------------------------------------------------------------------------
# 2. Local square criterion for even quadratic Dirichlet characters.
# ---------------------------------------------------------------------------

def factor(n):
    out, p = [], 2
    while p * p <= n:
        while n % p == 0:
            out.append(p)
            n //= p
        p += 1
    if n > 1:
        out.append(n)
    return out


def kronecker(a, n):
    """Kronecker symbol (a/n) for n > 0."""
    result = 1
    for p in factor(n):
        if p == 2:
            if a % 2 == 0:
                return 0
            result *= 1 if a % 8 in (1, 7) else -1
        else:
            r = pow(a % p, (p - 1) // 2, p)
            if r == 0:
                return 0
            result *= 1 if r == 1 else -1
    return result


def nonsquare_places(d):
    """S = {v : chi_{d,v}(-1) = -1} for a fundamental discriminant d = 1 mod 4."""
    assert d % 4 == 1 and len(set(factor(abs(d)))) == len(factor(abs(d)))
    S = [p for p in factor(abs(d)) if p % 4 == 3]
    if d < 0:
        S.append("inf")
    return S


def crt_lift(x, m, M):
    """The residue mod M that is x mod m and 1 mod M/m (gcd(m, M/m) = 1)."""
    rest = M // m
    for y in range(x, M, m):
        if y % rest == 1 % rest:
            return y
    raise AssertionError


def unit_group_chars(M):
    """All characters of (Z/M)^*, as dicts a -> value in Q/Z, built from an
    explicit decomposition into cyclic factors (prime powers, and -1, 5 at 8)."""
    gens = []
    for p in sorted(set(factor(M))):
        e = factor(M).count(p)
        m = p ** e
        if p == 2:
            assert e == 3
            gens += [(crt_lift(m - 1, m, M), 2), (crt_lift(5, m, M), 2)]
        else:
            g = next(g for g in range(2, m) if gcd(g, p) == 1 and
                     all(pow(g, (p - 1) * p ** (e - 1) // r, m) != 1 for r in set(factor((p - 1) * p ** (e - 1)))))
            gens.append((crt_lift(g, m, M), (p - 1) * p ** (e - 1)))
    elements = {}
    for js in product(*[range(k) for _, k in gens]):
        a = prod(pow(g, j, M) for (g, _), j in zip(gens, js)) % M
        assert a not in elements
        elements[a] = js
    assert len(elements) == sum(1 for a in range(1, M) if gcd(a, M) == 1)
    chars = []
    for exps in product(*[range(k) for _, k in gens]):
        chars.append({a: sum(Fraction(x * j, k) for x, j, (_, k) in zip(exps, js, gens)) % 1
                      for a, js in elements.items()})
    return chars


def is_square_character(d):
    """Is the primitive quadratic character chi_d a square of a Dirichlet character?"""
    M = 8 * prod(set(factor(abs(d))))
    target = {a: Fraction(0) if kronecker(d, a) == 1 else Fraction(1, 2)
              for a in range(1, M) if gcd(a, M) == 1}
    for ch in unit_group_chars(M):
        if all((2 * ch[a]) % 1 == target[a] for a in target):
            return True
    return False


def check_square_criterion():
    table = {5: [], 13: [], 65: [], 21: [3, 7], 105: [3, 7],
             4389: [3, 7, 11, 19], -3: [3, "inf"], -7: [7, "inf"]}
    for d, S in table.items():
        assert nonsquare_places(d) == S
        assert len(S) % 2 == 0  # product formula
    for d in (5, 13, 65, 21, 105, -3, -7):
        assert is_square_character(d) == (nonsquare_places(d) == [])
    print("Square criterion: chi_d is a square iff chi_{d,v}(-1) = 1 at every v; "
          "S(21) = {3,7}, S(4389) = {3,7,11,19}.")


# ---------------------------------------------------------------------------
# 3. Odd blocks force square multipliers; similitude centralizer parity.
# ---------------------------------------------------------------------------

def check_parity_lemmas():
    # det(r)^2 = mu^d for an irreducible mu-orthogonal block of dimension d.
    # For odd d, mu = (det r * mu^{-(d-1)/2})^2.  Check on exponent bookkeeping in Z/N.
    N = 24
    for d in range(1, 12, 2):
        for mu in range(N):
            for D in range(N):
                if (2 * D - d * mu) % N == 0:
                    root = (D - (d - 1) // 2 * mu) % N
                    assert (2 * root - mu) % N == 0
    # Centralizer of a multiplicity-free sum of blocks of dims m_i in GO:
    # scalars x_i with x_i^2 = mu, orientation sign prod (x_i/sqrt mu)^{m_i}.
    for dims in [(2, 2), (4, 2, 2), (3, 1), (6, 2), (5, 3), (2, 2, 2, 2), (1, 1, 2)]:
        signs = {prod(e ** m for e, m in zip(es, dims)) for es in product((1, -1), repeat=len(dims))}
        splits = signs == {1}
        assert splits == all(m % 2 == 0 for m in dims)
    print("Parity: odd-dimensional mu-orthogonal blocks force mu square; "
          "a GO-class splits into two GSO-classes iff every block is even.")


# ---------------------------------------------------------------------------
# 4. Tempered string lemma.
# ---------------------------------------------------------------------------

def exponents(strings):
    out = []
    for a in strings:
        out += [Fraction(a - 1 - 2 * j, 2) for j in range(a)]
    return tuple(sorted(out))


def partitions(n, largest=None):
    if largest is None:
        largest = n
    if n == 0:
        yield ()
        return
    for k in range(min(n, largest), 0, -1):
        for rest in partitions(n - k, k):
            yield (k,) + rest


def check_strings():
    for n in range(1, 13):
        seen = {}
        for p in partitions(n):
            key = exponents(p)
            assert key not in seen, (p, seen[key])
            seen[key] = p
    print("Strings: a multiset of centered strings S_a (total dim <= 12) is "
          "determined by its exponent multiset.")


# ---------------------------------------------------------------------------
# 5. Synchronization count.
# ---------------------------------------------------------------------------

def candidate_classes(nonsquare, moving_square):
    places = list(nonsquare) + list(moving_square)
    out = []
    for e in product((0, 1), repeat=len(places)):
        # full central characters are automorphic: parity on the nonsquare places
        if sum(e[: len(nonsquare)]) % 2 == 0:
            out.append(e)
    orbits = {min(e, tuple(1 - x for x in e)) for e in out}
    return len(out), len(orbits)


def check_sync():
    assert candidate_classes([3, 7], []) == (2, 1)
    assert candidate_classes([3, 7, 11, 19], []) == (8, 4)
    assert candidate_classes([3, 7], ["v1"]) == (4, 2)
    assert candidate_classes([3, 7], ["v1", "v2"]) == (8, 4)
    print("Sync: |S|=2 with no moving square place leaves one theta-orbit; "
          "|S|=4 leaves 4 orbits, each moving square place doubles the count.")


# ---------------------------------------------------------------------------
# 6. The elliptic curve 21a1 and the splitting data.
# ---------------------------------------------------------------------------

def curve_invariants(a1, a2, a3, a4, a6):
    b2 = a1 * a1 + 4 * a2
    b4 = 2 * a4 + a1 * a3
    b6 = a3 * a3 + 4 * a6
    b8 = a1 * a1 * a6 + 4 * a2 * a6 - a1 * a3 * a4 + a2 * a3 * a3 - a4 * a4
    disc = -b2 * b2 * b8 - 8 * b4 ** 3 - 27 * b6 * b6 + 9 * b2 * b4 * b6
    c4 = b2 * b2 - 24 * b4
    c6 = -b2 ** 3 + 36 * b2 * b4 - 216 * b6
    return disc, c4, c6


def ap(p, a):
    a1, a2, a3, a4, a6 = a
    count = 0
    for x in range(p):
        for y in range(p):
            if (y * y + a1 * x * y + a3 * y - x ** 3 - a2 * x * x - a4 * x - a6) % p == 0:
                count += 1
    return p - count  # #E(F_p) = p + 1 - a_p, affine count + 1


def legendre(a, p):
    r = pow(a % p, (p - 1) // 2, p)
    return 0 if r == 0 else (1 if r == 1 else -1)


def check_curve_and_fields():
    A = (1, 0, 0, -4, -1)  # Cremona 21a1
    disc, c4, c6 = curve_invariants(*A)
    assert disc == 3 ** 4 * 7 ** 2 == 3969
    assert c4 == 193 and c4 % 3 and c4 % 7  # multiplicative at 3 and 7
    assert set(factor(disc)) == {3, 7}       # good reduction elsewhere
    # j = c4^3/disc is not integral at 3, so 21a1 has no CM
    assert (c4 ** 3) % 3 != 0
    # split or nonsplit multiplicative: a_p = +-1 at p | 21
    a3, a7 = ap(3, A), ap(7, A)
    assert a3 in (1, -1) and a7 in (1, -1)
    # a_p^2 != 2p: no unramified place where alpha/beta = +-i
    for p in [p for p in range(5, 200) if all(p % d for d in range(2, isqrt(p) + 1)) and p not in (3, 7)]:
        t = ap(p, A)
        assert t * t <= 4 * p and t * t != 2 * p
    # splitting of 2,3,5,7,11,173,337 in E = Q(sqrt 21), D = Q(sqrt 337), D' = Q(sqrt 7077)
    D, Dp = 337, 21 * 337
    assert Dp == 7077
    assert legendre(D, 3) == 1 and legendre(D, 7) == 1      # 3, 7 split in D
    assert 21 % 8 == 5 and Dp % 8 == 5 and D % 8 == 1        # 2: inert in E, D'; split in D
    assert legendre(21, 5) == 1 and legendre(D, 5) == -1     # 5 split in E, inert in D
    assert legendre(21, 11) == -1 and legendre(D, 11) == -1 and legendre(Dp, 11) == 1
    assert legendre(21, 173) == 1 and legendre(D, 173) == 1  # s = 173 splits in E, D
    assert legendre(21, 337) == 1 and D % 84 == 1           # r = 337 splits in E
    print(f"21a1: disc = 3^4 7^2, c4 = 193, a_3 = {a3}, a_7 = {a7}; "
          "multiplicative exactly at 3, 7; splitting data checked.")


# ---------------------------------------------------------------------------
# 7. Self-paired parity of B = Ad(rho_A) (x) P_D together with P_D'.
# ---------------------------------------------------------------------------

def check_block_parity():
    """Model unitary characters at a square place as elements of Z/N (additively),
    with the multiplier omega_v = 0.  A slot c is self-paired iff 2c = 0."""
    N = 8

    def odd_selfpaired(slots):
        out = []
        for c in set(slots):
            if (2 * c) % N == 0 and slots.count(c) % 2 == 1:
                out.append(c)
        return sorted(out)

    half = N // 2
    for t in range(N):                      # Ad(rho_A) = (t, 0, -t)
        ad = [t % N, 0, (-t) % N]
        # place split in E and D (hence D'): P_D = (l, -l), P_D' = (l', -l')
        for l, lp in product(range(N), repeat=2):
            slots = [(a + x) % N for a in ad for x in (l, -l)] + [lp % N, (-lp) % N]
            assert odd_selfpaired(slots) == []
        # place split in E, inert in D and D': P_D = (mu, mu+half), P_D' = (mu', mu'+half)
        for mu, mup in product((0, half), repeat=2):
            slots = [(a + x) % N for a in ad for x in (mu, mu + half)] + [mup, (mup + half) % N]
            assert odd_selfpaired(slots) == []
        # place 337: both planes 1 + gamma_r
        slots = [(a + x) % N for a in ad for x in (0, half)] + [0, half]
        assert odd_selfpaired(slots) == []
    print("Parity: B + P_D' has even self-paired multiplicities at every split place type.")


def check_no_selfpaired_slot_in_test_family():
    """For the GSpin_8 test family B + P_D': at a place split in E, D, D' with
    lambda_w of exact order 4 and lambda'_w with 2 lambda'_w != 0, and t with
    2t + l != 0 (a_p^2 != 2p), there is no self-paired slot, so the local
    factor moves under theta."""
    N = 8
    l = 2  # order-4 value in Z/8
    for t in range(N):
        if (2 * (t + l)) % N == 0 or (2 * (-t + l)) % N == 0:
            continue
        for lp in range(N):
            if (2 * lp) % N == 0:
                continue
            ad = [t, 0, (-t) % N]
            slots = [(a + x) % N for a in ad for x in (l, -l)] + [lp, (-lp) % N]
            assert all((2 * c) % N for c in slots)
    print("Test family: Frobenius configurations with no self-paired slot exist "
          "(lambda_w of order 4, lambda'_w not of order <= 2).")


def check_quartic_twist_prime():
    """The auxiliary prime s' = 41 for the test family: s' = 1 mod 4 splits in
    E, D and D', and the residue ratios of u' = 673 + 8 sqrt(7077) and
    z = 337 + 4 sqrt(7077) at the two places above s' are fourth powers, so the
    anticyclotomic quartic twist kills the units and keeps lambda'_r = 1."""
    s, Dp = 41, 7077
    assert s % 4 == 1 and all(legendre(x, s) == 1 for x in (21, 337, Dp))
    assert 673 ** 2 - Dp * 8 ** 2 == 1 and 337 ** 2 - Dp * 4 ** 2 == 337
    w = next(x for x in range(s) if (x * x - Dp) % s == 0)
    for a, b in ((673, 8), (337, 4)):
        x1, x2 = (a + b * w) % s, (a - b * w) % s
        assert x1 and x2
        ratio = x1 * pow(x2, -1, s) % s
        assert pow(ratio, (s - 1) // 4, s) == 1
    # 41 is the least prime with these properties
    assert all(not (p % 4 == 1 and all(p % d for d in range(2, isqrt(p) + 1))
                    and all(legendre(x, p) == 1 for x in (21, 337, Dp))
                    and all(pow((a + b * v) * pow((a - b * v) % p, -1, p) % p, (p - 1) // 4, p) == 1
                            for a, b in ((673, 8), (337, 4))
                            for v in [next(x for x in range(p) if (x * x - Dp) % p == 0)]))
               for p in range(5, 41))
    print("Quartic twist: s' = 41 splits in E, D, D' and kills u', z; it is the least such prime.")


if __name__ == "__main__":
    check_volume_element()
    check_square_criterion()
    check_parity_lemmas()
    check_strings()
    check_sync()
    check_curve_and_fields()
    check_block_parity()
    check_no_selfpaired_slot_in_test_family()
    check_quartic_twist_prime()
    print("All even GSpin extension checks passed.")
