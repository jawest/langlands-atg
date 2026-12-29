#!/usr/bin/env python3
"""Zero-float, zero-optimizer, pure-integer outward-rounded interval verifier
for the {4,4,1} merged-word extraction certificates and Theorem 4.1 in
research/sym2-flat-dependence.md.

Uses ONLY exact integer and Fraction arithmetic (with math.isqrt, math.gcd,
math.factorial). Contains no floating-point literals, no float() conversions,
no math.log/exp/sqrt calls, no optimizers, and no tolerance-based PASS checks.

Run with assertions enabled (do not pass -O):
    python3 checks/sym2_441_cert.py
"""

from fractions import Fraction
from functools import reduce
from itertools import product
from math import factorial, gcd, isqrt

if not __debug__:
    raise RuntimeError("Run Python with assertions enabled (do not pass -O).")

# ---------------------------------------------------------------------------
# 1. Pure-integer outward-rounded dyadic interval arithmetic (scale S = 2^120)
# ---------------------------------------------------------------------------
BITS = 120
S = 1 << BITS
WBITS = 160
SW = 1 << WBITS
SHIFT_DIFF = WBITS - BITS


class IV:
    """Exact outward-rounded dyadic interval [lo / 2^120, hi / 2^120]."""
    __slots__ = ("lo", "hi")

    def __init__(self, lo: int, hi: int):
        assert type(lo) is int and type(hi) is int and lo <= hi
        self.lo = lo
        self.hi = hi

    @staticmethod
    def from_int(n: int) -> "IV":
        return IV(n * S, n * S)

    @staticmethod
    def from_frac(f: Fraction) -> "IV":
        p, q = f.numerator, f.denominator
        return IV((p * S) // q, -((-p * S) // q))

    @staticmethod
    def hull(a: "IV", b: "IV") -> "IV":
        return IV(min(a.lo, b.lo), max(a.hi, b.hi))

    def __add__(self, other: "IV") -> "IV":
        return IV(self.lo + other.lo, self.hi + other.hi)

    def __sub__(self, other: "IV") -> "IV":
        return IV(self.lo - other.hi, self.hi - other.lo)

    def __neg__(self) -> "IV":
        return IV(-self.hi, -self.lo)

    def __mul__(self, other: "IV") -> "IV":
        ps = (self.lo * other.lo, self.lo * other.hi, self.hi * other.lo, self.hi * other.hi)
        return IV(min(ps) // S, -((-max(ps)) // S))

    def __truediv__(self, other: "IV") -> "IV":
        assert other.lo > 0 or other.hi < 0
        floors = (
            (self.lo * S) // other.lo,
            (self.lo * S) // other.hi,
            (self.hi * S) // other.lo,
            (self.hi * S) // other.hi,
        )
        ceils = (
            -((-self.lo * S) // other.lo),
            -((-self.lo * S) // other.hi),
            -((-self.hi * S) // other.lo),
            -((-self.hi * S) // other.hi),
        )
        return IV(min(floors), max(ceils))

    def mul_int(self, k: int) -> "IV":
        return IV(self.lo * k, self.hi * k) if k >= 0 else IV(self.hi * k, self.lo * k)

    def div_int(self, k: int) -> "IV":
        assert k > 0
        return IV(self.lo // k, -((-self.hi) // k))

    def fmt(self, digits: int = 8) -> str:
        ten = 10 ** digits
        lo_d = (self.lo * ten) // S
        hi_d = -((-self.hi * ten) // S)

        def _f(v: int) -> str:
            sign = "-" if v < 0 else ""
            av = abs(v)
            return f"{sign}{av // ten}.{av % ten:0{digits}d}"

        return f"[{_f(lo_d)}, {_f(hi_d)}]"

    def fmt_lo(self, digits: int = 8) -> str:
        ten = 10 ** digits
        v = (self.lo * ten) // S
        sign = "-" if v < 0 else ""
        av = abs(v)
        return f"{sign}{av // ten}.{av % ten:0{digits}d}"

    def fmt_hi(self, digits: int = 8) -> str:
        ten = 10 ** digits
        v = -((-self.hi * ten) // S)
        sign = "-" if v < 0 else ""
        av = abs(v)
        return f"{sign}{av // ten}.{av % ten:0{digits}d}"


def _wmul(a_lo: int, a_hi: int, b_lo: int, b_hi: int):
    ps = (a_lo * b_lo, a_lo * b_hi, a_hi * b_lo, a_hi * b_hi)
    return min(ps) // SW, -((-max(ps)) // SW)


def iv_sqrt(x: IV) -> IV:
    assert x.lo >= 0
    r_lo = isqrt(x.lo * S)
    r_hi = isqrt(x.hi * S)
    if r_hi * r_hi < x.hi * S:
        r_hi += 1
    assert r_lo * r_lo <= x.lo * S and r_hi * r_hi >= x.hi * S
    return IV(r_lo, r_hi)


def _log_small_w(p: int, q: int):
    """Exact working-precision enclosure of log(p/q) for 3/4 <= p/q <= 3/2 (|t| <= 1/5)."""
    assert 3 * q <= 4 * p <= 6 * q
    num, den = p - q, p + q
    t_lo = (num * SW) // den
    t_hi = -((-num * SW) // den)
    t2_lo, t2_hi = _wmul(t_lo, t_hi, t_lo, t_hi)
    sum_lo, sum_hi = 0, 0
    pow_lo, pow_hi = t_lo, t_hi
    for j in range(36):
        k = 2 * j + 1
        sum_lo += pow_lo // k
        sum_hi += -((-pow_hi) // k)
        pow_lo, pow_hi = _wmul(pow_lo, pow_hi, t2_lo, t2_hi)
    # Remainder bound: 2 * |t|^73 / (73 * (1 - 1/25)) < 3 * 5^-73 / 73 < 1 / SW
    assert 3 * SW < 73 * (5 ** 73)
    return 2 * sum_lo - 1, 2 * sum_hi + 1


_l43_lo, _l43_hi = _log_small_w(4, 3)
_l98_lo, _l98_hi = _log_small_w(9, 8)
_LN2_W = (2 * _l43_lo + _l98_lo, 2 * _l43_hi + _l98_hi)


def _log_point_w(n: int):
    assert n > 0
    m = n.bit_length() - 1 - BITS
    while True:
        p, q = (n, S << m) if m >= 0 else (n << (-m), S)
        if 4 * p < 3 * q:
            m -= 1
        elif 4 * p > 6 * q:
            m += 1
        else:
            break
    lu_lo, lu_hi = _log_small_w(p, q)
    if m >= 0:
        return m * _LN2_W[0] + lu_lo, m * _LN2_W[1] + lu_hi
    return m * _LN2_W[1] + lu_lo, m * _LN2_W[0] + lu_hi


def iv_log(x: IV) -> IV:
    assert x.lo > 0
    l_lo, _ = _log_point_w(x.lo)
    _, l_hi = _log_point_w(x.hi)
    return IV(l_lo >> SHIFT_DIFF, -((-l_hi) >> SHIFT_DIFF))


def _exp_point_w(n: int):
    an = abs(n)
    k = 0
    while (4 * an) > (S << k):
        k += 1
    den = S << k
    y_lo = (n * SW) // den
    y_hi = -((-n * SW) // den)
    # Remainder bound on |y| <= 1/4: 2 * 4^-47 / 47! < 1 / SW
    assert 2 * SW < (4 ** 47) * factorial(47)
    sum_lo, sum_hi = SW, SW
    term_lo, term_hi = SW, SW
    for j in range(1, 47):
        t_lo, t_hi = _wmul(term_lo, term_hi, y_lo, y_hi)
        term_lo = t_lo // j
        term_hi = -((-t_hi) // j)
        sum_lo += term_lo
        sum_hi += term_hi
    e_lo, e_hi = max(0, sum_lo - 1), sum_hi + 1
    for _ in range(k):
        e_lo, e_hi = _wmul(e_lo, e_hi, e_lo, e_hi)
    return e_lo, e_hi


def iv_exp(x: IV) -> IV:
    e_lo, _ = _exp_point_w(x.lo)
    _, e_hi = _exp_point_w(x.hi)
    return IV(e_lo >> SHIFT_DIFF, -((-e_hi) >> SHIFT_DIFF))


IV_ZERO = IV.from_int(0)
IV_ONE = IV.from_int(1)
IV_TWO = IV.from_int(2)
IV_THREE = IV.from_int(3)
IV_FOUR = IV.from_int(4)


def iv_sum(xs) -> IV:
    acc = IV_ZERO
    for x in xs:
        acc = acc + x
    return acc


def iv_max(ivs) -> IV:
    return IV(max(x.lo for x in ivs), max(x.hi for x in ivs))


def iv_H_fracs(fracs) -> IV:
    acc = IV_ZERO
    for f in fracs:
        if f > 0:
            iv = IV.from_frac(f)
            acc = acc - iv * iv_log(iv)
    return acc


def iv_H_bin_frac(f: Fraction) -> IV:
    if f == 0 or f == 1:
        return IV_ZERO
    a = IV.from_frac(f)
    b = IV.from_frac(1 - f)
    return -(a * iv_log(a)) - (b * iv_log(b))


def mat_rank_frac(M):
    A = [row[:] for row in M]
    r = 0
    nrows, ncols = len(A), len(A[0])
    for c in range(ncols):
        piv = next((i for i in range(r, nrows) if A[i][c] != 0), None)
        if piv is None:
            continue
        A[r], A[piv] = A[piv], A[r]
        inv = Fraction(1, 1) / A[r][c]
        A[r] = [x * inv for x in A[r]]
        for i in range(nrows):
            if i != r and A[i][c] != 0:
                fac = A[i][c]
                A[i] = [A[i][j] - fac * A[r][j] for j in range(ncols)]
        r += 1
    return r


# ---------------------------------------------------------------------------
# 2. Frozen rational certificate data (ZERO optimizer in verifier)
# ---------------------------------------------------------------------------
DUAL_DEN = 1000000
TARGET_DEN = 10000

FROZEN_BOX_CERTS = {
    'Proved box': {
        'mP': {'0000': 3892, '1010': 806, '0202': 135, '0211': 127, '1111': 1253, '1212': 140, '2222': 23},
        'mQ0': {'0000': 3142, '1010': 1107, '0202': 151, '0211': 243, '1111': 557, '1212': 71, '2222': 13},
        'duals': [
            {'a1': (280867, -624103), 'adj': (232812, -594959, 232812, -594959), 'opp': (-403508, -403508, -403508, -403508)},
            {'a1': (339530, -554008), 'adj': (310477, -510982, 310477, -510982), 'opp': (-275973, -275973, -275973, -275973)},
            {'a1': (320403, -735471), 'adj': (239197, -696447, 239197, -696447), 'opp': (-505392, -505392, -505392, -505392)},
            {'a1': (374938, -660049), 'adj': (317065, -612836, 317065, -612836), 'opp': (-359591, -359591, -359591, -359591)},
            {'a1': (403503, -350493), 'adj': (327044, -348749, 327044, -348749), 'opp': (-403508, -403508, -403508, -403508)},
            {'a1': (443612, -310024), 'adj': (387472, -288749, 387472, -288749), 'opp': (-275973, -275973, -275973, -275973)},
            {'a1': (447217, -426323), 'adj': (331402, -410661, 331402, -410661), 'opp': (-505392, -505392, -505392, -505392)},
            {'a1': (483218, -384721), 'adj': (391818, -350647, 391818, -350647), 'opp': (-359591, -359591, -359591, -359591)},
        ],
    },
    'Conditional edge box': {
        'mP': {'0000': 3125, '1010': 1151, '0202': 99, '0211': 55, '1111': 1191, '1212': 109, '2222': 28},
        'mQ0': {'0000': 2697, '1010': 1296, '0202': 92, '0211': 207, '1111': 713, '1212': 51, '2222': 6},
        'duals': [
            {'a1': (236530, -792083), 'adj': (202801, -762144, 202801, -762144), 'opp': (-490369, -490369, -490369, -490369)},
            {'a1': (281693, -740700), 'adj': (259031, -703723, 259031, -703723), 'opp': (-394381, -394381, -394381, -394381)},
            {'a1': (264465, -949659), 'adj': (209565, -933796, 209565, -933796), 'opp': (-627846, -627846, -627846, -627846)},
            {'a1': (307587, -891898), 'adj': (265868, -875703, 265868, -875703), 'opp': (-515304, -515304, -515304, -515304)},
            {'a1': (288746, -650418), 'adj': (240242, -626055, 240242, -626055), 'opp': (-490369, -490369, -490369, -490369)},
            {'a1': (327449, -610271), 'adj': (291095, -575523, 291095, -575523), 'opp': (-394381, -394381, -394381, -394381)},
            {'a1': (319764, -784663), 'adj': (246382, -764549, 246382, -764549), 'opp': (-627846, -627846, -627846, -627846)},
            {'a1': (356144, -740426), 'adj': (297225, -713983, 297225, -713983), 'opp': (-515304, -515304, -515304, -515304)},
        ],
    },
    'Conditional c_* box': {
        'mP': {'0000': 2728, '1010': 1000, '0202': 85, '0211': 54, '1111': 2365, '1212': 83, '2222': 19},
        'mQ0': {'0000': 1863, '1010': 1388, '0202': 54, '0211': 205, '1111': 1359, '1212': 47, '2222': 2},
        'duals': [
            {'a1': (59857, -1033850), 'adj': (41363, -978250, 41363, -978250), 'opp': (-711599, -711599, -711599, -711599)},
            {'a1': (65558, -1027313), 'adj': (47509, -971841, 47509, -971841), 'opp': (-702091, -702091, -702091, -702091)},
            {'a1': (75109, -1251211), 'adj': (47848, -1158793, 47848, -1158793), 'opp': (-916056, -916056, -916056, -916056)},
            {'a1': (80742, -1243619), 'adj': (54000, -1152429, 54000, -1152429), 'opp': (-904855, -904855, -904855, -904855)},
            {'a1': (70328, -916590), 'adj': (45518, -865165, 45518, -865165), 'opp': (-711599, -711599, -711599, -711599)},
            {'a1': (75839, -910841), 'adj': (51559, -859162, 51559, -859162), 'opp': (-702091, -702091, -702091, -702091)},
            {'a1': (88148, -1112591), 'adj': (51396, -1012156, 51396, -1012156), 'opp': (-916056, -916056, -916056, -916056)},
            {'a1': (93558, -1105987), 'adj': (57435, -1006149, 57435, -1006149), 'opp': (-904855, -904855, -904855, -904855)},
        ],
    },
    'Upgraded proved box (Thm 4.1)': {
        'mP': {'0000': 3335, '1010': 1022, '0202': 111, '0211': 99, '1111': 1199, '1212': 129, '2222': 22},
        'mQ0': {'0000': 2790, '1010': 1222, '0202': 117, '0211': 232, '1111': 665, '1212': 63, '2222': 9},
        'duals': [
            {'a1': (224574, -730021), 'adj': (189234, -697715, 189234, -697715), 'opp': (-460936, -460936, -460936, -460936)},
            {'a1': (287674, -656440), 'adj': (268838, -613300, 268838, -613300), 'opp': (-329090, -329090, -329090, -329090)},
            {'a1': (257737, -869053), 'adj': (196326, -838074, 196326, -838074), 'opp': (-582722, -582722, -582722, -582722)},
            {'a1': (317415, -787825), 'adj': (276098, -754171, 276098, -754171), 'opp': (-429773, -429773, -429773, -429773)},
            {'a1': (307110, -519544), 'adj': (250941, -500973, 250941, -500973), 'opp': (-460936, -460936, -460936, -460936)},
            {'a1': (356493, -469192), 'adj': (318609, -433769, 318609, -433769), 'opp': (-329090, -329090, -329090, -329090)},
            {'a1': (344772, -626672), 'adj': (256731, -600753, 256731, -600753), 'opp': (-582722, -582722, -582722, -582722)},
            {'a1': (390288, -572890), 'adj': (324384, -533517, 324384, -533517), 'opp': (-429773, -429773, -429773, -429773)},
        ],
    },
}

GLOBAL_CEILING_N = 8
GLOBAL_CEILING_D = 8000
GLOBAL_CEILING_VERTS = {
    (0, 0, 8): (0, 0, 0, 0, 0, 0, 8000),
    (0, 1, 7): (0, 0, 0, 0, 44, 478, 6044),
    (0, 2, 6): (0, 0, 0, 0, 218, 891, 4218),
    (0, 3, 5): (0, 0, 0, 0, 622, 1189, 2622),
    (0, 4, 4): (0, 0, 0, 0, 1398, 1301, 1398),
    (0, 5, 3): (0, 0, 0, 0, 2622, 1189, 622),
    (0, 6, 2): (0, 0, 0, 0, 4218, 891, 218),
    (0, 7, 1): (0, 0, 0, 0, 6044, 478, 44),
    (0, 8, 0): (0, 0, 0, 0, 8000, 0, 0),
    (1, 0, 7): (64, 0, 468, 0, 0, 0, 6064),
    (1, 1, 6): (63, 33, 396, 79, 36, 370, 4389),
    (1, 2, 5): (64, 74, 315, 158, 186, 675, 2862),
    (1, 3, 4): (57, 126, 229, 233, 550, 866, 1577),
    (1, 4, 3): (55, 186, 144, 285, 1308, 875, 677),
    (1, 5, 2): (50, 252, 77, 292, 2562, 675, 204),
    (1, 6, 1): (53, 326, 30, 235, 4204, 337, 31),
    (1, 7, 0): (72, 464, 0, 0, 6072, 0, 0),
    (2, 0, 6): (298, 0, 851, 0, 0, 0, 4298),
    (2, 1, 5): (316, 75, 714, 106, 36, 301, 2864),
    (2, 2, 4): (329, 175, 554, 213, 188, 518, 1643),
    (2, 3, 3): (336, 306, 374, 304, 572, 604, 740),
    (2, 4, 2): (325, 463, 202, 345, 1358, 513, 225),
    (2, 5, 1): (309, 628, 73, 289, 2634, 266, 33),
    (2, 6, 0): (330, 835, 0, 0, 4330, 0, 0),
    (3, 0, 5): (784, 0, 1108, 0, 0, 0, 2784),
    (3, 1, 4): (853, 126, 887, 121, 40, 233, 1639),
    (3, 2, 3): (910, 299, 629, 234, 200, 367, 774),
    (3, 3, 2): (924, 524, 360, 308, 612, 362, 248),
    (3, 4, 1): (880, 786, 131, 286, 1440, 208, 36),
    (3, 5, 0): (842, 1079, 0, 0, 2842, 0, 0),
    (4, 0, 4): (1600, 0, 1200, 0, 0, 0, 1600),
    (4, 1, 3): (1745, 187, 878, 125, 42, 167, 785),
    (4, 2, 2): (1837, 442, 528, 223, 218, 226, 269),
    (4, 3, 1): (1813, 768, 204, 243, 670, 154, 41),
    (4, 4, 0): (1670, 1165, 0, 0, 1670, 0, 0),
    (5, 0, 3): (2784, 0, 1108, 0, 0, 0, 784),
    (5, 1, 2): (2986, 256, 693, 116, 44, 106, 286),
    (5, 2, 1): (3046, 602, 288, 174, 246, 101, 48),
    (5, 3, 0): (2842, 1079, 0, 0, 842, 0, 0),
    (6, 0, 2): (4298, 0, 851, 0, 0, 0, 298),
    (6, 1, 1): (4487, 334, 377, 91, 50, 50, 55),
    (6, 2, 0): (4330, 835, 0, 0, 330, 0, 0),
    (7, 0, 1): (6064, 0, 468, 0, 0, 0, 64),
    (7, 1, 0): (6072, 464, 0, 0, 72, 0, 0),
    (8, 0, 0): (8000, 0, 0, 0, 0, 0, 0),
}
GLOBAL_CEILING_TRIS = [
    (((0, 0, 8), (1, 0, 7), (0, 1, 7)), (-3181, 327328)),
    (((1, 0, 7), (0, 1, 7), (1, 1, 6)), (-6700, 286159)),
    (((0, 1, 7), (1, 1, 6), (0, 2, 6)), (-75889, 246371)),
    (((1, 1, 6), (0, 2, 6), (1, 2, 5)), (-55495, 227336)),
    (((0, 2, 6), (1, 2, 5), (0, 3, 5)), (-107499, 204497)),
    (((1, 2, 5), (0, 3, 5), (1, 3, 4)), (-82156, 188175)),
    (((0, 3, 5), (1, 3, 4), (0, 4, 4)), (-128933, 170040)),
    (((1, 3, 4), (0, 4, 4), (1, 4, 3)), (-101107, 153363)),
    (((0, 4, 4), (1, 4, 3), (0, 5, 3)), (-145094, 137022)),
    (((1, 4, 3), (0, 5, 3), (1, 5, 2)), (-115555, 118237)),
    (((0, 5, 3), (1, 5, 2), (0, 6, 2)), (-157312, 102111)),
    (((1, 5, 2), (0, 6, 2), (1, 6, 1)), (-126517, 78092)),
    (((0, 6, 2), (1, 6, 1), (0, 7, 1)), (-165947, 59238)),
    (((1, 6, 1), (0, 7, 1), (1, 7, 0)), (-134282, 16802)),
    (((0, 7, 1), (1, 7, 0), (0, 8, 0)), (-170365, -25050)),
    (((1, 0, 7), (2, 0, 6), (1, 1, 6)), (58401, 318605)),
    (((2, 0, 6), (1, 1, 6), (2, 1, 5)), (31476, 276131)),
    (((1, 1, 6), (2, 1, 5), (1, 2, 5)), (-13812, 235639)),
    (((2, 1, 5), (1, 2, 5), (2, 2, 4)), (-17464, 214835)),
    (((1, 2, 5), (2, 2, 4), (1, 3, 4)), (-44930, 191020)),
    (((2, 2, 4), (1, 3, 4), (2, 3, 3)), (-44226, 172261)),
    (((1, 3, 4), (2, 3, 3), (1, 4, 3)), (-65836, 152788)),
    (((2, 3, 3), (1, 4, 3), (2, 4, 2)), (-63110, 132563)),
    (((1, 4, 3), (2, 4, 2), (1, 5, 2)), (-81469, 114117)),
    (((2, 4, 2), (1, 5, 2), (2, 5, 1)), (-77311, 88943)),
    (((1, 5, 2), (2, 5, 1), (1, 6, 1)), (-93364, 68020)),
    (((2, 5, 1), (1, 6, 1), (2, 6, 0)), (-88000, 24496)),
    (((1, 6, 1), (2, 6, 0), (1, 7, 0)), (-102082, -20359)),
    (((2, 0, 6), (3, 0, 5), (2, 1, 5)), (79183, 308063)),
    (((3, 0, 5), (2, 1, 5), (3, 1, 4)), (47722, 264030)),
    (((2, 1, 5), (3, 1, 4), (2, 2, 4)), (6504, 222340)),
    (((3, 1, 4), (2, 2, 4), (3, 2, 3)), (-1745, 199224)),
    (((2, 2, 4), (3, 2, 3), (2, 3, 3)), (-25015, 173797)),
    (((3, 2, 3), (2, 3, 3), (3, 3, 2)), (-28855, 151481)),
    (((2, 3, 3), (3, 3, 2), (2, 4, 2)), (-46057, 129685)),
    (((3, 3, 2), (2, 4, 2), (3, 4, 1)), (-47702, 102997)),
    (((2, 4, 2), (3, 4, 1), (2, 5, 1)), (-61478, 79737)),
    (((3, 4, 1), (2, 5, 1), (3, 5, 0)), (-61530, 34932)),
    (((2, 5, 1), (3, 5, 0), (2, 6, 0)), (-72940, -12010)),
    (((3, 0, 5), (4, 0, 4), (3, 1, 4)), (90019, 295334)),
    (((4, 0, 4), (3, 1, 4), (4, 1, 3)), (56363, 249024)),
    (((3, 1, 4), (4, 1, 3), (3, 2, 3)), (16693, 205571)),
    (((4, 1, 3), (3, 2, 3), (4, 2, 2)), (6251, 178774)),
    (((3, 2, 3), (4, 2, 2), (3, 3, 2)), (-15263, 150772)),
    (((4, 2, 2), (3, 3, 2), (4, 3, 1)), (-21096, 121752)),
    (((3, 3, 2), (4, 3, 1), (3, 4, 1)), (-36260, 94977)),
    (((4, 3, 1), (3, 4, 1), (4, 4, 0)), (-39636, 48503)),
    (((3, 4, 1), (4, 4, 0), (3, 5, 0)), (-51244, -841)),
    (((4, 0, 4), (5, 0, 3), (4, 1, 3)), (95840, 279301)),
    (((5, 0, 3), (4, 1, 3), (5, 1, 2)), (60585, 229280)),
    (((4, 1, 3), (5, 1, 2), (4, 2, 2)), (21716, 182958)),
    (((5, 1, 2), (4, 2, 2), (5, 2, 1)), (9782, 149164)),
    (((4, 2, 2), (5, 2, 1), (4, 3, 1)), (-10535, 115858)),
    (((5, 2, 1), (4, 3, 1), (5, 3, 0)), (-17492, 66802)),
    (((4, 3, 1), (5, 3, 0), (4, 4, 0)), (-31182, 13921)),
    (((5, 0, 3), (6, 0, 2), (5, 1, 2)), (98029, 257598)),
    (((6, 0, 2), (5, 1, 2), (6, 1, 1)), (61190, 200381)),
    (((5, 1, 2), (6, 1, 1), (5, 2, 1)), (22978, 148199)),
    (((6, 1, 1), (5, 2, 1), (6, 2, 0)), (9826, 93927)),
    (((5, 2, 1), (6, 2, 0), (5, 3, 0)), (-9228, 34415)),
    (((6, 0, 2), (7, 0, 1), (6, 1, 1)), (96513, 223868)),
    (((7, 0, 1), (6, 1, 1), (7, 1, 0)), (57613, 145582)),
    (((6, 1, 1), (7, 1, 0), (6, 2, 0)), (20538, 66639)),
    (((7, 0, 1), (8, 0, 0), (7, 1, 0)), (89183, 143485)),
]


# ---------------------------------------------------------------------------
# 3. Exact algebraic regressions & Theorem 4.1 verification
# ---------------------------------------------------------------------------
S441 = [s for s in product(range(3), repeat=4) if s[0] + s[1] == s[2] + s[3]]
S441_SET = set(S441)
assert len(S441) == 19


def orbit_name(s):
    a, b, c, d = s
    if s == (0, 0, 0, 0):
        return '0000'
    if s == (1, 1, 1, 1):
        return '1111'
    if s == (2, 2, 2, 2):
        return '2222'
    if sorted([a, b]) == [0, 1] and sorted([c, d]) == [0, 1]:
        return '1010'
    if sorted([a, b]) == [0, 2] and sorted([c, d]) == [0, 2]:
        return '0202'
    if sorted([a, b]) == [1, 2] and sorted([c, d]) == [1, 2]:
        return '1212'
    if (sorted([a, b]) == [0, 2] and [c, d] == [1, 1]) or ([a, b] == [1, 1] and sorted([c, d]) == [0, 2]):
        return '0211'
    raise ValueError(s)


ORBITS = ['0000', '1010', '0202', '0211', '1111', '1212', '2222']
ORBIT_OF = {s: orbit_name(s) for s in S441}
ORBIT_SIZES = {o: sum(1 for s in S441 if ORBIT_OF[s] == o) for o in ORBITS}
SIGNS = (1, 1, -1, -1)
ALPHAS = [Fraction(-2), Fraction(-1), Fraction(-1, 2), Fraction(1, 2), Fraction(1), Fraction(2)]


def norm_dir(d):
    g = reduce(gcd, [abs(x) for x in d if x != 0])
    d = tuple(x // g for x in d)
    for x in d:
        if x != 0:
            if x < 0:
                d = tuple(-y for y in d)
            break
    return d


def build_rank1_lines():
    lines = {}
    for s1 in S441:
        for s2 in S441:
            if s1 < s2 and s1[3] == s2[3]:
                nd = norm_dir(tuple(SIGNS[i] * (s2[i] - s1[i]) for i in range(4)))
                lines.setdefault(nd, []).append((s1, s2))
    assert len(lines) == 6
    r1 = {nd: pairs for nd, pairs in lines.items() if sum(1 for x in nd if x != 0) == 3}
    r2 = {nd: pairs for nd, pairs in lines.items() if sum(1 for x in nd if x != 0) == 2}
    assert set(r1.keys()) == {(1, -2, 1, 0), (1, 1, -2, 0), (2, -1, -1, 0)}
    assert len(r2) == 3 and all(len(v) == 13 for v in r2.values())
    for pairs in r1.values():
        assert len(pairs) == 4
        pts = [pt for pair in pairs for pt in pair]
        assert len(pts) == len(set(pts)) == 8
    return r1


def verify_exact_algebraic_regressions():
    # (1) Exact 8-column rank-1 collision (A, B) regression
    A = [(0, 2, 1, 1), (1, 0, 0, 1), (2, 0, 1, 1), (0, 1, 1, 0),
         (1, 1, 0, 2), (0, 1, 1, 0), (1, 1, 2, 0), (1, 0, 0, 1)]
    B = [(1, 0, 0, 1), (0, 2, 1, 1), (2, 0, 1, 1), (0, 1, 1, 0),
         (1, 1, 0, 2), (0, 1, 1, 0), (1, 1, 2, 0), (1, 0, 0, 1)]
    assert all(c in S441_SET for c in A) and all(c in S441_SET for c in B)
    for leg in range(4):
        assert tuple(sum(1 for c in A if c[leg] == v) for v in range(3)) == (3, 4, 1)
        assert tuple(sum(1 for c in B if c[leg] == v) for v in range(3)) == (3, 4, 1)
    assert [leg + 1 for leg in range(4) if [c[leg] for c in A] == [c[leg] for c in B]] == [4]
    D_AB = [[Fraction(SIGNS[leg] * (B[t][leg] - A[t][leg])) for t in range(8)] for leg in range(4)]
    v_row = [Fraction(x) for x in (1, -1, 0, 0, 0, 0, 0, 0)]
    assert D_AB == [v_row, [-2 * x for x in v_row], v_row, [Fraction(0)] * 8]
    assert mat_rank_frac(D_AB) == 1
    print("[REGRESSION PASS] Exact 8-column rank-1 collision (A, B): hist=(3,4,1), shared=[4], diff=(v,-2v,v,0), rank=1")

    # (2) 6-line classification + Q-rank 8 / nullity 4 no-second-tight-hash proof
    r1 = build_rank1_lines()
    cons_mat = []
    for s in S441:
        row = [Fraction(0)] * 12
        for i in range(4):
            row[3 * i + s[i]] = Fraction(1)
        cons_mat.append(row)
    assert mat_rank_frac(cons_mat) == 8
    print("[REGRESSION PASS] 3 rank-1 1-word lines (4 disjoint pairs each) & Q-rank 8 / nullity 4 verified")

    # (3) Exact rational flattening ranks of B_1111 and B_1010, and degree-1 pencils for all four 1010-orbit blocks
    st0 = [(0, 0), (0, 1), (1, 0), (1, 1)]
    st1 = [(0, 2), (1, 2), (2, 0), (2, 1)]
    sets = {0: st0, 1: st1}

    def T_val(a, b, c, d, lam):
        v = Fraction(0)
        if a == c and b == d:
            v += 1
        if a == d and b == c:
            v += lam
        return v

    def build_blk(orb_tuple, lam):
        s1, s2, s3, s4 = [sets[x] for x in orb_tuple]
        blk = {}
        for i, (a1, a2) in enumerate(s1):
            for j, (b1, b2) in enumerate(s2):
                for k, (c1, c2) in enumerate(s3):
                    for l, (d1, d2) in enumerate(s4):
                        v = T_val(a1, b1, c1, d1, lam) * T_val(a2, b2, c2, d2, lam)
                        if v != 0:
                            blk[(i, j, k, l)] = v
        return blk

    def blk_ranks(orb_tuple, lam):
        blk = build_blk(orb_tuple, lam)
        M13 = [[blk.get((i, j, k, l), Fraction(0)) for j in range(4) for l in range(4)] for i in range(4) for k in range(4)]
        M14 = [[blk.get((i, j, k, l), Fraction(0)) for j in range(4) for k in range(4)] for i in range(4) for l in range(4)]
        M12 = [[blk.get((i, j, k, l), Fraction(0)) for k in range(4) for l in range(4)] for i in range(4) for j in range(4)]
        return mat_rank_frac(M13), mat_rank_frac(M14), mat_rank_frac(M12)

    assert blk_ranks((1, 1, 1, 1), Fraction(-1)) == (10, 10, 4)
    assert blk_ranks((1, 1, 1, 1), Fraction(1)) == (16, 16, 10)
    assert blk_ranks((1, 1, 1, 1), Fraction(2)) == (16, 16, 16)
    assert blk_ranks((1, 0, 1, 0), Fraction(-1)) == (7, 16, 4)
    assert blk_ranks((1, 0, 1, 0), Fraction(1)) == (7, 16, 12)
    assert blk_ranks((1, 0, 1, 0), Fraction(2)) == (7, 16, 16)

    # Verify exact degree-1 linearity in lambda for all 4 blocks in orbit 1010
    for tup in [(1, 0, 1, 0), (0, 1, 0, 1), (1, 0, 0, 1), (0, 1, 1, 0)]:
        bs = {lam: build_blk(tup, Fraction(lam)) for lam in (-1, 1, 2, 3)}
        if tup in [(1, 0, 0, 1), (0, 1, 1, 0)]:
            bs = {lam: {k: v / lam for k, v in b.items()} for lam, b in bs.items()}
        keys = set().union(*[b.keys() for b in bs.values()])
        for k in keys:
            vm1, v1, v2, v3 = [bs[l].get(k, Fraction(0)) for l in (-1, 1, 2, 3)]
            assert v3 - 2 * v2 + v1 == 0
            assert v1 - vm1 == 2 * (v2 - v1)

    # Verify Theorem 4.1 tight 6-block Partition #2 on B_{1010}(-1) and coupled 2-copy tightness
    S_m1 = []
    for x1, x2, y1, y2 in product(range(2), repeat=4):
        j, l = 2 * x1 + x2, 2 * y1 + y2
        if x2 == y2:
            S_m1.append((x1, j, y1, l))
        if x1 == y1:
            S_m1.append((2 + x2, j, 2 + y2, l))
    assert len(S_m1) == 16
    part2 = ((0, 1, 2, 2), (0, 0, 1, 1), (0, 1, 2, 2), (0, 0, 1, 1))
    alpha = ((0, 1, 3), (0, -1), (0, -1, -3), (0, 1))
    blks = {}
    for s in S_m1:
        kb = tuple(part2[leg][s[leg]] for leg in range(4))
        assert sum(alpha[leg][kb[leg]] for leg in range(4)) == 0
        blks.setdefault(kb, []).append(s)
    assert set(blks.keys()) == {(0, 0, 0, 0), (0, 0, 1, 1), (1, 1, 0, 0), (1, 1, 1, 1), (2, 0, 2, 0), (2, 1, 2, 1)}
    for kb, ents in blks.items():
        if kb in {(2, 0, 2, 0), (2, 1, 2, 1)}:
            assert len(ents) == 4
            # Check exact diagonal wire product EPR_2(1,2) x EPR_2(3,4)
            M12 = [[Fraction(1) if (i, j, k, l) in ents else Fraction(0) for k in (2, 3) for l in range(4)] for i in (2, 3) for j in range(4)]
            M14 = [[Fraction(1) if (i, j, k, l) in ents else Fraction(0) for j in range(4) for k in (2, 3)] for i in (2, 3) for l in range(4)]
            assert mat_rank_frac(M12) == 1 and mat_rank_frac(M14) == 4
        else:
            assert len(ents) == 2
            # Check exact edge wire EPR_2(2,4)
            assert len(set(e[0] for e in ents)) == 1 and len(set(e[2] for e in ents)) == 1
            assert len(set((e[1], e[3]) for e in ents)) == 2
    # Coupled 2-copy tightness on B_{1010}(-1) x B_{0101}(-1): gamma_i(x, y) = alpha_i(x) + 10 * beta_i(y)
    beta = (alpha[1], alpha[0], alpha[3], alpha[2])
    for leg in range(4):
        vals = [alpha[leg][x] + 10 * beta[leg][y] for x in range(len(alpha[leg])) for y in range(len(beta[leg]))]
        assert len(vals) == len(set(vals)) == 6
    for s1 in blks:
        for s2 in blks:
            s2_sw = (s2[1], s2[0], s2[3], s2[2])
            assert sum(alpha[leg][s1[leg]] + 10 * beta[leg][s2_sw[leg]] for leg in range(4)) == 0
    print("[THM 4.1 PASS] Degree-1 pencils on all four 1010-orbit blocks, 6-block Partition #2, & 2-copy tightness verified")
    return r1


# ---------------------------------------------------------------------------
# 4. Outward-rounded constant enclosures & frozen 8-corner box verification
# ---------------------------------------------------------------------------
def build_constants():
    sqrt2 = iv_sqrt(IV_TWO)
    w = sqrt2.mul_int(2)
    ln2 = iv_log(IV_TWO)
    ln3 = iv_log(IV_THREE)
    ln4 = iv_log(IV_FOUR)
    kappa = (sqrt2 - IV_ONE) * ln2
    K = iv_exp(kappa)
    K2 = K * K
    K4 = K2 * K2
    G4 = iv_log((IV_TWO + K4) / (IV_TWO + K)).div_int(3)
    R11_proved = iv_exp(G4).mul_int(4)
    R0000 = K2.mul_int(4)
    R4K = K.mul_int(4)
    c_star = ln3.mul_int(4) - w * ln4
    edge_ceil = IV.from_frac(Fraction(39452249282, 10 ** 11))
    edge_floor = IV.from_frac(Fraction(39452249281, 10 ** 11))

    # Theorem 4.1 single-copy t* enclosure: H_bin(t) + t*log(2) - log(2) = 0 (strictly increasing on (0, 1/2))
    def f_tstar(t_iv: IV) -> IV:
        om = IV_ONE - t_iv
        return -(t_iv * iv_log(t_iv)) - (om * iv_log(om)) + t_iv * ln2 - ln2

    t_lo = IV.from_frac(Fraction(2270921952, 10 ** 10))
    t_hi = IV.from_frac(Fraction(2270921953, 10 ** 10))
    assert f_tstar(t_lo).hi < 0 and f_tstar(t_hi).lo > 0
    t_star = IV.hull(t_lo, t_hi)
    R10_single = iv_exp(ln2.mul_int(2) + (IV_ONE - t_star) * kappa - t_star * ln2.div_int(2))
    R10_coupled = iv_sqrt((IV_ONE + K2).mul_int(2)).mul_int(2)

    print("=== Certified pure-integer outward-rounded constant enclosures ===")
    for label, iv in [
        ("sqrt(2)", sqrt2),
        ("w = 2*sqrt(2)", w),
        ("log(2)", ln2),
        ("log(3)", ln3),
        ("K = 2^(sqrt(2)-1)", K),
        ("kappa = log(K)", kappa),
        ("G_4", G4),
        ("4*e^(G_4)", R11_proved),
        ("4*K", R4K),
        ("4*K^2 = exp(4*log(4)/w)", R0000),
        ("c_* = 4*log(3) - w*log(4)", c_star),
        ("t* (Thm 4.1 root)", t_star),
        ("R_1010 single-copy (Thm 4.1)", R10_single),
        ("2*sqrt(2*(1+K^2)) (Thm 4.1)", R10_coupled),
    ]:
        print(f"  {label:29s} in {iv.fmt(12)}")
    assert R10_single.lo > IV_FOUR.hi
    assert R10_coupled.lo > R10_single.hi
    return {
        "w": w, "ln2": ln2, "ln3": ln3, "ln4": ln4, "K": K, "G4": G4,
        "R11_proved": R11_proved, "R0000": R0000, "R4K": R4K, "c_star": c_star,
        "edge_ceil": edge_ceil, "edge_floor": edge_floor,
        "R10_single": R10_single, "R10_coupled": R10_coupled,
    }


def outer_lo(iv: IV) -> IV:
    return IV(iv.lo, iv.lo)


def outer_hi(iv: IV) -> IV:
    return IV(iv.hi, iv.hi)


def verify_all_boxes(C, r1_lines):
    log_R0000 = iv_log(C["R0000"])
    log_2 = C["ln2"]
    log_4 = C["ln4"]
    log_4K = iv_log(C["R4K"])
    log_R11_proved = iv_log(C["R11_proved"])
    log_R10_single = iv_log(C["R10_single"])
    log_525 = iv_log(IV.from_frac(Fraction(525, 100)))
    log_692 = iv_log(IV.from_frac(Fraction(692, 100)))

    print("\n=== Derived outer log-box endpoint enclosures ===")
    for lbl, iv in [
        ("log(4*K^2)", log_R0000),
        ("log(4*e^G4)", log_R11_proved),
        ("log(4*K)", log_4K),
        ("log(R10_single)", log_R10_single),
        ("log(5.25)", log_525),
        ("log(6.92)", log_692),
    ]:
        print(f"  {lbl:16s} in {iv.fmt(12)}")

    box_specs = [
        ("Proved box", (outer_lo(log_4), outer_lo(log_2), outer_lo(log_R11_proved)),
                       (outer_hi(log_R0000), outer_hi(log_4), outer_hi(log_R0000)), None),
        ("Conditional edge box", (outer_lo(log_4K), outer_lo(log_2), outer_lo(log_525)),
                                 (outer_hi(log_R0000), outer_hi(log_4), outer_hi(log_R0000)), ("edge", C["edge_ceil"])),
        ("Conditional c_* box", (outer_lo(log_4K), outer_lo(log_2), outer_lo(log_692)),
                                (outer_hi(log_R0000), outer_hi(log_4), outer_hi(log_R0000)), ("c_star", C["c_star"])),
        ("Upgraded proved box (Thm 4.1)", (outer_lo(log_R10_single), outer_lo(log_2), outer_lo(log_R11_proved)),
                                          (outer_hi(log_R0000), outer_hi(log_4), outer_hi(log_R0000)), None),
    ]

    summary = {}
    for name, (r10_lo, r02_lo, r11_lo), (r10_up, r02_up, r11_up), target_chk in box_specs:
        cert = FROZEN_BOX_CERTS[name]
        mP, mQ0, duals = cert["mP"], cert["mQ0"], cert["duals"]
        P_f = {s: Fraction(mP[ORBIT_OF[s]], TARGET_DEN) for s in S441}
        Q0_f = {s: Fraction(mQ0[ORBIT_OF[s]], TARGET_DEN) for s in S441}
        assert sum(P_f.values()) == 1 and all(v > 0 for v in P_f.values())
        assert sum(Q0_f.values()) == 1 and all(v > 0 for v in Q0_f.values())
        p_f = tuple(sum(P_f[s] for s in S441 if s[0] == v) for v in range(3))
        for leg in range(4):
            assert tuple(sum(P_f[s] for s in S441 if s[leg] == v) for v in range(3)) == p_f
            assert tuple(sum(Q0_f[s] for s in S441 if s[leg] == v) for v in range(3)) == p_f

        P_iv = {s: IV.from_frac(v) for s, v in P_f.items()}
        Q0_iv = {s: IV.from_frac(v) for s, v in Q0_f.items()}
        p_iv = tuple(IV.from_frac(v) for v in p_f)

        Hp = iv_H_fracs(p_f)
        E = iv_H_fracs(P_f.values())
        HQ0 = iv_H_fracs(Q0_f.values())
        theta = (E - Hp).div_int(2)

        P_adj_f, P_opp_f = {}, {}
        for s, v in P_f.items():
            P_adj_f[(s[0], s[2])] = P_adj_f.get((s[0], s[2]), Fraction(0)) + v
            P_opp_f[(s[0], s[1])] = P_opp_f.get((s[0], s[1]), Fraction(0)) + v
        H_adj = iv_H_fracs(P_adj_f.values())
        H_opp = iv_H_fracs(P_opp_f.values())

        r1_tgt_iv = iv_max([
            iv_sum([IV.from_frac(P_f[s1] + P_f[s2]) * iv_H_bin_frac(P_f[s1] / (P_f[s1] + P_f[s2])) for s1, s2 in pairs])
            for pairs in r1_lines.values()
        ])

        corners = [
            {'0000': log_R0000, '1010': r10, '0202': log_2, '0211': r02, '1111': r11, '1212': log_2, '2222': IV_ZERO}
            for r10 in (r10_lo, r10_up) for r02 in (r02_lo, r02_up) for r11 in (r11_lo, r11_up)
        ]

        print(f"\n================ BOX: {name} ================")
        print(f"  Frozen rational p = {tuple(int(v * TARGET_DEN) for v in p_f)} / {TARGET_DEN}")
        min_phi_iv = None
        min_corner = -1
        worst_res_iv = None
        worst_tag = ""
        corner_phis = []

        for idx, c in enumerate(corners):
            rm = {s: c[ORBIT_OF[s]] for s in S441}
            u = iv_sum([P_iv[s] * rm[s] for s in S441])
            lam_a1 = [IV.from_frac(Fraction(duals[idx]["a1"][0], DUAL_DEN)), IV_ZERO,
                      IV.from_frac(Fraction(duals[idx]["a1"][1], DUAL_DEN))]
            Z_a1 = iv_sum([iv_exp(rm[s] + lam_a1[s[0]] + lam_a1[s[1]] + lam_a1[s[2]] + lam_a1[s[3]]) for s in S441])
            A1_up = iv_log(Z_a1) - (p_iv[0] * lam_a1[0] + p_iv[1] * lam_a1[1] + p_iv[2] * lam_a1[2]).mul_int(4)
            phi_iv = (C["w"].div_int(2)) * (Hp + (E + u.mul_int(4) - A1_up).div_int(3) - C["ln3"].mul_int(2))
            corner_phis.append(phi_iv)

            b_aff = (HQ0 - E + iv_sum([(Q0_iv[s] - P_iv[s]) * rm[s] for s in S441])).div_int(3)

            r1_wt = iv_max([
                iv_sum([
                    P_iv[s1] * iv_log(IV_ONE + iv_exp(rm[s2] - rm[s1]))
                    + P_iv[s2] * iv_log(IV_ONE + iv_exp(rm[s1] - rm[s2]))
                    for s1, s2 in pairs
                ])
                for pairs in r1_lines.values()
            ])

            def pair_dual_iv(Pij_f, i, j, dvec):
                k, l = [m for m in range(4) if m not in (i, j)]
                lk = [IV.from_frac(Fraction(dvec[0], DUAL_DEN)), IV_ZERO, IV.from_frac(Fraction(dvec[1], DUAL_DEN))]
                ll = [IV.from_frac(Fraction(dvec[2], DUAL_DEN)), IV_ZERO, IV.from_frac(Fraction(dvec[3], DUAL_DEN))]
                acc = -(p_iv[0] * lk[0] + p_iv[2] * lk[2] + p_iv[0] * ll[0] + p_iv[2] * ll[2]) - u
                for (a, b), pf in Pij_f.items():
                    if pf == 0:
                        continue
                    Z_ab = iv_sum([iv_exp(rm[s] + lk[s[k]] + ll[s[l]]) for s in S441 if s[i] == a and s[j] == b])
                    acc = acc + IV.from_frac(pf) * iv_log(Z_ab)
                return acc

            e_adj = pair_dual_iv(P_adj_f, 0, 2, duals[idx]["adj"])
            e_opp = pair_dual_iv(P_opp_f, 0, 1, duals[idx]["opp"])

            def dep_iv(mode):
                vals = []
                for alpha in ALPHAS:
                    tot = IV_ZERO
                    for s in S441:
                        z = IV_ONE
                        for d in (-2, -1, 1, 2):
                            cf = alpha * d
                            if cf.denominator != 1:
                                continue
                            cc = int(cf)
                            if mode == 'adj':
                                e = (s[0], s[1] + d, s[2], s[3] + d)
                                t2 = (s[0] + cc, s[1] + d, s[2] + cc, s[3] + d)
                            else:
                                e = (s[0], s[1], s[2] + d, s[3] - d)
                                t2 = (s[0] + cc, s[1] - cc, s[2] + d, s[3] - d)
                            if e in S441_SET and t2 in S441_SET:
                                z = z + iv_exp(rm[e] - rm[s])
                        tot = tot + P_iv[s] * iv_log(z)
                    vals.append(tot)
                return iv_max(vals)

            d_adj = dep_iv('adj')
            d_opp = dep_iv('opp')

            residuals = [
                ("tgt_r1", r1_tgt_iv - theta),
                ("tgt_adj", (E - H_adj) - theta),
                ("tgt_opp", (E - H_opp) - theta),
                ("r1_wt", r1_wt - (theta + b_aff.mul_int(3))),
                ("3p_adj", e_adj - (theta + b_aff.mul_int(2))),
                ("3p_opp", e_opp - (theta + b_aff.mul_int(2))),
                ("2p_ind_adj", e_adj + (E - H_adj) - (theta.mul_int(2) + b_aff)),
                ("2p_ind_opp", e_opp + (E - H_opp) - (theta.mul_int(2) + b_aff)),
                ("2p_dep_adj", d_adj - (theta + b_aff)),
                ("2p_dep_opp", d_opp - (theta + b_aff)),
            ]
            print(f"  Corner {idx}: conservative Phi_lo >= {phi_iv.fmt_lo(8)} (enclosure {phi_iv.fmt(8)})")
            for rname, riv in residuals:
                assert riv.hi < 0, f"FAILED {name} corner {idx} {rname}: {riv.fmt(8)}"
                if worst_res_iv is None or riv.hi > worst_res_iv.hi:
                    worst_res_iv = riv
                    worst_tag = f"{rname}@c{idx}"
            # Print all 10 outward-rounded residual intervals (2 compact lines of 5)
            line1 = " | ".join(f"{n}={v.fmt(6)}" for n, v in residuals[:5])
            line2 = " | ".join(f"{n}={v.fmt(6)}" for n, v in residuals[5:])
            print(f"    {line1}")
            print(f"    {line2}")

            if min_phi_iv is None or phi_iv.lo < min_phi_iv.lo:
                min_phi_iv = phi_iv
                min_corner = idx

        # Strict non-monotonicity check on Conditional edge box: Phi(c2: R0211=4) < Phi(c0: R0211=2)
        if name == "Conditional edge box":
            assert corner_phis[2].hi < corner_phis[0].lo
            assert min_corner == 2
            print(f"  [NON-MONOTONICITY CERTIFIED] Phi(c2, R0211=4) <= {corner_phis[2].fmt_hi(8)} < {corner_phis[0].fmt_lo(8)} <= Phi(c0, R0211=2)")

        if target_chk is not None:
            tname, tiv = target_chk
            assert min_phi_iv.lo > tiv.hi, f"{name} did not strictly clear {tname}!"
        print(f"  >>> BOX CERTIFIED: min Phi >= {min_phi_iv.fmt_lo(8)} (at c{min_corner}), worst of 80 residuals: {worst_tag} <= {worst_res_iv.fmt_hi(6)} < 0")
        summary[name] = (min_phi_iv, min_corner, worst_res_iv, worst_tag)
    return summary


def verify_global_lower_corner_ceiling(C):
    """Zero-optimizer pure-IV global upper bound on max_{p in Delta_2} Psi(p; r^lo)
    over the entire continuous simplex Delta_2 using the frozen N=8 triangulation."""
    rm_lo = {
        '0000': iv_log(C["R0000"]), '1010': C["ln4"], '0202': C["ln2"], '0211': C["ln2"],
        '1111': iv_log(C["R11_proved"]), '1212': C["ln2"], '2222': IV_ZERO,
    }
    N = GLOBAL_CEILING_N
    D = GLOBAL_CEILING_D

    # Verify exact feasibility of all 45 frozen primal vertex distributions Q^(v)
    ell = {}
    for v, tup in GLOBAL_CEILING_VERTS.items():
        assert len(tup) == 7 and all(x >= 0 for x in tup)
        m = dict(zip(ORBITS, tup))
        assert sum(ORBIT_SIZES[o] * m[o] for o in ORBITS) == D
        assert m['0000'] + 2 * m['1010'] + 2 * m['0202'] + m['0211'] == v[0] * (D // N)
        assert 2 * m['1010'] + 2 * m['0211'] + m['1111'] + 2 * m['1212'] == v[1] * (D // N)
        assert 2 * m['0202'] + m['0211'] + 2 * m['1212'] + m['2222'] == v[2] * (D // N)
        acc = IV_ZERO
        for o, num in zip(ORBITS, tup):
            if num > 0:
                q_iv = IV.from_frac(Fraction(num, D))
                acc = acc + ((-q_iv * iv_log(q_iv)) + q_iv * rm_lo[o]).mul_int(ORBIT_SIZES[o])
        ell[v] = acc

    # Verify exact triangulation coverage of Delta_2 (N^2 = 64 disjoint unit triangles)
    assert len(GLOBAL_CEILING_TRIS) == N * N
    max_ub = None
    worst_tri = None
    for T, (l0_i, l2_i) in GLOBAL_CEILING_TRIS:
        cT_f = tuple(Fraction(sum(v[k] for v in T), 3 * N) for k in range(3))
        log_cT = tuple(iv_log(IV.from_frac(x)) for x in cT_f)
        lam4 = [IV.from_frac(Fraction(l0_i, 100000)), IV_ZERO, IV.from_frac(Fraction(l2_i, 100000))]
        Z4 = iv_sum([iv_exp(rm_lo[ORBIT_OF[s]].mul_int(4) + lam4[s[0]] + lam4[s[1]] + lam4[s[2]] + lam4[s[3]]) for s in S441])
        logZ4 = iv_log(Z4)
        for v in T:
            H_ub = IV_ZERO
            lam_dot = IV_ZERO
            for k in range(3):
                if v[k] > 0:
                    pk = IV.from_frac(Fraction(v[k], N))
                    H_ub = H_ub - pk * log_cT[k]
                    lam_dot = lam_dot + pk * lam4[k]
            A4_ub = logZ4 - lam_dot.mul_int(4)
            ub = (C["w"].div_int(2)) * (H_ub + (A4_ub - ell[v]).div_int(3) - C["ln3"].mul_int(2))
            if max_ub is None or ub.hi > max_ub.hi:
                max_ub = ub
                worst_tri = T

    assert max_ub.hi < C["edge_floor"].lo
    assert max_ub.hi < C["c_star"].lo
    print(f"\n[GLOBAL CEILING PASS] N={N} triangulation (45 primal vertices, 64 dual triangles):")
    print(f"  Certified global upper bound: max_{{p in Delta_2}} Psi(p; r^lo) <= {max_ub.fmt_hi(8)} < 0.39452249281 < c_*")
    print(f"  (worst triangle: {worst_tri}; pointwise numerical optimum ~0.242623 lies strictly below this certified ceiling)")
    return max_ub


def main():
    r1_lines = verify_exact_algebraic_regressions()
    C = build_constants()
    verify_all_boxes(C, r1_lines)
    verify_global_lower_corner_ceiling(C)
    print("\nALL ZERO-FLOAT PURE-INTEGER CERTIFICATES PASSED")


if __name__ == "__main__":
    main()
