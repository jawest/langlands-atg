#!/usr/bin/env python3
"""Exact finite controls for INNER-TYPE-A-RECIPROCITY.md. Standard library only, exact arithmetic.

These check the local combinatorics used in the note. They do not check any global or arithmetic step.

(1) Badulescu's intrinsic formula (inner-gl-speh.md, (5)-(6)), in the (Jordan length, centre) model:
    (a) the Frobenius-semisimple Weil parts of the split and intrinsic parameters agree;
    (b) rank(N_int^j) >= rank(N_split^j) for every j, strictly at j = b for a changed block;
    (c) consequently the gl_n-centralizer dimension strictly drops at every place with K_v > 1,
        including multi-block and repeated-type configurations (Lemma 4.3 of the note).
(2) Dominance: along the dominance order, the centralizer dimension sum((lambda*)_i^2) strictly
    decreases (strict Schur convexity), and it agrees with sum_{a,b} min(lambda_a, lambda_b).
(3) The Jordan type of ad(N) on gl_n determines the Jordan type of N (sl_2 characters), for all
    partitions of n <= 12.
(4) Kummer repair at quaternion places (Proposition 4.6): for s = 2, b odd, k = 2h, the intrinsic
    blocks equal the blocks of (S_b (x) S_2) twisted by nu^{2y}, y in X_h. Controls: this fails
    for b even (unchanged blocks) and for most configurations with s = 3.
(5) Real places (Lemma 3.5): with essential temperedness and integral differences, a character
    occurs iff the mean exponent occurs. A non-tempered control (the trivial representation of
    GL_2(R)) shows that temperedness cannot be dropped.
"""
from fractions import Fraction as Fr
from collections import Counter
from itertools import product

HALF = Fr(1, 2)


def X(k):
    """Centred string {-(k-1)/2, ..., (k-1)/2}."""
    return [Fr(-(k - 1), 2) + i for i in range(k)]


def split_blocks(p, b, k):
    """Split parameter of u(delta, k), delta = St_b(sigma), dim sigma = p: blocks (length, centre), mult p."""
    return Counter({(b, x): p for x in X(k)})


def intrinsic_blocks(p, b, k, s):
    """Intrinsic inner parameter, formula (6) of inner-gl-speh.md; s = d_v / gcd(d_v, p)."""
    if b % s == 0:
        return split_blocks(p, b, k)
    assert k % s == 0, "inadmissible"
    h = k // s
    q, r = divmod(b, s)
    out = Counter()
    for y in X(h):
        for z in X(r):
            out[(s * (q + 1), s * y + z)] += p
        if q > 0:
            for z in X(s - r):
                out[(s * q, s * y + z)] += p
    return out


def weil_part(blocks):
    """Underlying Weil exponents (the norm cocharacter inserted into the Deligne factor)."""
    out = Counter()
    for (c, z), m in blocks.items():
        for x in X(c):
            out[z + x] += m
    return out


def jordan(blocks):
    lam = []
    for (c, _z), m in blocks.items():
        lam += [c] * m
    return sorted(lam, reverse=True)


def rank_power(lam, j):
    return sum(max(c - j, 0) for c in lam)


def conj(lam):
    if not lam:
        return []
    return [sum(1 for c in lam if c > i) for i in range(max(lam))]


def zdim(lam):
    """dim of the gl_n-centralizer of a nilpotent of Jordan type lam."""
    return sum(x * x for x in conj(lam))


def zdim_minsum(lam):
    return sum(min(a, b) for a in lam for b in lam)


def add(*cs):
    out = Counter()
    for c in cs:
        out.update(c)
    return out


def check_local_formula():
    count_changed = count_unchanged = 0
    for dv in range(2, 7):
        for p in range(1, 7):
            s = dv // __import__("math").gcd(dv, p)
            for b in range(1, 10):
                for h in range(1, 4):
                    k = s * h if b % s else h  # admissible lengths
                    sp = split_blocks(p, b, k)
                    it = intrinsic_blocks(p, b, k, s)
                    assert weil_part(sp) == weil_part(it), (dv, p, b, k)
                    ls, li = jordan(sp), jordan(it)
                    assert sum(ls) == sum(li) == p * b * k
                    changed = b % s != 0
                    for j in range(0, max(ls + li) + 1):
                        d = rank_power(li, j) - rank_power(ls, j)
                        assert d >= 0, (dv, p, b, k, j)
                    if changed:
                        assert rank_power(li, b) > rank_power(ls, b)
                        assert zdim(li) < zdim(ls)
                        count_changed += 1
                    else:
                        assert li == ls
                        count_unchanged += 1
    # every block of the intrinsic parameter is relevant (degree divisible by d_v)
    for dv in range(2, 7):
        for p in range(1, 7):
            s = dv // __import__("math").gcd(dv, p)
            for b in range(1, 10):
                if b % s:
                    for (c, _z), _m in intrinsic_blocks(p, b, s, s).items():
                        assert (p * c) % dv == 0
    return count_changed, count_unchanged


