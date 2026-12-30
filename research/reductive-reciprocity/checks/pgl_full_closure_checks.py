#!/usr/bin/env python3
"""Finite sanity checks for PGL-FULL-CLOSURE.md.

These checks support the elementary lemmas in the dossier. They are not
part of the proof.

1. Centered-string uniqueness (Lemma 3.6). A multiset of half-integral
   exponents is a union of centered strings S_m = {(m-1)/2 - j} in at most
   one way.
2. Trivial component groups (Lemma 3.5). Consider a semisimple parameter
   that is a sum of irreducibles of dimensions d_i with multiplicities
   m_i. Its centralizer in SL_n has component group mu_g, g = gcd(d_i),
   and the scalars mu_n surject onto it. This is checked on finite-order
   points of the torus of block determinants.
3. Local reducibility arithmetic used in diagnostics D1 and D3.
4. C-algebraic shift (Theorem D): delta_PGL_n + (n-1)/2 is integral, with
   sum n(n-1)/2.
5. C-group (Theorem D(iii)): on scalar points, the map
   (SL_n x G_m)/<((-1)^(n-1), -1)> -> GL_n x G_m, [g, mu] -> (mu^(n-1) g, mu^2),
   has kernel exactly <((-1)^(n-1), -1)>. Its image satisfies
   det = s^(n(n-1)/2). This is checked on roots of unity.

Run: python3 pgl_full_closure_checks.py
"""
from fractions import Fraction as Fr
from itertools import combinations_with_replacement, product
from math import gcd
from functools import reduce
from collections import Counter


# 1. centered strings -------------------------------------------------------
def string(m):
    return [Fr(m - 1, 2) - j for j in range(m)]


def exps(strings):
    c = Counter()
    for m in strings:
        c.update(string(m))
    return frozenset(c.items())


def check_centered_strings(max_total=14):
    seen = {}
    count = 0
    for k in range(1, max_total + 1):
        for combo in combinations_with_replacement(range(1, max_total + 1), k):
            if sum(combo) > max_total:
                continue
            key = exps(combo)
            if key in seen:
                assert seen[key] == combo, (seen[key], combo)
            seen[key] = combo
            count += 1
    # also check the explicit inversion formula
    for combo, key in ((c, k) for k, c in seen.items()):
        cnt = dict(key)
        rec = []
        top = max(combo)
        for m in range(1, top + 2):
            e = Fr(m - 1, 2)
            nxt = Fr(m + 1, 2)
            mult = cnt.get(e, 0) - cnt.get(nxt, 0)
            rec += [m] * mult
        assert sorted(rec) == sorted(combo), (combo, rec)
    return count


