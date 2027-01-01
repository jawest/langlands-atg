"""Exact finite checker for E8-COMPOSITE-ALIGNMENT.md.

    python3 -I check_e8_composite_alignment.py            # default primes
    python3 -I check_e8_composite_alignment.py 13 17      # chosen primes

Setting.  G = AGL(1,p) = U x| H, H = C_n with n = p-1, acting on the roots of
X^p - 2; K = Q(2^(1/p)), B = Q(zeta_p), L = KB.  For each e | n let H_e be the
subgroup of order e, B_e = B^{H_e} and KB_e = L^{H_e}.  Every subfield of L is
conjugate to exactly one of these.  B_e is totally real iff e is even.

Unknown counts (pinned multiplicities, conjugation invariant):
    X(k) = m(KB_k)  (X(1) = M = m_L,  X(2) = x = m_{KB^+},  X(n) = m_K)
    Y(k) = m(B_k)   (Y(1) = R = m_B,  Y(k) = 1 for even k,  Y(n) = m_Q = 1)

Trace law (cyclic deck traces, XXVI.A Lemma 11.1), used as an input:
  * on V (over L, dim M): translations have trace R, and an element of H of
    order k has trace X(k);
  * on the separate space over KB_e (dim X(e)): an element of order j of
    H/H_e = Gal(KB_e/K) has trace X(ej);
  * on the separate space over B_e (dim Y(e)): an element of order j of
    H/H_e = Gal(B_e/Q) has trace Y(ej).
Each must be an honest character.  No lower space is identified with
invariants upstairs.

Gram and transport law (the transported-pair input): there is w in V^G with
|w|^2 = M, and an H-fixed column v with |v|^2 = x, <w,v> = x and <v,gv> = 1
for g outside H.  Then |P_G v|^2 = (x+p-1)/p, and b >= 1 copies of W if x > 1.
Mean alignment: P_G v is proportional to w, i.e.  M (x+p-1) = p x^2.
Absence: m_K = X(n) = 0.

Completeness.  Alignment forces D = x+p-1 to divide p(p-1)^2, so the
candidate list (x, M) is finite.  For each candidate:
  * The residue of S = dim V^U mod n reachable by the lower-space system is
    computed exactly.  Odd-level unknowns matter only modulo n, and all
    positivity can be met by lifting, so a residue mismatch is a proof of
    infeasibility.
  * If the residue is reachable, an explicit witness is searched for.  It is
    accepted only after a full independent verification of every trace,
    character and Gram condition.
  * If no witness is found, an exhaustive search within the rigorous bounds
    X(k) <= dim V^U <= M - (p-1) and Y(k) <= R decides the candidate.
Nothing here checks an analytic or arithmetic identity.
"""
import sys
from fractions import Fraction as Fr
from functools import lru_cache
from math import gcd
from itertools import product


def divisors(n):
    return [d for d in range(1, n + 1) if n % d == 0]


def mobius(n):
    r, k = 1, 2
    while k * k <= n:
        if n % k == 0:
            n //= k
            if n % k == 0:
                return 0
            r = -r
        k += 1
    return -r if n > 1 else r