def check_multiblock():
    """Several blocks at one place, sharing k, with repeated types: strict drop iff some block changes."""
    import math
    trials = 0
    for dv in (2, 3, 4, 6):
        configs = [(p, b) for p in range(1, 5) for b in range(1, 7)]
        for (p1, b1), (p2, b2) in product(configs, repeat=2):
            s1 = dv // math.gcd(dv, p1)
            s2 = dv // math.gcd(dv, p2)
            ks = [k for k in range(1, 13)
                  if all(bb % ss == 0 or k % ss == 0 for (bb, ss) in ((b1, s1), (b2, s2)))]
            for k in ks[:3]:
                sp = add(split_blocks(p1, b1, k), split_blocks(p2, b2, k))
                it = add(intrinsic_blocks(p1, b1, k, s1), intrinsic_blocks(p2, b2, k, s2))
                assert weil_part(sp) == weil_part(it)
                ls, li = jordan(sp), jordan(it)
                changed = (b1 % s1 != 0) or (b2 % s2 != 0)
                for j in range(max(ls + li) + 1):
                    assert rank_power(li, j) >= rank_power(ls, j)
                assert (zdim(li) < zdim(ls)) == changed
                # J-invariant formula (7a) of inner-gl-speh.md
                J = lambda lam: sum(c * c for c in lam)
                pred = 0
                for (pp, bb, ss) in ((p1, b1, s1), (p2, b2, s2)):
                    rr = bb % ss
                    pred += k * pp * rr * (ss - rr)
                assert J(li) - J(ls) == pred
                trials += 1
    # identical output constituents control from inner-gl-speh.md section 5
    it = add(intrinsic_blocks(1, 3, 2, 2), intrinsic_blocks(1, 5, 2, 2))
    sp = add(split_blocks(1, 3, 2), split_blocks(1, 5, 2))
    assert jordan(sp) == [5, 5, 3, 3] and jordan(it) == [6, 4, 4, 2]
    assert zdim(jordan(it)) < zdim(jordan(sp))
    return trials


def partitions(n, maxpart=None):
    if maxpart is None:
        maxpart = n
    if n == 0:
        yield []
        return
    for first in range(min(n, maxpart), 0, -1):
        for rest in partitions(n - first, first):
            yield [first] + rest


def dominates(mu, lam):
    """mu >= lam in dominance order (same n)."""
    a = b = 0
    for i in range(max(len(mu), len(lam))):
        a += mu[i] if i < len(mu) else 0
        b += lam[i] if i < len(lam) else 0
        if a < b:
            return False
    return True


def check_dominance(nmax=12):
    pairs = 0
    for n in range(1, nmax + 1):
        P = list(partitions(n))
        for lam in P:
            assert zdim(lam) == zdim_minsum(lam)
        for lam, mu in product(P, repeat=2):
            if lam != mu and dominates(mu, lam):
                assert zdim(mu) < zdim(lam), (lam, mu)
                pairs += 1
    return pairs


def ad_type(lam):
    """Jordan type of ad(N) on gl_n via Clebsch-Gordan S_a (x) S_b = sum S_{a+b-1-2i}."""
    out = Counter()
    for a in lam:
        for b in lam:
            for i in range(min(a, b)):
                out[a + b - 1 - 2 * i] += 1
    return tuple(sorted(out.elements(), reverse=True))


def check_ad_determines(nmax=12):
    total = 0
    for n in range(1, nmax + 1):
        seen = {}
        for lam in partitions(n):
            t = ad_type(lam)
            assert t not in seen, (lam, seen[t])
            seen[t] = lam
            total += 1
    return total


def tensor_S2(blocks):
    """(blocks) (x) S_2 by Clebsch-Gordan, centres unchanged."""
    out = Counter()
    for (c, z), m in blocks.items():
        out[(c + 1, z)] += m
        if c > 1:
            out[(c - 1, z)] += m
    return out


def check_kummer():
    ok = 0
    for p in (1, 3, 5):  # s = 2 needs odd p at a quaternion place
        for b in range(1, 12):
            for h in range(1, 5):
                k = 2 * h
                it = intrinsic_blocks(p, b, k, 2)
                kum = Counter()
                for y in X(h):
                    base = Counter({(b, 2 * y): p})
                    kum.update(tensor_S2(base))
                if b % 2:
                    assert it == kum, (p, b, h)
                    ok += 1
                else:
                    assert it != kum and it == split_blocks(p, b, k)
    # s = 3 controls: the naive (x) S_3 repair fails except in degenerate cases
    fails = 0
    for b in range(1, 9):
        if b % 3:
            it = intrinsic_blocks(1, b, 3, 3)
            out = Counter()
            for c in (b + 2, b, b - 2):
                if c > 0:
                    out[(c, Fr(0))] += 1
            if it != out:
                fails += 1
    assert fails >= 4
    return ok, fails


def check_real():
    """Blocks: discrete series D_w (w >= 1) with exponents c +- w/2; characters with exponent c'."""
    n_ok = 0
    for ws in product(range(0, 6), repeat=3):
        Ds = [w for w in ws if w > 0]
        nchar = sum(1 for w in ws if w == 0)
        c = Fr(0)
        ex = []
        for w in Ds:
            ex += [c + Fr(w, 2), c - Fr(w, 2)]
        ex += [c] * nchar
        # integral differences force a common centre and parity of w when characters occur
        diffs_integral = all((a - b2).denominator == 1 for a in ex for b2 in ex)
        if not diffs_integral:
            continue
        mean = sum(ex) / len(ex)
        assert (mean in ex) == (nchar > 0)
        n_ok += 1
    # non-tempered control: trivial rep of GL_2(R), exponents +-1/2: characters but mean not attained
    ex = [HALF, -HALF]
    assert sum(ex) / 2 not in ex
    return n_ok


if __name__ == "__main__":
    ch, un = check_local_formula()
    mb = check_multiblock()
    dom = check_dominance()
    ad = check_ad_determines()
    ku, s3 = check_kummer()
    re = check_real()
    print(f"(1) single blocks: {ch} changed (strict drop), {un} unchanged; multi-block trials {mb}")
    print(f"(2) strict dominance pairs checked: {dom}")
    print(f"(3) partitions with ad-type recovered: {ad}")
    print(f"(4) Kummer repair cases (s=2, b odd): {ku}; s=3 naive-repair failures: {s3}")
    print(f"(5) real configurations: {re}")
    print("ALL CHECKS PASSED")