# 2. component groups ---------------------------------------------------------
def check_component_groups(max_n=9, N=None):
    """Torus of block determinants s_i in G_m, constraint prod s_i^{d_i} = 1.

    Work in mu_N^k with N a multiple of everything in sight. Points of the
    identity component have prod s_i^{d_i/g} = 1. The claim is that every
    point of the kernel is (scalar zeta in mu_n) * (identity-component
    point), where the scalar zeta acts as s_i = zeta^{m_i}.
    Exponents are kept additively in Z/N.
    """
    tested = 0
    for n in range(1, max_n + 1):
        # partitions of n into d_i * m_i with distinct (d_i) labels allowed repeated
        shapes = set()

        def rec(rem, start, acc):
            if rem == 0:
                shapes.add(tuple(acc))
                return
            for d in range(1, rem + 1):
                for m in range(1, rem // d + 1):
                    if (d, m) >= start:
                        rec(rem - d * m, (d, m), acc + [(d, m)])

        rec(n, (0, 0), [])
        for shape in shapes:
            if len(shape) > 3:
                continue  # keep brute force small
            ds = [d for d, _ in shape]
            ms = [m for _, m in shape]
            g = reduce(gcd, ds)
            NN = n * g * 2 if N is None else N
            ker = [s for s in product(range(NN), repeat=len(shape))
                   if sum(si * di for si, di in zip(s, ds)) % NN == 0]
            comp0 = {s for s in ker
                     if sum(si * (di // g) for si, di in zip(s, ds)) % NN == 0}
            scal = {tuple((z * (NN // n) * mi) % NN for mi in ms) for z in range(n)}
            gen = {tuple((a + b) % NN for a, b in zip(s0, z))
                   for s0 in comp0 for z in scal}
            assert set(ker) == gen, (n, shape)
            # component group of the kernel has order g at finite level N
            assert len(ker) == g * len(comp0), (n, shape, len(ker), len(comp0), g)
            tested += 1
    return tested


# 3. local reducibility -------------------------------------------------------
def padic_gl2_reducible(a, b):
    """Ind(|.|^a x |.|^b) of GL_2(Q_p), a, b real: reducible iff |a-b| = 1."""
    return abs(a - b) == 1


def real_gl2_reducible(s, e):
    """Ind(mu_1 x mu_2) of GL_2(R) with mu_1/mu_2 = |x|^s sgn(x)^e (e in {0,1}).
    Reducible iff mu_1/mu_2 = x^p sgn(x) for a nonzero integer p, i.e. s = p
    and e = p + 1 mod 2."""
    return s == int(s) and s != 0 and (e - (int(s) + 1)) % 2 == 0


def check_local():
    # D1: PGL_2, Pi = |.| boxplus |.|^{-1}: irreducible at p and at infinity
    assert not padic_gl2_reducible(1, -1)
    assert not real_gl2_reducible(2, 0)
    # trivial rep of PGL_2: Ind(|.|^{1/2} x |.|^{-1/2}) reducible (sanity)
    assert padic_gl2_reducible(Fr(1, 2), Fr(-1, 2))
    assert real_gl2_reducible(1, 0)  # |x| = x sgn(x)
    # D3: PGL_3 trivial rep, exponents (1, 0, -1): adjacent pairs reducible
    for a, b in ((1, 0), (0, -1)):
        assert padic_gl2_reducible(a, b)
        assert real_gl2_reducible(a - b, 0)
    # L-algebraic PGL_2 Borel data over Q: omega_inf = |.|^s sgn^e with s in Z,
    # ratio omega^2 = |.|^{2s}: never reducible at the real place
    for s in range(-6, 7):
        assert not real_gl2_reducible(2 * s, 0)
    return True


# 4. C-algebraic shift --------------------------------------------------------
def check_c_algebraic(max_n=24):
    for n in range(1, max_n + 1):
        delta = [Fr(n - 1, 2) - i for i in range(n)]
        shifted = [x + Fr(n - 1, 2) for x in delta]
        assert all(x.denominator == 1 for x in shifted)
        assert sum(shifted) == Fr(n * (n - 1), 2)
        # delta itself is integral iff n odd (L-alg = C-alg exactly then)
        assert all(x.denominator == 1 for x in delta) == (n % 2 == 1)
        # eps^{n(n-1)/2} is an n-th power of an integral twist iff n odd
        assert ((n * (n - 1) // 2) % n == 0) == (n % 2 == 1)
    return True


# 5. C-group ------------------------------------------------------------------
def check_c_group(max_n=10, N=None):
    """Points are (zeta, mu) with zeta a scalar in SL_n (zeta^n = 1) and mu in
    mu_N, written additively in Z/N. The map is (zeta, mu) -> (mu^(n-1) zeta,
    mu^2). Its kernel must be {(1, 1), ((-1)^(n-1), -1)}."""
    for n in range(1, max_n + 1):
        NN = 4 * n if N is None else N
        half = NN // 2  # -1 in additive notation
        e = (half * (n - 1)) % NN  # (-1)^(n-1)
        ker = set()
        for z in range(NN):
            if (n * z) % NN:
                continue  # zeta^n != 1: not in SL_n
            for m in range(NN):
                if ((n - 1) * m + z) % NN == 0 and (2 * m) % NN == 0:
                    ker.add((z, m))
        assert ker == {(0, 0), (e, half)}, (n, ker)
        # image condition: det(mu^(n-1) g) = mu^(n(n-1)) = (mu^2)^(n(n-1)/2)
        for m in range(NN):
            assert (n * (n - 1) * m) % NN == (2 * m * (n * (n - 1) // 2)) % NN
    return True


if __name__ == "__main__":
    print("centered-string decompositions checked:", check_centered_strings())
    print("component-group shapes checked:", check_component_groups())
    print("local reducibility checks:", check_local())
    print("C-algebraic shift checks:", check_c_algebraic())
    print("C-group kernel checks:", check_c_group())
    print("all checks passed")