@lru_cache(maxsize=None)
def ram(q, s):
    """Ramanujan sum: sum of zeta_q^(s*u) over u coprime to q."""
    return sum(mobius(q // d) * d for d in divisors(q) if s % d == 0)


def phi(n):
    return sum(1 for u in range(1, n + 1) if gcd(u, n) == 1)


def mults(m, f):
    """Multiplicity of chi_s, for s = m/d' (one per order d'), of the rational
    class function on C_m with value f[j] at elements of order j (j | m)."""
    out = {}
    for dp in divisors(m):
        s = m // dp
        tot = sum(f[j] * ram(j, s) for j in divisors(m))
        if tot % m:
            return None
        out[dp] = tot // m
    return out


def is_character(m, f):
    mu = mults(m, f)
    return mu is not None and all(v >= 0 for v in mu.values())


def progression(m, f_rest):
    """Values f1 making (f1, f_rest) a character of C_m: returns (residue mod m,
    minimal value), or None.  f_rest[j] is given for j | m, j > 1."""
    Ts = []
    for dp in divisors(m):
        s = m // dp
        Ts.append(sum(f_rest[j] * ram(j, s) for j in divisors(m) if j > 1))
    res = {(-T) % m for T in Ts}
    if len(res) != 1:
        return None
    r = res.pop()
    low = max(max(-T for T in Ts), 0)
    low += (r - low) % m
    return r, low


# ------------------------------------------------------------------ model verification
def verify(p, X, Y, b, nd):
    """Independent check of a full model: V's character from nd (multiplicities
    per character order) and b copies of W, all lower spaces, the Gram law
    and alignment.  Raises on failure."""
    n = p - 1
    D = divisors(n)
    S = sum(nd[d] * phi(d) for d in D)
    M = S + n * b
    # traces of V at elements of H of order k > 1
    for k in D:
        if k == 1:
            continue
        tr = sum(nd[d] * ram(d, n // k) for d in D)       # W has trace 0 off translations
        assert tr == X[k], (k, tr, X[k])
    assert X[1] == M and X[n] == 0
    R = S - b
    assert R == Y[1] and R >= 1
    for e in D:                                              # lower spaces
        m = n // e
        if e > 1:
            assert is_character(m, {j: X[e * j] for j in divisors(m)}), ("KB", e)
        assert is_character(m, {j: Y[e * j] for j in divisors(m)}), ("B", e)
        if e % 2 == 0:
            assert Y[e] == 1
    assert Y[n] == 1
    x = X[2]
    assert nd[1] >= 1 and (b >= 1 or x <= 1)
    assert M * (x + p - 1) == p * x * x                      # alignment
    # Gram model: w = sqrt(M) e0, v = (x/M) w + c * (H-fixed unit vector of one W)
    v0 = Fr(x * x, M)
    v1 = Fr((p - 1) * (x - 1), p)
    assert v0 + v1 == x and v0 - v1 / (p - 1) == 1           # |v|^2 = x, <v,gv> = 1 off H
    assert v0 == Fr(x + p - 1, p)                            # |P_G v|^2 and alignment
    return M, R


# ------------------------------------------------------------------ B side
def b_side(p, R, exhaustive_cap):
    """Is there a system (Y(k)) with Y(1) = R?  Exact: odd unknowns Y(e) <= R."""
    n = p - 1
    D = divisors(n)
    odd = sorted([e for e in D if e % 2 and 1 < e], reverse=True)
    Y = {k: (1 if k % 2 == 0 else None) for k in D}
    Y[1] = R

    def rec(idx):
        if idx == len(odd):
            for e in D:
                m = n // e
                if not is_character(m, {j: Y[e * j] for j in divisors(m)}):
                    return None
            return dict(Y)
        e = odd[idx]
        m = n // e
        pr = progression(m, {j: Y[e * j] for j in divisors(m) if j > 1})
        if pr is None:
            return None
        r, low = pr
        v = low
        while v <= min(R, exhaustive_cap):
            Y[e] = v
            got = rec(idx + 1)
            if got:
                return got
            v += m
        Y[e] = None
        return None

    return rec(0)


# ------------------------------------------------------------------ V side
def integral(m, f):
    return mults(m, f) is not None


EXH_LIMIT = 2_000_000          # leaves explored in an exhaustive fallback


def v_side(p, x, M, bmax_search=None, b_fixed=None):
    """Decide the aligned candidate (x, M).  Returns a dict with 'witness'
    (a verified model or None) and 'status' in {'witness', 'residue',
    'exhaustive', 'undecided'} explaining the verdict."""
    n = p - 1
    D = divisors(n)
    even_free = sorted([k for k in D if k % 2 == 0 and k not in (2, n)], reverse=True)
    even_all = [k for k in D if k % 2 == 0]
    odd = sorted([e for e in D if e % 2 and e > 1], reverse=True)
    X0 = {k: None for k in D}
    X0[2], X0[n] = x, 0
    results = {"residues": set(), "witness": None, "status": None}

    def even_points(bound):
        """Even assignments with free values in [0, bound].  pos_fail records
        a congruence-admissible point that failed only positivity."""
        pts, pos_fail = [], False
        for vals in product(range(bound + 1), repeat=len(even_free)):
            X = dict(X0)
            X.update(zip(even_free, vals))
            fs = [(n // e, {j: X[e * j] for j in divisors(n // e)}) for e in even_all]
            if all(integral(m, f) for m, f in fs):
                if all(is_character(m, f) for m, f in fs):
                    pts.append(X)
                else:
                    pos_fail = True
        return pts, pos_fail

    def odd_assign(i, X, cap):
        """cap None: residue mode, one period k < e per level (this reaches
        every residue mod n).  cap int: exhaustive with X(odd) <= cap."""
        if i == len(odd):
            f = {j: X[j] for j in D if j > 1}
            pr = progression(n, f)
            if pr is None:
                return
            r, low = pr
            T0 = sum(X[j] * ram(j, 0) for j in D if j > 1)
            low = max(low, n - T0)                         # n_1 >= 1
            low += (r - low) % n
            yield r, low, dict(X)
            return
        e = odd[i]
        m = n // e
        pr = progression(m, {j: X[e * j] for j in divisors(m) if j > 1})
        if pr is None:
            return
        r, low = pr
        steps = range(e) if cap is None else range(0, max(0, (cap - low) // m) + 1)
        for k in steps:
            X[e] = low + m * k
            if cap is not None and X[e] > cap:
                break
            yield from odd_assign(i + 1, X, cap)
        X[e] = None

    def finish(r, low, X):
        if M % n != r % n:
            return None
        b = 1 if x > 1 else 0
        if b_fixed is not None:
            if b_fixed < b:
                return None
            b = b_fixed
        while True:
            S = M - n * b
            if S < low:
                return None
            R = S - b
            if R < 1:
                return None
            if R % 2 == 1:
                Y = b_side(p, R, exhaustive_cap=R)
                if Y is not None:
                    f = {j: X[j] for j in D if j > 1}
                    f[1] = S
                    nd = mults(n, f)
                    if nd is None or min(nd.values()) < 0:
                        return None
                    XX = dict(X)
                    XX[1] = M
                    verify(p, XX, Y, b, nd)
                    return dict(nd=nd, b=b, X=XX, Y=Y, R=R)
            if b_fixed is not None:
                return None
            b += 1
            if bmax_search is not None and b > bmax_search:
                return None

    # Exact residue computation.  For x > n^2 the even unknowns are reduced to
    # the box [0, n): residues mod n are what matter, and the box is exact
    # provided every congruence-admissible box point is a valid character.
    if x > n * n:
        pts, pos_fail = even_points(n - 1)
        if pos_fail:
            pts, _ = even_points(x)
    else:
        pts, _ = even_points(x)
    for Xe in pts:
        for r, low, X in odd_assign(0, dict(Xe), None):
            results["residues"].add(r % n)
            if results["witness"] is None:
                w = finish(r, low, X)
                if w:
                    results["witness"] = w
    if results["witness"]:
        results["status"] = "witness"
        return results
    if M % n not in results["residues"]:
        results["status"] = "residue"
        return results
    # exhaustive within the rigorous caps: even X <= x, odd X <= dim V^U
    if x > n * n:
        results["status"] = "undecided"
        return results
    cap = M - n if x > 1 else M
    full, _ = even_points(x)
    leaves = 0
    for Xe in full:
        for r, low, X in odd_assign(0, dict(Xe), cap):
            leaves += 1
            if leaves > EXH_LIMIT:
                results["status"] = "undecided"
                return results
            w = finish(r, low, X)
            if w:
                results["witness"], results["status"] = w, "witness"
                return results
    results["status"] = "exhaustive"
    return results


def candidates(p):
    n = p - 1
    out = []
    for D in divisors(p * n * n):
        if D >= p:
            x = D - n
            M, rem = divmod(p * x * x, D)
            assert rem == 0
            out.append((M, x, D))
    return sorted(out)


def uniform_R_bound(p):
    """tr(i|V) <= dim V^U = R + b and alignment give x (p - R) <= R (p - 1)."""
    for M, x, D in candidates(p):
        b_lo = 0 if x <= 1 else 1
        # R = M - p b with b >= b_lo; any R < p must satisfy the bound
        for b in range(b_lo, M // p + 1):
            R = M - p * b
            if 1 <= R < p:
                S = R + b
                if x > S:
                    continue
                assert x * (p - R) <= R * (p - 1)
    # R = 1: x = 1, M = 1, V the trivial line, so m_K = 1 > 0
    assert min(x for M, x, D in candidates(p) if True) >= 1
    return True


def small_R(p):
    """Exact list of odd R < p realized under absence and alignment.
    Rigorous filter: tr(i|V) <= dim V^U = R + b gives x (p - R) <= R (p - 1)."""
    n = p - 1
    realized = {}
    for R in range(1, p, 2):
        for M, x, D in candidates(p):
            if x * (p - R) > R * (p - 1) or (M - R) % p:
                continue
            b = (M - R) // p
            if b < (1 if x > 1 else 0) or x > R + b:
                continue
            res = v_side(p, x, M, b_fixed=b)
            assert res["status"] != "undecided", (R, M)
            w = res["witness"]
            if w:
                realized.setdefault(R, []).append(M)
    assert all(R >= (p + 1) // 2 for R in realized), "R < (p+1)/2 forces occurrence"
    return realized


def residue_one_theorem(p):
    """R = M mod p.  M = 1 mod p only for D = p D' with D' | n^2, D' = 1 mod p.
    The cofactor of such D' is also 1 mod p, so D' in {1, n^2}.  D' = 1 gives
    M = 1 (the trivial line, m_K = 1); D' = n^2 gives M odd, x even,
    contradicting M = dim V^U = tr(i|V^U) = x (mod 2)."""
    n = p - 1
    mids = [d for d in divisors(n * n) if d % p == 1 and 1 < d < n * n]
    assert mids == []
    x = p * n * n - n
    M = p * x * x // (p * n * n)
    assert M % p == 1 and M % 2 == 1 and x % 2 == 0
    ones = [(M1, x1) for M1, x1, D in candidates(p) if M1 % p == 1]
    assert sorted(ones) == sorted([(1, 1), (M, x)])
    return True


def run(p):
    n = p - 1
    uniform_R_bound(p)
    residue_one_theorem(p)
    rows, feas = [], []
    for M, x, D in candidates(p):
        res = v_side(p, x, M)
        w = res["witness"]
        rows.append((M, x, D, M % p, w is not None, (w or {}).get("R"), res["status"]))
        if w:
            feas.append((M, x, w))
    resid = sorted({M % p for M, x, w in feas})
    cand_resid = sorted({M % p for M, x, D in candidates(p)})
    Mmin = min(M for M, x, w in feas) if feas else None
    R1 = [M for M, x, w in feas if w["R"] == 1]
    print(f"p={p}: {len(rows)} aligned candidates, {len(feas)} feasible")
    print(f"  candidate residues of R mod p: {cand_resid}")
    print(f"  feasible residues of R mod p : {resid}")
    print(f"  minimum M = {Mmin}")
    if feas:
        M, x, w = min(feas, key=lambda t: t[0])
        print(f"  smallest model: M={M}, x={x}, R={w['R']}, b={w['b']}, "
              f"n_d={w['nd']}, X={ {k: w['X'][k] for k in sorted(w['X'])} }")
    print(f"  R = 1 models: {R1}")
    sr = small_R(p)
    print(f"  odd R < p realized (R: [M]): {sr}  (all R < {(p + 1) // 2} force occurrence)")
    infeasible = [(M, x, st) for M, x, D, r, f, R, st in rows if not f]
    print(f"  infeasible candidates (M, x, reason): {infeasible}")
    assert all(st in ('residue', 'exhaustive') for M, x, st in infeasible), 'undecided'
    return dict(resid=resid, Mmin=Mmin, R1=R1, rows=rows)


if __name__ == "__main__":
    primes = [int(a) for a in sys.argv[1:]] or [7, 11, 13, 17, 19, 23, 31]
    out = {p: run(p) for p in primes}
    if 7 in out:
        assert out[7]["Mmin"] == 56 and out[7]["resid"] == [0, 2, 4, 5, 6]
    for p in out:
        assert out[p]["R1"] == [], "R = 1 never survives alignment"
        assert 1 not in out[p]["resid"], "R = 1 mod p never survives alignment"
    print("all checks passed")
